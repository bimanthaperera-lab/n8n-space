# n8n on Railway 🚀

Deploy [n8n](https://n8n.io) workflow automation tool on [Railway](https://railway.app).

## Quick Deploy

1. Fork this repo
2. Go to [Railway](https://railway.app) → New Project → Deploy from GitHub Repo
3. Select this repository
4. Add the following environment variables in Railway dashboard:

| Variable | Description | Example |
|----------|-------------|---------|
| `N8N_BASIC_AUTH_ACTIVE` | Enable basic auth | `true` |
| `N8N_BASIC_AUTH_USER` | Auth username | `admin` |
| `N8N_BASIC_AUTH_PASSWORD` | Auth password | `your-password` |
| `N8N_ENCRYPTION_KEY` | Encryption key for credentials | `your-secret-key` |
| `WEBHOOK_URL` | Your Railway public URL | `https://your-app.up.railway.app/` |

5. Deploy! 🎉

## Environment Variables (Optional)

| Variable | Default | Description |
|----------|---------|-------------|
| `GENERIC_TIMEZONE` | `Asia/Colombo` | Timezone for n8n |
| `N8N_PROTOCOL` | `https` | Protocol |
| `DB_TYPE` | `sqlite` | Database type (sqlite/postgresdb) |

## Using PostgreSQL (Recommended for Production)

Add a PostgreSQL plugin in Railway and set:

```
DB_TYPE=postgresdb
DB_POSTGRESDB_HOST=<from railway>
DB_POSTGRESDB_PORT=<from railway>
DB_POSTGRESDB_DATABASE=<from railway>
DB_POSTGRESDB_USER=<from railway>
DB_POSTGRESDB_PASSWORD=<from railway>
```

## License

MIT
