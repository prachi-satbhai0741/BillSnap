# Security Policy

## Supported Versions

The following versions of BillSnap are currently receiving security updates:

| Version | Supported |
|---|---|
| v1.0.x (current) | Yes |
| Earlier versions | No |

---

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public GitHub issues.** Public disclosure before a fix is available puts all users at risk.

To report a vulnerability, open a [GitHub Security Advisory](https://github.com/prachi-satbhai0741/BillSnap/security/advisories/new) on the repository. This keeps the report private until it is resolved.

Include as much of the following as you can:

- A description of the vulnerability and where it exists in the codebase
- The potential impact (data exposure, authentication bypass, etc.)
- Steps to reproduce the issue
- Any proof-of-concept code, if applicable

---

## What to Expect

- You will receive an acknowledgment within 72 hours of submitting a report
- The maintainer will investigate and provide an estimated timeline for a fix
- Once a fix is released, the vulnerability will be disclosed publicly with credit to the reporter (unless you prefer to remain anonymous)

---

## Scope

This policy covers the BillSnap Flutter application and Node.js backend. It does not cover third-party dependencies — please report those directly to the relevant package maintainers.

---

## Known Security Considerations for Self-Hosters

If you are running the BillSnap backend on your own server, note the following:

- Change `JWT_SECRET` in `.env` to a long, randomly generated string before deployment. Never use the placeholder value.
- Do not expose port `5432` (PostgreSQL) to the public internet. It should only be accessible within the Docker network.
- Set `NODE_ENV=production` in your production `.env` to disable debug error messages.
- Use HTTPS in production. The Docker setup does not include TLS termination by default — use a reverse proxy such as Nginx or Caddy in front of the API.
- Rotate JWT secrets periodically and invalidate existing sessions when you do.
