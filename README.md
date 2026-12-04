# ADTREPRENEUR site

Plain HTML, no build step.

- `index.html`: client-facing page
- `apply.html`: the client form (served at `/apply`, linked from the "Apply for a pilot place" button)
- `brand/index.html`: team brand kit (served at `/brand`)
- `favicon.svg`, `vercel.json`

## Before you launch

1. The form button already points to `/apply`. When a client submits, WhatsApp opens with their answers ready to send to 0814 592 9196, so answers arrive as WhatsApp messages.
2. Your CAC name booking is done. Before buying a domain, also check that the domain and the Instagram, X, TikTok and WhatsApp handles are free.

## Deploy on Vercel (no coding needed)

1. Create a free account at vercel.com.
2. Put this folder in a GitHub repository (github.com, New repository, upload files).
3. On Vercel: Add New, Project, import the repository. Framework: Other. Leave build settings empty. Deploy.
4. Later: Project Settings, Domains, to add your own domain.

Quick alternative: install the Vercel CLI and run `vercel` inside this folder.

Note: the `/brand` page is public to anyone with the link. It has `noindex` so search engines skip it, but it is not password protected.
