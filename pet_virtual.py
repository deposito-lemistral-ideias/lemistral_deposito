"""Pet virtual de area de trabalho para Linux GNU.

Janela transparente sempre por cima, estilo neko/sheep: passeia pela
tela (ou segue o cursor), le a tela via OCR, ouve a saida de audio do
sistema, fala frases de vez em quando e grava recados em um .txt quando
voce clica nele. Tudo processado localmente; nada e enviado para a rede.
"""

import argparse
import array
import math
import os
import queue
import random
import shutil
import subprocess
import sys
import tempfile
import threading
import time
import wave
from datetime import datetime

try:
    import tkinter as tk
    from tkinter import simpledialog
except ImportError:
    tk = None
    simpledialog = None

PET_SIZE = 96
NOTES_FILE = os.path.expanduser("~/recados_pet.txt")
DIARY_FILE = os.path.expanduser("~/pet_diario.txt")
ROAM_INTERVAL_MS = (3000, 7000)
TWEEN_STEP_MS = 60
FOLLOW_STEP_MS = 150
SAY_INTERVAL_S = (25, 55)
SAY_SHOW_MS = 5000
SCREEN_INTERVAL_S = 30
SCREEN_FIRST_S = 8
AUDIO_INTERVAL_S = 45
AUDIO_FIRST_S = 20
AUDIO_CHUNK_S = 8
AUDIO_RATE = 16000

RANDOM_PHRASES = [
    "Oi! Estou por aqui passeando pela tela.",
    "Clica em mim se quiser deixar um recado.",
    "Ja anotei algumas coisa... nao conto nao ;)",
    "Som bonitinho por ai?",
    "Ferias do trabalho, so de olho!",
    "Que tal um recado? E so clicar em mim.",
]

KEYWORD_REACTIONS = [
    (("terminal", "shell", "codigo", "python", "linux", "git"),
     "Vejo que voce esta programando. Bom trabalho!"),
    (("chrome", "firefox", "navegador", "browser", "aba"),
     "Navegando? Cuidado com as abas abertas :P"),
    (("musica", "spotify", "player", "playlist"),
     "Iai, boa musica!"),
    (("jogo", "game", "steam", "quake"),
     "Jogando? Boa sorte!"),
    (("reuniao", "meeting", "zoom", "meet"),
     "Reuniao? Fico quietinho."),
]


def append_note(path, text, when=None):
    when = when or datetime.now()
    line = f"{when:%Y-%m-%d %H:%M:%S} | {text}\n"
    with open(path, "a", encoding="utf-8") as handle:
        handle.write(line)
    return line


def parse_monitor_sources(pactl_output):
    sources = []
    for line in pactl_output.splitlines():
        fields = line.split("\t")
        if len(fields) >= 2 and fields[1].endswith(".monitor"):
            sources.append(fields[1])
    return sources


def choose_monitor_source(sources, default_sink):
    if default_sink:
        candidate = default_sink.strip() + ".monitor"
        if candidate in sources:
            return candidate
    return sources[0] if sources else None


def list_audio_sources():
    if not shutil.which("pactl"):
        return [], None
    try:
        out = subprocess.run(
            ["pactl", "list", "short", "sources"],
            capture_output=True, text=True, timeout=15,
        )
        sink = subprocess.run(
            ["pactl", "get-default-sink"],
            capture_output=True, text=True, timeout=15,
        ).stdout.strip()
    except (OSError, subprocess.SubprocessError):
        return [], None
    if out.returncode != 0:
        return [], None
    return parse_monitor_sources(out.stdout), sink


def rms_of_pcm16(data):
    usable = len(data) - (len(data) % 2)
    if usable == 0:
        return 0.0
    samples = array.array("h")
    samples.frombytes(data[:usable])
    if not samples:
        return 0.0
    mean_square = sum(sample * sample for sample in samples) / len(samples)
    return math.sqrt(mean_square)


