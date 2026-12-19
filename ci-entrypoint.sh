#!/usr/bin/env bash
set -euo pipefail
cd /data

# Inicializar la colección si es la primera vez
[ -f ArchiveBox.conf ] || archivebox init --setup

# Archivar las URLs del repo (una por línea)
if [ -f /data/urls.txt ]; then
  archivebox add --depth=0 < /data/urls.txt
fi

# Exports estáticos adicionales
mkdir -p /data/export
archivebox list --html --with-headers > /data/export/list.html
archivebox list --json --with-headers > /data/export/list.json
archivebox list --csv=timestamp,url,title --with-headers > /data/export/list.csv

# Regenerar el índice estático principal (index.html)
archivebox update --index-only || true
