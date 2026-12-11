package com.hynextai.controller;

import com.hynextai.service.ChatService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Controller
public class ChatController {
    private final ChatService chatService;

    public ChatController(ChatService chatService) {
        this.chatService = chatService;
    }

    @GetMapping("/")
    public String dashboard() {
        return "dashboard";
    }

    @PostMapping("/prompt-text")
    @ResponseBody
    public ResponseEntity<Map<String, String>> promptText(@RequestBody Map<String, String> request) {
        String prompt = request.get("prompt");
        if (prompt == null || prompt.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "Please enter a message."));
        }
        try {
            return ResponseEntity.ok(Map.of("reply", chatService.generateReply(prompt.trim())));
        } catch (Exception ex) {
            return ResponseEntity.status(HttpStatus.SERVICE_UNAVAILABLE)
                    .body(Map.of("error", "Could not connect to the local AI model. Check that Ollama is running and the model is downloaded."));
        }
    }
}
