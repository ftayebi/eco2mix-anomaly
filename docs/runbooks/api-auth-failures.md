# ApiAuthFailuresSpike (warning)

**Means:** more than 20 requests with a missing (401) or wrong (403) `X-API-Key` in 10 minutes.

**Likely causes:** a client still uses an old key after a rotation; someone is guessing keys. Nginx already rate-limits (429), so a guesser is slow, not stopped.

**Check**
```bash
docker compose logs nginx --since 15m | grep '" 40[13] '
```
Look at the client IPs and the user agent.

**Fix**
- Known client with an old key: give it the current key.
- Unknown source or a key that may have leaked: rotate the key: new `API_KEY` in `.env` (`openssl rand -hex 32`), then `docker compose up -d api`, then update the real clients.
