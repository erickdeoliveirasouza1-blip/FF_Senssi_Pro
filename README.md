# FF SENSI PRO — projeto inicial multiplataforma

Este pacote contém o código-fonte Flutter de uma primeira versão funcional da interface.

## Plataformas
O Flutter permite preparar builds para:
- Android (APK/AAB)
- iOS (iPhone/iPad; exige macOS e Xcode para compilar/assinar)
- Windows (exige Windows e Visual Studio com a carga de trabalho C++)

## Como executar
1. Instale o Flutter SDK e configure `flutter doctor`.
2. Extraia este ZIP.
3. No diretório do projeto, execute `flutter pub get`.
4. Para testar: `flutter run`.
5. Para Android: `flutter build apk --release`.
6. Para Windows: `flutter config --enable-windows-desktop`, `flutter create --platforms=windows .` e `flutter build windows --release`.
7. Para iOS: em um Mac, `flutter create --platforms=ios .` e `flutter build ipa` após configurar assinatura no Xcode.

## Limitações importantes
- Este pacote é código-fonte, não APK/IPA/EXE já compilado.
- O mini painel funciona dentro do aplicativo. Uma sobreposição real sobre o Free Fire exige desenvolvimento nativo adicional, permissões do sistema e testes específicos; não está implementada aqui.
- As recomendações de sensibilidade são pontos de partida ilustrativos, não configurações oficiais nem garantia de desempenho.
- O app não injeta código, não modifica o Free Fire, não inclui aimbot e não desbloqueia FPS. FPS depende do aparelho, tela, sistema e suporte do jogo.
- A prévia de HUD é ilustrativa; o usuário aplica os controles manualmente no editor de HUD do jogo.

## Estrutura
- `lib/main.dart`: interface e lógica local de demonstração.
- `pubspec.yaml`: configuração do projeto Flutter.
