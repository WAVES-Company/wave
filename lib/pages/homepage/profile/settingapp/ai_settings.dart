import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter/services.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wave/generated/l10n.dart';
import 'package:wave/widgets/wave_dialog.dart';

Color _onColor(Color bg) {
  return ThemeData.estimateBrightnessForColor(bg) == Brightness.dark
      ? Colors.white
      : Colors.black;
}

class AiSettings extends StatefulWidget {
  const AiSettings({super.key});

  @override
  State<AiSettings> createState() => _AiSettingsState();
}

class _AiSettingsState extends State<AiSettings> {
  static const _storage = FlutterSecureStorage();
  static const _storageKey = 'wave_connect_api_key';

  String? _apiKey;
  bool _isVisible = false;
  bool _isLoading = false;

  Map<String, bool> _permissions = {
    'read_goals': true,
    'read_stats': true,
    'read_tasks': true,
    'write_goals': false,
    'write_tasks': false,
  };

  @override
  void initState() {
    super.initState();
    _loadApiKey();
  }

  Future<void> _loadApiKey() async {
    try {
      final key = await _storage.read(key: _storageKey);

      if (!mounted) return;

      setState(() {
        _apiKey = key;
      });
    } catch (e) {
      debugPrint('WAVE API key loading error: $e');
    }
  }

