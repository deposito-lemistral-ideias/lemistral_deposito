#!/usr/bin/env bash
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CSV="$SCRIPT_DIR/cadastro.csv"
timer=900

bonus() {
  timer=$((timer - 60))
  if [ "$timer" -lt 0 ]; then timer=0; fi
  printf '[+] Campo validado. Bonus -60s | Restante: %02d:%02d\n' $((timer / 60)) $((timer % 60))
}

ask_text() {
  local label="$1" var="$2" value=""
  while [ -z "$value" ]; do
    printf '%s: ' "$label"
    read -r value || value=""
    if [ -z "$value" ]; then echo "  Campo obrigatorio."; fi
  done
  printf -v "$var" '%s' "$value"
  bonus
}

ask_number() {
  local label="$1" var="$2" min="$3" max="$4" value=""
  while true; do
    printf '%s (%s-%s): ' "$label" "$min" "$max"
    read -r value || value=""
    if [[ "$value" =~ ^[0-9]+$ ]] && [ "$value" -ge "$min" ] && [ "$value" -le "$max" ]; then
      break
    fi
    echo "  Valor invalido."
  done
  printf -v "$var" '%s' "$value"
  bonus
}

echo "=== CADASTRO CLI // Bazar Wireds Suite ==="
echo "Timer inicial: 15:00 (acelera a cada campo validado)"
echo

ask_text "Nome" nome
ask_text "Projeto" projeto
ask_number "Nivel (1=Leigo, 2=Intermediario, 3=Complexo)" nivel 1 3
ask_number "Frente (1=Microtarefas, 2=Design&Midia, 3=Cursos, 4=Freestyle, 5=Tecnico)" frente 1 5
printf 'Contato (opcional): '
read -r contato || contato=""

if [ ! -f "$CSV" ]; then
  echo "nome;projeto;nivel;frente;contato" > "$CSV"
fi
echo "$nome;$projeto;$nivel;$frente;$contato" >> "$CSV"

printf '\nCadastro salvo em %s\n' "$CSV"
printf 'Timer restante: %02d:%02d\n' $((timer / 60)) $((timer % 60))
if [ "$timer" -eq 0 ]; then
  echo "Tempo esgotado, mas o cadastro foi salvo mesmo assim."
fi
