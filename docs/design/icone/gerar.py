#!/usr/bin/env python3
"""Gera o ícone do NormaTrack (variação A · Escudo) e os recursos Android.

Uso (na raiz do repositório):
    python3 docs/design/icone/gerar.py

Precisa do Google Chrome instalado (renderiza os SVGs em PNG no modo headless).
Saídas:
- docs/design/icone/normatrack-icone-{fundo,simbolo}.{svg,png}  (1024 px, referência)
- android/app/src/main/res/mipmap-*/ic_launcher.png              (legado, API < 26)
- android/app/src/main/res/mipmap-*/ic_launcher_foreground.png   (camada do ícone adaptativo)
- android/app/src/main/res/mipmap-*/ic_launcher_monochrome.png   (ícone temático, Android 13+)
O XML do ícone adaptativo e a cor de fundo são versionados à parte (não gerados).
"""

import os
import subprocess
import tempfile

PETROLEO = '#0E5A63'
BRANCO = '#FFFFFF'
VERDE_AGUA = '#DCEBEA'

RAIZ = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
DOCS = os.path.join(RAIZ, 'docs', 'design', 'icone')
RES = os.path.join(RAIZ, 'android', 'app', 'src', 'main', 'res')
CHROME = '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'

# Símbolo desenhado numa tela de 1024: escudo de 248..776 x 214..818 (~59%).
ESCUDO = 'M512 214 L776 306 V500 C776 660 664 764 512 818 C360 764 248 660 248 500 V306 Z'
CHECK = '390,516 482,606 642,428'

DENSIDADES = {'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}

# Na camada do ícone adaptativo (108 dp, 72 dp visíveis) o símbolo encolhe para
# ~46 dp de altura: 0,59 x 0,72 x 108. Fica dentro do círculo seguro de 66 dp.
ESCALA_ADAPTATIVO = 0.72


def simbolo(mono=False, escala=1.0):
    meia = BRANCO if mono else VERDE_AGUA
    return (
        '<defs>'
        '<mask id="m" maskUnits="userSpaceOnUse" x="0" y="0" width="1024" height="1024">'
        '<rect width="1024" height="1024" fill="white"/>'
        f'<polyline points="{CHECK}" fill="none" stroke="black" stroke-width="66" '
        'stroke-linecap="round" stroke-linejoin="round"/>'
        '</mask>'
        '<clipPath id="dir"><rect x="512" y="0" width="512" height="1024"/></clipPath>'
        '</defs>'
        f'<g transform="translate(512 512) scale({escala}) translate(-512 -512)">'
        '<g mask="url(#m)">'
        f'<path d="{ESCUDO}" fill="{BRANCO}" stroke="{BRANCO}" stroke-width="20" stroke-linejoin="round"/>'
        f'<path d="{ESCUDO}" fill="{meia}" stroke="{meia}" stroke-width="20" '
        'stroke-linejoin="round" clip-path="url(#dir)"/>'
        '</g></g>'
    )


def svg(px, fundo='', **kw):
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{px}" height="{px}" viewBox="0 0 1024 1024">'
        f'{fundo}{simbolo(**kw)}</svg>'
    )


FUNDO_CHEIO = f'<rect width="1024" height="1024" fill="{PETROLEO}"/>'
# Ícone legado: quadrado arredondado, com margem, como os launchers antigos esperam.
FUNDO_LEGADO = f'<rect x="40" y="40" width="944" height="944" rx="208" fill="{PETROLEO}"/>'


def renderizar(conteudo, px, destino, tmp):
    fonte = os.path.join(tmp, 'icone.svg')
    with open(fonte, 'w') as f:
        f.write(conteudo)
    subprocess.run(
        [CHROME, '--headless=new', '--disable-gpu', '--hide-scrollbars',
         '--force-device-scale-factor=1', f'--window-size={px},{px}',
         '--default-background-color=00000000', f'--screenshot={destino}',
         'file://' + fonte],
        check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def main():
    with tempfile.TemporaryDirectory() as tmp:
        for nome, conteudo in {
            'normatrack-icone-fundo': svg(1024, FUNDO_CHEIO),
            'normatrack-icone-simbolo': svg(1024),
        }.items():
            with open(os.path.join(DOCS, nome + '.svg'), 'w') as f:
                f.write(conteudo)
            renderizar(conteudo, 1024, os.path.join(DOCS, nome + '.png'), tmp)

        for dens, fator in DENSIDADES.items():
            pasta = os.path.join(RES, f'mipmap-{dens}')
            os.makedirs(pasta, exist_ok=True)
            legado = round(48 * fator)
            camada = round(108 * fator)
            renderizar(svg(legado, FUNDO_LEGADO), legado,
                       os.path.join(pasta, 'ic_launcher.png'), tmp)
            renderizar(svg(camada, escala=ESCALA_ADAPTATIVO), camada,
                       os.path.join(pasta, 'ic_launcher_foreground.png'), tmp)
            renderizar(svg(camada, escala=ESCALA_ADAPTATIVO, mono=True), camada,
                       os.path.join(pasta, 'ic_launcher_monochrome.png'), tmp)
    print('ícones gerados')


if __name__ == '__main__':
    if not os.path.exists(CHROME):
        raise SystemExit('Google Chrome não encontrado em ' + CHROME)
    main()
