FROM n8nio/n8n:latest

# Set environment variables for Railway
ENV N8N_PORT=${PORT:-5678}
ENV N8N_PROTOCOL=https
ENV GENERIC_TIMEZONE=Asia/Colombo
ENV N8N_SECURE_COOKIE=false

# Railway assigns a dynamic port via $PORT
EXPOSE ${PORT:-5678}

# Use Railway's PORT environment variable
CMD ["sh", "-c", "n8n start --tunnel"]
