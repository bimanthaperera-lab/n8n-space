FROM n8nio/n8n:latest

# Set environment variables for Railway
ENV N8N_PROTOCOL=https
ENV GENERIC_TIMEZONE=Asia/Colombo
ENV N8N_SECURE_COOKIE=false
ENV N8N_RUNNERS_ENABLED=true

# n8n needs to listen on Railway's dynamic PORT
# PORT is injected at runtime by Railway, so we use shell to resolve it
CMD ["sh", "-c", "export N8N_PORT=${PORT:-5678} && n8n start"]