  Future<Map<String, bool>?> _showPermissionsDialog() async {
    final selected = Map<String, bool>.from(_permissions);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;

    return showDialog<Map<String, bool>>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Widget permissionTile({
              required String key,
              required String title,
              required String description,
              required IconData icon,
            }) {
              final enabled = selected[key] ?? false;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      setDialogState(() {
                        selected[key] = !enabled;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: enabled
                            ? primary.withOpacity(isDark ? 0.18 : 0.10)
                            : (isDark
                                ? Colors.white.withOpacity(0.04)
                                : Colors.black.withOpacity(0.03)),
                        border: Border.all(
                          color: enabled
                              ? primary.withOpacity(0.45)
                              : (isDark
                                  ? Colors.white.withOpacity(0.08)
                                  : Colors.black.withOpacity(0.06)),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: enabled
                                  ? primary.withOpacity(0.18)
                                  : (isDark
                                      ? Colors.white.withOpacity(0.06)
                                      : Colors.black.withOpacity(0.05)),
                            ),
                            child: Icon(
                              icon,
                              size: 18,
                              color: enabled ? primary : theme.hintColor,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: theme.textTheme.bodyMedium?.color,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  description,
                                  style: TextStyle(
                                    fontSize: 12,
                                    height: 1.25,
                                    color: theme.hintColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            enabled
                                ? CupertinoIcons.checkmark_circle_fill
                                : CupertinoIcons.circle,
                            size: 22,
                            color: enabled ? primary : theme.hintColor,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }

            return Dialog(
              insetPadding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 24,
              ),
              backgroundColor: theme.cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(28),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: primary.withOpacity(isDark ? 0.22 : 0.12),
                      ),
                      child: Icon(
                        CupertinoIcons.lock_shield,
                        color: primary,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      S.of(context).apiPerms,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: theme.textTheme.bodyMedium?.color,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      S.of(context).apiPermsDesc,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.35,
                        color: theme.hintColor,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height * 0.48,
                      ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                S.of(context).permRead,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.4,
                                  color: theme.hintColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            permissionTile(
                              key: 'read_goals',
                              title: S.of(context).permReadGoals,
                              description: S.of(context).permReadGoalsDesc,
                              icon: CupertinoIcons.flag,
                            ),
                            permissionTile(
                              key: 'read_tasks',
                              title: S.of(context).permReadTasks,
                              description: S.of(context).permReadTasksDesc,
                              icon: CupertinoIcons.checkmark_square,
                            ),
                            permissionTile(
                              key: 'read_stats',
                              title: S.of(context).permReadStats,
                              description: S.of(context).permReadStatsDesc,
                              icon: CupertinoIcons.chart_bar,
                            ),
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                S.of(context).permWrite,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.4,
                                  color: theme.hintColor,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            permissionTile(
                              key: 'write_goals',
                              title: S.of(context).permWriteGoals,
                              description: S.of(context).permWriteGoalsDesc,
                              icon: CupertinoIcons.pencil_outline,
                            ),
                            permissionTile(
                              key: 'write_tasks',
                              title: S.of(context).permWriteTasks,
                              description: S.of(context).permWriteTasksDesc,
                              icon: CupertinoIcons.square_list,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: WaveDialogButton(
                            label: S.of(context).ot,
                            height: 44,
                            onPressed: () => Navigator.pop(dialogContext),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: WaveDialogButton(
                            label: S.of(context).pro,
                            height: 44,
                            filled: true,
                            color: primary,
                            onPressed: () {
                              Navigator.pop(dialogContext, selected);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
  Future<void> _generateApiKey() async {
    if (_isLoading) return;

    final permissions = await _showPermissionsDialog();

    if (permissions == null || !mounted) return;

    setState(() => _isLoading = true);

    try {
      final response = await Supabase.instance.client.functions.invoke(
        'wave-connect-key',
        method: HttpMethod.post,
        body: {
          'permissions': permissions,
        },
      );

      if (response.status != 200) {
        throw Exception('Failed to generate API key: ${response.data}');
      }

      final data = response.data;
      final apiKey = data['api_key'] as String?;

      if (apiKey == null) {
        throw Exception('API key not received');
      }

      await _storage.write(
        key: _storageKey,
        value: apiKey,
      );

      if (!mounted) return;

      setState(() {
        _apiKey = apiKey;
        _permissions = permissions;
        _isVisible = false;
      });

      await Clipboard.setData(
        ClipboardData(text: apiKey),
      );

      if (!mounted) return;

      final dialogTheme = Theme.of(context);
      final dialogDark = dialogTheme.brightness == Brightness.dark;
      final dialogPrimary = dialogTheme.colorScheme.primary;

      showDialog(
        context: context,
        builder: (dialogContext) => Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 28),
          backgroundColor: dialogTheme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.green.withOpacity(dialogDark ? 0.22 : 0.14),
                  ),
                  child: const Icon(
                    CupertinoIcons.checkmark_alt,
                    color: Colors.green,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  S.of(context).apiKeyReady,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: dialogTheme.textTheme.bodyMedium?.color,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  S.of(context).apiKeyReadyDesc,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: dialogTheme.hintColor,
                  ),
                ),
                const SizedBox(height: 18),
                WaveDialogButton(
                  label: S.of(context).done,
                  height: 44,
                  filled: true,
                  color: dialogPrimary,
                  onPressed: () => Navigator.pop(dialogContext),
                ),
              ],
            ),
          ),
        ),
      );
    } catch (e) {
      debugPrint('WAVE API generation error: $e');

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(S.of(context).apiKeyFail),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
  Future<void> _copyApiKey() async {
    if (_apiKey == null) return;

    await Clipboard.setData(
      ClipboardData(text: _apiKey!),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).skop),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Future<void> _copyAiSetup() async {
    if (_apiKey == null) return;

    final endpoint =
        '${Supabase.instance.client.rest.url.replaceFirst(RegExp(r'/rest/v1/?$'), '')}/functions/v1/wave-connect';

    const openApiUrl =
        'https://waves-company.github.io/wave-api/openapi.yaml';

    final setup = '''
  WAVE CONNECT — AI INTEGRATION

  You are connecting to the user's WAVE account.

  FIRST: check whether you can send real HTTP requests (tools / actions /
  MCP). If you cannot, do NOT guess and do NOT pretend. Tell the user:
  "I can't call APIs in this chat. Use ChatGPT Custom GPT with Actions,
  or Claude Desktop / Cursor with MCP (see WAVE → wave API)."

  API ENDPOINT:
  $endpoint

  OPENAPI SPECIFICATION:
  $openApiUrl

  API KEY:
  $_apiKey

  AUTHENTICATION:
  Send the API key in the x-wave-api-key header.

  METHOD:
  POST

  CONTENT-TYPE:
  application/json

  INTEGRATION INSTRUCTIONS:

  1. Read the OpenAPI specification and use it to understand the available actions.
  2. Connect to the API endpoint using HTTP POST.
  3. Include the x-wave-api-key header in every request.
  4. Use actual API calls to interact with WAVE.
  5. Never pretend that an action was completed without receiving confirmation from WAVE.

  IMPORTANT RULES:

  - Before editing or deleting an item, retrieve its current data.
  - Never invent IDs.
  - For regular and money goals, use the item's "id" from the read response as "goalId".
  - For goal tasks, use the item's "id" as "taskId" and its "goalId" as "goalId".
  - For planner tasks, use the item's "id" as "taskId".
  - Dates accept ISO 8601 or DD.MM.YYYY.
  - Time format is HH:mm.
  - Importance values: low, medium, high.
  - If you receive APP_NOT_ACTIVE, ask the user to open the WAVE app.
  - If you receive PERMISSION_DENIED, explain that the required permission is disabled.

  AVAILABLE ACTIONS:

  READ:
  - get_goals
  - get_money_goals
  - get_tasks
  - get_planner_tasks
  - get_stats

  GOALS:
  - create_goal
  - edit_goal
  - delete_goal
  - pin_goal

  MONEY GOALS:
  - create_money_goal
  - edit_money_goal
  - delete_money_goal

  GOAL TASKS:
  - create_task
  - edit_task
  - toggle_task_completion
  - delete_task

  PLANNER:
  - create_planner_task
  - edit_planner_task
  - duplicate_planner_task
  - toggle_planner_task_completion
  - delete_planner_task

  EXAMPLE REQUEST:

  {
    "action": "get_goals",
    "args": {}
  }

  BATCH REQUEST:

  {
    "actions": [
      {"action": "get_goals", "args": {}},
      {"action": "get_stats", "args": {}}
    ]
  }

  The WAVE application must be open and active to process commands.
  Respect the permissions assigned to this API key.
  Never expose the API key to other users.

  LOCAL AI CLIENTS (Claude Desktop, Cursor, and other MCP hosts):
  Prefer "Copy MCP config" in WAVE. The host starts the MCP server automatically via uvx.
  ChatGPT in the browser: use "Copy ChatGPT Actions setup" in WAVE (Custom GPT -> Actions).
  Plain website chats without MCP/Actions cannot call this API.
  ''';

    await Clipboard.setData(ClipboardData(text: setup));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).aiSetupCopied),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Future<void> _copyChatGptSetup() async {
    if (_apiKey == null) return;

    const openApiUrl =
        'https://waves-company.github.io/wave-api/openapi.yaml';

    final setup = '''
WAVE CONNECT — CHATGPT (browser / app) via Custom GPT Actions

1) chatgpt.com -> Explore GPTs -> Create -> Configure.
2) Scroll to Actions -> Create new action.
3) Import from URL:
   $openApiUrl
4) Authentication -> API Key -> Auth Type: Custom
   Custom Header Name: x-wave-api-key
   API Key: $_apiKey
5) Save the GPT (only me) and open it.
6) Keep WAVE open and active, then ask: "show my WAVE goals"

Never share this text (it contains your API key).
''';

    await Clipboard.setData(ClipboardData(text: setup));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).chatgptSetupCopied),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Future<void> _copyCliSetup() async {
    if (_apiKey == null) return;

    final setup = '''
WAVE CONNECT — Claude Code / Codex CLI / other terminal AI clients

Install uv once:
  curl -LsSf https://astral.sh/uv/install.sh | sh

Claude Code (run in terminal):
  claude mcp add wave-connect --env WAVE_API_KEY=$_apiKey -- uvx --from "git+https://github.com/WAVES-Company/wave-api.git#subdirectory=mcp" wave-connect-mcp

Codex CLI (~/.codex/config.toml):
  [mcp_servers.wave-connect]
  command = "uvx"
  args = ["--from", "git+https://github.com/WAVES-Company/wave-api.git#subdirectory=mcp", "wave-connect-mcp"]
  env = { WAVE_API_KEY = "$_apiKey" }

Then restart the client, keep WAVE open and active, and ask: "show my WAVE goals"
Never share this text (it contains your API key).
''';

    await Clipboard.setData(ClipboardData(text: setup));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).cliSetupCopied),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Future<void> _copyMcpConfig() async {
    if (_apiKey == null) return;

    final setup = '''
WAVE CONNECT — MCP CONFIG (Claude Desktop / Cursor / local AI)

1) Install uv once on the computer:
   curl -LsSf https://astral.sh/uv/install.sh | sh

2) Paste this into the MCP config file (merge with existing mcpServers if needed):

Claude Desktop:
  macOS: ~/Library/Application Support/Claude/claude_desktop_config.json
  Windows: %APPDATA%\\Claude\\claude_desktop_config.json
  Linux: ~/.config/Claude/claude_desktop_config.json

Cursor: .cursor/mcp.json or Settings → MCP

{
  "mcpServers": {
    "wave-connect": {
      "command": "uvx",
      "args": [
        "--from",
        "git+https://github.com/WAVES-Company/wave-api.git#subdirectory=mcp",
        "wave-connect-mcp"
      ],
      "env": {
        "WAVE_API_KEY": "$_apiKey"
      }
    }
  }
}

3) Fully quit and reopen the AI app.
4) Keep WAVE open and active.
5) Ask: "show my WAVE goals"

The AI client starts the MCP server itself — you do not run it manually.
Never share this config (it contains your API key).
''';

    await Clipboard.setData(ClipboardData(text: setup));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).mcpConfigCopied),
        duration: Duration(seconds: 2),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),

            Center(
              child: Text(
                S.of(context).waveApi,
                style: const TextStyle(
                  fontFamily: 'Nunito',
                  fontVariations: [
                    FontVariation('wdth', 115),
                    FontVariation('wght', 750),
                  ],
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 80),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withOpacity(0.06)
                      : Colors.black.withOpacity(0.04),
                ),
                boxShadow: [
                  BoxShadow(
                    color: theme.shadowColor,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: theme.colorScheme.primary
                              .withOpacity(isDark ? 0.22 : 0.12),
                        ),
                        child: Icon(
                          CupertinoIcons.link,
                          size: 18,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).waveApi,
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                color: theme.textTheme.bodyMedium?.color,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              S.of(context).waveApiSubtitle,
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.hintColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(999),
                          color: _apiKey == null
                              ? (isDark
                                  ? Colors.white.withOpacity(0.06)
                                  : Colors.black.withOpacity(0.05))
                              : Colors.green.withOpacity(
                                  isDark ? 0.22 : 0.14,
                                ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _apiKey == null
                                    ? theme.hintColor
                                    : Colors.green,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _apiKey == null ? S.of(context).apiStatusOff : S.of(context).apiStatusActive,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: _apiKey == null
                                    ? theme.hintColor
                                    : (isDark
                                        ? Colors.greenAccent.shade200
                                        : Colors.green.shade700),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Text(
                    S.of(context).personalApiKey,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: theme.textTheme.bodyMedium?.color,
                    ),
                  ),
                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withOpacity(0.05)
                          : Colors.black.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isDark
                            ? Colors.white.withOpacity(0.07)
                            : Colors.black.withOpacity(0.05),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _apiKey == null
                                ? S.of(context).noApiKeyYet
                                : _isVisible
                                    ? _apiKey!
                                    : 'wave_sk_••••••••••••••••',
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontFamily: 'monospace',
                              letterSpacing: 0.2,
                              color: _apiKey == null
                                  ? theme.hintColor
                                  : theme.textTheme.bodyMedium?.color,
                            ),
                          ),
                        ),
                        if (_apiKey != null) ...[
                          const SizedBox(width: 4),
                          _KeyActionButton(
                            icon: _isVisible
                                ? CupertinoIcons.eye_slash
                                : CupertinoIcons.eye,
                            onTap: () {
                              setState(() {
                                _isVisible = !_isVisible;
                              });
                            },
                          ),
                          const SizedBox(width: 4),
                          _KeyActionButton(
                            icon: CupertinoIcons.doc_on_doc,
                            onTap: _copyApiKey,
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  WaveDialogButton(
                    label: _apiKey == null
                        ? S.of(context).generateApiKey
                        : S.of(context).regenerateApiKey,
                    height: 46,
                    filled: true,
                    onPressed: _isLoading ? null : _generateApiKey,
                    child: _isLoading
                        ? CupertinoActivityIndicator(
                            color: _onColor(theme.colorScheme.primary),
                          )
                        : null,
                  ),

                  if (_apiKey != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      S.of(context).shareWithAi,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: theme.hintColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _SecondaryActionButton(
                      icon: CupertinoIcons.desktopcomputer,
                      label: S.of(context).copyMcpConfig,
                      hint: S.of(context).copyMcpHint,
                      isDark: isDark,
                      onPressed: _copyMcpConfig,
                    ),
                    const SizedBox(height: 8),
                    _SecondaryActionButton(
                      icon: CupertinoIcons.command,
                      label: S.of(context).copyCliSetup,
                      hint: S.of(context).copyCliHint,
                      isDark: isDark,
                      onPressed: _copyCliSetup,
                    ),
                    const SizedBox(height: 8),
                    _SecondaryActionButton(
                      icon: CupertinoIcons.globe,
                      label: S.of(context).copyChatgptSetup,
                      hint: S.of(context).copyChatgptHint,
                      isDark: isDark,
                      onPressed: _copyChatGptSetup,
                    ),
                    const SizedBox(height: 8),
                    _SecondaryActionButton(
                      icon: CupertinoIcons.doc_on_doc,
                      label: S.of(context).copyAiSetup,
                      hint: S.of(context).copyAiHint,
                      isDark: isDark,
                      onPressed: _copyAiSetup,
                    ),
                  ],

                  const SizedBox(height: 14),
                  Text(
                    S.of(context).apiKeyPrivacy,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.4,
                      color: theme.hintColor,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 35),
              child: Text(
                S.of(context).apiFooter,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: theme.hintColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KeyActionButton extends StatelessWidget {
  const _KeyActionButton({
    required this.icon,
    required this.onTap,
  });

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Ink(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: isDark
                ? Colors.white.withOpacity(0.06)
                : Colors.black.withOpacity(0.04),
          ),
          child: Icon(
            icon,
            size: 16,
            color: theme.hintColor,
          ),
        ),
      ),
    );
  }
}

class _SecondaryActionButton extends StatelessWidget {
  const _SecondaryActionButton({
    required this.icon,
    required this.label,
    required this.hint,
    required this.isDark,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final String hint;
  final bool isDark;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return WaveDialogButton(
      label: label,
      height: 54,
      onPressed: onPressed,
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: isDark
                  ? Colors.white.withOpacity(0.08)
                  : Colors.black.withOpacity(0.05),
            ),
            child: Icon(
              icon,
              size: 16,
              color: theme.textTheme.bodyMedium?.color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: theme.textTheme.bodyMedium?.color,
                    ),
                  ),
                  Text(
                    hint,
                    style: TextStyle(
                      fontSize: 11,
                      color: theme.hintColor,
                    ),
                  ),
                ],
              ),
            ),
          Icon(
            CupertinoIcons.doc_on_clipboard,
            size: 16,
            color: theme.hintColor,
          ),
        ],
      ),
    );
  }
}

// this code was written by WAVES