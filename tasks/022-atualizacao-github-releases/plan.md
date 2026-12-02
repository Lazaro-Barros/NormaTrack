# Plano técnico — 022

> Suposições de negócio estão marcadas com **[suposição]**. APIs de terceiros conferidas no pub cache em 2026-12-02 (`ota_update` 7.1.0, `package_info_plus` 10.2.2).

## Abordagem

Duas metades independentes, em ordem:

1. **Processo de release** (sem UI): assinatura com keystore própria e um script que gera o APK e cria o release no GitHub. Já entrega valor sozinho: o usuário instala pelo link e atualiza à mão.
2. **Atualização dentro do app**: um serviço consulta o último release, o domínio compara versões, e a tela de Ajustes mais um diálogo mostram, baixam e disparam o instalador.

## Contexto do repositório (em 2026-12-02)

- `applicationId = br.com.normatrack.app`; versão `1.0.0+1`; `minSdk = flutter.minSdkVersion`.
- `android/app/build.gradle.kts`: `release` usa `signingConfigs.getByName("debug")` (a trocar).
- `.gitignore` sem `key.properties`/`*.jks` (a acrescentar **antes** de criar a keystore).
- Sem `http`, `package_info_plus` nem pacote de instalação. Ajustes está em `lib/features/settings/presentation/settings_screen.dart` e o backup em `lib/features/backup/`.
- `flutter_local_notifications`, `share_plus`, `file_picker` e `path_provider` já existem (reaproveitar `path_provider` para o diretório de download).
- `gh` 2.106.0 instalado em 2026-12-02; falta `gh auth login` na conta dona do repositório (o remoto usa o alias SSH `github-personal`).

## Ordem de implementação

1. **Spike do instalador** (feito): `ota_update` escolhido; ver journal.
2. **Assinatura:** `.gitignore`, `key.properties`, `build.gradle.kts` lendo as propriedades (falha clara se faltarem), `docs/08-distribuicao.md` com a criação e o backup da keystore. Commit: `build(android): assinatura de release [task 022, RNF-07]`.
3. **Script de release** `tool/release.sh` e primeiro release (1.0.0) para o usuário instalar. Commit: `build(release): script de publicação no GitHub Releases [task 022, RNF-07]`.
4. **Domínio:** `AppVersion` (parse e comparação `MAJOR.MINOR.PATCH`), `UpdateInfo`, interface `UpdateRepository` (Dart puro) e testes.
5. **Dados:** implementação do `UpdateRepository` com `dart:io` (`HttpClient`) lendo a API de releases; download do APK; testes com servidor local falso.
6. **Interface:** versão real e "Procurar atualização" em Ajustes, diálogo de atualização, checagem diária ao abrir, permissão no manifest. Wireframe atualizado.
7. **Fechamento:** docs, decisão `D019`, roadmap, journal, status `concluída`, `git push origin main`.

Um commit por passo, direto na `main`, com `dart format .`, `flutter analyze` e `flutter test` verdes, referenciando `[task 022, RNF-07]`.

## Setup

- Pacotes novos: `ota_update: ^7.1.0` (baixa e instala; o manifest do plugin declara `REQUEST_INSTALL_PACKAGES` e `INTERNET`, mesclados no do app; exige desugaring, que o app já tem) e `package_info_plus: ^10.2.2` (versão instalada). A consulta ao GitHub usa `dart:io` (`HttpClient`), sem pacote `http`.
- Cuidado com `ota_update`: `OtaUpdate.execute` guarda o stream da primeira chamada; crie **uma instância nova de `OtaUpdate` por tentativa** para a nova tentativa funcionar. Eventos: `OtaStatus.DOWNLOADING` (valor = porcentagem), `INSTALLING`, `*_ERROR`, `CANCELED`. Parâmetros usados: `destinationFilename: 'NormaTrack-X.Y.Z.apk'`, `sha256checksum` quando o release publicar o `.sha256` ao lado do APK.
- Keystore (uma vez, fora do repositório): `keytool -genkey -v -keystore ~/normatrack-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias normatrack`. Guardar o arquivo e as senhas em **dois lugares** (gerenciador de senhas e cópia offline). Perder a keystore obriga o usuário a desinstalar o app e **perder os dados**.
- `android/key.properties` (ignorado pelo git): `storePassword`, `keyPassword`, `keyAlias`, `storeFile`.

## Arquivos

