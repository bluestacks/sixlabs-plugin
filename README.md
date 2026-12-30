# 6labs plugin for Claude

Ask Claude about mobile games and get answers from 6labs research, with the source and how strong the evidence is. 4X and strategy games are covered in depth. Other genres get general mobile numbers and published articles.

## Add it

You need Claude Code 2.1.292 or later, and a 6labs account.

1. Sign in to 6labs Studio and open "Add 6labs to your AI".
2. Copy the install message and paste it into Claude Code. Your auth code is already in it.
3. Type `/reload-plugins` when Claude asks you to.

The message has Claude run this command, with your code in it:

    claude plugin install sixlabs --marketplace bluestacks/sixlabs-plugin --config auth_code=<code>

**Your access lasts up to 7 days from when you signed in.** The page shows the date. To renew it, or to use another 6labs account, sign in there and paste its install message. Then type `/reload-plugins` and carry on in the same chat. You don't need to uninstall anything. If the old code is still used after that, start a new chat. You always need to in auto mode, and on Windows without Git Bash.

**Don't share the install message or your auth code.** Until it expires, anyone who has it can sign in to 6labs as you. If it leaks, write to info@6labs.ai.

## Try it

- "I'm making a 4X game. What day 1 retention should I aim for?"
- "When should I open the world map?"
- Type `/sixlabs:start` to choose who you need:
  - **Genre analyst:** ask about retention, pricing, live events and what top games do.
  - **AI player:** opens 6labs, where you upload your Android build and watch an AI player play it.

## What is sent to 6labs

When Claude looks something up, it sends search words for your question and your auth code to the 6labs server. The rest of your chat and your files are not sent. 6labs records the search words, your account's id and which results came back, so your searches are linked to your account. Your auth code is not kept with them. If you change your code, it also shows in the details of 6labs steps in chats that were already open. We keep these records for up to 90 days, and use them to improve the research and to run the service. Leave out anything confidential.

The AI player is separate: Claude only opens the 6labs upload page. The link it opens has your auth code in it, to sign you in. The page removes the code from the address right away, but it can still be seen in the details of that step in the chat, and your browser's history may keep it. You upload the build there yourself, and Claude never reads or sends it.

## What this version does not do

It can't look at your own players or remember your game. The AI player runs on 6labs, not in this chat, so Claude can't see its runs.
