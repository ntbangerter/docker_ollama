FROM ollama/ollama:latest

COPY startup.sh /startup.sh
RUN chmod +x /startup.sh

EXPOSE 11434

ENTRYPOINT "/startup.sh"