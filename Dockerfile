FROM n8nio/n8n:latest

USER root

# Set environment variables
ENV GENERIC_TIMEZONE=Asia/Colombo
ENV N8N_SECURE_COOKIE=false
ENV N8N_DIAGNOSTICS_ENABLED=false

# Ensure proper permissions
RUN mkdir -p /home/node/.n8n && chown -R node:node /home/node/.n8n

USER node

# Map Railway's PORT to N8N_PORT at runtime using shell
ENTRYPOINT []
CMD ["sh", "-c", "export N8N_PORT=${PORT:-5678} && echo \"Starting n8n on port $N8N_PORT\" && n8n start"]
