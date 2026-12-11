# HY NEXT AI — Spring Boot + Spring AI + JSP

This is a full runnable Java web project with a ChatGPT-style interface, JSP dashboard, external CSS/JavaScript, Spring MVC controller, service layer, and Spring AI `ChatClient`.

## No API key — uses a local model
This project connects to **Ollama running on your own computer**. It does not require an OpenAI API key or any cloud API credentials. It is not zero-setup: you must install Ollama and download a model once.

### 1. Requirements
- Java 17 or newer
- Maven 3.8+
- Ollama installed: https://ollama.com/download

### 2. Download a local model
Open a terminal and run:
```bash
ollama pull llama3.2:3b
```
Then make sure Ollama is running. Test:
```bash
ollama run llama3.2:3b
```
You can exit the model prompt after it responds.

### 3. Import and run in Eclipse
1. Extract this ZIP.
2. Eclipse → File → Import → Maven → Existing Maven Projects.
3. Browse to the extracted `HY-NEXT-AI-Final` folder.
4. Finish and wait for Maven dependencies to download.
5. Run `src/main/java/com/hynextai/HynextAiApplication.java` as Java Application.
6. Visit http://localhost:8080

Or run from the project folder:
```bash
mvn spring-boot:run
```

## Project structure
- `config/ChatConfig.java` — creates Spring AI ChatClient bean
- `controller/ChatController.java` — dashboard route and POST `/prompt-text`
- `service/ChatService.java` — calls the local model through ChatClient
- `WEB-INF/views/dashboard.jsp` — chat UI
- `static/css/style.css` — external styling
- `static/js/app.js` — fetch request and chat interactions

## Request format
POST `/prompt-text`, JSON:
```json
{"prompt":"Explain Java OOP with examples"}
```
Response:
```json
{"reply":"...model response..."}
```

## Change model
Update `spring.ai.ollama.chat.options.model` in `application.properties` to a model you have pulled locally.

## Troubleshooting
- If chat page does not load, confirm Spring Boot started on port 8080.
- If chat shows local model connection error, start Ollama and verify `ollama list` includes `llama3.2:3b`.
- If Maven cannot resolve dependencies, check internet access and run `mvn -U clean package`.
- If port 8080 is occupied, change `server.port` in `application.properties`.

## GitHub
```bash
git init
git add .
git commit -m "Build HY NEXT AI with Spring AI and local Ollama"
git branch -M main
git remote add origin YOUR_REPOSITORY_URL
git push -u origin main
```
Do not commit credentials or private data.
