<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>HY NEXT AI</title><link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="layout">
<aside class="sidebar">
  <a class="brand" href="/"><span class="logo">H</span><span>HY NEXT AI</span></a>
  <button class="new-chat" id="newChat">＋ <span>New chat</span></button>
  <div class="side-label">RECENT</div><div class="history" id="history"><div class="history-entry">New conversation</div></div>
  <div class="profile"><div class="avatar">HY</div><div><strong>HY NEXT AI</strong><small>Local AI assistant</small></div></div>
</aside>
<main class="main">
<header class="topbar"><button class="mobile-menu" id="menuBtn">☰</button><div class="top-title">HY NEXT AI <span class="model-tag">Llama 3.2 · Local</span></div><button class="clear-btn" id="clearChat">Clear chat</button></header>
<section class="conversation" id="conversation">
  <div class="welcome" id="welcome"><div class="hero-logo">H</div><p class="eyebrow">YOUR AI ASSISTANT</p><h1>What can I help you with?</h1><p class="sub">Ask anything. Your conversations run through a local AI model.</p>
  <div class="prompt-cards">
    <button class="prompt-card" data-prompt="Explain Java OOP concepts with examples."><b>Learn something</b><span>Explain Java OOP concepts</span></button>
    <button class="prompt-card" data-prompt="Help me debug a Spring Boot application."><b>Write and debug</b><span>Debug my Spring Boot app</span></button>
    <button class="prompt-card" data-prompt="Create a one-week interview preparation plan for a Java fresher."><b>Prepare for interviews</b><span>Make a Java interview plan</span></button>
    <button class="prompt-card" data-prompt="Give me a simple project idea using Java and MySQL."><b>Build a project</b><span>Suggest a Java project</span></button>
  </div></div>
  <div class="messages" id="messages"></div>
</section>
<form class="composer-wrap" id="chatForm"><div class="composer"><textarea id="prompt" rows="1" placeholder="Message HY NEXT AI..." autocomplete="off"></textarea><button class="send" id="sendBtn" type="submit" aria-label="Send message">➤</button></div><div class="hint">HY NEXT AI can make mistakes. Verify important information.</div></form>
</main></div>
<script src="/js/app.js"></script>
</body></html>
