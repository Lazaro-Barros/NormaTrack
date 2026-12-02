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

## 2026-12-02 — implementação (passos 2 a 6)

**Feito**
- **Assinatura** (commit 2090590): keystore PKCS12 criada em `~/normatrack-release.jks` (alias `normatrack`, 10 000 dias) e `android/key.properties` (ambos ignorados pelo git; as senhas não foram impressas em lugar nenhum). `build.gradle.kts` assina o `release` com ela e **falha com mensagem clara** sem `key.properties` (conferido removendo o arquivo). `apksigner verify` confirma o certificado `CN=NormaTrack`; o manifest mesclado do APK já traz `REQUEST_INSTALL_PACKAGES` e `INTERNET` (do `ota_update`).
- **Script** `tool/release.sh` (a97aaf8): confere `gh`, login, `key.properties`, main limpa e publicada, versão > último release (e versionCode > o do release anterior), roda format/analyze/test, gera o APK arm64, grava o `.sha256` e cria o release com confirmação. Só testado com `bash -n`: falta o `gh auth login` para publicar de verdade.
- **Domínio e dados** (061e24d): `AppVersion`, `UpdateInfo`, `checkForUpdate`, `shouldAutoCheck` (24 h), `GithubUpdateSource` (`dart:io`, timeout de 10 s, ignora rascunho, pré-lançamento, tag inválida e release sem `.apk`; 403/429 viram "limite"; `.sha256` que falha não impede a atualização), `OtaUpdateInstaller` (instância nova por tentativa) e `SharedPrefsUpdateSettings`. 30 testes, incluindo servidor HTTP local.
- **Interface** (9130edb): seção Sobre em Ajustes (versão real e "Procurar atualização"), `offerUpdate` (confirmação, download com progresso e Cancelar, "Permita a instalação" e "Não foi possível atualizar" com tentar de novo) e checagem ao abrir o app em `main.dart`. 14 testes de interface; `pumpApp` ganhou os fakes de atualização. Wireframe `Ajustes.dc.html` e `docs/07` atualizados.
- Suíte completa: 763 testes verdes; `flutter analyze` e `dart format` limpos.
- Conferido no emulador (debug): Ajustes > Sobre mostra "Versão 1.0.0" e, sem release publicado, "Procurar atualização" responde "Você está na versão mais recente" (a consulta real ao GitHub deu 404 → sem release).

**Decidido**
- "Agora não" não grava nada: como a checagem automática roda no máximo a cada 24 h, o aviso só volta no dia seguinte. Isso substitui a suposição do plano de guardar a versão recusada.
- A data da última checagem só é gravada quando a consulta **funciona** (offline, tenta de novo na próxima abertura, em silêncio).
- Diálogos com `showConfirmDialog` e `AlertDialog` do tema (sem protótipo separado: usam os componentes existentes); o desenho está registrado no comentário do wireframe de Ajustes.

**Pendente / dúvidas**
- `gh auth login` pelo usuário. Depois: publicar a 1.0.0 com `tool/release.sh`, instalar essa versão num aparelho/emulador (precisa ser a assinada com a keystore; o app de debug do emulador tem outra assinatura, então instalar por cima exige desinstalar e **apaga os dados de teste do emulador**: faça um backup antes), publicar a 1.0.1 e conferir a atualização de ponta a ponta com os dados mantidos.
- Backup da keystore e do `key.properties` em dois lugares (usuário).
- Fechamento: marcar os dois critérios restantes, status `concluída`, item no roadmap.
