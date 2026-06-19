FROM n8nio/n8n:latest

USER root

# Set environment variables for Railway
ENV N8N_PROTOCOL=https
ENV GENERIC_TIMEZONE=Asia/Colombo
ENV N8N_SECURE_COOKIE=false

# Ensure proper permissions for n8n data
RUN mkdir -p /home/node/.n8n && chown -R node:node /home/node/.n8n

USER node

# Railway injects PORT at runtime. n8n must listen on that port.
# Using shell form so $PORT resolves at container start
CMD sh -c "n8n start --port=${PORT:-5678}"
