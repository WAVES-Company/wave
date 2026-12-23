// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a pt locale. All the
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
  String get localeName => 'pt';

  static String m0(tip) => "Me ajude com esta dica: ${tip}";

  static String m1(name, country) =>
      "Novo acesso: ${name}, ${country}. Foi você?";

  static String m2(name) => "Novo acesso: ${name}. Foi você?";

  static String m3(days) =>
      "${Intl.plural(days, one: 'Sua assinatura Plus termina em ${days} dia', other: 'Sua assinatura Plus termina em ${days} dias')}";

  static String m4(count) => "${count} mês";

  static String m5(price) => "${price} ⭐️/mês";

  static String m6(count) => "${count} Stars";

  static String m7(pct) =>
      "Falta ${pct}%. Conclua 1–2 tarefas hoje para fechar.";

  static String m8(avg, count) =>
      "Depósito médio ≈ ${avg}. Cerca de mais ${count} assim.";

  static String m9(days) =>
      "${days} dias restantes. Passos diários pequenos recuperam mais rápido que grandes arrancadas.";

  static String m10(left) =>
      "Faltam ${left}. Atualize a data ou aumente os depósitos regulares.";

  static String m11(days, pct) =>
      "${days} dias restantes, progresso ${pct}%. Escolha uma tarefa-chave para hoje.";

  static String m12(left) =>
      "Faltam ${left}. Qualquer depósito hoje ainda faz diferença.";

  static String m13(pct) =>
      "Progresso ${pct}%. Um pequeno passo hoje vence um plano perfeito.";

  static String m14(pct) =>
      "As tarefas estão feitas, mas o progresso é ${pct}%. Adicione um novo passo para manter o impulso.";

  static String m15(current, total) => "Dica ${current} de ${total}";

  static String m16(pct, peak) =>
      "Produtividade ${pct}%. Você costuma ser mais forte em “${peak}” — agende o importante então.";

  static String m17(days, perDay, pct) =>
      "${days} dias restantes. ≈ ${perDay}/dia (progresso ${pct}%).";

  static String m18(pct) =>
      "Progresso ${pct}%. Constância vence depósitos grandes e raros.";

  static String m19(days) =>
      "Sequência de ${days} dias. Não quebre: uma tarefa pequena hoje basta.";

  static String m20(pct, peak, day) =>
      "Produtividade ${pct}%. Pico: ${peak}, melhor dia: ${day}. Mantenha esse ritmo.";

  static String m21(done, total) =>
      "Concluídas ${done} de ${total}. Reduza a lista ou reagende extras — menos tarefas, maior taxa de conclusão.";

  static String m22(version) => "Versão ${version}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "add": MessageLookupByLibrary.simpleMessage("Tarefa adicionada"),
    "addGoal": MessageLookupByLibrary.simpleMessage("Adicionar objetivo"),
    "aiReading": MessageLookupByLibrary.simpleMessage("Lendo…"),
    "aiSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup WAVE AI copiado",
    ),
    "aiThinking": MessageLookupByLibrary.simpleMessage("Pensando…"),
    "aktiv": MessageLookupByLibrary.simpleMessage("Ativa"),
    "apiFooter": MessageLookupByLibrary.simpleMessage(
      "Esta API é destinada a clientes Ai de terceiros e serviços externos que possam se conectar ao wave.",
    ),
    "apiKeyFail": MessageLookupByLibrary.simpleMessage(
      "Falha ao gerar a chave API",
    ),
    "apiKeyPrivacy": MessageLookupByLibrary.simpleMessage(
      "Mantenha sua chave API em privado. Quem tiver acesso poderá acessar sua conta wave.",
    ),
    "apiKeyReady": MessageLookupByLibrary.simpleMessage("Chave API pronta"),
    "apiKeyReadyDesc": MessageLookupByLibrary.simpleMessage(
      "Salva com segurança neste dispositivo e copiada para a área de transferência.",
    ),
    "apiPerms": MessageLookupByLibrary.simpleMessage("Permissões da API"),
    "apiPermsDesc": MessageLookupByLibrary.simpleMessage(
      "Escolha o que seu assistente Ai pode fazer com sua conta WAVE.",
    ),
    "apiStatusActive": MessageLookupByLibrary.simpleMessage("Ativo"),
    "apiStatusOff": MessageLookupByLibrary.simpleMessage("Desativado"),
    "apr": MessageLookupByLibrary.simpleMessage("abr"),
    "apr1": MessageLookupByLibrary.simpleMessage("abril"),
    "askAboutTip": m0,
    "aug": MessageLookupByLibrary.simpleMessage("ago"),
    "aug1": MessageLookupByLibrary.simpleMessage("agosto"),
    "autoLock": MessageLookupByLibrary.simpleMessage("Bloqueio automático"),
    "autoLockFiveHours": MessageLookupByLibrary.simpleMessage("Após 5 horas"),
    "autoLockFiveMinutes": MessageLookupByLibrary.simpleMessage(
      "Após 5 minutos",
    ),
    "autoLockInstant": MessageLookupByLibrary.simpleMessage("Imediatamente"),
    "autoLockOneHour": MessageLookupByLibrary.simpleMessage("Após 1 hora"),
    "autoLockOneMinute": MessageLookupByLibrary.simpleMessage("Após 1 minuto"),
    "avtprod": MessageLookupByLibrary.simpleMessage("Renovação automática"),
    "bez": MessageLookupByLibrary.simpleMessage(
      " - Tarefas e objetivos ilimitados",
    ),
    "bezv": MessageLookupByLibrary.simpleMessage("Segurança"),
    "bnNewLogin": m1,
    "bnNewLoginNoCountry": m2,
    "bnNo": MessageLookupByLibrary.simpleMessage("Não, encerrar sessão"),
    "bnOpen": MessageLookupByLibrary.simpleMessage("Ir"),
    "bnRenew": MessageLookupByLibrary.simpleMessage("Renovar"),
    "bnSubEnded": MessageLookupByLibrary.simpleMessage(
      "Sua assinatura Plus terminou",
    ),
    "bnSubSoon": m3,
    "bnSubToday": MessageLookupByLibrary.simpleMessage(
      "Sua assinatura Plus termina hoje",
    ),
    "bznp": MessageLookupByLibrary.simpleMessage("Sem lembrete"),
    "canSkip": MessageLookupByLibrary.simpleMessage("você pode pular"),
    "changePasscode": MessageLookupByLibrary.simpleMessage("Alterar código"),
    "chatgptSetupCopied": MessageLookupByLibrary.simpleMessage(
      "Setup do ChatGPT Actions copiado",
    ),
    "chem": MessageLookupByLibrary.simpleMessage("Como posso ajudar?"),
    "cht": MessageLookupByLibrary.simpleMessage("quinta"),
    "cht2": MessageLookupByLibrary.simpleMessage("qui"),
    "chtvhd": MessageLookupByLibrary.simpleMessage(
      "O que está incluído na assinatura:",
    ),
    "ckolnak": MessageLookupByLibrary.simpleMessage("Quanto você já acumulou?"),
    "cliSetupCopied": MessageLookupByLibrary.simpleMessage("Setup CLI copiado"),
    "clol": MessageLookupByLibrary.simpleMessage(
      "Quanto você quer economizar?",
    ),
    "copy": MessageLookupByLibrary.simpleMessage("Copiar"),
    "copyAiHint": MessageLookupByLibrary.simpleMessage("Cole em um chat de Ai"),
    "copyAiSetup": MessageLookupByLibrary.simpleMessage("Copiar setup Ai"),
    "copyChatgptHint": MessageLookupByLibrary.simpleMessage(
      "Custom GPT no navegador",
    ),
    "copyChatgptSetup": MessageLookupByLibrary.simpleMessage(
      "Copiar setup do ChatGPT Actions",
    ),
    "copyCliHint": MessageLookupByLibrary.simpleMessage("Claude Code, Codex"),
    "copyCliSetup": MessageLookupByLibrary.simpleMessage("Copiar setup CLI"),
    "copyMcpConfig": MessageLookupByLibrary.simpleMessage("Copiar config MCP"),
    "copyMcpHint": MessageLookupByLibrary.simpleMessage(
      "Claude Desktop, Cursor, VS Code…",
    ),
    "creat": MessageLookupByLibrary.simpleMessage("Criar conta"),
    "d": MessageLookupByLibrary.simpleMessage("Escuro"),
    "danzah": MessageLookupByLibrary.simpleMessage("Dados protegidos"),
    "dat": MessageLookupByLibrary.simpleMessage("Data: "),
    "day": MessageLookupByLibrary.simpleMessage("dia"),
    "days": MessageLookupByLibrary.simpleMessage("dias\nde sequência"),
    "db": MessageLookupByLibrary.simpleMessage("Adicionar"),
    "dd": MessageLookupByLibrary.simpleMessage(" Até "),
    "dec": MessageLookupByLibrary.simpleMessage("dez"),
    "dec1": MessageLookupByLibrary.simpleMessage("dezembro"),
    "delete": MessageLookupByLibrary.simpleMessage("Tarefa excluída"),
    "den": MessageLookupByLibrary.simpleMessage("Objetivo de dinheiro"),
    "devActive": MessageLookupByLibrary.simpleMessage("Sessões ativas"),
    "devAutoEnd": MessageLookupByLibrary.simpleMessage(
      "Encerrar automaticamente sessões inativas após",
    ),
    "devCountry": MessageLookupByLibrary.simpleMessage("País"),
    "devCreated": MessageLookupByLibrary.simpleMessage("Primeiro acesso"),
    "devEnd": MessageLookupByLibrary.simpleMessage("Encerrar sessão"),
    "devEndConfirm": MessageLookupByLibrary.simpleMessage(
      "Encerrar esta sessão? Você precisará entrar novamente nesse dispositivo.",
    ),
    "devEndOthers": MessageLookupByLibrary.simpleMessage(
      "Encerrar todas as outras sessões",
    ),
    "devEndOthersConfirm": MessageLookupByLibrary.simpleMessage(
      "Encerrar todas as outras sessões? Você precisará entrar novamente nesses dispositivos.",
    ),
    "devLastSeen": MessageLookupByLibrary.simpleMessage("Última atividade"),
    "devMonth1": MessageLookupByLibrary.simpleMessage("1 mês"),
    "devMonth3": MessageLookupByLibrary.simpleMessage("3 meses"),
    "devMonth6": MessageLookupByLibrary.simpleMessage("6 meses"),
    "devNoOthers": MessageLookupByLibrary.simpleMessage(
      "Nenhuma outra sessão ativa",
    ),
    "devNotifOff": MessageLookupByLibrary.simpleMessage("Desativado"),
    "devNotifOn": MessageLookupByLibrary.simpleMessage("Ativado"),
    "devOnline": MessageLookupByLibrary.simpleMessage("online"),
    "devThis": MessageLookupByLibrary.simpleMessage("Este dispositivo"),
    "devTitle": MessageLookupByLibrary.simpleMessage("Dispositivos"),
    "devUnavailable": MessageLookupByLibrary.simpleMessage(
      "Não foi possível carregar as sessões",
    ),
    "devUnknown": MessageLookupByLibrary.simpleMessage("Desconhecido"),
    "devWeek1": MessageLookupByLibrary.simpleMessage("1 semana"),
    "dkhk": MessageLookupByLibrary.simpleMessage(
      "até quando você quer economizar",
    ),
    "dlt": MessageLookupByLibrary.simpleMessage("Excluir conta"),
    "dob": MessageLookupByLibrary.simpleMessage("Adicionar tarefa"),
    "dobpz": MessageLookupByLibrary.simpleMessage(
      "Adicione a primeira tarefa\npara o seu objetivo",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Concluído"),
    "dup": MessageLookupByLibrary.simpleMessage("Duplicar"),
    "duptond": MessageLookupByLibrary.simpleMessage(
      "Duplicar para o dia seguinte",
    ),
    "em": MessageLookupByLibrary.simpleMessage("Selecione um emoji"),
    "emailBody": MessageLookupByLibrary.simpleMessage("Olá,"),
    "eml": MessageLookupByLibrary.simpleMessage("Seu nome de usuário"),
    "en": MessageLookupByLibrary.simpleMessage("Inglês"),
    "enable": MessageLookupByLibrary.simpleMessage("Ativar"),
    "enableBiometricsMessage": MessageLookupByLibrary.simpleMessage(
      "Você pode usar Touch ID ou Face ID em vez de digitar o código.",
    ),
    "enableBiometricsTitle": MessageLookupByLibrary.simpleMessage(
      "Ativar biometria?",
    ),
    "enterPin": MessageLookupByLibrary.simpleMessage("Digite o PIN"),
    "err": MessageLookupByLibrary.simpleMessage(
      "Ocorreu um erro. Tente novamente mais tarde",
    ),
    "evn": MessageLookupByLibrary.simpleMessage("tarde"),
    "exploreTip": MessageLookupByLibrary.simpleMessage("Explorar"),
    "feb": MessageLookupByLibrary.simpleMessage("fev"),
    "feb1": MessageLookupByLibrary.simpleMessage("fevereiro"),
    "generateApiKey": MessageLookupByLibrary.simpleMessage("Gerar chave API"),
    "goalCardNotFound": MessageLookupByLibrary.simpleMessage(
      "Não foi possível encontrar o cartão do objetivo na tela inicial.",
    ),
    "goalDateSub": MessageLookupByLibrary.simpleMessage(
      "até quando você quer alcançá-lo",
    ),
    "goalLabel": MessageLookupByLibrary.simpleMessage("Objetivo"),
    "goalReady": MessageLookupByLibrary.simpleMessage("Objetivo pronto"),
    "goals": MessageLookupByLibrary.simpleMessage("Meus objetivos"),
    "hello": MessageLookupByLibrary.simpleMessage("Olá!"),
    "high": MessageLookupByLibrary.simpleMessage("Alta"),
    "history": MessageLookupByLibrary.simpleMessage("Histórico"),
    "hlp": MessageLookupByLibrary.simpleMessage("Ajuda"),
    "hr": MessageLookupByLibrary.simpleMessage(
      "Seus objetivos aparecerão aqui",
    ),
    "ikn": MessageLookupByLibrary.simpleMessage("Ícone do app"),
    "importance": MessageLookupByLibrary.simpleMessage("Prioridade"),
    "intrnt": MessageLookupByLibrary.simpleMessage(
      "Em caso de problemas com a internet e as solicitações,\nou com um número muito grande de solicitações,\na resposta à sua pergunta\npode levar de 5 a 30 dias ou mais.",
    ),
    "istorchat": MessageLookupByLibrary.simpleMessage("Histórico do chat"),
    "istorp": MessageLookupByLibrary.simpleMessage("O histórico está vazio"),
    "istr": MessageLookupByLibrary.simpleMessage("Histórico de aportes"),
    "izmen": MessageLookupByLibrary.simpleMessage("Editar"),
    "izmenzad": MessageLookupByLibrary.simpleMessage("Editar tarefa"),
    "izuch": MessageLookupByLibrary.simpleMessage("Saiba mais sobre w+"),
    "jan": MessageLookupByLibrary.simpleMessage("jan"),
    "jan1": MessageLookupByLibrary.simpleMessage("janeiro"),
    "jir": MessageLookupByLibrary.simpleMessage("Texto em negrito"),
    "jul": MessageLookupByLibrary.simpleMessage("jul"),
    "jul1": MessageLookupByLibrary.simpleMessage("julho"),
    "jun": MessageLookupByLibrary.simpleMessage("jun"),
    "jun1": MessageLookupByLibrary.simpleMessage("junho"),
    "kbrsn": MessageLookupByLibrary.simpleMessage(
      "que aparecerá ao lado do nome",
    ),
    "key": MessageLookupByLibrary.simpleMessage("Passkeys"),
    "kod": MessageLookupByLibrary.simpleMessage("Código de acesso"),
    "lngv": MessageLookupByLibrary.simpleMessage("Idioma"),
    "low": MessageLookupByLibrary.simpleMessage("Baixa"),
    "mar": MessageLookupByLibrary.simpleMessage("mar"),
    "mar1": MessageLookupByLibrary.simpleMessage("março"),
    "may": MessageLookupByLibrary.simpleMessage("mai"),
    "may1": MessageLookupByLibrary.simpleMessage("maio"),
    "mcpConfigCopied": MessageLookupByLibrary.simpleMessage(
      "Config MCP do WAVE copiada",
    ),
    "md": MessageLookupByLibrary.simpleMessage("Objetivo criado!"),
    "medium": MessageLookupByLibrary.simpleMessage("Média"),
    "moneyDateSub": MessageLookupByLibrary.simpleMessage(
      "até quando você quer economizar",
    ),
    "moneyReady": MessageLookupByLibrary.simpleMessage("Economia pronta"),
    "morn": MessageLookupByLibrary.simpleMessage("manhã"),
    "msngr": MessageLookupByLibrary.simpleMessage(
      "Escolha a opção\npela qual\nvocê vai nos contatar",
    ),
    "nak": MessageLookupByLibrary.simpleMessage("Acumular"),
    "nakbols": MessageLookupByLibrary.simpleMessage(
      "Economizou mais do que o necessário",
    ),
    "name": MessageLookupByLibrary.simpleMessage("Nome"),
    "nap": MessageLookupByLibrary.simpleMessage("Lembretes"),
    "napozad": MessageLookupByLibrary.simpleMessage("Lembrete de tarefa"),
    "naz": MessageLookupByLibrary.simpleMessage("Digite o nome do objetivo"),
    "ndlsvsstr": MessageLookupByLibrary.simpleMessage(
      "A nova senha não deve ser igual à anterior",
    ),
    "netpop": MessageLookupByLibrary.simpleMessage("Sem aportes"),
    "netsoz": MessageLookupByLibrary.simpleMessage(
      "Não tem uma conta?\nToque para criar uma",
    ),
    "nevprl": MessageLookupByLibrary.simpleMessage("Senha incorreta"),
    "newchat": MessageLookupByLibrary.simpleMessage("Novo chat"),
    "newdial": MessageLookupByLibrary.simpleMessage("Novo diálogo"),
    "ng": MessageLookupByLibrary.simpleMessage("toque na opção desejada"),
    "nhv": MessageLookupByLibrary.simpleMessage("Toque para selecionar"),
    "night": MessageLookupByLibrary.simpleMessage("noite"),
    "nml": MessageLookupByLibrary.simpleMessage("Sem nome de usuário"),
    "nnm": MessageLookupByLibrary.simpleMessage("Sem nome"),
    "no": MessageLookupByLibrary.simpleMessage("Não"),
    "noApiKeyYet": MessageLookupByLibrary.simpleMessage("Ainda sem chave API"),
    "noImportanceHint": MessageLookupByLibrary.simpleMessage(
      "Deixe vazio se não houver prioridade",
    ),
    "noTasks": MessageLookupByLibrary.simpleMessage(
      "Nenhuma tarefa esta semana",
    ),
    "noUnfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Nenhuma tarefa inacabada",
    ),
    "notNow": MessageLookupByLibrary.simpleMessage("Agora não"),
    "nov": MessageLookupByLibrary.simpleMessage("nov"),
    "nov1": MessageLookupByLibrary.simpleMessage("novembro"),
    "novprl": MessageLookupByLibrary.simpleMessage("Nova senha"),
    "nstrt": MessageLookupByLibrary.simpleMessage("Personalize o app"),
    "ntreb": MessageLookupByLibrary.simpleMessage(
      "O símbolo @ não é obrigatório",
    ),
    "nvzad": MessageLookupByLibrary.simpleMessage("Nova tarefa"),
    "nz": MessageLookupByLibrary.simpleMessage("Sem tarefas"),
    "nzzad": MessageLookupByLibrary.simpleMessage("Nome da tarefa"),
    "ob": MessageLookupByLibrary.simpleMessage("Objetivo comum"),
    "obzorak": MessageLookupByLibrary.simpleMessage("visão geral da atividade"),
    "ochistitvse": MessageLookupByLibrary.simpleMessage("Limpar tudo"),
    "oct": MessageLookupByLibrary.simpleMessage("out"),
    "oct1": MessageLookupByLibrary.simpleMessage("outubro"),
    "ofrv": MessageLookupByLibrary.simpleMessage("Design"),
    "ok": MessageLookupByLibrary.simpleMessage("OK"),
    "okonchn": MessageLookupByLibrary.simpleMessage("Data de término - "),
    "opiszah": MessageLookupByLibrary.simpleMessage(
      "Todos os seus dados são protegidos por criptografia ponta a ponta ws1.1.\n\nA criptografia ocorre localmente no seu dispositivo antes do envio à nuvem. O servidor wave vê apenas uma sequência aleatória de caracteres.",
    ),
    "oplt": MessageLookupByLibrary.simpleMessage("Pagar"),
    "ot": MessageLookupByLibrary.simpleMessage("Cancelar"),
    "otkrp": MessageLookupByLibrary.simpleMessage("Desafixar"),
    "otnt": MessageLookupByLibrary.simpleMessage("Retirar"),
    "pcht": MessageLookupByLibrary.simpleMessage("E-mail"),
    "pdcb": MessageLookupByLibrary.simpleMessage("para você"),
    "pdrbn": MessageLookupByLibrary.simpleMessage(
      "Para mais informações, toque aqui",
    ),
    "pdtlic": MessageLookupByLibrary.simpleMessage("Verificar identidade"),
    "permIntroAlarm": MessageLookupByLibrary.simpleMessage(
      "Permissão de lembretes exatos — para as notificações chegarem exatamente quando você definir.",
    ),
    "permIntroBattery": MessageLookupByLibrary.simpleMessage(
      "Permissão de atividade em segundo plano — em alguns dispositivos, sem isso os lembretes podem não funcionar.",
    ),
    "permIntroDesc": MessageLookupByLibrary.simpleMessage(
      "O sistema vai pedir três permissões. Elas são necessárias para que os lembretes de tarefas cheguem na hora e funcionem corretamente.",
    ),
    "permIntroFooter": MessageLookupByLibrary.simpleMessage(
      "Não usamos essas permissões para nada ruim — elas só são necessárias para os lembretes funcionarem bem.",
    ),
    "permIntroNotif": MessageLookupByLibrary.simpleMessage(
      "Permissão de notificações — para você receber lembretes.",
    ),
    "permIntroOk": MessageLookupByLibrary.simpleMessage("Entendi"),
    "permIntroTitle": MessageLookupByLibrary.simpleMessage("Atenção!"),
    "permRead": MessageLookupByLibrary.simpleMessage("Ler"),
    "permReadGoals": MessageLookupByLibrary.simpleMessage("Ler objetivos"),
    "permReadGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Ver objetivos comuns e de dinheiro",
    ),
    "permReadStats": MessageLookupByLibrary.simpleMessage("Ler estatísticas"),
    "permReadStatsDesc": MessageLookupByLibrary.simpleMessage(
      "Ver seu progresso",
    ),
    "permReadTasks": MessageLookupByLibrary.simpleMessage("Ler tarefas"),
    "permReadTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Ver suas tarefas e o planejador",
    ),
    "permWrite": MessageLookupByLibrary.simpleMessage("Escrever"),
    "permWriteGoals": MessageLookupByLibrary.simpleMessage(
      "Gerenciar objetivos",
    ),
    "permWriteGoalsDesc": MessageLookupByLibrary.simpleMessage(
      "Criar, editar, excluir e fixar objetivos",
    ),
    "permWriteTasks": MessageLookupByLibrary.simpleMessage("Gerenciar tarefas"),
    "permWriteTasksDesc": MessageLookupByLibrary.simpleMessage(
      "Criar, editar, excluir e concluir tarefas",
    ),
    "personalApiKey": MessageLookupByLibrary.simpleMessage("Chave API pessoal"),
    "pinMismatch": MessageLookupByLibrary.simpleMessage(
      "Os PINs não coincidem, tente novamente",
    ),
    "pkact": MessageLookupByLibrary.simpleMessage("picos\nde atividade"),
    "planMonths": m4,
    "planYear": MessageLookupByLibrary.simpleMessage("1 ano"),
    "planner": MessageLookupByLibrary.simpleMessage("Planejador"),
    "pltknf": MessageLookupByLibrary.simpleMessage("Política de Privacidade"),
    "pn": MessageLookupByLibrary.simpleMessage("segunda"),
    "pn1": MessageLookupByLibrary.simpleMessage("Objetivos"),
    "pn2": MessageLookupByLibrary.simpleMessage("seg"),
    "pod": MessageLookupByLibrary.simpleMessage("Compartilhar"),
    "polnn": MessageLookupByLibrary.simpleMessage("Usuário não encontrado"),
    "pop": MessageLookupByLibrary.simpleMessage("Adicionar"),
    "potverudal": MessageLookupByLibrary.simpleMessage(
      "Se você confirmar esta ação, todos os seus dados serão excluídos.",
    ),
    "potverviti": MessageLookupByLibrary.simpleMessage(
      "Se você confirmar esta ação, sairá desta conta. A conta não será excluída e nenhum dado será perdido.",
    ),
    "pred1": MessageLookupByLibrary.simpleMessage(
      "Anote seu nome de usuário e senha; \nse você perder essas informações, não \nconseguirá acessar sua conta.",
    ),
    "pred2": MessageLookupByLibrary.simpleMessage(
      "Você anotou seu \nnome de usuário e senha?",
    ),
    "pred3": MessageLookupByLibrary.simpleMessage(
      "Se você perder o nome de usuário, a senha ou ambos, não conseguirá entrar novamente nem recuperar seus dados; por isso recomendamos anotá-los para não perder o acesso. Ao tocar no botão, você confirma que assume a responsabilidade de proteger seus dados e de poder acessá-los a qualquer momento.",
    ),
    "pricePerMo": m5,
    "prilv": MessageLookupByLibrary.simpleMessage("Sobre o app"),
    "prl": MessageLookupByLibrary.simpleMessage("Senha"),
    "prlot": MessageLookupByLibrary.simpleMessage(
      "A senha deve ter pelo menos 6 caracteres",
    ),
    "pro": MessageLookupByLibrary.simpleMessage("Continuar"),
    "prochl": MessageLookupByLibrary.simpleMessage("Dias anteriores"),
    "produc": MessageLookupByLibrary.simpleMessage("produtividade"),
    "producday": MessageLookupByLibrary.simpleMessage("dia\nprodutivo"),
    "producmonth": MessageLookupByLibrary.simpleMessage("mês\nprodutivo"),
    "profile": MessageLookupByLibrary.simpleMessage("Perfil"),
    "pt": MessageLookupByLibrary.simpleMessage("sexta"),
    "pt2": MessageLookupByLibrary.simpleMessage("sex"),
    "ptpr": MessageLookupByLibrary.simpleMessage("Foto de perfil"),
    "pushBody": MessageLookupByLibrary.simpleMessage(
      "Você tem uma tarefa agendada",
    ),
    "pushTitle": MessageLookupByLibrary.simpleMessage("lembrete wave"),
    "razuved": MessageLookupByLibrary.simpleMessage(
      "Permita notificações nas configurações do sistema",
    ),
    "rdkt": MessageLookupByLibrary.simpleMessage("Editar"),
    "reg": MessageLookupByLibrary.simpleMessage("Cadastro"),
    "regenerateApiKey": MessageLookupByLibrary.simpleMessage(
      "Regenerar chave API",
    ),
    "repeatPin": MessageLookupByLibrary.simpleMessage("Repita o PIN"),
    "rus": MessageLookupByLibrary.simpleMessage("Russo"),
    "rzmrv": MessageLookupByLibrary.simpleMessage("Tamanho do texto"),
    "s": MessageLookupByLibrary.simpleMessage("Sistema"),
    "saveGoalFail": MessageLookupByLibrary.simpleMessage(
      "Não foi possível salvar o objetivo. Tente novamente.",
    ),
    "sb": MessageLookupByLibrary.simpleMessage("sábado"),
    "sb2": MessageLookupByLibrary.simpleMessage("sáb"),
    "sd": MessageLookupByLibrary.simpleMessage("📅 Prazo:"),
    "seg": MessageLookupByLibrary.simpleMessage("Hoje"),
    "selectDate": MessageLookupByLibrary.simpleMessage("Selecionar data"),
    "selectImportance": MessageLookupByLibrary.simpleMessage(
      "Selecione a prioridade",
    ),
    "selectPaymentMethod": MessageLookupByLibrary.simpleMessage(
      "Selecionar método de pagamento",
    ),
    "selectTime": MessageLookupByLibrary.simpleMessage("Selecione data e hora"),
    "sep": MessageLookupByLibrary.simpleMessage("set"),
    "sep1": MessageLookupByLibrary.simpleMessage("setembro"),
    "setPin": MessageLookupByLibrary.simpleMessage("Definir PIN"),
    "sg": MessageLookupByLibrary.simpleMessage("🎯 Objetivo:"),
    "shareWithAi": MessageLookupByLibrary.simpleMessage("Compartilhar com Ai"),
    "skip": MessageLookupByLibrary.simpleMessage("Pular"),
    "skop": MessageLookupByLibrary.simpleMessage(
      "Copiado para a área de transferência",
    ),
    "smen": MessageLookupByLibrary.simpleMessage("Alterar"),
    "smg": MessageLookupByLibrary.simpleMessage("💰 Meta a acumular"),
    "sox": MessageLookupByLibrary.simpleMessage("Salvar"),
    "sp": MessageLookupByLibrary.simpleMessage("📈 Progresso:"),
    "spsbpolt": MessageLookupByLibrary.simpleMessage("Método de pagamento"),
    "sr": MessageLookupByLibrary.simpleMessage("quarta"),
    "sr2": MessageLookupByLibrary.simpleMessage("qua"),
    "srttkst": MessageLookupByLibrary.simpleMessage("Lembrete"),
    "starsTotal": m6,
    "statistics": MessageLookupByLibrary.simpleMessage("Estatísticas"),
    "stsandudr": MessageLookupByLibrary.simpleMessage(
      " - Estatísticas com Strike Mode",
    ),
    "sttapp": MessageLookupByLibrary.simpleMessage("Configurações do app"),
    "sub": MessageLookupByLibrary.simpleMessage("Assinatura"),
    "sumg": MessageLookupByLibrary.simpleMessage("💵 Já acumulado"),
    "supportEmail": MessageLookupByLibrary.simpleMessage(
      "waveofgoals@hotmail.com",
    ),
    "swipeToAdd": MessageLookupByLibrary.simpleMessage(
      "deslize para adicionar",
    ),
    "tdy": MessageLookupByLibrary.simpleMessage("Hoje às"),
    "tekprl": MessageLookupByLibrary.simpleMessage("Senha atual"),
    "tgStars": MessageLookupByLibrary.simpleMessage("Telegram Stars"),
    "tgw": MessageLookupByLibrary.simpleMessage("Canal do Telegram wave"),
    "tipAlmostThere": MessageLookupByLibrary.simpleMessage("Quase lá"),
    "tipAlmostThereBody": m7,
    "tipAtYourPace": MessageLookupByLibrary.simpleMessage("No seu ritmo"),
    "tipAtYourPaceBody": m8,
    "tipBehindPace": MessageLookupByLibrary.simpleMessage("Atrasado no ritmo"),
    "tipBehindPaceBody": m9,
    "tipBreakDown": MessageLookupByLibrary.simpleMessage("Divida"),
    "tipBreakDownBody": MessageLookupByLibrary.simpleMessage(
      "Adicione 3 tarefas pequenas para esta semana — o objetivo fica tangível.",
    ),
    "tipDeadlinePassed": MessageLookupByLibrary.simpleMessage("Prazo passou"),
    "tipDeadlinePassedBody": MessageLookupByLibrary.simpleMessage(
      "Atualize a data ou acelere. Um prazo curto e realista vence um interminável.",
    ),
    "tipDeadlinePassedMoneyBody": m10,
    "tipDeadlineSoon": MessageLookupByLibrary.simpleMessage("Prazo perto"),
    "tipDeadlineSoonBody": m11,
    "tipDueToday": MessageLookupByLibrary.simpleMessage("Vence hoje"),
    "tipDueTodayBody": m12,
    "tipFirstDeposit": MessageLookupByLibrary.simpleMessage(
      "Primeiro depósito",
    ),
    "tipFirstDepositBody": MessageLookupByLibrary.simpleMessage(
      "Comece hoje com um valor pequeno — o hábito importa mais que o tamanho.",
    ),
    "tipGoalDone": MessageLookupByLibrary.simpleMessage("Objetivo concluído"),
    "tipGoalDoneBody": MessageLookupByLibrary.simpleMessage(
      "Ótimo trabalho. Consolide o hábito: comece um objetivo semelhante no mesmo ritmo.",
    ),
    "tipKeepRhythm": MessageLookupByLibrary.simpleMessage("Mantenha o ritmo"),
    "tipKeepRhythmBody": m13,
    "tipLabel": MessageLookupByLibrary.simpleMessage("Dica"),
    "tipNeedNextStep": MessageLookupByLibrary.simpleMessage(
      "Precisa do próximo passo",
    ),
    "tipNeedNextStepBody": m14,
    "tipOf": m15,
    "tipPeriodTip": MessageLookupByLibrary.simpleMessage("Dica do período"),
    "tipPeriodTipBody": m16,
    "tipPlanToDate": MessageLookupByLibrary.simpleMessage("Plano até a data"),
    "tipPlanToDateBody": m17,
    "tipQuietSoFar": MessageLookupByLibrary.simpleMessage("Calmo até agora"),
    "tipQuietSoFarBody": MessageLookupByLibrary.simpleMessage(
      "Ainda sem tarefas neste período. Adicione 2–3 no planejador para despertar as estatísticas.",
    ),
    "tipSteadyDeposits": MessageLookupByLibrary.simpleMessage(
      "Depósitos constantes",
    ),
    "tipSteadyDepositsBody": m18,
    "tipStreakMode": MessageLookupByLibrary.simpleMessage("Modo sequência"),
    "tipStreakModeBody": m19,
    "tipStrongPeriod": MessageLookupByLibrary.simpleMessage("Período forte"),
    "tipStrongPeriodBody": m20,
    "tipTargetReached": MessageLookupByLibrary.simpleMessage("Meta atingida"),
    "tipTargetReachedBody": MessageLookupByLibrary.simpleMessage(
      "Você atingiu a meta. Celebre e defina o próximo marco de dinheiro.",
    ),
    "tipTooMuchOpen": MessageLookupByLibrary.simpleMessage("Muito em aberto"),
    "tipTooMuchOpenBody": m21,
    "tmrw": MessageLookupByLibrary.simpleMessage("Amanhã às"),
    "tmv": MessageLookupByLibrary.simpleMessage("Tema do app"),
    "tomorrow": MessageLookupByLibrary.simpleMessage("Amanhã"),
    "tpcl": MessageLookupByLibrary.simpleMessage(
      "Selecione um tipo de objetivo",
    ),
    "turnOff": MessageLookupByLibrary.simpleMessage("Desativar"),
    "turnOffPasscode": MessageLookupByLibrary.simpleMessage("Desativar código"),
    "turnOffPasscodeMessage": MessageLookupByLibrary.simpleMessage(
      "Tem certeza de que deseja desativar o código? Isso reduzirá a segurança do app.",
    ),
    "turnOffPasscodeTitle": MessageLookupByLibrary.simpleMessage(
      "Desativar o código?",
    ),
    "turnOnPasscode": MessageLookupByLibrary.simpleMessage("Ativar código"),
    "tx": MessageLookupByLibrary.simpleMessage("Mostrar texto"),
    "udalit": MessageLookupByLibrary.simpleMessage("Excluir"),
    "udlz": MessageLookupByLibrary.simpleMessage("Excluir tarefa?"),
    "uject": MessageLookupByLibrary.simpleMessage(
      "Já tem uma conta?\nToque para entrar",
    ),
    "unfinishedTasks": MessageLookupByLibrary.simpleMessage(
      "Tarefas inacabadas",
    ),
    "useBiometrics": MessageLookupByLibrary.simpleMessage("Touch ID / Face ID"),
    "usl": MessageLookupByLibrary.simpleMessage("Termos de Serviço"),
    "uspeshnreg": MessageLookupByLibrary.simpleMessage(
      "Cadastro realizado com sucesso!",
    ),
    "usrname": MessageLookupByLibrary.simpleMessage(
      "*Um nome de usuário é um nome único e fácil de lembrar, usado no lugar de um endereço de e-mail.",
    ),
    "usrnm": MessageLookupByLibrary.simpleMessage("Nome de usuário"),
    "uvedozad": MessageLookupByLibrary.simpleMessage("Notificações de tarefas"),
    "uvedv": MessageLookupByLibrary.simpleMessage("Notificações"),
    "vbdt": MessageLookupByLibrary.simpleMessage("Selecione a data"),
    "vbtar": MessageLookupByLibrary.simpleMessage("Selecione um plano:"),
    "vdnz": MessageLookupByLibrary.simpleMessage("Digite o nome"),
    "vdteml": MessageLookupByLibrary.simpleMessage(
      "Digite seu nome de usuário",
    ),
    "vdtyrnm": MessageLookupByLibrary.simpleMessage("Digite o nome"),
    "ver": m22,
    "vhr": MessageLookupByLibrary.simpleMessage("Ontem"),
    "vib": MessageLookupByLibrary.simpleMessage("Vibração"),
    "viti": MessageLookupByLibrary.simpleMessage("Sair"),
    "voivsv": MessageLookupByLibrary.simpleMessage("Entre na sua conta"),
    "vps": MessageLookupByLibrary.simpleMessage("digite o valor"),
    "vpsum": MessageLookupByLibrary.simpleMessage(
      "Digite o valor e toque em «\$»\npara selecionar a moeda",
    ),
    "vrem": MessageLookupByLibrary.simpleMessage("Hora: "),
    "vs": MessageLookupByLibrary.simpleMessage("domingo"),
    "vs2": MessageLookupByLibrary.simpleMessage("dom"),
    "vt": MessageLookupByLibrary.simpleMessage("terça"),
    "vt2": MessageLookupByLibrary.simpleMessage("ter"),
    "vti": MessageLookupByLibrary.simpleMessage("Entrar"),
    "vvedsum": MessageLookupByLibrary.simpleMessage("Digite o valor"),
    "vvedzapros": MessageLookupByLibrary.simpleMessage("Digite a consulta"),
    "vvedznach": MessageLookupByLibrary.simpleMessage("Digite um valor"),
    "vvnap": MessageLookupByLibrary.simpleMessage("Selecione um horário"),
    "vvpv": MessageLookupByLibrary.simpleMessage("digite no campo abaixo"),
    "w": MessageLookupByLibrary.simpleMessage("Claro"),
    "w1": MessageLookupByLibrary.simpleMessage("Mais possibilidades"),
    "w2": MessageLookupByLibrary.simpleMessage(
      "Sem limites. Estatísticas. wave AI.\nE tudo isso está incluído na assinatura w+.",
    ),
    "w3": MessageLookupByLibrary.simpleMessage("Mudar para w+"),
    "waveAi": MessageLookupByLibrary.simpleMessage("wave Ai"),
    "waveApi": MessageLookupByLibrary.simpleMessage("wave API"),
    "waveApiSubtitle": MessageLookupByLibrary.simpleMessage(
      "Conecte uma Ai externa ao wave",
    ),
    "wnt": MessageLookupByLibrary.simpleMessage("Quer criar outro?"),
    "wrongPin": MessageLookupByLibrary.simpleMessage("PIN incorreto"),
    "ws": MessageLookupByLibrary.simpleMessage(
      "O que é isso? É o nosso sistema de criptografia proprietário ws1.1, que protege seus dados pessoais de olhares indiscretos.",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Sim"),
    "yesido": MessageLookupByLibrary.simpleMessage("Sim, já anotei"),
    "yrnm": MessageLookupByLibrary.simpleMessage("Qual é o seu nome?"),
    "zad": MessageLookupByLibrary.simpleMessage("Tarefas"),
    "zadach": MessageLookupByLibrary.simpleMessage("Tarefa: "),
    "zadvop": MessageLookupByLibrary.simpleMessage(
      "Faça uma pergunta\ne responderemos\no mais rápido possível",
    ),
    "zakrp": MessageLookupByLibrary.simpleMessage("Fixar"),
    "zakzad": MessageLookupByLibrary.simpleMessage("tarefas\nconcluídas"),
    "zan": MessageLookupByLibrary.simpleMessage(
      "Este nome de usuário já está em uso, escolha outro!",
    ),
    "zbve": MessageLookupByLibrary.simpleMessage("Seu emoji fica aqui"),
    "zgd": MessageLookupByLibrary.simpleMessage("Por ano"),
    "zmc": MessageLookupByLibrary.simpleMessage("Por mês"),
    "znd": MessageLookupByLibrary.simpleMessage("Por semana"),
    "zv": MessageLookupByLibrary.simpleMessage("Som"),
  };
}
