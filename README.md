# Inbox Triage Agent

A Claude Code agent that classifies unread Gmail messages into 
6 categories, applies labels, and drafts replies for the ones 
that need attention. Runs unattended on a schedule.

**Built with:** Claude Code, Gmail MCP, CLAUDE.md conventions.

[▶ Watch 60-second demo](https://www.loom.com/share/YOUR_LOOM_ID)

## Why this exists

Founders spend 30+ minutes a day triaging email. Most of it isn't 
hard — it's just tedious. This agent handles the boring 80% so 
the human can focus on the 20% that needs judgment.

Key design decisions:
- **Drafts only, never sends.** The user always reviews before anything goes out.
- **CLAUDE.md is the only thing clients edit.** No code changes per deployment.
- **Labels-based, not folder-based.** Reversible if classification is wrong.

## Setup

### Requirements
- Node.js 20+
- A Gmail account
- Claude Code installed (`npm install -g @anthropic-ai/claude-code`)

### Steps
1. Clone this repo.
2. Install Gmail MCP and authenticate:
   ```bash
   npx @gongrzhe/server-gmail-autoauth-mcp auth
   ```
3. Edit the `User Config` section of `CLAUDE.md` with your details.
4. Run once interactively to verify:
   ```
   claude
   ```
   > Run the inbox triage as defined in CLAUDE.md

5. For unattended operation, add `./run.sh` to cron.

## Customization

All behavior is defined in `CLAUDE.md`. Edit it to:
- Change category definitions
- Adjust tone rules for drafts  
- Add/remove categories
- Whitelist specific senders or domains

No code changes required.

## Limitations & Honest Tradeoffs

- Single-account only. For multi-inbox setups, run separate instances.
- Classification accuracy ~85% on typical inboxes. Review before trusting drafts.
- Cost: ~$0.01–0.03 per email processed depending on length.
- Not designed for Outlook/Exchange — would need a different MCP server.

## Roadmap (if extended for a paying client)

- [ ] Per-sender memory ("how did the user respond to similar emails before")
- [ ] Slack notifications for hot-leads
- [ ] Weekly summary digest
- [ ] HubSpot sync for hot-lead category
