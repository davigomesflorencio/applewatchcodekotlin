<p align="center">
  <img src="screenshots/banner.png" alt="Watch Code Kotlin - Seu relógio em código." width="100%"/>
</p>

# Watch Code Kotlin

**Watch Code Kotlin** é um app para **Apple Watch**, feito em **SwiftUI**, que mostra as informações do dia
escritas como o código de uma classe Kotlin.

## Descrição

Em vez de números e ponteiros, a tela é um trecho de código colorido, atualizado a cada minuto.

As principais funcionalidades incluem:

*   **Hora, dia e data:** no formato 24 h, com o dia da semana em inglês e a data em `MM/dd/yyyy`.
*   **Bateria:** o nível atual do relógio.
*   **Passos:** a contagem de hoje, lida do app Saúde.
*   **App independente:** roda só no relógio, sem app no iPhone.
*   **Plataforma:** watchOS 11+.

O watchOS não permite mostradores de terceiros: este é um app que você abre, e não substitui o mostrador do relógio.

## Preview

<table>
<tr>
  <td align="center"><img src="screenshots/01-series-46mm.png" width="200" alt="Series 12 de 46 mm"/><br/><sub>Series 12 (46 mm)</sub></td>
  <td align="center"><img src="screenshots/02-series-42mm.png" width="200" alt="Series 12 de 42 mm"/><br/><sub>Series 12 (42 mm)</sub></td>
  <td align="center"><img src="screenshots/03-se-40mm.png" width="200" alt="SE 3 de 40 mm"/><br/><sub>SE 3 (40 mm)</sub></td>
</tr>
</table>

As imagens são do simulador, e a bateria e os passos que aparecem nelas são de demonstração.

## Uso

1.  Clone o repositório.
2.  Abra `AppleWatchCodeKotlin.xcodeproj` no Xcode.
3.  Escolha um Apple Watch (simulador ou aparelho) como destino e rode com **⌘R**. Em um aparelho, selecione o seu time em **Signing & Capabilities**.
4.  Na primeira execução, permita o acesso aos passos no app Saúde.

Sem a permissão, ou sem passos registrados no dia, o campo **Steps** mostra `--`.

## Estrutura

*   [`ContentView.swift`](AppleWatchCodeKotlin/ContentView.swift): a tela, a leitura da bateria e dos passos.
*   [`MyApp.swift`](AppleWatchCodeKotlin/MyApp.swift): ponto de entrada.
*   [`Assets.xcassets`](AppleWatchCodeKotlin/Assets.xcassets): ícone e cores.

## Tecnologias e Dependências

*   **[SwiftUI](https://developer.apple.com/xcode/swiftui/)**: interface, atualizada com `TimelineView`.
*   **[HealthKit](https://developer.apple.com/documentation/healthkit)**: passos do dia.
*   **[WatchKit](https://developer.apple.com/documentation/watchkit)**: nível da bateria.

Não há dependências externas.

## Privacidade

O app só lê a contagem de passos, para mostrá-la na tela. Ele não grava nem envia dados.

---

Desenvolvido por Davi Gomes.
