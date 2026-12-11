package com.hynextai.service;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

@Service
public class ChatService {
    private final ChatClient chatClient;

    public ChatService(ChatClient chatClient) {
        this.chatClient = chatClient;
    }

    public String generateReply(String prompt) {
        return chatClient.prompt()
                .system("You are HY NEXT AI, a helpful, clear, friendly assistant. Answer accurately and structure longer answers with headings or lists when useful.")
                .user(prompt)
                .call()
                .content();
    }
}
