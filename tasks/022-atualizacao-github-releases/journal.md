# Journal — 022

Entradas em ordem cronológica, mais recentes no fim. Não apagar entradas antigas.

## 2026-12-02 — Task criada

**Feito**
- Pasta criada a partir de `_template/`. Veio de uma conversa em 2026-12-02: o usuário não quer publicar na Play Store e o app terá um único usuário final. Comparados Firebase App Distribution e GitHub Releases; o usuário escolheu **GitHub Releases** porque a atualização fica dentro do app e dá menos trabalho para quem usa.
- Número 022: os números 018, 019 e 021 estão reservados na quebra da Fase 2 (`tasks/README.md`), então esta recebe o próximo livre.
- Estado do repositório conferido: `applicationId` é `br.com.normatrack.app`; o `release` do `build.gradle.kts` ainda assina com a chave de **debug** (TODO do template Flutter); o manifest só tem `RECEIVE_BOOT_COMPLETED`; não há pacote de HTTP, de versão do app nem de instalação em `pubspec.yaml`; `.gitignore` não protege `key.properties` nem `*.jks`; a versão atual é `1.0.0+1`; o `gh` (GitHub CLI) não está instalado nesta máquina.

**Decidido** (usuário)
- Distribuição por GitHub Releases, com checagem e download feitos pelo próprio app.

**Pendente / dúvidas**
- Perguntas abertas no [README](README.md): visibilidade do repositório (um repositório privado impede o download sem token), formato da tag e pacote de instalação.
- Instalar e autenticar o `gh` (ou publicar o release pela web) antes do passo de publicação.

## 2026-12-02 — repositório público e `gh` instalado

**Feito**
- `gh` 2.106.0 instalado com `brew install gh`.

**Decidido** (usuário)
- O repositório `Lazaro-Barros/NormaTrack` é **público**: os releases saem dele mesmo, sem repositório separado e sem token no app. Pergunta 1 do README resolvida; o plano ganhou o risco de o APK ser público (sem segredos no build).

**Pendente / dúvidas**
- `gh auth login` (interativo, feito pelo usuário) antes do passo 3.
- Perguntas 2 (formato da tag) e 3 (pacote de instalação, no spike).

## 2026-12-02 — plano fechado e spike do instalador

**Feito**
- Lido o código de `ota_update` 7.1.0 no pub cache (`lib/ota_update.dart`, manifest do plugin, README). Faz download para o diretório interno com progresso, confere SHA-256 opcional, cancela e dispara o instalador; as permissões vêm no manifest do plugin.
- Status → `em andamento`.

**Decidido**
- Pacote de instalação: `ota_update`. Alternativa descartada: download próprio + `open_filex` (mais código para o mesmo resultado, e teríamos de configurar o FileProvider à mão).
- Tag `vMAJOR.MINOR.PATCH` igual ao `versionName`.
- O release publica também o arquivo `NormaTrack-X.Y.Z.apk.sha256`; o app o usa para validar o APK **[suposição]**: se o arquivo faltar, instala sem conferir.
- Cada tentativa de atualização cria uma instância nova de `OtaUpdate` (o plugin guarda o stream da primeira).
