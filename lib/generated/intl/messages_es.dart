// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a es locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'es';

  static String m0(tip) => "Ayúdame con este consejo: ${tip}";

  static String m1(name, country) =>
      "Nuevo inicio de sesión: ${name}, ${country}. ¿Fuiste tú?";

  static String m2(name) => "Nuevo inicio de sesión: ${name}. ¿Fuiste tú?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Tu suscripción Plus termina en ${days} día', other: 'Tu suscripción Plus termina en ${days} días')}";

  static String m4(count) => "${count} mes";

  static String m5(price) => "${price} ⭐️/mes";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Queda un ${pct}%. Termina 1–2 tareas hoy para cerrarlo.";

  static String m8(avg, count) =>
      "Depósito medio ≈ ${avg}. Unos ${count} más así.";

  static String m9(days) =>
      "Quedan ${days} días. Pasos diarios pequeños recuperan más rápido que grandes rachas.";

  static String m10(left) =>
      "Quedan ${left}. Actualiza la fecha o aumenta los depósitos regulares.";

  static String m11(days, pct) =>
      "Quedan ${days} días, progreso ${pct}%. Elige una tarea clave para hoy.";

  static String m12(left) =>
      "Quedan ${left}. Cualquier depósito hoy sigue impulsándote.";

  static String m13(pct) =>
      "Progreso ${pct}%. Un pequeño paso hoy supera un plan perfecto.";

  static String m14(pct) =>
      "Las tareas están hechas pero el progreso es del ${pct}%. Añade un nuevo paso para mantener el impulso.";

  static String m15(current, total) => "Consejo ${current} de ${total}";

  static String m16(pct, peak) =>
      "Productividad ${pct}%. Sueles ser más fuerte en «${peak}» — programa lo importante entonces.";

  static String m17(days, perDay, pct) =>
      "Quedan ${days} días. ≈ ${perDay}/día (progreso ${pct}%).";

  static String m18(pct) =>
      "Progreso ${pct}%. La constancia supera los depósitos grandes y raros.";

  static String m19(days) =>
      "Racha de ${days} días. No la rompas: una tarea pequeña hoy basta.";

  static String m20(pct, peak, day) =>
      "Productividad ${pct}%. Pico: ${peak}, mejor día: ${day}. Mantén este ritmo.";

  static String m21(done, total) =>
      "Cerradas ${done} de ${total}. Recorta la lista o reprograma extras — menos tareas, mayor tasa de cierre.";

  static String m22(version) => "Versión ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Tarea añadida"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Añadir objetivo"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Leyendo…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup WAVE AI copiado",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Pensando…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Activa"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Esta API está pensada para clientes Ai de terceros y servicios externos que puedan conectarse a wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "No se pudo generar la clave API",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Mantén tu clave API en privado. Quien tenga acceso podrá entrar en tu cuenta wave.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("Clave API lista"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Guardada de forma segura en este dispositivo y copiada al portapapeles.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Permisos de la API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Elige qué puede hacer tu asistente Ai con tu cuenta WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Activo"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Desactivado"),
    "apr": MessageLookupByLibrary.simpleMessage("abr"),
    "apr1": MessageLookupByLibrary.simpleMessage("abril"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("ago"),
    "aug1": MessageLookupByLibrary.simpleMessage("agosto"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Bloqueo automático"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Tras 5 horas"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Tras 5 minutos",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Inmediatamente"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Tras 1 hora"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Tras 1 minuto"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Renovación automática"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " - Tareas y objetivos ilimitados",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Seguridad"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("No, cerrar sesión"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Ir"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Renovar"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Tu suscripción Plus ha terminado",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Tu suscripción Plus termina hoy",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Sin recordatorio"),
    "canSkip": MessageLookupByLibrary.simpleMessage("puedes omitir"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Cambiar código"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup de ChatGPT Actions copiado",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("¿En qué puedo ayudarte?"),
    "cht": MessageLookupByLibrary.simpleMessage("jueves"),
    "cht2": MessageLookupByLibrary.simpleMessage("jue"),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "Qué incluye la suscripción:",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage(
      "¿Cuánto has acumulado ya?",
    ),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("Setup CLI copiado"),
    "clol": MessageLookupByLibrary.simpleMessage("¿Cuánto quieres ahorrar?"),
    "copy": MessageLookupByLibrary.simpleMessage("Copiar"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Pega en un chat de Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Copiar setup Ai"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT en el navegador",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Copiar setup de ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Copiar setup CLI"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("Copiar config MCP"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Crear cuenta"),
    "d": MessageLookupByLibrary.simpleMessage("Oscuro"),
    "danzah": MessageLookupByLibrary.simpleMessage("Datos protegidos"),
    "dat": MessageLookupByLibrary.simpleMessage("Fecha: "),
    "day": MessageLookupByLibrary.simpleMessage("día"),
    "days": MessageLookupByLibrary.simpleMessage("días\nde racha"),
    "db": MessageLookupByLibrary.simpleMessage("Añadir"),
    "dd": MessageLookupByLibrary.simpleMessage(" Hasta "),
    "dec": MessageLookupByLibrary.simpleMessage("dic"),
    "dec1": MessageLookupByLibrary.simpleMessage("diciembre"),
    "delete": MessageLookupByLibrary.simpleMessage("Tarea eliminada"),
    "den": MessageLookupByLibrary.simpleMessage("Objetivo de dinero"),
    "devActive": MessageLookupByLibrary.simpleMessage("Sesiones activas"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Cerrar automáticamente las sesiones inactivas después de",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("País"),
    "devCreated": MessageLookupByLibrary.simpleMessage(
      "Primer inicio de sesión",
    ),
    "devEnd": MessageLookupByLibrary.simpleMessage("Cerrar sesión"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "¿Cerrar esta sesión? Tendrás que iniciar sesión de nuevo en ese dispositivo.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Cerrar todas las demás sesiones",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "¿Cerrar todas las demás sesiones? Tendrás que iniciar sesión de nuevo en esos dispositivos.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Última actividad"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 mes"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 meses"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 meses"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "No hay otras sesiones activas",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Desactivado"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Activado"),
    "devOnline": MessageLookupByLibrary.simpleMessage("en línea"),
    "devThis": MessageLookupByLibrary.simpleMessage("Este dispositivo"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Dispositivos"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "No se pudieron cargar las sesiones",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Desconocido"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 semana"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "hasta la que quieres ahorrar",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("Eliminar cuenta"),
    "dob": MessageLookupByLibrary.simpleMessage("Añadir tarea"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Añade la primera tarea\npara tu objetivo",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Listo"),
    "dup": MessageLookupByLibrary.simpleMessage("Duplicar"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Duplicar al día siguiente",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Elige un emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Hola,"),
    "eml": MessageLookupByLibrary.simpleMessage("Tu nombre de usuario"),
    "en": MessageLookupByLibrary.simpleMessage("Inglés"),
    "enable": MessageLookupByLibrary.simpleMessage("Activar"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Puedes usar Touch ID o Face ID en lugar de introducir el código.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "¿Activar biometría?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Introduce el PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Ha ocurrido un error. Inténtalo de nuevo más tarde",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("tarde"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Explorar"),
    "feb": MessageLookupByLibrary.simpleMessage("feb"),
    "feb1": MessageLookupByLibrary.simpleMessage("febrero"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Generar clave API"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "No se encontró la tarjeta del objetivo en la pantalla de inicio.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "hasta la que quieres lograrlo",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Objetivo"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Objetivo listo"),
    "goals": MessageLookupByLibrary.simpleMessage("Mis objetivos"),
    "hello": MessageLookupByLibrary.simpleMessage("¡Hola!"),
    "high": MessageLookupByLibrary.simpleMessage("Alta"),
    "history": MessageLookupByLibrary.simpleMessage("Historial"),
    "hlp": MessageLookupByLibrary.simpleMessage("Ayuda"),
    "hr": MessageLookupByLibrary.simpleMessage("Tus objetivos aparecerán aquí"),
    "ikn": MessageLookupByLibrary.simpleMessage("Icono de la app"),
    "importance": MessageLookupByLibrary.simpleMessage("Prioridad"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Si hay problemas con internet o con las solicitudes,\no si hay demasiadas solicitudes,\nla respuesta a tu pregunta\npuede tardar de 5 a 30 días o más.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Historial del chat"),
    "istorp": MessageLookupByLibrary.simpleMessage("El historial está vacío"),
    "istr": MessageLookupByLibrary.simpleMessage("Historial de ingresos"),
    "izmen": MessageLookupByLibrary.simpleMessage("Editar"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Editar tarea"),
    "izuch": MessageLookupByLibrary.simpleMessage("Más información sobre w+"),
    "jan": MessageLookupByLibrary.simpleMessage("ene"),
    "jan1": MessageLookupByLibrary.simpleMessage("enero"),
    "jir": MessageLookupByLibrary.simpleMessage("Texto en negrita"),
    "jul": MessageLookupByLibrary.simpleMessage("jul"),
    "jul1": MessageLookupByLibrary.simpleMessage("julio"),
    "jun": MessageLookupByLibrary.simpleMessage("jun"),
    "jun1": MessageLookupByLibrary.simpleMessage("junio"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "que aparecerá junto al nombre",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Código de acceso"),
    "lngv": MessageLookupByLibrary.simpleMessage("Idioma"),
    "low": MessageLookupByLibrary.simpleMessage("Baja"),
    "mar": MessageLookupByLibrary.simpleMessage("mar"),
    "mar1": MessageLookupByLibrary.simpleMessage("marzo"),
    "may": MessageLookupByLibrary.simpleMessage("may"),
    "may1": MessageLookupByLibrary.simpleMessage("mayo"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "Config MCP de WAVE copiada",
    ),
    "md": MessageLookupByLibrary.simpleMessage("¡Objetivo creado!"),
    "medium": MessageLookupByLibrary.simpleMessage("Media"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "hasta la que quieres ahorrar",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Ahorro listo"),
    "morn": MessageLookupByLibrary.simpleMessage("mañana"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Elige la opción\ncon la que\nnos contactarás",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Acumular"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Has ahorrado más de lo necesario",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Nombre"),
    "nap": MessageLookupByLibrary.simpleMessage("Recordatorios"),
    "napozad": MessageLookupByLibrary.simpleMessage("Recordatorio de tarea"),
    "naz": MessageLookupByLibrary.simpleMessage(
      "Introduce el nombre del objetivo",
    ),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "La nueva contraseña no debe coincidir con la anterior",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Sin ingresos"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "¿No tienes una cuenta?\nPulsa para crear una",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Contraseña incorrecta"),
    "newchat": MessageLookupByLibrary.simpleMessage("Nuevo chat"),
    "newdial": MessageLookupByLibrary.simpleMessage("Nuevo diálogo"),
    "ng": MessageLookupByLibrary.simpleMessage("pulsa la opción deseada"),
    "nhv": MessageLookupByLibrary.simpleMessage("Pulsa para seleccionar"),
    "night": MessageLookupByLibrary.simpleMessage("noche"),
    "nml": MessageLookupByLibrary.simpleMessage("Sin nombre de usuario"),
    "nnm": MessageLookupByLibrary.simpleMessage("Sin nombre"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("Aún no hay clave API"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Déjalo vacío si no hay prioridad",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "No hay tareas esta semana",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "No hay tareas sin terminar",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Ahora no"),
    "nov": MessageLookupByLibrary.simpleMessage("nov"),
    "nov1": MessageLookupByLibrary.simpleMessage("noviembre"),
    "novprl": MessageLookupByLibrary.simpleMessage("Nueva contraseña"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Personaliza la app"),
    "ntreb": MessageLookupByLibrary.simpleMessage(
      "El símbolo @ no es obligatorio",
    ),
    "nvzad": MessageLookupByLibrary.simpleMessage("Nueva tarea"),
    "nz": MessageLookupByLibrary.simpleMessage("Sin tareas"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Nombre de la tarea"),
    "ob": MessageLookupByLibrary.simpleMessage("Objetivo normal"),
    "obzorak": MessageLookupByLibrary.simpleMessage("resumen de actividad"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Borrar todo"),
    "oct": MessageLookupByLibrary.simpleMessage("oct"),
    "oct1": MessageLookupByLibrary.simpleMessage("octubre"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Diseño"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Fecha de fin - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Todos tus datos están protegidos con cifrado de extremo a extremo ws1.1.\n\nEl cifrado se realiza localmente en tu dispositivo antes de enviarlo a la nube. El servidor wave solo ve una cadena aleatoria de caracteres.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Pagar"),
    "ot": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Desfijar"),
    "otnt": MessageLookupByLibrary.simpleMessage("Retirar"),
    "pcht": MessageLookupByLibrary.simpleMessage("Correo"),
    "pdcb": MessageLookupByLibrary.simpleMessage("a tu gusto"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Para más información pulsa aquí",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Verificar identidad"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Permiso de recordatorios exactos — para que las notificaciones lleguen justo cuando las configures.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Permiso de actividad en segundo plano — en algunos dispositivos, sin esto los recordatorios pueden no funcionar.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "El sistema te pedirá tres permisos. Son necesarios para que los recordatorios de tareas lleguen a tiempo y funcionen correctamente.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "No usamos estos permisos para nada malo: solo hacen falta para que los recordatorios funcionen bien.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Permiso de notificaciones — para que puedas recibir recordatorios.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Entendido"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("¡Atención!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Leer"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Leer objetivos"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Ver objetivos normales y de dinero",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Leer estadísticas"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Ver tu progreso",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Leer tareas"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Ver tus tareas y el planificador",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Escribir"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage(
      "Gestionar objetivos",
    ),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Crear, editar, eliminar y fijar objetivos",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Gestionar tareas"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Crear, editar, eliminar y completar tareas",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage(
      "Clave API personal",
    ),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "Los PIN no coinciden, inténtalo de nuevo",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("picos\nde actividad"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 año"),
    "planner": MessageLookupByLibrary.simpleMessage("Planificador"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Política de privacidad"),
    "pn": MessageLookupByLibrary.simpleMessage("lunes"),
    "pn1": MessageLookupByLibrary.simpleMessage("Objetivos"),
    "pn2": MessageLookupByLibrary.simpleMessage("lun"),
    "pod": MessageLookupByLibrary.simpleMessage("Compartir"),
    "polnn": MessageLookupByLibrary.simpleMessage("Usuario no encontrado"),
    "pop": MessageLookupByLibrary.simpleMessage("Añadir"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Si confirmas esta acción, se eliminarán todos tus datos.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Si confirmas esta acción, cerrarás sesión en esta cuenta. La cuenta no se eliminará y no se perderá ningún dato.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Anota tu nombre de usuario y contraseña; \nsi pierdes esta información, no \npodrás acceder a tu cuenta.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "¿Has anotado tu \nnombre de usuario y contraseña?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Si pierdes tu nombre de usuario, contraseña o ambos, no podrás volver a iniciar sesión ni recuperar tus datos; por eso te recomendamos anotarlos para no perder el acceso. Al pulsar el botón, confirmas que asumes la responsabilidad de proteger tus datos y de poder acceder a ellos en cualquier momento.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Acerca de la app"),
    "prl": MessageLookupByLibrary.simpleMessage("Contraseña"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "La contraseña debe tener al menos 6 caracteres",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Continuar"),
    "prochl": MessageLookupByLibrary.simpleMessage("Días pasados"),
    "produc": MessageLookupByLibrary.simpleMessage("productividad"),
    "producday": MessageLookupByLibrary.simpleMessage("día\nproductivo"),
    "producmonth": MessageLookupByLibrary.simpleMessage("mes\nproductivo"),
    "profile": MessageLookupByLibrary.simpleMessage("Perfil"),
    "pt": MessageLookupByLibrary.simpleMessage("viernes"),
    "pt2": MessageLookupByLibrary.simpleMessage("vie"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Foto de perfil"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Tienes una tarea programada",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("recordatorio wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Permite las notificaciones en los ajustes del sistema",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Editar"),
    "reg": MessageLookupByLibrary.simpleMessage("Registro"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Regenerar clave API",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Repite el PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Ruso"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Tamaño del texto"),
    "s": MessageLookupByLibrary.simpleMessage("Sistema"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "No se pudo guardar el objetivo. Inténtalo de nuevo.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("sábado"),
    "sb2": MessageLookupByLibrary.simpleMessage("sáb"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Fecha límite:"),
    "seg": MessageLookupByLibrary.simpleMessage("Hoy"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Seleccionar fecha"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Selecciona la prioridad",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Seleccionar método de pago",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage(
      "Selecciona fecha y hora",
    ),
    "sep": MessageLookupByLibrary.simpleMessage("sep"),
    "sep1": MessageLookupByLibrary.simpleMessage("septiembre"),
    "setPin": MessageLookupByLibrary.simpleMessage("Crear PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Objetivo:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Compartir con Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Omitir"),
    "skop": MessageLookupByLibrary.simpleMessage("Copiado al portapapeles"),
    "smen": MessageLookupByLibrary.simpleMessage("Cambiar"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Objetivo a acumular"),
    "sox": MessageLookupByLibrary.simpleMessage("Guardar"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Progreso:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Método de pago"),
    "sr": MessageLookupByLibrary.simpleMessage("miércoles"),
    "sr2": MessageLookupByLibrary.simpleMessage("mié"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Recordatorio"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Estadísticas"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Estadísticas con Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Ajustes de la app"),
    "sub": MessageLookupByLibrary.simpleMessage("Suscripción"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Ya acumulado"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage("desliza para añadir"),
    "tdy": MessageLookupByLibrary.simpleMessage("Hoy a las"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Contraseña actual"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Canal de Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Casi lo tienes"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("A tu ritmo"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage(
      "Por detrás del ritmo",
    ),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Desglósalo"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Añade 3 tareas pequeñas para esta semana — el objetivo se vuelve tangible.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage(
      "Fecha límite pasada",
    ),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Actualiza la fecha o acelera. Una fecha corta y realista supera una interminable.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage(
      "Fecha límite cerca",
    ),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Vence hoy"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage("Primer depósito"),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Empieza hoy con una cantidad pequeña — el hábito importa más que el tamaño.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Objetivo cumplido"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Buen trabajo. Consolida el hábito: empieza un objetivo similar al mismo ritmo.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Mantén el ritmo"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Consejo"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Necesitas el siguiente paso",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Consejo del periodo"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage(
      "Plan hasta la fecha",
    ),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage(
      "Tranquilo por ahora",
    ),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Aún no hay tareas en este periodo. Añade 2–3 en el planificador para activar las estadísticas.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Depósitos constantes",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Modo racha"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Periodo fuerte"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Meta alcanzada"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Has llegado a la meta. Celébralo y fija el siguiente hito de dinero.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Demasiado abierto"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Mañana a las"),
    "tmv": MessageLookupByLibrary.simpleMessage("Tema de la app"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Mañana"),
    "tpcl": MessageLookupByLibrary.simpleMessage("Elige un tipo de objetivo"),
    "turnOff": MessageLookupByLibrary.simpleMessage("Desactivar"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage(
      "Desactivar código",
    ),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "¿Seguro que quieres desactivar el código? Esto reducirá la seguridad de la app.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "¿Desactivar el código?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Activar código"),
    "tx": MessageLookupByLibrary.simpleMessage("Mostrar texto"),
    "udalit": MessageLookupByLibrary.simpleMessage("Eliminar"),
    "udlz": MessageLookupByLibrary.simpleMessage("¿Eliminar tarea?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "¿Ya tienes una cuenta?\nPulsa para iniciar sesión",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Tareas sin terminar",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Términos de servicio"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage("¡Registro correcto!"),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Un nombre de usuario es un nombre único y fácil de recordar que se usa en lugar de un correo electrónico.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Nombre de usuario"),
    "uvedozad": MessageLookupByLibrary.simpleMessage(
      "Notificaciones de tareas",
    ),
    "uvedv": MessageLookupByLibrary.simpleMessage("Notificaciones"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Selecciona la fecha"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Elige un plan:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Introduce el nombre"),
    "vdteml": MessageLookupByLibrary.simpleMessage(
      "Introduce tu nombre de usuario",
    ),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Introduce el nombre"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Ayer"),
    "vib": MessageLookupByLibrary.simpleMessage("Vibración"),
    "viti": MessageLookupByLibrary.simpleMessage("Cerrar sesión"),
    "voivsv": MessageLookupByLibrary.simpleMessage(
      "Inicia sesión en tu cuenta",
    ),
    "vps": MessageLookupByLibrary.simpleMessage("introduce el importe"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Introduce el importe y pulsa «\$»\npara elegir la moneda",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Hora: "),
    "vs": MessageLookupByLibrary.simpleMessage("domingo"),
    "vs2": MessageLookupByLibrary.simpleMessage("dom"),
    "vt": MessageLookupByLibrary.simpleMessage("martes"),
    "vt2": MessageLookupByLibrary.simpleMessage("mar"),
    "vti": MessageLookupByLibrary.simpleMessage("Iniciar sesión"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Introduce el importe"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Introduce la consulta"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Introduce un valor"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Selecciona una hora"),
    "vvpv": MessageLookupByLibrary.simpleMessage(
      "escríbelo en el campo de abajo",
    ),
    "w": MessageLookupByLibrary.simpleMessage("Claro"),
    "w1": MessageLookupByLibrary.simpleMessage("Más posibilidades"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Sin límites. Estadísticas. wave AI.\nY todo esto está incluido en la suscripción w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Pasar a w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Conecta una Ai externa a wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("¿Quieres crear otro?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PIN incorrecto"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "¿Qué es esto? Es nuestro sistema de cifrado propietario ws1.1, que protege tus datos personales de miradas indiscretas.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Sí"),
    "yesido": MessageLookupByLibrary.simpleMessage("Sí, ya lo he anotado"),
    "yrnm": MessageLookupByLibrary.simpleMessage("¿Cómo te llamas?"),
    "zad": MessageLookupByLibrary.simpleMessage("Tareas"),
    "zadach": MessageLookupByLibrary.simpleMessage("Tarea: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Haz una pregunta\ny te responderemos\nlo antes posible",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Fijar"),
    "zakzad": MessageLookupByLibrary.simpleMessage("tareas\ncerradas"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Este nombre de usuario ya está en uso, elige otro.",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Tu emoji irá aquí"),
    "zgd": MessageLookupByLibrary.simpleMessage("Por año"),
    "zmc": MessageLookupByLibrary.simpleMessage("Por mes"),
    "znd": MessageLookupByLibrary.simpleMessage("Por semana"),
    "zv": MessageLookupByLibrary.simpleMessage("Sonido"),
  };
}
