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
  String get helpTitle => 'Ajuda';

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

  @override
  String get shelfWant => 'Quero ler';

  @override
  String get shelfReading => 'Lendo';

  @override
  String get shelfRead => 'Lidos';

  @override
  String get unknownAuthor => 'Autor desconhecido';

  @override
  String spineSemantics(
    String title,
    String author,
    String status,
    int percent,
  ) {
    return '$title, de $author, $status, $percent%';
  }

  @override
  String bookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livros',
      one: '1 livro',
      zero: 'Nenhum livro',
    );
    return '$_temp0';
  }

  @override
  String get seeAll => 'Ver todos';

  @override
  String get emptyReading =>
      'Sua estante está vazia — adicione o livro que você está lendo agora.';

  @override
  String get emptyWant =>
      'Nenhum livro guardado para depois. Adicione um que você adoraria ler.';

  @override
  String get emptyRead =>
      'Os livros que você terminar vão descansar aqui. Você consegue!';

  @override
  String get emptyShelfGeneric => 'Esta estante está vazia por enquanto.';

  @override
  String get addBook => 'Adicionar livro';

  @override
  String get favorite => 'Adicionar aos favoritos';

  @override
  String get unfavorite => 'Remover dos favoritos';

  @override
  String get ratingLabel => 'Sua nota';

  @override
  String get notRated => 'Ainda sem nota';

  @override
  String ratingValue(String value) {
    return '$value de 5 estrelas';
  }

  @override
  String get searchHint => 'Título, autor ou ISBN';

  @override
  String get clearSearch => 'Limpar busca';

  @override
  String get searchLangPt => 'Português';

  @override
  String get searchLangEn => 'English';

  @override
  String get searchLangAll => 'Todos';

  @override
  String get addManually => 'Não encontrou? Adicione manualmente';

  @override
  String get searchIntro =>
      'Digite um título, um autor ou um ISBN para encontrar seu livro.';

  @override
  String get searchError =>
      'Não conseguimos buscar agora. Verifique sua conexão e tente de novo.';

  @override
  String searchNoResults(String query) {
    return 'Nenhum livro encontrado para \"$query\".';
  }

  @override
  String pagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count páginas',
      one: '1 página',
    );
    return '$_temp0';
  }

  @override
  String addedToShelf(String title, String shelf) {
    return '\"$title\" está na estante $shelf.';
  }

  @override
  String get undo => 'Desfazer';

  @override
  String get saveError => 'Não conseguimos salvar. Tente de novo.';

  @override
  String get addToShelfTitle => 'Adicionar à estante';

  @override
  String get addOptional => 'Opcional: dê uma nota ou marque como favorito';

  @override
  String get addManuallyTitle => 'Adicionar livro manualmente';

  @override
  String get fieldTitle => 'Título';

  @override
  String get validationTitle => 'Digite o título.';

  @override
  String get fieldAuthorOptional => 'Autor (opcional)';

  @override
  String get fieldPagesOptional => 'Número de páginas (opcional)';

  @override
  String get next => 'Próximo';

  @override
  String get save => 'Salvar';

  @override
  String get bookDetailsTitle => 'Livro';

  @override
  String get bookNotFound =>
      'Não encontramos este livro. Talvez ele tenha sido removido.';

  @override
  String get backToShelves => 'Voltar às estantes';

  @override
  String movedToShelf(String shelf) {
    return 'Movido para $shelf.';
  }

  @override
  String get removedFavorite => 'Removido dos favoritos.';

  @override
  String deletedBook(String title) {
    return '\"$title\" foi removido.';
  }

  @override
  String get shelfLabel => 'Estante';

  @override
  String get removeRating => 'Remover nota';

  @override
  String get deleteBook => 'Remover este livro';

  @override
  String get progressLabel => 'Progresso';

  @override
  String pageOnly(int page) {
    return 'Página $page';
  }

  @override
  String pageOf(int page, int total) {
    return 'Página $page de $total';
  }

  @override
  String get editPage => 'Editar';

  @override
  String get startFocus => 'Iniciar sessão de foco';

  @override
  String get sessionsTitle => 'Sessões de leitura';

  @override
  String get sessionsEmpty => 'Ainda não há sessões de foco para este livro.';

  @override
  String minutesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String pagesReadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count páginas lidas',
      one: '1 página lida',
      zero: 'nenhuma página',
    );
    return '$_temp0';
  }

  @override
  String get whichPage => 'Em que página você está?';

  @override
  String get pageNumber => 'Página';

  @override
  String get validationPage => 'Digite o número da página.';

  @override
  String validationPageMax(int max) {
    return 'Este livro tem $max páginas.';
  }

  @override
  String get helpAdding => 'Adicionar livros';

  @override
  String get focusTimerTab => 'Cronômetro';

  @override
  String get focusGardenTab => 'Meu jardim';

  @override
  String get focusWhatReading => 'O que você está lendo?';

  @override
  String get focusNoReading =>
      'Ainda não há nada na estante Lendo. Escolha um livro que você quer ler e nós o colocamos lá.';

  @override
  String get focusNoBooks =>
      'Adicione um livro primeiro e volte para cultivar uma planta enquanto lê.';

  @override
  String get focusStartReading => 'Começar a ler';

  @override
  String get focusStartPage => 'Página inicial';

  @override
  String get focusChoosePlant => 'Escolha sua planta';

  @override
  String get plantFlower => 'Flor';

  @override
  String get plantBush => 'Arbusto';

  @override
  String get plantTree => 'Árvore';

  @override
  String get focusStart => 'Começar';

  @override
  String get focusPause => 'Pausar';

  @override
  String get focusResume => 'Continuar';

  @override
  String get focusFinish => 'Terminar';

  @override
  String get focusPaused => 'Pausado';

  @override
  String get focusFullyGrown =>
      'Cresceu por completo! Continue lendo o quanto quiser.';

  @override
  String get focusFinishTitle => 'Em que página você parou?';

  @override
  String get focusPlanted => 'Foi para o seu jardim!';

  @override
  String get focusMarkReadTitle => 'Você chegou à última página!';

  @override
  String get focusMarkRead => 'Marcar como lido';

  @override
  String get focusNotNow => 'Agora não';

  @override
  String get focusRunningPill => 'Foco ativo';

  @override
  String get focusRunningTooltip => 'Voltar ao cronômetro de foco';

  @override
  String get gardenEmpty =>
      'Seu jardim está esperando. Termine uma sessão de foco para plantar seu primeiro broto.';

  @override
  String get gardenThisWeek => 'Esta semana';

  @override
  String get gardenGrown => 'Crescidas';

  @override
  String get plantComplete => 'Cresceu por completo';

  @override
  String get plantPartial => 'Ainda crescendo: um brotinho para se orgulhar';

  @override
  String plantGrowTime(int minutes) {
    return '$minutes min para crescer';
  }

  @override
  String focusTimeLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Faltam $count minutos para crescer',
      one: 'Falta 1 minuto para crescer',
    );
    return '$_temp0';
  }

  @override
  String validationPageMin(int min) {
    return 'Digite a página $min ou uma depois dela.';
  }

  @override
  String focusMarkReadMessage(String title) {
    return 'Mover “$title” para a estante Lidos?';
  }

  @override
  String plantSemantic(String plant, int percent) {
    return '$plant, $percent% crescida';
  }

  @override
  String focusTimerSemantic(String time) {
    return 'Tempo de leitura $time';
  }

  @override
  String gardenPlantLabel(String plant, String date, String book) {
    return '$plant de $date, $book';
  }

  @override
  String gardenPlantsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plantas',
      one: '1 planta',
      zero: 'Nenhuma planta ainda',
    );
    return '$_temp0';
  }

  @override
  String get profileReadThisYear => 'Lidos este ano';

  @override
  String get profileTotalRead => 'Livros lidos';

  @override
  String get profileHoursFocused => 'Horas de foco';

  @override
  String get profileFavorites => 'Livros favoritos';

  @override
  String get profileEdit => 'Editar';

  @override
  String get profileAddFavorite => 'Adicionar livro favorito';

  @override
  String get profileEmptySlot => 'Espaço vazio';

  @override
  String get profileRecentlyRead => 'Lidos recentemente';

  @override
  String get profileNoRecent => 'Nenhum livro terminado ainda.';

  @override
  String get profileNoFavoritesOther => 'Nenhum favorito escolhido ainda.';

  @override
  String get profileGuestCard =>
      'Crie uma conta para ter um perfil público, seguir amigos e mostrar seus livros favoritos. Seus livros vão junto.';

  @override
  String get createAccountButton => 'Criar conta';

  @override
  String get favoritesEditorTitle => 'Seus 4 livros favoritos';

  @override
  String get favoritesEditorHint =>
      'Arraste ou use as setas para mudar a ordem.';

  @override
  String get favoritesPickTitle => 'Escolha um favorito';

  @override
  String get favoritesSearchHint => 'Buscar nos seus livros';

  @override
  String get favoritesNoBooks =>
      'Adicione livros às suas estantes primeiro e depois escolha seus favoritos aqui.';

  @override
  String get favoritesNoMatch => 'Nenhum livro com esse nome.';

  @override
  String get favoritesAdd => 'Adicionar livro';

  @override
  String get favoritesSaved => 'Favoritos salvos';

  @override
  String get moveUp => 'Mover para cima';

  @override
  String get moveDown => 'Mover para baixo';

  @override
  String get removeFavorite => 'Remover dos favoritos';

  @override
  String get follow => 'Seguir';

  @override
  String get followingButton => 'Seguindo';

  @override
  String get friendsSearchHint => 'Encontre amigos por @usuário ou nome';

  @override
  String get friendsNoResults =>
      'Ninguém encontrado. Confira o @usuário e tente de novo.';

  @override
  String get friendsFollowingEmpty => 'Você ainda não segue ninguém.';

  @override
  String get friendsFeedTitle => 'O que seus amigos estão lendo';

  @override
  String get friendsFeedEmpty => 'Siga amigos para ver o que eles estão lendo.';

  @override
  String get friendsFeedQuiet =>
      'Seus amigos ainda não compartilharam nada. Volte daqui a pouco!';

  @override
  String get friendsFind => 'Encontrar amigos';

  @override
  String get friendsGuestTitle => 'Amigos precisam de uma conta';

  @override
  String get friendsGuestBody =>
      'Para seguir amigos e compartilhar o que você lê, é preciso ter um perfil público. Crie uma conta e seus livros de convidado vão junto.';

  @override
  String get friendsYou => 'Você';

  @override
  String get timeJustNow => 'agora mesmo';

  @override
  String get timeYesterday => 'ontem';

  @override
  String profileNotFound(String username) {
    return 'Não encontramos @$username.';
  }

  @override
  String followedMessage(String name) {
    return 'Agora você segue $name.';
  }

  @override
  String unfollowedMessage(String name) {
    return 'Você deixou de seguir $name.';
  }

  @override
  String friendsFollowingCount(int count) {
    return 'Seguindo ($count)';
  }

  @override
  String activityStarted(String name, String title) {
    return '$name começou a ler $title';
  }

  @override
  String activityFinished(String name, String title) {
    return '$name terminou $title';
  }

  @override
  String activityFavorited(String name, String title) {
    return '$name favoritou $title';
  }

  @override
  String activityRated(String name, String title) {
    return '$name avaliou $title';
  }

  @override
  String activitySession(String name, String title, int minutes) {
    return '$name leu $title por $minutes min';
  }

  @override
  String timeMinutesAgo(int count) {
    return 'há $count min';
  }

  @override
  String timeHoursAgo(int count) {
    return 'há $count h';
  }

  @override
  String timeDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'há $count dias',
      one: 'há 1 dia',
    );
    return '$_temp0';
  }

  @override
  String favoriteSlotLabel(int position, String title) {
    return 'Favorito $position: $title';
  }

  @override
  String hoursValue(String hours) {
    return '$hours h';
  }

  @override
  String get shelfOrderSaved => 'Nova ordem salva.';

  @override
  String get moveLeft => 'Mover para a esquerda';

  @override
  String get moveRight => 'Mover para a direita';

  @override
  String get reorderHint =>
      'Toque e segure um livro e arraste para mudar o lugar dele, ou use as setas.';

  @override
  String get addConfirm => 'Adicionar';

  @override
  String friendsFollowersCount(int count) {
    return 'Seguidores ($count)';
  }

  @override
  String get friendsFollowersEmpty =>
      'Ninguém segue você ainda. Compartilhe seu @usuário com seus amigos!';

  @override
  String get newFollowersTitle => 'Novos seguidores';

  @override
  String get followBack => 'Seguir de volta';

  @override
  String get newFollowersSeen => 'Ok, entendi';

  @override
  String followedYouWhen(String when) {
    return 'Começou a seguir você · $when';
  }

  @override
  String get settingsFont => 'Fonte';

  @override
  String get fontDefault => 'Padrão';

  @override
  String get settingsTextSize => 'Tamanho do texto';

  @override
  String settingsTextSizeValue(int percent) {
    return '$percent%';
  }

  @override
  String get settingsTextSample =>
      'As melhores histórias crescem uma página por vez.';

  @override
  String get settingsTextSmaller => 'Texto menor';

  @override
  String get settingsTextLarger => 'Texto maior';

  @override
  String get settingsResetAppearance => 'Restaurar aparência padrão';

  @override
  String get settingsResetDone => 'A aparência voltou ao padrão.';

  @override
  String get settingsDefaultPlant => 'Planta padrão';

  @override
  String get settingsDefaultPlantHint =>
      'Já vem escolhida quando você abre o timer.';

  @override
  String get settingsFinishAlert => 'Som e vibração';

  @override
  String get settingsFinishAlertHint =>
      'Um som suave quando sua planta crescer por completo.';

  @override
  String get settingsHelpAbout => 'Ajuda e sobre';

  @override
  String get settingsReplayTutorial => 'Rever o tutorial';

  @override
  String get settingsHelpHint => 'Respostas curtas para dúvidas comuns';

  @override
  String settingsAbout(String appName) {
    return 'Sobre o $appName';
  }

  @override
  String aboutVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get aboutDescription =>
      'Um diário de leitura aconchegante: estantes para seus livros, um jardim que cresce enquanto você lê e amigos para compartilhar.';

  @override
  String get aboutCourse =>
      'Feito para a disciplina de Desenvolvimento Mobile.';

  @override
  String get aboutMembers => 'Integrantes do grupo';

  @override
  String get helpIntro =>
      'Respostas curtas para dúvidas comuns. Toque em um assunto para abrir.';

  @override
  String get helpFocusGarden => 'Foco e jardim';

  @override
  String get helpStillStuck => 'Quer ver o tour de boas-vindas de novo?';

  @override
  String get helpShelvesQ1 => 'O que são as três estantes?';

  @override
  String get helpShelvesA1 =>
      'Lendo é o que você está lendo agora, Quero ler é sua lista de desejos e Lido é tudo o que você terminou.';

  @override
  String get helpShelvesQ2 => 'Como mudo um livro de estante?';

  @override
  String get helpShelvesA2 =>
      'Toque no livro e escolha Quero ler, Lendo ou Lido no topo. Dá para desfazer na hora.';

  @override
  String get helpShelvesQ3 => 'Posso mudar a ordem dos livros?';

  @override
  String get helpShelvesA3 =>
      'Sim. Segure o livro e arraste (ou só arraste com o mouse). As setas em \"Ver todos\" também funcionam.';

  @override
  String get helpAddingQ1 => 'Como adiciono um livro?';

  @override
  String get helpAddingA1 =>
      'Toque em \"Adicionar livro\", digite título, autor ou ISBN, toque no resultado, escolha a estante e toque em Adicionar.';

  @override
  String get helpAddingQ2 => 'Meu livro não aparece na busca.';

  @override
  String get helpAddingA2 =>
      'Toque em \"Não encontrou? Adicione manualmente\" e digite o título. Autor e páginas são opcionais.';

  @override
  String get helpAddingQ3 => 'Como dou nota ou favorito?';

  @override
  String get helpAddingA3 =>
      'Abra o livro e toque nas estrelas (metade esquerda vale meia estrela) ou no coração.';

  @override
  String get helpFocusQ1 => 'Como funciona o timer de foco?';

  @override
  String get helpFocusA1 =>
      'Escolha um livro de Lendo, a página inicial e uma planta, e toque em Começar. A planta cresce enquanto você lê.';

  @override
  String get helpFocusQ2 => 'E se eu parar antes?';

  @override
  String get helpFocusA2 =>
      'Nada de ruim acontece. A planta vai para o jardim do tamanho que chegou e sua página fica salva.';

  @override
  String get helpFocusQ3 => 'O timer continua se eu sair?';

  @override
  String get helpFocusA3 =>
      'Sim, mesmo se fechar a página. O botão \"Foco ativo\" no topo leva você de volta.';

  @override
  String get helpProfileQ1 => 'Como escolho meus 4 livros favoritos?';

  @override
  String get helpProfileA1 =>
      'No seu perfil, toque em um espaço vazio ou em Editar, escolha os livros e arraste para ordenar.';

  @override
  String get helpProfileQ2 => 'O que é \"Lidos recentemente\"?';

  @override
  String get helpProfileA2 =>
      'Os últimos 4 livros que você moveu para Lido, com suas estrelas.';

  @override
  String get helpFriendsQ1 => 'Como encontro um amigo?';

  @override
  String get helpFriendsA1 =>
      'Digite o @usuário (ou só as primeiras letras) em \"Encontrar amigos\" e toque em Seguir.';

  @override
  String get helpFriendsQ2 => 'O que aparece no feed?';

  @override
  String get helpFriendsA2 =>
      'Quando quem você segue começa ou termina um livro, dá nota, favorita ou lê por 5 minutos ou mais.';

  @override
  String get helpFriendsQ3 => 'Por que não posso usar Amigos como visitante?';

  @override
  String get helpFriendsA3 =>
      'Os amigos precisam de um perfil para te encontrar. Crie uma conta e seus livros vão junto.';

  @override
  String get helpSettingsQ1 => 'Posso aumentar o texto?';

  @override
  String get helpSettingsA1 =>
      'Sim. Em Configurações, mova o controle de Tamanho do texto. A frase de exemplo mostra o novo tamanho na hora.';

  @override
  String get helpSettingsQ2 => 'Como mudo o idioma?';

  @override
  String get helpSettingsA2 =>
      'Toque na bandeira em Configurações ou na tela de entrada e escolha seu idioma.';

  @override
  String get helpAccountQ1 => 'O que acontece com meus livros como visitante?';

  @override
  String get helpAccountA1 =>
      'Eles ficam salvos online, mas só na conta de visitante deste navegador. Crie uma conta para não perdê-los.';

  @override
  String get helpAccountQ2 => 'Como saio da conta?';

  @override
  String get helpAccountA2 =>
      'Toque no seu avatar no canto superior direito e depois em Sair.';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingStart => 'Começar';

  @override
  String onboardingStep(int current, int total) {
    return 'Passo $current de $total';
  }

  @override
  String get onboarding1Title => 'Seus livros na estante';

  @override
  String get onboarding1Body =>
      'Adicione um livro em poucos toques e veja ele na estante Lendo, Quero ler ou Lido.';

  @override
  String get onboarding2Title => 'Plante enquanto lê';

  @override
  String get onboarding2Body =>
      'Ligue o timer de foco, escolha uma flor, arbusto ou árvore e veja crescer. Cada planta vai para o seu jardim.';

  @override
  String get onboarding3Title => 'Siga seus amigos';

  @override
  String get onboarding3Body =>
      'Veja o que seus amigos começam, terminam e amam, e compartilhe suas leituras.';

  @override
  String tourProgress(int current, int total) {
    return '$current de $total';
  }

  @override
  String get tourBack => 'Voltar';

  @override
  String get tourDone => 'Concluir';

  @override
  String get tourAddTitle => 'Adicione um livro';

  @override
  String get tourAddBody =>
      'Comece aqui: busque por título, autor ou ISBN e coloque o livro em uma estante.';

  @override
  String get tourShelvesTitle => 'Suas estantes';

  @override
  String get tourShelvesBody =>
      'Lendo, Quero ler e Lido. Toque em um livro para abrir, dar nota ou mudar de estante.';

  @override
  String get tourHelpTitle => 'Ajuda em toda tela';

  @override
  String get tourHelpBody =>
      'Ficou em dúvida? O botão ? explica a tela em que você está.';

  @override
  String get tourAccountTitle => 'Sua conta';

  @override
  String get tourAccountBody =>
      'Toque na sua foto para ver sua conta, criar uma ou sair.';

  @override
  String get tourFocusTitle => 'Leia e plante';

  @override
  String get tourFocusBody =>
      'Escolha um livro e uma planta e toque em Começar. A planta cresce enquanto você lê.';

  @override
  String get tourGardenTitle => 'Seu jardim';

  @override
  String get tourGardenBody =>
      'Cada leitura deixa uma planta aqui, com seus minutos da semana.';

  @override
  String get tourFriendsTitle => 'Amigos';

  @override
  String get tourFriendsBody =>
      'Encontre amigos pelo @usuário, siga e veja o que estão lendo.';

  @override
  String get tourFriendsGuestBody =>
      'Amigos precisam de uma conta. Crie uma aqui e seus livros vão junto.';

  @override
  String get tourProfileTitle => 'Seu perfil';

  @override
  String get tourProfileBody =>
      'Escolha seus 4 livros favoritos e veja o que leu por último.';

  @override
  String get tourSettingsTitle => 'Do seu jeito';

  @override
  String get tourSettingsBody =>
      'Mude o tema, as cores, a fonte e o tamanho do texto.';

  @override
  String get tourReplayTitle => 'Ver de novo';

  @override
  String get tourReplayBody =>
      'Você pode rever este tour quando quiser, por aqui. Boa leitura!';
}