| Camada | Arquivo | Conteúdo |
|---|---|---|
| build | `android/app/build.gradle.kts` | `signingConfigs.release` lendo `key.properties` |
| build | `tool/release.sh` | confere versão, testa, gera APK, cria release |
| docs | `docs/08-distribuicao.md` | keystore, publicar, instalar, atualizar |
| domain | `lib/features/update/domain/app_version.dart` | comparação de versões |
| domain | `lib/features/update/domain/update_repository.dart` | interface (`checkLatest`, `download`) |
| data | `lib/features/update/data/github_update_repository.dart` | API do GitHub + download |
| presentation | `lib/features/update/presentation/update_dialog.dart` | diálogo e progresso |
| presentation | `lib/features/settings/presentation/settings_screen.dart` | seção Sobre e "Procurar atualização" |

## Domínio e contratos

- `AppVersion(major, minor, patch)`: `AppVersion.parse('v1.2.3' | '1.2.3')`, `FormatException` se inválida; `compareTo`; `operator >`.
- `UpdateInfo { AppVersion version; Uri apkUrl; int sizeBytes; String? notes; }`.
- `UpdateRepository.checkLatest() → Future<UpdateInfo?>` (nulo se não houver release ou se a tag for inválida); `download(UpdateInfo, {onProgress}) → Future<File>`.
- Há atualização somente se `info.version > versão instalada`.

## Regras de implementação

- Consulta: `GET https://api.github.com/repos/Lazaro-Barros/NormaTrack/releases/latest` (sem autenticação; limite de 60 requisições/hora por IP basta). Ler `tag_name`, `body` e o asset cujo nome termina em `.apk`. Ignorar `draft` e `prerelease`.
- Timeout de 10 s na consulta. Qualquer falha na checagem **automática** é silenciosa; na manual vira mensagem ("Sem conexão" / "Não foi possível verificar").
- Checagem automática no máximo 1 vez por dia; data da última checagem em `shared_preferences` (preferência do aparelho, fora do backup, como em D013).
- Download para o diretório de cache do app; apagar o APK antigo antes; mostrar progresso (`showProgressDialog` ou barra no diálogo); se o download falhar, não deixar arquivo parcial.
- Se faltar a permissão "Instalar apps desconhecidos", o Android leva o usuário à tela de configuração; ao voltar, o diálogo permite tentar de novo.
- Não oferecer a mesma versão que o usuário recusou ("Agora não") no mesmo dia **[suposição]**.

## Interface

Segue `docs/07-design-system.md`: diálogo com um `FilledButton` primário ("Atualizar") e "Agora não" em texto; textos via `textTheme`; cores via tema; versões e tamanho com algarismos tabulares. Em Ajustes > Sobre: linha "NormaTrack · Versão X.Y.Z" e linha "Procurar atualização" com o resultado ("Você está na versão mais recente" / "Versão X.Y.Z disponível"). Protótipo do diálogo e da linha em `prototypes/` antes de implementar; ao aprovar, atualizar `Ajustes.dc.html`.

## Testes

| Arquivo | Cobre |
|---|---|
| `test/features/update/domain/app_version_test.dart` | parse com e sem `v`, inválidos (`1.2`, `a.b.c`), ordem (`1.10.0 > 1.9.9`), igual não é maior |
| `test/features/update/data/github_update_repository_test.dart` | resposta válida, sem release, tag inválida, draft/prerelease, sem asset `.apk`, timeout, JSON quebrado, download com progresso e falha no meio |
| `test/features/settings/presentation/settings_screen_test.dart` | versão exibida, "mais recente", "disponível", erro de rede |
| `test/features/update/presentation/update_dialog_test.dart` | botões, progresso, falha e nova tentativa |

## Como verificar (definição de pronto)

- `dart format .`, `flutter analyze` e `flutter test` sem erros.
- `flutter build apk --release` assinado com a keystore (`apksigner verify --print-certs`).
- Instalar a 1.0.0 num aparelho, criar dados, publicar 1.0.1, abrir o app, atualizar e conferir que os dados continuam.

## Riscos e alternativas

- **Keystore perdida:** o usuário precisa desinstalar e perde os dados. Mitigação: backup em dois lugares e lembrete de backup (task 012) antes da primeira atualização.
- **Repositório público:** o código e os APKs ficam visíveis a qualquer pessoa; o APK não pode conter segredos (nada de chaves ou tokens no app nem no build).
- **Play Protect** pode mostrar aviso na instalação; é esperado ("Instalar mesmo assim").
- **Troca de ABI:** publicar sempre o mesmo ABI (`arm64-v8a`); um aparelho de 32 bits exigiria `--target-platform android-arm`. **[suposição]** o aparelho do usuário é 64 bits.
- *Descartado:* Firebase App Distribution (exige o app extra do Firebase e conta Google; o usuário preferiu atualizar dentro do app); incluir token do GitHub no app (inseguro).
