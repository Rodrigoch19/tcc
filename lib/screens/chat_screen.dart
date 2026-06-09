import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isLoading = false;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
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

  Future<void> _sendMessage() async {
    final userMessage = _messageController.text.trim();
    if (userMessage.isEmpty || _isLoading) return;

    // 1. Adiciona a mensagem do usuário na tela
    setState(() {
      _messages.add({
        'text': userMessage,
        'isUser': true,
      });
      _messageController.clear();
      _isLoading = true; // Ativa o indicador de "digitando..."
    });

    _scrollToBottom();

    // 2. Simula um pequeno atraso de 1 segundo para parecer um bot real processando
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    // 3. Busca a resposta baseada nas palavras-chave locais
    final botResponse = _getBotResponse(userMessage);

    setState(() {
      _messages.add({
        'text': botResponse,
        'isUser': false,
      });
      _isLoading = false; // Desativa o carregamento
    });

    _scrollToBottom();
  }

 /// SISTEMA DE PALAVRAS-CHAVE LOCAL 
  String _getBotResponse(String userMessage) {
    final text = userMessage.toLowerCase();

    // 1. Palavras-chave: Assalto / Roubo / Furto
    if (text.contains('assalto') || text.contains('roubo') || text.contains('furto')) {
      return '🚨 ORIENTAÇÃO PARA ASSALTO:\n\n'
          '1. Mantenha a calma e não reaja ou faça movimentos bruscos.\n'
          '2. Assim que o suspeito se afastar, vá para um local seguro e movimentado.\n'
          '3. Ligue imediatamente para a Polícia Militar (190).\n'
          '4. Abra o mapa do SafeNeighbor e registre o alerta para avisar seus vizinhos.';
    }

    // 2. Palavras-chave: Fogo / Incêndio
    if (text.contains('fogo') || text.contains('incendio') || text.contains('incêndio')) {
      return '🔥 ORIENTAÇÃO PARA INCÊNDIO:\n\n'
          '1. Saia imediatamente do imóvel ou afaste-se da área de risco.\n'
          '2. Não tente salvar objetos se isso colocar sua vida em risco.\n'
          '3. Ligue imediatamente para os Bombeiros (193).\n'
          '4. Se houver muita fumaça, mantenha-se abaixado, próximo ao chão, onde o ar é mais limpo.';
    }

    // 3. Palavras-chave: Acidente / Batida / Atropelamento
    if (text.contains('acidente') || text.contains('batida') || text.contains('atropelou')) {
      return '🚑 ORIENTAÇÃO PARA ACIDENTES:\n\n'
          '1. Não movimente as vítimas de forma alguma para evitar agravamento das lesões.\n'
          '2. Se estiver de carro, sinalize a pista com o triângulo a uma distância segura.\n'
          '3. Ligue para o SAMU (192) ou Bombeiros (193).\n'
          '4. Informe o endereço exato e pontos de referência para agilizar o socorro.';
    }

    // 4. NOVO -> Palavras-chave: Navegação / Como usar o app / Funcionalidades
    if (text.contains('como usar') || text.contains('funciona') || text.contains('navegar') || 
        text.contains('tutorial') || text.contains('ajuda no app') || text.contains('mapa')) {
      return '📱 GUIA DE NAVEGAÇÃO DO SAFENEIGHBOR:\n\n'
          '• Ver Alertas: Na tela principal, use o nosso Mapa Interativo para visualizar incidentes relatados em tempo real na sua região.\n'
          '• Criar Alerta: Viu algo suspeito? Toque no botão de "+" no canto do mapa, selecione a categoria (assalto, incêndio, etc.) e publique.\n'
          '• Notificações: No seu Perfil, você pode ativar alertas por proximidade para ser avisado se algo acontecer perto de você.\n'
          '• Comunidade: Você também pode comentar nos alertas de vizinhos para atualizar o status da ocorrência.';
    }

    // 5. Palavras-chave: Socorro / Ajuda Geral / Perigo
    if (text.contains('socorro') || text.contains('ajuda') || text.contains('perigo')) {
      return '⚠️ ALERTA DE RISCO IMEDIATO:\n\n'
          'Se você está se sentindo ameaçado ou em perigo agora:\n'
          '• Procure abrigo em um comércio aberto ou delegacia próxima.\n'
          '• Ligue para o 190 (Polícia).\n'
          '• Avise um familiar ou vizinho de confiança enviando sua localização atual.';
    }

    // 6. NOVO -> Palavras-chave: Conversa / Feedback / Quem é você
    if (text.contains('tudo bem') || text.contains('como vai') || text.contains('quem é você') || 
        text.contains('quem e voce') || text.contains('o que voce faz') || text.contains('obrigado') || text.contains('vlw')) {
      
      if (text.contains('obrigado') || text.contains('vlw')) {
        return 'Por nada! Estou aqui para ajudar. Fique seguro(a)! 🛡️';
      }
      
      return '🤖 CONVERSANDO COM O BOT:\n\n'
          'Eu vou muito bem, obrigado por perguntar! 😊\n\n'
          'Eu sou o assistente virtual do SafeNeighbor. Minha função principal é te dar orientações rápidas de proteção e te ensinar a usar as ferramentas do nosso aplicativo.\n\n'
          'Como posso te ajudar agora?';
    }

    // 7. Saudações comuns: Oi / Olá / Bom dia
    if (text.contains('oi') || text.contains('olá') || text.contains('bom dia') || text.contains('boa tarde') || text.contains('boa noite')) {
      return 'Olá! Sou o assistente virtual do SafeNeighbor. 🛡️\n\n'
          'Posso te ajudar com dicas de segurança ou navegação. Tente digitar:\n'
          '👉 "como usar" para um tutorial do app.\n'
          '👉 "assalto", "incêndio" ou "acidente" para guias de emergência.';
    }

    // Resposta Padrão (Fallback) caso nenhuma palavra-chave seja encontrada
    return 'Entendi. Eu sou um assistente focado em guias rápidos de segurança pública e suporte do app.\n\n'
        'Se você estiver passando por uma emergência real, ligue diretamente para as autoridades:\n'
        '📞 Polícia: 190\n'
        '🚑 SAMU: 192\n'
        '🚒 Bombeiros: 193';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat de Dúvidas'),
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        backgroundColor: const Color(0xFF1E3A8A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1E3A8A),
              Color(0xFF0F172A),
            ],
          ),
        ),
        child: Column(
          children: [
            /// LISTA DE MENSAGENS
            Expanded(
              child: _messages.isEmpty
                  ? const Center(
                      child: Text(
                        'Envie uma mensagem (ex: "assalto", "incêndio") para testar',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.all(16),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final message = _messages[index];
                        final String messageText = message['text'] as String? ?? '';
                        final bool isUserMessage = message['isUser'] as bool? ?? false;

                        return _buildMessageBubble(
                          messageText,
                          isUserMessage,
                        );
                      },
                    ),
            ),

            /// SINALIZADOR DE "DIGITANDO" (UX ENHANCEMENT)
            if (_isLoading)
              const Padding(
                padding: EdgeInsets.only(left: 20, bottom: 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white54,
                      ),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'SafeNeighbor está digitando...',
                      style: TextStyle(color: Colors.white54, fontSize: 13),
                    )
                  ],
                ),
              ),

            /// CAMPO DE TEXTO DO CHAT
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                border: Border(
                  top: BorderSide(
                    color: Colors.white.withOpacity(0.1),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Digite sua mensagem...',
                        hintStyle: const TextStyle(
                          color: Colors.white54,
                        ),
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.1),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: _isLoading
                          ? const Color(0xFF94A3B8)
                          : const Color(0xFF3B82F6),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.send,
                        color: Colors.white,
                      ),
                      onPressed: _isLoading ? null : _sendMessage,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// COMPONENTE DA BOLHA DE TEXTO
  Widget _buildMessageBubble(String text, bool isUser) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser)
            Container(
              margin: const EdgeInsets.only(right: 8),
              child: const CircleAvatar(
                backgroundColor: Color(0xFF3B82F6),
                radius: 16,
                child: Icon(
                  Icons.shield_outlined, // Ícone de escudo combinando com o SafeNeighbor
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: isUser ? const Color(0xFF3B82F6) : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isUser ? 16 : 0),
                  bottomRight: Radius.circular(isUser ? 0 : 16),
                ),
              ),
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.3,
                ),
              ),
            ),
          ),
          if (isUser)
            Container(
              margin: const EdgeInsets.only(left: 8),
              child: const CircleAvatar(
                backgroundColor: Color(0xFF1E3A8A),
                radius: 16,
                child: Icon(
                  Icons.person,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}