def record_system_audio(device, seconds, dest_wav, rate=AUDIO_RATE):
    if not shutil.which("parec"):
        return False
    command = [
        "parec", "--device", device, "--format", "s16le",
        "--rate", str(rate), "--channels", "1", "--latency-msec", "50",
    ]
    try:
        proc = subprocess.Popen(
            command, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
        )
    except OSError:
        return False
    limit = rate * 2 * seconds
    chunks = []
    total = 0
    try:
        while total < limit:
            chunk = proc.stdout.read(min(65536, limit - total))
            if not chunk:
                break
            chunks.append(chunk)
            total += len(chunk)
    finally:
        proc.terminate()
        try:
            proc.wait(timeout=5)
        except subprocess.TimeoutExpired:
            proc.kill()
    data = b"".join(chunks)
    if not data:
        return False
    with wave.open(dest_wav, "wb") as handle:
        handle.setnchannels(1)
        handle.setsampwidth(2)
        handle.setframerate(rate)
        handle.writeframes(data)
    return True


def transcribe_audio(wav_path):
    if shutil.which("whisper"):
        with tempfile.TemporaryDirectory() as out_dir:
            try:
                result = subprocess.run(
                    ["whisper", wav_path, "--model", "base",
                     "--language", "pt", "--output_format", "txt",
                     "--output_dir", out_dir],
                    capture_output=True, text=True, timeout=300,
                )
            except (OSError, subprocess.SubprocessError):
                return None
            if result.returncode != 0:
                return None
            name = os.path.splitext(os.path.basename(wav_path))[0] + ".txt"
            transcript = os.path.join(out_dir, name)
            if os.path.exists(transcript):
                with open(transcript, encoding="utf-8") as handle:
                    return handle.read().strip()
            return None
    try:
        import whisper
    except ImportError:
        return None
    try:
        model = whisper.load_model("base")
        result = model.transcribe(wav_path, language="pt")
    except Exception:
        return None
    return result.get("text", "").strip()


def capture_screen(path):
    try:
        from PIL import ImageGrab
        ImageGrab.grab().save(path)
        return os.path.exists(path)
    except Exception:
        pass
    commands = [
        ["gnome-screenshot", "-f", path],
        ["scrot", path],
        ["import", "-window", "root", path],
    ]
    for command in commands:
        if not shutil.which(command[0]):
            continue
        try:
            subprocess.run(
                command, check=True, timeout=30,
                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
            )
        except (OSError, subprocess.SubprocessError):
            continue
        if os.path.exists(path):
            return True
    return False


def ocr_image(path, lang="por+eng"):
    if not shutil.which("tesseract"):
        return None
    for language in (lang, "eng"):
        try:
            result = subprocess.run(
                ["tesseract", path, "stdout", "-l", language],
                capture_output=True, text=True, timeout=60,
            )
        except (OSError, subprocess.SubprocessError):
            return None
        if result.returncode == 0 and result.stdout.strip():
            return result.stdout.strip()
    return None


def react_to_text(text):
    if not text:
        return None
    lowered = text.lower()
    for keywords, phrase in KEYWORD_REACTIONS:
        if any(keyword in lowered for keyword in keywords):
            return phrase
    return None


def pick_phrase(rng=random):
    return rng.choice(RANDOM_PHRASES)


