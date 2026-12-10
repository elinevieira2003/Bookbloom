// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTagline => 'Faça sua leitura florescer, uma página por vez.';

  @override
  String get navShelves => 'Estantes';

  @override
  String get navFocus => 'Foco';

  @override
  String get navFriends => 'Amigos';

  @override
  String get navProfile => 'Perfil';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get helpTooltip => 'Ajuda';

  @override
  String get accountTooltip => 'Conta';

  @override
  String get comingSoonTitle => 'Em breve';

  @override
  String get shelvesPlaceholder =>
      'Suas três estantes ficarão aqui: Lendo, Quero ler e Lidos.';

  @override
  String get focusPlaceholder =>
      'Inicie um cronômetro de leitura e cultive uma plantinha para o seu jardim.';

  @override
  String get friendsPlaceholder => 'Siga amigos e veja o que eles estão lendo.';

  @override
  String get profilePlaceholder =>
      'Seus livros favoritos e o que você terminou de ler recentemente.';

  @override
  String get helpTitle => 'Ajuda';

  @override
  String get helpPlaceholder =>
      'Respostas curtas para dúvidas comuns aparecerão aqui.';

  @override
  String helpSectionLabel(String section) {
    return 'Você veio de: $section';
  }

  @override
  String get accountGuest => 'Visitante';

  @override
  String get accountGuestInfo =>
      'O login chega em breve. Por enquanto você está navegando como visitante.';

  @override
  String get close => 'Fechar';

  @override
  String get settingsAppearance => 'Aparência';

  @override
  String get settingsThemeMode => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get settingsColorTheme => 'Cores do app';

  @override
  String get colorBrown => 'Marrom';

  @override
  String get colorWine => 'Vinho';

  @override
  String get colorPetrol => 'Azul petróleo';

  @override
  String get colorRust => 'Ferrugem';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get backTooltip => 'Voltar';
}
