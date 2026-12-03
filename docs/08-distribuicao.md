# 08 — Distribuição e atualização

O NormaTrack não vai para a Play Store ([RNF-07](02-requisitos.md)). O APK assinado é publicado como **release do GitHub** em `Lazaro-Barros/NormaTrack` (repositório público), e o app lê o `update.json` do último release (`https://github.com/Lazaro-Barros/NormaTrack/releases/latest/download/update.json`), baixa o APK e abre o instalador do Android ([D019](decisoes.md)).

## Keystore de release

A assinatura é a identidade do app. O Android só aceita uma atualização se o APK novo tiver **a mesma assinatura** e um `versionCode` maior. Perder a keystore obriga o usuário a desinstalar o app e **perder os dados**.

- Arquivo: `~/normatrack-release.jks` (PKCS12, alias `normatrack`, validade de 10 000 dias). Fica fora do repositório.
- Senhas e caminho: `android/key.properties` (ignorado pelo git): `storePassword`, `keyPassword`, `keyAlias`, `storeFile`. A senha da keystore e a da chave são a mesma.
- **Faça backup agora, em dois lugares** (gerenciador de senhas e uma cópia offline): o `.jks` e o `key.properties`. Nunca comite nem envie esses arquivos por chat.
- Sem `android/key.properties`, `flutter build apk --release` falha com mensagem clara (nunca assina com a chave de debug).
- Impressão digital (SHA-256) do certificado, para conferir que a keystore é a mesma: `keytool -list -v -keystore ~/normatrack-release.jks`.

Para criar uma keystore nova (só numa máquina nova ou se ainda não houver usuário instalado):

```bash
keytool -genkeypair -keystore ~/normatrack-release.jks -storetype PKCS12 \
  -alias normatrack -keyalg RSA -keysize 2048 -validity 10000
```

## Publicar uma versão

1. Suba a versão no `pubspec.yaml`: `version: X.Y.Z+N`. O `X.Y.Z` precisa ser **maior** que o do último release, e o `N` (versionCode do Android) também.
2. Comite e dê `git push origin main` (o release aponta para o commit publicado).
3. Rode `tool/release.sh` (opcionalmente `-n "texto das notas"`). Ele confere versão, árvore limpa e testes, gera o APK `arm64-v8a` assinado, calcula o SHA-256 e cria o release `vX.Y.Z` com `NormaTrack-X.Y.Z.apk`, `NormaTrack-X.Y.Z.apk.sha256` e `update.json`, pedindo confirmação antes de publicar. No fim, confere que o link `releases/latest/download/update.json` já aponta para a versão nova.

Requisitos da máquina: `gh` (`brew install gh`, depois `gh auth login` na conta dona do repositório) e a keystore acima.

## Primeira instalação (usuário final)

1. Abrir `https://github.com/Lazaro-Barros/NormaTrack/releases/latest` no celular e baixar o `.apk`.
2. Tocar no arquivo baixado. O Android pede para permitir "Instalar apps desconhecidos" para o navegador (uma vez). O Play Protect pode avisar que o app não é verificado: "Instalar mesmo assim".
3. Abrir o app. A partir daí, as atualizações vêm de dentro dele.

## Atualizar (usuário final)

O app procura versão nova ao abrir (no máximo uma vez por dia) e em Ajustes > Sobre > "Procurar atualização". Ao tocar em "Atualizar", baixa o APK (com barra de progresso) e abre o instalador do Android. Os dados são mantidos (a instalação é por cima; as migrações do banco rodam na primeira abertura).

Telas do Android que o usuário vê (conferido no emulador, em inglês porque o emulador está em inglês):

1. **Na primeira atualização:** "Permission required / Settings". Tocar em Settings, ligar "Allow from this source" para o NormaTrack e voltar.
2. **Play Protect** (aparelhos com Google Play): "App scan recommended". Tocar em **Scan app** (envia o APK, que já é público, para o Google) e esperar "This app looks safe". Se o aviso for **ignorado ou fechado**, o Android recusa a instalação (`INSTALL_FAILED_VERIFICATION_FAILURE`); é só pedir a atualização de novo.
3. **"Update this app?":** tocar em **Update**. O app fecha e reabre já na versão nova; durante alguns segundos o Android mostra "Updating…".

## Cuidados

- **Repositório público:** o código e os APKs são visíveis a qualquer pessoa. Nada de segredo no app nem no build.
- **ABI:** o APK publicado é `arm64-v8a` (celulares de 64 bits). Um aparelho de 32 bits não instala. Com `--split-per-abi` o Android soma 2000 ao `versionCode` do `pubspec.yaml` (`1.0.3+4` vira 2004): é normal, e continua crescendo a cada release.
- **FileProvider:** o `ota_update` abre o instalador por um FileProvider que o **app** precisa declarar (`AndroidManifest.xml` e `res/xml/filepaths.xml`). Sem ele, o app fecha na hora de instalar, e só no build de release. `tool/release.sh` confere o provider no APK antes de publicar.
- **Limite de consultas:** até a 1.0.5 o app consultava a API do GitHub, que sem token aceita 60 consultas por hora por IP; em rede móvel (IP compartilhado entre muitos clientes) isso se esgota e o app mostra "O GitHub limitou as consultas". Desde a 1.0.6 ele lê o `update.json` pelo link de download, que não tem esse limite. Quem está na 1.0.5 ou anterior ainda usa a API para chegar à 1.0.6: se der o aviso, tente no Wi-Fi, mais tarde, ou instale pelo navegador.
- **`update.json`:** `{"version": "X.Y.Z", "apk": "NormaTrack-X.Y.Z.apk", "size": <bytes>, "sha256": "<hex>"}`. O app baixa o APK de `releases/download/vX.Y.Z/<apk>`. Release sem esse arquivo fica invisível para o app 1.0.6 em diante.
- **Versões antigas:** os releases `v1.0.0` e `v1.0.1` foram apagados (2026-12-02) porque fechavam o app ao tentar atualizar, por falta do FileProvider. A primeira versão publicada que atualiza pelo app é a `v1.0.2`.
- **Backup:** vale pedir ao usuário um backup (Ajustes) antes de atualizar, principalmente quando a versão trouxer migração de banco.