class PetApp:
    def __init__(self, root, args):
        self.root = root
        self.args = args
        self.events = queue.Queue()
        self.last_screen_text = ""
        self.last_audio_text = ""
        self.screen_pending = False
        self.audio_pending = False
        self.target = None
        self.moving = False
        self.say_job = None
        self.busy_screen = False
        self.busy_audio = False
        self._build()
        self._start_loops()

    def _build(self):
        self.root.overrideredirect(True)
        self.root.attributes("-topmost", True)
        self.root.attributes("-alpha", 0.92)
        self.root.configure(bg="#f4a460")
        self.canvas = tk.Canvas(
            self.root, width=PET_SIZE, height=PET_SIZE,
            bg="#f4a460", highlightthickness=0,
        )
        self.canvas.pack()
        self.canvas.create_oval(8, 42, 88, 92, fill="#e8914a", outline="")
        self.canvas.create_line(14, 80, 2, 62, fill="#e8914a", width=5)
        self.canvas.create_oval(26, 10, 70, 54, fill="#f4a460", outline="")
        self.canvas.create_polygon(28, 18, 32, 2, 42, 14, fill="#f4a460", outline="")
        self.canvas.create_polygon(54, 14, 64, 2, 68, 20, fill="#f4a460", outline="")
        self.canvas.create_oval(36, 26, 42, 34, fill="#2b2b2b", outline="")
        self.canvas.create_oval(54, 26, 60, 34, fill="#2b2b2b", outline="")
        self.canvas.create_polygon(46, 38, 50, 38, 48, 42, fill="#a0522d", outline="")
        for offset in (0, 6):
            self.canvas.create_line(30, 40 + offset, 12, 36 + offset, fill="#7a4a21")
            self.canvas.create_line(66, 40 + offset, 84, 36 + offset, fill="#7a4a21")
        self.root.bind("<Button-1>", self._on_click)
        self.balloon = tk.Toplevel(self.root)
        self.balloon.overrideredirect(True)
        self.balloon.attributes("-topmost", True)
        self.balloon.configure(bg="#fff8dc", bd=1, relief="solid")
        self.balloon_label = tk.Label(
            self.balloon, bg="#fff8dc", fg="#2b2b2b", wraplength=220,
            justify="left", padx=8, pady=5, font=("Sans", 9),
        )
        self.balloon_label.pack()
        self.balloon.withdraw()
        self._place_pet(
            random.randint(0, max(0, self.root.winfo_screenwidth() - PET_SIZE)),
            random.randint(0, max(0, self.root.winfo_screenheight() - PET_SIZE)),
        )

    def _place_pet(self, x, y):
        max_x = max(0, self.root.winfo_screenwidth() - PET_SIZE)
        max_y = max(0, self.root.winfo_screenheight() - PET_SIZE)
        x = min(max(0, x), max_x)
        y = min(max(0, y), max_y)
        self.root.geometry(f"{PET_SIZE}x{PET_SIZE}+{x}+{y}")

    def _start_loops(self):
        if self.args.modo == "seguir":
            self.root.after(FOLLOW_STEP_MS, self._follow_cursor)
        else:
            self.root.after(1000, self._roam)
        if not self.args.sem_tela:
            self.root.after(SCREEN_FIRST_S * 1000, self._screen_tick)
        if not self.args.sem_audio:
            self.root.after(AUDIO_FIRST_S * 1000, self._audio_tick)
        if not self.args.sem_frases:
            self.root.after(10000, self._phrase_tick)
        self.root.after(250, self._poll_events)

    def _roam(self):
        if self.target is None and not self.moving:
            self.target = (
                random.randint(0, max(0, self.root.winfo_screenwidth() - PET_SIZE)),
                random.randint(0, max(0, self.root.winfo_screenheight() - PET_SIZE)),
            )
            self.moving = True
            self._tween()
        self.root.after(random.randint(*ROAM_INTERVAL_MS), self._roam)

    def _tween(self):
        if self.target is None:
            self.moving = False
            return
        x = self.root.winfo_x()
        y = self.root.winfo_y()
        tx, ty = self.target
        dx, dy = tx - x, ty - y
        distance = math.hypot(dx, dy)
        if distance <= 8:
            self._place_pet(tx, ty)
            self.target = None
            self.moving = False
            return
        ratio = min(1.0, 10 / distance)
        self._place_pet(x + int(dx * ratio), y + int(dy * ratio))
        self.root.after(TWEEN_STEP_MS, self._tween)

    def _follow_cursor(self):
        x = self.root.winfo_pointerx() - PET_SIZE // 2
        y = self.root.winfo_pointery() - PET_SIZE - 12
        self._place_pet(x, y)
        self.root.after(FOLLOW_STEP_MS, self._follow_cursor)

    def say(self, text):
        self.balloon_label.config(text=text)
        self.balloon.update_idletasks()
        x = self.root.winfo_rootx()
        y = self.root.winfo_rooty()
        width = self.balloon.winfo_reqwidth()
        height = self.balloon.winfo_reqheight()
        self.balloon.geometry(f"{width}x{height}+{x}+{y - height - 8}")
        self.balloon.deiconify()
        if self.say_job is not None:
            self.root.after_cancel(self.say_job)
        self.say_job = self.root.after(SAY_SHOW_MS, self.balloon.withdraw)
        if shutil.which("espeak"):
            subprocess.Popen(
                ["espeak", "-s", "150", text],
                stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
            )

    def _on_click(self, event=None):
        text = simpledialog.askstring(
            "Recado", "Deixe um recado para o pet:", parent=self.root,
        )
        if text and text.strip():
            line = append_note(self.args.notas, text.strip())
            self.events.put(("log", line.strip()))
            self.say("Recado guardado! Obrigado.")
        else:
            self.say("Sem recado? Tudo bem!")

    def _screen_tick(self):
        if not self.busy_screen:
            self.busy_screen = True
            threading.Thread(target=self._screen_worker, daemon=True).start()
        self.root.after(SCREEN_INTERVAL_S * 1000, self._screen_tick)

    def _screen_worker(self):
        try:
            with tempfile.TemporaryDirectory() as tmp:
                image = os.path.join(tmp, "tela.png")
                if capture_screen(image):
                    text = ocr_image(image) or ""
                    self.events.put(("screen", text))
                else:
                    self.events.put(("log", "leitura de tela indisponivel (instale gnome-screenshot, scrot ou Pillow)"))
        finally:
            self.busy_screen = False

    def _audio_tick(self):
        if not self.busy_audio:
            self.busy_audio = True
            threading.Thread(target=self._audio_worker, daemon=True).start()
        self.root.after(AUDIO_INTERVAL_S * 1000, self._audio_tick)

    def _audio_worker(self):
        try:
            sources, sink = list_audio_sources()
            device = choose_monitor_source(sources, sink)
            if device is None:
                self.events.put(("log", "audio do sistema indisponivel (precisa de pactl/parec e uma fonte .monitor)"))
                return
            with tempfile.TemporaryDirectory() as tmp:
                wav_path = os.path.join(tmp, "trecho.wav")
                if not record_system_audio(device, AUDIO_CHUNK_S, wav_path):
                    self.events.put(("log", "falha ao gravar o audio do sistema"))
                    return
                with wave.open(wav_path, "rb") as handle:
                    data = handle.readframes(handle.getnframes())
                level = rms_of_pcm16(data)
                text = transcribe_audio(wav_path) or ""
                self.events.put(("audio", text, level))
        finally:
            self.busy_audio = False

    def _phrase_tick(self):
        phrase = None
        if self.screen_pending:
            phrase = react_to_text(self.last_screen_text)
            self.screen_pending = False
        if phrase is None and self.audio_pending:
            phrase = react_to_text(self.last_audio_text)
            self.audio_pending = False
        self.say(phrase or pick_phrase())
        low, high = SAY_INTERVAL_S
        self.root.after(random.randint(low, high) * 1000, self._phrase_tick)

    def _record_diary(self, entry):
        try:
            append_note(self.args.diario, entry)
        except OSError as exc:
            print(f"[pet] diario indisponivel: {exc}", file=sys.stderr)

    def _poll_events(self):
        while True:
            try:
                event = self.events.get_nowait()
            except queue.Empty:
                break
            kind = event[0]
            if kind == "screen":
                text = event[1]
                if text:
                    self.last_screen_text = text
                    self.screen_pending = True
                    self._record_diary(f"[tela] {text[:500]}")
                    print(f"[tela] {text[:200]}")
            elif kind == "audio":
                text, level = event[1], event[2]
                self._record_diary(f"[audio] nivel={level:.0f} {text[:300]}".strip())
                print(f"[audio] nivel={level:.0f} transcricao={text[:200]!r}")
                if text:
                    self.last_audio_text = text
                    self.audio_pending = True
            elif kind == "log":
                print(f"[pet] {event[1]}")
        self.root.after(250, self._poll_events)


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="Pet virtual de area de trabalho para Linux GNU.",
    )
    parser.add_argument(
        "--modo", choices=["passear", "seguir"], default="passear",
        help="passear: anda aleatoriamente pela tela; seguir: segue o cursor",
    )
    parser.add_argument(
        "--notas", default=NOTES_FILE,
        help=f"arquivo de recados (padrao: {NOTES_FILE})",
    )
    parser.add_argument(
        "--diario", default=DIARY_FILE,
        help=f"arquivo de observacoes (padrao: {DIARY_FILE})",
    )
    parser.add_argument("--sem-tela", action="store_true", help="desliga a leitura da tela")
    parser.add_argument("--sem-audio", action="store_true", help="desliga a leitura do audio")
    parser.add_argument("--sem-frases", action="store_true", help="desliga as frases faladas")
    args = parser.parse_args(argv)
    if tk is None:
        print(
            "Tkinter indisponivel. No Debian/Ubuntu/Fedora: "
            "sudo apt install python3-tk",
            file=sys.stderr,
        )
        return 1
    root = tk.Tk()
    PetApp(root, args)
    root.mainloop()
    return 0


if __name__ == "__main__":
    sys.exit(main())
