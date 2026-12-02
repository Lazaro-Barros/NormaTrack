# Protótipos

Wireframes, spikes de código, consultas e arquivos de exemplo desta task. Material descartável: nada aqui é importado por `lib/`, e `tasks/**` fica fora do `flutter analyze`.

| Arquivo | O que testa | Resultado |
|---|---|---|
| [xlsx_spike.dart](xlsx_spike.dart) | Abas, datas, números, vazios, acentos e texto iniciado com `=` | O openpyxl 3.1.5 abriu, editou e salvou o arquivo gerado por `excel 4.0.6`. |

Na raiz do projeto, após `flutter pub get`, rode `dart tasks/018-exportacao-xlsx/prototypes/xlsx_spike.dart /tmp/normatrack-spike.xlsx`.
