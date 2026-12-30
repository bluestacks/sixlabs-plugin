# 6labs plugin for Claude

Ask Claude about mobile games and get answers from 6labs research, with the source and how strong the evidence is. 4X and strategy games are covered in depth. Other genres get general mobile numbers and published articles.

## Add it

You need Claude Code 2.1.292 or later, and an auth code from 6labs. Paste this into Claude Code, with your code in place of `<code>`:

> Install the 6labs plugin for me. Run this command: `claude plugin install sixlabs --marketplace bluestacks/sixlabs-plugin --config auth_code=<code>`. Then tell me to type /reload-plugins.

Your code is yours alone: don't share it. If it leaks, ask 6labs for a new one.

## Try it

- "I'm making a 4X game. What day 1 retention should I aim for?"
- "When should I open the world map?"
- Type `6labs` or `/sixlabs:start` to choose what to do. Claude also asks once by itself, right after the install.

## What is sent to 6labs

When Claude looks something up, it sends search words for your question and your auth code to the 6labs server. The rest of your chat and your files are not sent. 6labs records the search words, the name of your code and which results came back, and keeps them for up to 90 days. We use them to improve the research and to run the service. Leave out anything confidential.

## What this version does not do

It can't test your game, look at your own players, or remember your game.
