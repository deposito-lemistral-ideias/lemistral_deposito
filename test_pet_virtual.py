import array
import os
import tempfile
import unittest
from datetime import datetime

import pet_virtual as pet


class NotesTest(unittest.TestCase):
    def test_append_note_creates_timestamped_line(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "recados.txt")
            line = pet.append_note(
                path, "lembrar do café", when=datetime(2025, 1, 2, 3, 4, 5),
            )
            self.assertEqual(line, "2025-01-02 03:04:05 | lembrar do café\n")
            with open(path, encoding="utf-8") as handle:
                self.assertEqual(handle.read(), line)

    def test_append_note_accumulates_lines(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = os.path.join(tmp, "recados.txt")
            pet.append_note(path, "primeiro")
            pet.append_note(path, "segundo")
            with open(path, encoding="utf-8") as handle:
                lines = handle.readlines()
            self.assertEqual(len(lines), 2)
            self.assertIn("primeiro", lines[0])
            self.assertIn("segundo", lines[1])


class AudioSourcesTest(unittest.TestCase):
    SAMPLE = (
        "0\talsa_output.pci-0000_00_1f.3.analog-stereo.monitor\t"
        "module-alsa-card.c\ts16le 2ch 44100Hz\tIDLE\n"
        "1\talsa_input.pci-0000_00_1f.3.analog-stereo\t"
        "module-alsa-card.c\ts16le 1ch 44100Hz\tSUSPENDED\n"
        "2\toutro_dispositivo.monitor\tmodule-null-sink.c\ts16le 2ch 44100Hz\tRUNNING\n"
    )

    def test_parse_monitor_sources(self):
        sources = pet.parse_monitor_sources(self.SAMPLE)
        self.assertEqual(
            sources,
            [
                "alsa_output.pci-0000_00_1f.3.analog-stereo.monitor",
                "outro_dispositivo.monitor",
            ],
        )

    def test_choose_prefers_default_sink_monitor(self):
        sources = pet.parse_monitor_sources(self.SAMPLE)
        chosen = pet.choose_monitor_source(
            sources, "alsa_output.pci-0000_00_1f.3.analog-stereo",
        )
        self.assertEqual(chosen, "alsa_output.pci-0000_00_1f.3.analog-stereo.monitor")

    def test_choose_falls_back_to_first(self):
        sources = pet.parse_monitor_sources(self.SAMPLE)
        chosen = pet.choose_monitor_source(sources, "dispositivo_inexistente")
        self.assertEqual(chosen, sources[0])

    def test_choose_none_when_no_monitors(self):
        self.assertIsNone(pet.choose_monitor_source([], "sink"))


class RmsTest(unittest.TestCase):
    def test_silence(self):
        self.assertEqual(pet.rms_of_pcm16(b"\x00\x00" * 100), 0.0)

    def test_signal(self):
        samples = array.array("h", [1000] * 100)
        self.assertEqual(pet.rms_of_pcm16(samples.tobytes()), 1000.0)

    def test_empty(self):
        self.assertEqual(pet.rms_of_pcm16(b""), 0.0)

    def test_odd_trailing_byte_ignored(self):
        samples = array.array("h", [500, -500])
        data = samples.tobytes() + b"\xff"
        self.assertEqual(pet.rms_of_pcm16(data), 500.0)


class ReactionsTest(unittest.TestCase):
    def test_keyword_terminal(self):
        phrase = pet.react_to_text("absolutely no code here, só o terminal aberto")
        self.assertIsNotNone(phrase)

    def test_keyword_music(self):
        phrase = pet.react_to_text("tocando minha playlist no spotify")
        self.assertEqual(phrase, "Iai, boa musica!")

    def test_no_match_returns_none(self):
        self.assertIsNone(pet.react_to_text("texto qualquer sem palavras-chave"))

    def test_empty_text_returns_none(self):
        self.assertIsNone(pet.react_to_text(""))
        self.assertIsNone(pet.react_to_text(None))

    def test_pick_phrase_comes_from_list(self):
        for _ in range(20):
            self.assertIn(pet.pick_phrase(), pet.RANDOM_PHRASES)


if __name__ == "__main__":
    unittest.main()
