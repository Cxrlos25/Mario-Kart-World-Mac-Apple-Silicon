#!/bin/bash
OUT="$HOME/Desktop/MARIO_KART_WORLD_DIAGNOSTICO.txt"

echo "Iniciando diagnostico..."
sudo -v || exit 1

{
  echo "MARIO KART WORLD - MAC M4"
  date
  echo ""
  echo "ALIMENTACION"
  pmset -g batt
  echo ""
  echo "ESTADO TERMICO"
  pmset -g therm
  echo ""
  echo "MEMORIA"
  memory_pressure
  echo ""
  echo "MEDICION CPU GPU"
  sudo powermetrics --samplers cpu_power,gpu_power,thermal -i 1000 -n 60
  echo ""
  echo "ESTADO FINAL"
  pmset -g therm
  memory_pressure
} 2>&1 | tee "$OUT"

echo "Informe guardado en: $OUT"
