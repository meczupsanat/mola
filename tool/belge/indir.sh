#!/usr/bin/env bash
# Hikâye ve eksik yer taraması için açık raporları indirip metne çevirir.
# Çıktı yalnız okumak içindir; uygulamaya girmez (belge-metin dalı).
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p metin
indir() { # ad url
  curl -sSL --retry 3 -A 'MOLA-kaynak/1.0' -o "metin/$1.pdf" "$2"
  pdftotext -layout "metin/$1.pdf" "metin/$1.txt"
  rm -f "metin/$1.pdf"
  wc -c "metin/$1.txt"
}
indir antep_risk_tr 'https://www.anadolukultur.org/_FILES/Contents/1995/antep_risk_altindaki_mimari_mirasin_deprem_sonrasi_degerlendirmesi.pdf'
indir antep_risk_en 'https://www.anadolukultur.org/_FILES/Contents/1996/antep_post_earthquake_assessment_of_architectural_heritage_at_risk.pdf'
