// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'KarmaHome';

  @override
  String get retry => 'Reintentar';

  @override
  String get coinsLabel => 'karmas';

  @override
  String get reject => 'Rechazar';

  @override
  String get decreaseAmount => 'Restar';

  @override
  String get increaseAmount => 'Sumar';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get hidePassword => 'Ocultar contraseña';

  @override
  String get navTasks => 'Tareas';

  @override
  String get navShop => 'Tienda';

  @override
  String get navWallet => 'Karma';

  @override
  String get navGroup => 'Casa';

  @override
  String get proposeTask => 'Proponer';

  @override
  String get activityTitle => 'Actividad';

  @override
  String get activityEmptyMessage =>
      'Aquí verás lo que hagan los demás mientras tengas la app abierta.';

  @override
  String get activitySomeone => 'Alguien';

  @override
  String activityTaskProposed(String name) {
    return '$name ha propuesto una tarea';
  }

  @override
  String activityTaskVoteCast(String name) {
    return '$name ha votado una tarea';
  }

  @override
  String activityTaskCounterOffered(String name) {
    return '$name ha hecho una contraoferta';
  }

  @override
  String activityTaskClaimed(String name) {
    return '$name dice que ha hecho una tarea';
  }

  @override
  String activityTaskValidated(String name) {
    return '$name ha votado si una tarea está hecha';
  }

  @override
  String activityRewardProposed(String name) {
    return '$name ha propuesto una recompensa';
  }

  @override
  String activityRewardVoteCast(String name) {
    return '$name ha votado una recompensa';
  }

  @override
  String activityPurchased(String name) {
    return '$name ha comprado una recompensa';
  }

  @override
  String activityPurchaseResponded(String name) {
    return '$name ha respondido a una compra';
  }

  @override
  String activityPurchaseDelivered(String name) {
    return '$name ha entregado una compra';
  }

  @override
  String activityMemberExpelled(String name) {
    return '$name ha expulsado a un miembro';
  }

  @override
  String activityMemberUpdated(String name) {
    return '$name ha cambiado su nombre o su avatar';
  }

  @override
  String get activityJustNow => 'Ahora mismo';

  @override
  String activityMinutesAgo(int minutes) {
    return 'Hace $minutes min';
  }

  @override
  String activityHoursAgo(int hours) {
    return 'Hace $hours h';
  }

  @override
  String get groupCheckError => 'No se pudo comprobar tu casa.';

  @override
  String get welcomeHeadline => 'Lo que haces en casa,\nvuelve.';

  @override
  String get welcomeSubtitle =>
      'Cada tarea la valora la casa entera, y cada tarea hecha suma karma.';

  @override
  String get welcomeSignIn => 'Entrar con email';

  @override
  String get welcomeCreateAccount => 'Crear una cuenta';

  @override
  String get welcomeGoogle => 'Entrar con Google';

  @override
  String get googleSignInError => 'No se pudo entrar con Google.';

  @override
  String get googleSignInPopupBlocked =>
      'Tu navegador ha bloqueado la ventana de Google. Permite las ventanas emergentes de esta web y vuelve a probar.';

  @override
  String get signInTitle => 'Entra en tu cuenta';

  @override
  String get emailFieldLabel => 'Email';

  @override
  String get emailHint => 'tu@example.com';

  @override
  String get passwordFieldLabel => 'Contraseña';

  @override
  String get passwordHint => '••••••••';

  @override
  String get signInSubmit => 'Entrar';

  @override
  String get signInErrorInvalidCredentials => 'Email o contraseña incorrectos.';

  @override
  String get authErrorTooManyAttempts =>
      'Demasiados intentos. Prueba en unos minutos.';

  @override
  String get signInErrorUnknown => 'No se pudo iniciar sesión.';

  @override
  String get createAccountTitle => 'Crea tu cuenta';

  @override
  String get createAccountContinue => 'Continuar';

  @override
  String get createAccountErrorGeneric =>
      'No se pudo empezar el registro. ¿Ya tienes cuenta con ese email?';

  @override
  String get createAccountErrorStart => 'No se pudo empezar el registro.';

  @override
  String get createAccountErrorRegistered =>
      'Ese email ya tiene cuenta. Inicia sesión.';

  @override
  String get verifyEmailTitle => 'Revisa tu email';

  @override
  String verifyEmailSubtitle(String email) {
    return 'Hemos enviado un código de verificación a $email.';
  }

  @override
  String get codeHint => '284619';

  @override
  String get verifyButton => 'Verificar';

  @override
  String get codeErrorExpired => 'El código ha caducado. Vuelve a empezar.';

  @override
  String get codeErrorInvalid => 'Código incorrecto.';

  @override
  String get codeErrorGeneric => 'No se pudo verificar el código.';

  @override
  String get choosePasswordTitle => 'Elige una contraseña';

  @override
  String get createAccountButton => 'Crear cuenta';

  @override
  String get passwordErrorPolicy => 'La contraseña no cumple los requisitos.';

  @override
  String get passwordErrorExpired =>
      'La sesión de registro ha caducado. Vuelve a empezar.';

  @override
  String get passwordErrorGeneric => 'No se pudo crear la cuenta.';

  @override
  String get forgotPasswordLink => '¿Has olvidado la contraseña?';

  @override
  String get resetPasswordTitle => 'Recupera tu contraseña';

  @override
  String get resetPasswordSubtitle =>
      'Te enviaremos un código para elegir una nueva.';

  @override
  String get resetPasswordSendCode => 'Enviar código';

  @override
  String get newPasswordTitle => 'Elige una contraseña nueva';

  @override
  String get newPasswordButton => 'Cambiar contraseña';

  @override
  String get passwordChanged => 'Contraseña cambiada. Entra con la nueva.';

  @override
  String get groupChoiceGreeting => '¡Hola!';

  @override
  String get groupChoiceQuestion => '¿Cómo quieres\nempezar?';

  @override
  String get createGroupTitle => 'Crear una casa';

  @override
  String get createGroupSubtitle => 'Prepara vuestro espacio';

  @override
  String get joinGroupTitle => 'Unirme con un código';

  @override
  String get joinGroupCardSubtitle => 'Entra en una casa que ya existe';

  @override
  String get createGroupHeadline => 'Cread vuestra casa';

  @override
  String get createGroupHint => 'Elige cómo compartís casa';

  @override
  String get profileSharedFlat => 'Piso compartido';

  @override
  String get profileCouple => 'Pareja';

  @override
  String get profileFamily => 'Familia';

  @override
  String get groupNameLabel => 'Nombre de la casa';

  @override
  String get groupNameHint => 'Nuestro piso';

  @override
  String get createGroupSubmit => 'Crear casa';

  @override
  String get createGroupErrorEmpty => 'Ponle un nombre a la casa.';

  @override
  String get createGroupErrorGeneric => 'No se pudo crear la casa.';

  @override
  String get joinGroupHeadline => 'Únete a tu gente';

  @override
  String get joinGroupSubtitle => 'Introduce el código que te han compartido.';

  @override
  String get joinGroupCodeHint => 'NIDO-482';

  @override
  String get joinGroupCaseNote => 'El código no distingue mayúsculas';

  @override
  String get joinGroupSubmit => 'Entrar en la casa';

  @override
  String get joinGroupError => 'No hay ninguna casa con ese código.';

  @override
  String get groupSuccessTitle => '¡Ya tenéis casa!';

  @override
  String get groupCodeLabel => 'Código de la casa';

  @override
  String get shareCode => 'Compartir código';

  @override
  String get goToTasks => 'Ir a las tareas';

  @override
  String get groupPendingNotice =>
      'Datos de ejemplo: falta un endpoint para pedir tu casa y sus miembros al servidor.';

  @override
  String get membersTitle => 'Miembros';

  @override
  String get groupSettings => 'Configuración de la casa';

  @override
  String get groupSettingsFineLabel => 'Multa';

  @override
  String get groupSettingsFineHint =>
      'Lo que paga quien recibe una multa, sobre el valor de la tarea o de la recompensa.';

  @override
  String groupSettingsFineValue(int percent) {
    return '$percent %';
  }

  @override
  String get groupSettingsSave => 'Guardar cambios';

  @override
  String get groupSettingsSaved => 'Configuración guardada.';

  @override
  String get codeCopied => 'Código copiado';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get tasksLoadError => 'No se pudieron cargar las tareas.';

  @override
  String get tasksEmpty =>
      'La casa está en calma. Propón la primera tarea y empieza a sumar karma.';

  @override
  String get sectionAwaitingVote => 'Esperan tu voto';

  @override
  String get sectionAvailable => 'Disponibles';

  @override
  String get statusProposal => 'Propuesta';

  @override
  String get statusCounterOffer => 'Contraoferta';

  @override
  String get statusAvailable => 'Disponible';

  @override
  String get statusValidation => 'Validación';

  @override
  String get waitingYourVote => 'Esperando tu voto';

  @override
  String get votingClosingSoon => 'La votación está a punto de cerrar';

  @override
  String remainingTime(int hours, int minutes) {
    return 'Quedan $hours h $minutes min';
  }

  @override
  String get approve => 'Aprobar';

  @override
  String get counterOffer => 'Contraofertar';

  @override
  String get voteApproved => 'Has aprobado la propuesta';

  @override
  String get voteRejected => 'Propuesta rechazada';

  @override
  String get voteError => 'No se pudo registrar tu voto';

  @override
  String get counterOfferError => 'No se pudo enviar la contraoferta';

  @override
  String get counterOfferSheetTitle => 'Haz una contraoferta';

  @override
  String get counterOfferSheetSubtitle =>
      '¿Cuántos karmas te parecerían justos?';

  @override
  String get counterOfferPauseNotice =>
      'La votación se pausará hasta que el autor responda';

  @override
  String get sendCounterOffer => 'Enviar contraoferta';

  @override
  String get counterOfferPausedStatus => 'Votación pausada';

  @override
  String get counterOfferDecisionNotice =>
      'Han contraofertado un nuevo precio para esta tarea. Si aceptas, la votación empieza de cero con esa cifra.';

  @override
  String get acceptCounterOffer => 'Aceptar la contraoferta';

  @override
  String get withdrawNoFine => 'Retirar sin multa';

  @override
  String get counterOfferAccepted => 'Contraoferta aceptada';

  @override
  String get proposalWithdrawn => 'Propuesta retirada';

  @override
  String get counterOfferDecisionError => 'No se pudo procesar tu decisión';

  @override
  String get notReserved => 'No se reserva: reclama cuando esté hecha';

  @override
  String get markDone => 'Ya está hecha';

  @override
  String get claimedTitle => '¡Reclamada!';

  @override
  String get claimedMessage => 'Ahora la casa debe confirmar que está hecha.';

  @override
  String inValidationValue(int reward) {
    return 'En validación · $reward karmas';
  }

  @override
  String get backToTasks => 'Volver a tareas';

  @override
  String get claimError =>
      'No se pudo reclamar. Puede que ya la haya cogido otra persona.';

  @override
  String get claimTaken =>
      'Alguien se te ha adelantado: ya la ha cogido otra persona.';

  @override
  String get validationQuestion =>
      '¿Está hecha de verdad? Si la mayoría dice que sí, se paga la recompensa.';

  @override
  String get validationYourOwn =>
      'La has reclamado tú: ahora la casa decide si está hecha.';

  @override
  String get validationApprove => 'Sí, está hecha';

  @override
  String get validationDeny => 'No está hecha';

  @override
  String get validationDenyTitle => '¿Seguro que no está hecha?';

  @override
  String get validationDenyBody =>
      'Si la mayoría vota que no, quien la reclamó paga una multa y la tarea vuelve a estar disponible.';

  @override
  String get validationApproved => 'Has votado que está hecha';

  @override
  String get validationDenied => 'Has votado que no está hecha';

  @override
  String get newTaskTitle => 'Nueva tarea';

  @override
  String get titleFieldLabel => 'Título';

  @override
  String get taskTitleHint => 'Ordenar el trastero';

  @override
  String get descriptionLabel => 'Descripción';

  @override
  String get taskDescriptionHint => 'Cajas a las baldas y barrer el suelo';

  @override
  String get rewardLabel => 'Recompensa';

  @override
  String get rewardHintNote =>
      'Una tarea normal suele valer 10; como mucho, 150';

  @override
  String get reviewProposal => 'Revisar propuesta';

  @override
  String get taskTitleEmptyError => 'Ponle un título a la tarea.';

  @override
  String get reviewDealStatus => 'Revisa el trato';

  @override
  String get voteWindowNotice => 'La casa tendrá 24 horas para votar';

  @override
  String get rejectFineNotice =>
      'Si la rechazan, te llevas mal karma: una multa sobre lo que valía';

  @override
  String get submitToVote => 'Enviar a votación';

  @override
  String get sentToVoteTitle => 'Enviada a votación';

  @override
  String get sentToVoteMessage =>
      'Avisaremos a la casa para que decida el trato.';

  @override
  String rewardAmount(int reward) {
    return '$reward karmas';
  }

  @override
  String get proposeError => 'No se pudo enviar la propuesta';

  @override
  String get shopSubtitle => 'Convierte tu karma en planes';

  @override
  String get shopLoadError => 'No se pudo cargar la tienda.';

  @override
  String get shopEmpty =>
      'Aún no hay nada en la tienda. Propón una recompensa para gastar tu karma.';

  @override
  String get awaitingVoteSection => 'Esperando votación';

  @override
  String get awaitingYourVote => 'Espera tu voto';

  @override
  String get approveReward => 'Aprobar recompensa';

  @override
  String get rewardApproved => 'Recompensa aprobada';

  @override
  String get rewardRejected => 'Recompensa rechazada';

  @override
  String get newRewardTitle => 'Nueva recompensa';

  @override
  String get rewardTitleHint => 'Desayuno en la cama';

  @override
  String get rewardDescriptionHint => 'Café, tostadas y fruta';

  @override
  String get priceLabel => 'Precio';

  @override
  String get rewardVotingNotice => 'La casa votará antes de publicarla';

  @override
  String get rewardTitleEmptyError => 'Ponle un título a la recompensa.';

  @override
  String get rewardSentToVote => 'Recompensa enviada a votación';

  @override
  String get rewardSubmitError => 'No se pudo enviar la recompensa';

  @override
  String get whoWillFulfil => '¿Quién la cumplirá?';

  @override
  String get selectMember => 'Selecciona a una persona';

  @override
  String get noOtherMembers =>
      'Todavía no hay nadie más en la casa para cumplirla.';

  @override
  String notEnoughCoins(int missing, int balance, int price) {
    String _temp0 = intl.Intl.pluralLogic(
      missing,
      locale: localeName,
      other: 'Te faltan $missing karmas',
      one: 'Te falta 1 karma',
    );
    return '$_temp0: tienes $balance y este premio cuesta $price. Haz algo por la casa para conseguirlos.';
  }

  @override
  String get purchaseSentTitle => 'Compra enviada';

  @override
  String get purchaseSentMessage => 'Debe aceptar antes de cumplirla.';

  @override
  String get backToShop => 'Volver a la tienda';

  @override
  String get purchaseError => 'No se pudo completar la compra';

  @override
  String get walletLoadError => 'No se pudo cargar tu karma.';

  @override
  String get negativeBalanceNotice =>
      'Con saldo negativo no puedes comprar en la tienda, pero sí seguir haciendo tareas para recuperarte.';

  @override
  String get recentMovements => 'Últimos movimientos';

  @override
  String get noMovements => 'Todavía no hay movimientos.';

  @override
  String get reasonEarned => 'Tarea completada';

  @override
  String get reasonFined => 'Multa';

  @override
  String get reasonSpent => 'Compra en la tienda';

  @override
  String get reasonRefunded => 'Devolución';

  @override
  String get reasonProposalDenied => 'Propuesta rechazada';

  @override
  String get reasonValidationDenied => 'Validación rechazada';

  @override
  String get reasonVoteExpired => 'No votaste a tiempo';

  @override
  String get cancel => 'Cancelar';

  @override
  String get memberRoleAdmin => 'Admin';

  @override
  String get memberYou => 'Tú';

  @override
  String get expelAction => 'Expulsar';

  @override
  String expelTitle(String name) {
    return '¿Expulsar a $name?';
  }

  @override
  String get expelBody =>
      'Saldrá de la casa y perderá su karma. Lo que hizo seguirá en el historial de todos.';

  @override
  String expelDone(String name) {
    return '$name ya no está en la casa.';
  }

  @override
  String get groupInviteRegenerate => 'Cambiar el código';

  @override
  String get groupInviteRegenerateTitle => '¿Cambiar el código?';

  @override
  String get groupInviteRegenerateBody =>
      'El código de ahora dejará de valer. Quien ya está en la casa sigue dentro.';

  @override
  String get groupInviteRegenerated =>
      'Código cambiado. El anterior ya no sirve.';

  @override
  String get errorInviteCode =>
      'Ese código no existe. Compruébalo con quien te lo pasó.';

  @override
  String get errorAlreadyInGroup =>
      'Ya estás en una casa. Sal de ella antes de entrar en otra.';

  @override
  String get errorNotAdmin => 'Solo quien administra la casa puede hacer esto.';

  @override
  String get errorMemberNotFound => 'Esa persona ya no está en la casa.';

  @override
  String get errorCannotExpelSelf => 'No puedes expulsarte a ti de la casa.';

  @override
  String get errorCannotTransferAdmin =>
      'El cargo de admin solo se puede ceder a otra persona adulta de la casa.';

  @override
  String get errorTaskNotFound => 'Esa tarea ya no existe.';

  @override
  String get errorTaskNotOpen =>
      'Esta tarea ya ha cambiado. Vuelve a la lista para verla al día.';

  @override
  String get errorOwnTask => 'No puedes votar tu propia tarea.';

  @override
  String get errorNotProposer =>
      'Eso solo puede hacerlo quien hizo la propuesta.';

  @override
  String get errorRewardNotFound => 'Esa recompensa ya no existe.';

  @override
  String get errorRewardNotOpen =>
      'La votación de esta recompensa ya se ha cerrado.';

  @override
  String get errorOwnReward => 'No puedes votar tu propia recompensa.';

  @override
  String get errorRewardNotAvailable =>
      'Esta recompensa no está en la tienda ahora mismo.';

  @override
  String get errorOutOfStock => 'Esta recompensa se ha agotado.';

  @override
  String get errorNegativeBalance => 'Con saldo negativo no se puede comprar.';

  @override
  String get errorNotEnoughCoins =>
      'No te llega el karma para esta recompensa.';

  @override
  String get errorInvalidProvider =>
      'Elige a otra persona de la casa para cumplirla.';

  @override
  String get errorPurchaseNotFound => 'Esa compra ya no existe.';

  @override
  String get errorPurchaseNotOpen =>
      'Esta compra ya ha cambiado. Vuelve a la lista para verla al día.';

  @override
  String get errorNotProvider =>
      'Solo quien tiene que cumplir la compra puede responderla o entregarla.';

  @override
  String get errorNoGroup => 'Ya no estás en esta casa.';

  @override
  String get leftGroupNotice =>
      'Ya no estás en la casa. Puedes crear otra o unirte con un código.';

  @override
  String get errorGeneric => 'Algo ha fallado. Inténtalo otra vez.';

  @override
  String get purchasesToFulfil => 'Te toca cumplir';

  @override
  String get purchasesMine => 'Tus compras';

  @override
  String get purchaseUnknownReward => 'Recompensa';

  @override
  String get purchaseSomeone => 'Alguien';

  @override
  String get purchaseAccept => 'Aceptar';

  @override
  String get purchaseRefuse => 'Negarme';

  @override
  String get purchaseRefuseTitle => '¿Negarte a cumplirla?';

  @override
  String get purchaseRefuseNotice =>
      'Si te niegas te llevas una multa, y quien compró recupera su karma.';

  @override
  String get purchaseMarkDelivered => 'Marcar como entregada';

  @override
  String get purchaseAccepted => 'Compra aceptada: ahora te toca cumplirla';

  @override
  String get purchaseRefused => 'Te has negado: se ha cobrado la multa';

  @override
  String get purchaseDelivered => 'Entregada. ¡Bien hecho!';

  @override
  String get purchaseStatusPendingApproval => 'Esperando al tutor';

  @override
  String get purchaseStatusPending => 'Por aceptar';

  @override
  String get purchaseStatusAccepted => 'Aceptada';

  @override
  String get purchaseStatusDelivered => 'Entregada';

  @override
  String get purchaseStatusRefused => 'Rechazada';

  @override
  String purchaseBoughtBy(String name) {
    return 'La compró $name';
  }

  @override
  String purchaseProvidedBy(String name) {
    return 'Le toca cumplirla a $name';
  }

  @override
  String get sectionYoursInValidation => 'Tuyas en validación';

  @override
  String get sectionInVoting => 'En votación';

  @override
  String get votersTitle => 'Quién ha votado';

  @override
  String get votersNone => 'Todavía no ha votado nadie.';

  @override
  String get voteInFavour => 'A favor';

  @override
  String get voteAgainst => 'En contra';

  @override
  String get ownProposalNotice =>
      'La has propuesto tú: vota el resto de la casa.';

  @override
  String get alreadyVotedNotice => 'Ya has votado. Falta que vote el resto.';

  @override
  String get counterOfferWaitingNotice =>
      'Quien la propuso está decidiendo si acepta la contraoferta.';

  @override
  String voteCounterOffer(int reward) {
    return 'Contraoferta: $reward';
  }

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get signOutTitle => '¿Cerrar sesión?';

  @override
  String get signOutBody =>
      'Volverás a la pantalla de inicio y podrás entrar con otra cuenta.';

  @override
  String get mySettings => 'Mis ajustes';

  @override
  String get profileSection => 'Tu perfil';

  @override
  String get avatarLabel => 'Tu personaje';

  @override
  String get avatarTaza => 'Taza';

  @override
  String get avatarPlanta => 'Planta';

  @override
  String get avatarCalcetin => 'Calcetín';

  @override
  String get avatarEsponja => 'Esponja';

  @override
  String get avatarTetera => 'Tetera';

  @override
  String get avatarTostada => 'Tostada';

  @override
  String get avatarCubo => 'Cubo';

  @override
  String get avatarBombilla => 'Bombilla';

  @override
  String get avatarColorLabel => 'Color';

  @override
  String get avatarColorSky => 'Azul cielo';

  @override
  String get avatarColorLime => 'Lima';

  @override
  String get avatarColorCoral => 'Coral';

  @override
  String get avatarColorViolet => 'Violeta';

  @override
  String get avatarColorCream => 'Crema';

  @override
  String get displayNameLabel => 'Tu nombre';

  @override
  String get displayNameHint => 'Como te verá la casa';

  @override
  String get displayNameEmptyError => 'Escribe un nombre.';

  @override
  String get saveProfile => 'Guardar perfil';

  @override
  String get profileSaved => 'Perfil guardado';

  @override
  String get profileSaveError => 'No se pudo guardar el perfil';

  @override
  String get accountSection => 'Cuenta';

  @override
  String get changePassword => 'Cambiar contraseña';

  @override
  String get languageSection => 'Idioma';

  @override
  String get languageSystem => 'El del teléfono';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageEnglish => 'English';

  @override
  String get changePasswordTitle => 'Cambia tu contraseña';

  @override
  String get changePasswordSubtitle =>
      'Te enviaremos un código a tu email para confirmar que eres tú. Al terminar tendrás que volver a entrar con la contraseña nueva.';

  @override
  String get soundSection => 'Sonido';

  @override
  String get soundsToggle => 'Sonidos de la app';

  @override
  String get soundsToggleHint =>
      'Los pops de los botones, el karma, las multas y los avisos.';

  @override
  String get darkModeToggle => 'Modo oscuro';

  @override
  String get darkModeToggleHint =>
      'Un gris suave para la noche, en este dispositivo.';

  @override
  String get transferAdminAction => 'Hacer admin';

  @override
  String transferAdminTitle(String name) {
    return '¿Ceder el cargo de admin a $name?';
  }

  @override
  String transferAdminBody(String name) {
    return '$name podrá expulsar, cambiar el código y configurar la casa. Tú pasarás a ser un miembro más, y solo $name podrá devolverte el cargo.';
  }

  @override
  String get transferAdminConfirm => 'Ceder el cargo';

  @override
  String transferAdminDone(String name) {
    return '$name es ahora admin de la casa.';
  }

  @override
  String get rankingTitle => 'Ranking de la semana';

  @override
  String get rankingResets => 'Vuelve a empezar el lunes a las 00:00.';

  @override
  String get rankingEmpty => 'Nadie ha sumado karma esta semana todavía.';

  @override
  String get leaveHomeAction => 'Salir de la casa';

  @override
  String leaveHomeTitle(String name) {
    return '¿Salir de $name?';
  }

  @override
  String get leaveHomeBody =>
      'Perderás tu karma, y lo que hiciste seguirá en el historial de todos. Si administras la casa, el cargo pasa a quien lleve más tiempo en ella.';

  @override
  String get leaveHomeConfirm => 'Salir';

  @override
  String get deleteAccountAction => 'Borrar mi cuenta';

  @override
  String get deleteAccountTitle => '¿Borrar tu cuenta?';

  @override
  String get deleteAccountBody =>
      'Se borrarán tu cuenta, tu correo y tu acceso con Google. Saldrás de tu casa y tu nombre desaparecerá de su historial. No se puede deshacer.';

  @override
  String get deleteAccountConfirm => 'Borrar cuenta';

  @override
  String get accountDeletedNotice => 'Tu cuenta se ha borrado.';

  @override
  String get leftHomeNotice =>
      'Has salido de la casa. Puedes crear otra o unirte con un código.';

  @override
  String activityMemberLeft(String name) {
    return '$name se ha ido de la casa';
  }

  @override
  String get typicalTasksLabel => 'Ideas rápidas';

  @override
  String get newTaskSubtitle =>
      'Elige una idea o escribe la tuya. La casa vota el precio.';

  @override
  String get typicalTasksOr => 'o escribe la tuya';

  @override
  String get taskDescriptionOptionalLabel => 'Descripción (opcional)';

  @override
  String get iconLabel => 'Icono';

  @override
  String get rewardTemplateShower => 'Ducha larga sin que nadie llame';

  @override
  String get rewardTemplateMovie => 'Elegir la peli de la noche';

  @override
  String get rewardTemplateSofa => 'El sofá y el mando toda la tarde';

  @override
  String get rewardTemplateDinner => 'Elijo yo la cena';

  @override
  String get rewardTemplateSkipDishes => 'Te libras de fregar hoy';

  @override
  String get rewardTemplateBreakfast => 'Traigo el desayuno el domingo';

  @override
  String get rewardTemplateBeers => 'Unas cervezas y pago yo';

  @override
  String get rewardTemplateShopping => 'Te hago la compra esta semana';

  @override
  String get rewardTemplateCleaningTurn => 'Te cambio el turno de limpieza';

  @override
  String get rewardTemplateDinnerOutFlat => 'Cena pagada fuera';

  @override
  String get rewardTemplateSeries => 'Elijo yo la serie esta noche';

  @override
  String get rewardTemplateBreakfastInBed => 'Desayuno en la cama';

  @override
  String get rewardTemplateMassage => 'Un masaje';

  @override
  String get rewardTemplateSaturday => 'El plan del sábado lo elijo yo';

  @override
  String get rewardTemplateSkipChore => 'Te libras de una tarea';

  @override
  String get rewardTemplateMyChoresForADay => 'Hago tus tareas un día entero';

  @override
  String get rewardTemplateDinnerOutCouple => 'Cena fuera, pago yo';

  @override
  String get rewardTemplateWeekend => 'Escapada de fin de semana';

  @override
  String get typicalTaskTrash => 'Sacar la basura';

  @override
  String get typicalTaskPlants => 'Regar las plantas';

  @override
  String get typicalTaskDishes => 'Fregar los platos';

  @override
  String get typicalTaskLaundry => 'Poner una lavadora';

  @override
  String get typicalTaskSheets => 'Cambiar las sábanas';

  @override
  String get typicalTaskShopping => 'Hacer la compra';

  @override
  String get typicalTaskHoover => 'Pasar la aspiradora';

  @override
  String get typicalTaskDinner => 'Hacer la cena';

  @override
  String get typicalTaskFridge => 'Limpiar la nevera';

  @override
  String get typicalTaskBathroom => 'Limpiar el baño';

  @override
  String get withdrawProposalTooltip => 'Retirar la propuesta';

  @override
  String get withdrawTaskTitle => '¿Retirar esta tarea?';

  @override
  String get withdrawTaskBody =>
      'Sale de la votación y no cuesta multa. Los votos que ya tenga se pierden.';

  @override
  String get withdrawRewardTitle => '¿Retirar esta recompensa?';

  @override
  String get withdrawRewardBody =>
      'Sale de la tienda antes de que se vote y no cuesta multa.';

  @override
  String get withdrawAction => 'Retirar';

  @override
  String get withdrawError => 'No se pudo retirar la propuesta';

  @override
  String activityTaskWithdrawn(String name) {
    return '$name ha retirado una tarea';
  }

  @override
  String activityRewardWithdrawn(String name) {
    return '$name ha retirado una recompensa';
  }

  @override
  String get weekdayInitials => 'L,M,X,J,V,S,D';

  @override
  String get repeatLabel => 'Repetir cada semana (opcional)';

  @override
  String get repeatHint =>
      'Sin días, se hace una vez. Con días, la casa vota una vez y la tarea aparece sola esos días.';

  @override
  String repeatsOn(String days) {
    return 'Se repite: $days';
  }

  @override
  String get scheduleTitle => 'Agenda de la casa';

  @override
  String get scheduleSubtitle =>
      'Tareas fijas que aparecen solas en su día. Se votan una vez; cada vez que se hacen, se validan.';

  @override
  String get scheduleEntry => 'Agenda de la casa';

  @override
  String scheduleEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas fijas',
      one: '1 tarea fija',
      zero: 'Sin tareas fijas todavía',
    );
    return '$_temp0';
  }

  @override
  String get scheduleNothing => 'Nada';

  @override
  String get schedulePending => 'Esperando la votación';

  @override
  String get scheduleAdd => 'Nueva tarea fija';

  @override
  String get stopScheduleTitle => '¿Quitar de la agenda?';

  @override
  String get stopScheduleBody =>
      'Deja de aparecer en sus días. La que ya está en el tablero sigue ahí.';

  @override
  String get stopScheduleAction => 'Quitar';

  @override
  String get scheduleStopped => 'Quitada de la agenda';

  @override
  String get errorInvalidSchedule => 'Elige al menos un día de la semana.';

  @override
  String get activityMissionDue => 'Hoy toca una tarea de la agenda';

  @override
  String get errorInvalidReward => 'Una tarea vale entre 1 y 150 karmas.';
}
