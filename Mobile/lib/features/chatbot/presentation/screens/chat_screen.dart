/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../dependency_injection.dart';
import '../../data/models/chat_ui_models.dart';
import '../../data/models/llm_models.dart';
import '../../domain/chat_theme_config.dart';
import '../widgets/chat_history_drawer.dart';
import '../widgets/chat_input_bar.dart';
import '../widgets/chat_messages_list.dart';
import '../widgets/chat_top_section.dart';
import '../widgets/chat_welcome_view.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String topic;
  final String? conversationId;
  final VoidCallback onHome;
  final VoidCallback onLogout;
  final VoidCallback onBack;

  const ChatScreen({
    super.key,
    required this.topic,
    this.conversationId,
    required this.onHome,
    required this.onLogout,
    required this.onBack,
  });

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _msgController = TextEditingController();
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  final List<Conversation> _conversations = [];
  Conversation? _activeConversation;
  String? _serverConversationId;
  bool _isSending = false;
  bool _isLoading = false;
  String _searchQuery = '';

  late ChatThemeConfig _config;

  @override
  void initState() {
    super.initState();
    _config = ChatThemeConfig.fromType(widget.topic);
    _loadConversationsList();
    if (widget.conversationId != null) {
      _loadHistory(widget.conversationId!);
    }
  }

  @override
  void didUpdateWidget(covariant ChatScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.topic != oldWidget.topic) {
      setState(() {
        _config = ChatThemeConfig.fromType(widget.topic);
        _activeConversation = null;
        _serverConversationId = null;
      });
      _loadConversationsList();
    }
    if (widget.conversationId != oldWidget.conversationId) {
      if (widget.conversationId != null) {
        _loadHistory(widget.conversationId!);
      } else {
        setState(() {
          _activeConversation = null;
          _serverConversationId = null;
        });
      }
    }
  }

  @override
  void dispose() {
    _msgController.dispose();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _dismissKeyboard() {
    FocusManager.instance.primaryFocus?.unfocus();
    SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
  }

  void _openHistoryDrawer() {
    _dismissKeyboard();
    _scaffoldKey.currentState?.openDrawer();
  }

  void _openProfile() {
    _dismissKeyboard();
    context.push('/profile');
  }

  void _closeHistoryDrawer() => _scaffoldKey.currentState?.closeDrawer();

  void _newChat() {
    setState(() {
      _activeConversation = null;
      _serverConversationId = null;
    });
    _closeHistoryDrawer();
  }

  Future<void> _loadConversationsList() async {
    try {
      final llm = ref.read(llmCoreServiceProvider);
      final list = await llm.getConversations();
      final filtered = list.where((c) => c.moduleContext == widget.topic).toList();
      
      if (!mounted) return;
      setState(() {
        _conversations.clear();
        _conversations.addAll(filtered.map((c) => Conversation(
              id: c.id,
              title: c.title,
              messages: [],
              createdAt: c.createdAt,
            )));
      });
    } catch (e, s) {
      print("Agromind Chat: _loadConversationsList error: $e\n$s");
    }
  }

  Future<void> _loadHistory(String conversationId) async {
    setState(() {
      _isLoading = true;
      _serverConversationId = conversationId;
    });

    try {
      final llm = ref.read(llmCoreServiceProvider);
      final history = await llm.getConversationWithHistory(conversationId);
      
      final List<ChatMsg> msgs = [];
      for (final dto in history.messages) {
        if (dto.userMessage.isNotEmpty) {
          msgs.add(ChatMsg(
            id: '${dto.id}_user',
            content: dto.userMessage,
            isUser: true,
            time: dto.timestamp,
          ));
        }
        if (dto.botResponse.isNotEmpty) {
          msgs.add(ChatMsg(
            id: '${dto.id}_bot',
            content: dto.botResponse,
            isUser: false,
            time: dto.timestamp,
          ));
        }
      }

      if (!mounted) return;
      setState(() {
        _activeConversation = Conversation(
          id: history.conversationId,
          title: history.title,
          messages: msgs,
          createdAt: msgs.isNotEmpty ? msgs.first.time : DateTime.now(),
        );
      });
    } catch (e, s) {
      print("Agromind Chat: _loadHistory error: $e\n$s");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to load conversation history.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
        _scrollToBottom();
      }
    }
  }

  void _selectConversation(Conversation conv) {
    _closeHistoryDrawer();
    _loadHistory(conv.id);
  }

  Future<void> _deleteConversation(Conversation conv) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      builder: (ctx) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFF08180E),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.55),
                  blurRadius: 60,
                  offset: const Offset(0, 20),
                ),
              ],
            ),
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon badge
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: const Color(0xFFEF4444).withValues(alpha: 0.30),
                      width: 1.5,
                    ),
                  ),
                  child: const Icon(
                    Icons.warning_amber_rounded,
                    color: Color(0xFFEF4444),
                    size: 32,
                  ),
                ),
                const SizedBox(height: 20),
                // Title
                Text(
                  'Delete conversation?',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dmSans(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 10),
                // Body
                Text(
                  'This action cannot be undone.\nThe chat history will be permanently removed.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.dmSans(
                    color: Colors.white.withValues(alpha: 0.55),
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 28),
                // Buttons row
                Row(
                  children: [
                    // Cancel
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(ctx, false),
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.10),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Cancel',
                            style: GoogleFonts.dmSans(
                              color: Colors.white.withValues(alpha: 0.75),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    // Delete
                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(ctx, true),
                        child: Container(
                          height: 46,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFEF4444), Color(0xFFDC2626)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFEF4444).withValues(alpha: 0.40),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFEF4444).withValues(alpha: 0.28),
                                blurRadius: 16,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.delete_outline_rounded,
                                  color: Colors.white, size: 16),
                              const SizedBox(width: 6),
                              Text(
                                'Delete',
                                style: GoogleFonts.dmSans(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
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

    if (confirmed == true) {
      try {
        final llm = ref.read(llmCoreServiceProvider);
        await llm.deleteConversation(conv.id);
        
        setState(() {
          _conversations.removeWhere((c) => c.id == conv.id);
          if (_activeConversation?.id == conv.id) {
            _activeConversation = null;
            _serverConversationId = null;
          }
        });
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Conversation deleted successfully')),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to delete conversation.')),
          );
        }
      }
    }
  }

  Future<void> _sendMessage() async {
    final text = _msgController.text.trim();
    if (text.isEmpty || _isSending) return;

    _msgController.clear();

    final isNewChat = _activeConversation == null;
    if (isNewChat) {
      final tempConv = Conversation(
        id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
        title: text.length > 32 ? '${text.substring(0, 32)}...' : text,
        messages: [],
        createdAt: DateTime.now(),
      );
      setState(() {
        _activeConversation = tempConv;
      });
    }

    final userMsg = ChatMsg(
      id: 'u_${DateTime.now().millisecondsSinceEpoch}',
      content: text,
      isUser: true,
      time: DateTime.now(),
    );
    final typingMsg = ChatMsg(
      id: 'typing_${DateTime.now().millisecondsSinceEpoch}',
      content: '',
      isUser: false,
      time: DateTime.now(),
      isTyping: true,
    );

    setState(() {
      _activeConversation!.messages.add(userMsg);
      _activeConversation!.messages.add(typingMsg);
      _isSending = true;
    });
    _scrollToBottom();

    String response;
    try {
      final llm = ref.read(llmCoreServiceProvider);
      if (_serverConversationId == null) {
        final newServerConv = await llm.createConversation(
          moduleContext: widget.topic,
          title: _activeConversation!.title,
        );
        _serverConversationId = newServerConv.id;
        _loadConversationsList(); // refresh drawer list
      }

      final chat = await llm.sendMessage(
        SendMessageRequest(
          conversationId: _serverConversationId!,
          userMessage: text,
          moduleContext: widget.topic,
        ),
      );
      response = chat.botResponse;
    } catch (e, s) {
      print("Agromind Chat: _sendMessage error: $e\n$s");
      response =
          "I could not reach the assistant. Check that you are signed in and the Core + LLM APIs are running.";
    }

    if (!mounted) return;

    setState(() {
      _activeConversation!.messages.remove(typingMsg);
      _activeConversation!.messages.add(
        ChatMsg(
          id: 'b_${DateTime.now().millisecondsSinceEpoch}',
          content: response,
          isUser: false,
          time: DateTime.now(),
          animateTyping: true,
        ),
      );
      _isSending = false;
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  List<Conversation> get _filteredConversations {
    if (_searchQuery.isEmpty) return _conversations;
    return _conversations
        .where(
          (c) => c.title.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) widget.onBack();
      },
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: _config.bgColor,
        onDrawerChanged: (isOpened) {
          if (isOpened) _dismissKeyboard();
        },
        drawer: ChatHistoryDrawer(
          filteredConversations: _filteredConversations,
          activeConversation: _activeConversation,
          searchController: _searchController,
          onSearchChanged: (v) => setState(() => _searchQuery = v),
          onCloseHistoryDrawer: _closeHistoryDrawer,
          onNewChat: _newChat,
          onSelectConversation: _selectConversation,
          onDeleteConversation: _deleteConversation,
          onHome: widget.onHome,
          onLogout: widget.onLogout,
          onBackToModels: widget.onBack,
          config: _config,
        ),
        body: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: _dismissKeyboard,
          child: _config.persistentBgImage
              ? Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        _config.bgImage,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SafeArea(
                      child: Column(
                        children: [
                          ChatTopSection(
                            onOpenHistoryDrawer: _openHistoryDrawer,
                            onOpenProfile: _openProfile,
                            config: _config,
                          ),
                          Expanded(child: _buildBody()),
                          ChatInputBar(
                            msgController: _msgController,
                            onSendMessage: _sendMessage,
                            config: _config,
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              : SafeArea(
                  child: Column(
                    children: [
                      ChatTopSection(
                        onOpenHistoryDrawer: _openHistoryDrawer,
                        onOpenProfile: _openProfile,
                        config: _config,
                      ),
                      Expanded(child: _buildBody()),
                      ChatInputBar(
                        msgController: _msgController,
                        onSendMessage: _sendMessage,
                        config: _config,
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: _config.primaryColor,
        ),
      );
    }

    if (_activeConversation == null || _activeConversation!.messages.isEmpty) {
      return ChatWelcomeView(config: _config);
    }

    return ChatMessagesList(
      scrollController: _scrollController,
      messages: _activeConversation!.messages,
      config: _config,
    );
  }
}
