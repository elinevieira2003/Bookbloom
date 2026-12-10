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
      'Visitante — seus dados ficam salvos só na conta deste aparelho. Crie uma conta para guardá-los com segurança.';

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

  @override
  String get loginModeSignIn => 'Entrar';

  @override
  String get loginModeCreate => 'Criar conta';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Senha';

  @override
  String get loginConfirmPassword => 'Confirme a senha';

  @override
  String get loginShowPassword => 'Mostrar senha';

  @override
  String get loginHidePassword => 'Ocultar senha';

  @override
  String get loginForgotPassword => 'Esqueceu a senha?';

  @override
  String get loginGoogle => 'Continuar com Google';

  @override
  String get loginGuest => 'Continuar sem conta';

  @override
  String get loginOr => 'ou';

  @override
  String loginMadeBy(String members) {
    return 'Feito por: $members';
  }

  @override
  String get loginBackToApp => 'Voltar ao app';

  @override
  String get loginUpgradeHint =>
      'Crie uma conta para guardar seus livros com segurança. Tudo o que você adicionou como visitante vem junto.';

  @override
  String get loginDemoMode =>
      'Modo demonstração: o Firebase ainda não está conectado, então as contas só duram até você recarregar a página.';

  @override
  String get loginSignInInstead => 'Entrar com essa conta';

  @override
  String get validationEmail =>
      'Digite um e-mail válido, como nome@exemplo.com.';

  @override
  String get validationPasswordEmpty => 'Digite sua senha.';

  @override
  String get validationPasswordShort => 'Use pelo menos 6 caracteres.';

  @override
  String get validationPasswordMismatch => 'As senhas não são iguais.';

  @override
  String get errInvalidEmail =>
      'Esse e-mail não parece certo. Confira se há erros de digitação.';

  @override
  String get errWrongCredentials => 'E-mail ou senha incorretos.';

  @override
  String get errEmailInUse => 'Já existe uma conta com este e-mail.';

  @override
  String get errWeakPassword =>
      'Escolha uma senha mais forte (pelo menos 6 caracteres).';

  @override
  String get errNetwork =>
      'Sem conexão com a internet. Verifique e tente de novo.';

  @override
  String get errTooManyRequests =>
      'Muitas tentativas. Espere um minuto e tente de novo.';

  @override
  String get errUserDisabled => 'Esta conta foi desativada.';

  @override
  String get errPopupBlocked =>
      'Seu navegador bloqueou a janela do Google. Permita pop-ups e tente de novo.';

  @override
  String get errProviderDisabled =>
      'Essa forma de entrar não está disponível agora.';

  @override
  String get errUnknown => 'Algo deu errado. Tente de novo.';

  @override
  String get resetTitle => 'Redefinir senha';

  @override
  String get resetBody =>
      'Vamos enviar um link por e-mail para você escolher uma nova senha.';

  @override
  String get resetSend => 'Enviar link';

  @override
  String resetSent(String email) {
    return 'Confira sua caixa de entrada: enviamos um link para $email.';
  }

  @override
  String get cancel => 'Cancelar';

  @override
  String get welcomeSignedIn => 'Boas-vindas! Você entrou.';

  @override
  String get guestLinkedMessage =>
      'Conta criada. Seus livros de visitante estão salvos nela.';

  @override
  String get guestNotMergedMessage =>
      'Você entrou na sua conta existente. Os livros adicionados como visitante não foram transferidos.';

  @override
  String get usernameTitle => 'Escolha seu @usuário';

  @override
  String get usernameBody =>
      'É assim que seus amigos vão te encontrar. Use de 3 a 20 letras minúsculas, números ou _.';

  @override
  String get usernameLabel => 'Nome de usuário';

  @override
  String get usernameChecking => 'Verificando…';

  @override
  String get usernameAvailable => 'Disponível!';

  @override
  String get usernameTaken => 'Já está em uso. Tente outro.';

  @override
  String get usernameInvalid =>
      'Use de 3 a 20 letras minúsculas, números ou _.';

  @override
  String get usernameCheckFailed =>
      'Não conseguimos verificar agora. Tente de novo.';

  @override
  String get usernameContinue => 'Continuar';

  @override
  String get accountSignInOrCreate => 'Criar conta / Entrar';

  @override
  String get accountLogOut => 'Sair';

  @override
  String get logoutGuestTitle => 'Sair da conta de visitante?';

  @override
  String get logoutGuestBody =>
      'Os livros de visitante não podem ser recuperados depois de sair. Crie uma conta antes para guardá-los.';

  @override
  String get logoutGuestConfirm => 'Sair e perder dados';

  @override
  String get languagePickerTitle => 'Escolha seu idioma';

  @override
  String get languageSearch => 'Buscar idiomas';

  @override
  String get languageNoResults => 'Nenhum idioma encontrado.';

  @override
  String get languageButtonTooltip => 'Mudar idioma';

  @override
  String get loadingLabel => 'Carregando…';

  @override
  String get retry => 'Tentar de novo';

  @override
  String get loadError =>
      'Não conseguimos carregar isso agora. Verifique sua conexão e tente de novo.';
}
