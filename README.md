# BrewBot

BrewBot is a voice and text ordering assistant for Bean & Brew, a made-up campus coffee shop. It's an animated coffee cup on the shop's website that takes your pickup order. You can talk to it, type to it or tap the answer buttons, and you can switch between them whenever you want.

We made it for our SOFE4850 User Experience Design project at Ontario Tech University (Fall 2026).

**Live site:** https://OmarA7860.github.io/brewbot/ (use Microsoft Edge or Google Chrome on a computer. Works best on Edge)

![BrewBot ordering page](docs/screenshots/main.png)

## What it does

- **Talk, type or tap.** Press Talk (or Ctrl + M) and speak, type and press Enter, or tap one of the answer buttons.
- **Takes several details at once.** "Two large iced oat lattes with vanilla" fills in five answers, and BrewBot only asks for the rest.
- **Understands normal sentences.** It copes with things like "put Sam as the name", "a shot of vanilla", "935" or "I wanna latte", and with small typos. It also answers price questions and "do you have..." questions, and if you ask for something not on the menu it tells you and suggests the closest drink.
- **Shows what it's doing.** The avatar's face changes when it's listening, thinking, speaking, confused, paused or done, and a text label says the same thing.
- **Lets you fix anything.** Say "actually, make it almond milk", click Edit next to any line of your order, or press Back. You never have to start over.
- **Shows what it heard.** Every voice answer is shown with Retry and Edit links, so a mishearing is easy to spot and fix.
- **Confirms before ordering.** It reads back the whole order with the total and only places it after you say yes.
- **Live drink preview.** A drawing of your drink updates as you answer, so you can see straight away if something is wrong.
- **Order tracker.** After ordering you see Received, Being made and Ready, with a countdown and a chime. You can cancel in the first minute.
- **Voice speed.** Choose Slower, Normal or Faster, or just say "slow down".
- **Accessible.** Everything works without speaking, every spoken line is also written, it works from the keyboard and at 200% zoom, and the text has strong contrast.
- **Privacy.** It only asks for a first name. It refuses phone numbers, emails and card numbers, because you pay at the counter.

## How to run it

**Target platform:** a desktop or laptop with Microsoft Edge (best voice) or Google Chrome, with the window at least 1280 pixels wide.

**Please don't double-click `index.html`.** When a page is opened as a file (the address starts with `file:///`), Chrome and Edge block the microphone, so voice input won't work. Use one of the options below instead.

**Option 1: the live site (easiest, nothing to install)**

1. Open https://OmarA7860.github.io/brewbot/ in Edge or Chrome.

**Option 2: the start script (needs Python 3)**

1. Unzip the project folder.
2. On Windows, double-click `start-windows.bat`. On a Mac, double-click `start-mac.command` (the first time, right-click it and choose Open).
3. A terminal window opens and starts a small local server. Leave it open while you use BrewBot.
4. After about 3 seconds your browser opens http://localhost:8000. If it says "This site can't be reached", wait a second and refresh.

**Option 3: the command line (needs Python 3)**

1. Open a terminal in the project folder (the one with `index.html` in it).
2. Run `python -m http.server 8000`. On Windows, if `python` isn't found, run `py -m http.server 8000` instead.
3. Open http://localhost:8000 in Edge or Chrome.

**Option 4: VS Code.** With the Live Server extension installed, right-click `index.html` and choose Open with Live Server.

The first time you press Talk, the browser will ask to use your microphone. Click Allow.

### If something doesn't work in Chrome

- **The Talk button does nothing, or BrewBot says it can't use your microphone.** Check that the address starts with `http://localhost` or `https://`, not `file:///`. Then click the icon on the left of the address bar, set Microphone to Allow, and refresh the page.
- **The voice sounds more robotic than in Edge.** That's normal. Edge has a natural-sounding voice built in, and Chrome doesn't, so in Chrome BrewBot uses Chrome's own voice. If that voice doesn't start, BrewBot switches to a voice installed on your computer after a few seconds. For the best voice, use Edge.
- **No sound.** Check your volume, and check that Voice on is selected on the left side of the page.
- **Voice input stops working.** Chrome's speech recognition needs an internet connection. Typing and the buttons always work, even offline.
- **The page looks out of date.** Press Ctrl + F5 (Cmd + Shift + R on a Mac), or open it in a private window.

## How to use it

1. Press Start my order.
2. Answer BrewBot's questions by talking, typing or tapping. For example, try "two large iced oat lattes with vanilla".
3. If you change your mind, say "actually, make it almond milk", click Edit, or press Back.
4. Check the summary and say yes. You'll get an order number and the order tracker.

Other things you can say: "help", "what are my options", "go back", "repeat that", "slow down" and "start over".

## Conversation test cases

These are the six test cases from the project outline, plus one extra, and how BrewBot handles each.

| Test case | What to try | What BrewBot does |
|---|---|---|
| Normal completion | Answer every question, then say "yes" | Places the order and shows the order number and tracker |
| Missing information | "a latte" | Keeps the latte and asks for the size, milk and the rest |
| Invalid answer | "hot chocolate", "extra large", "soy milk", "25 drinks" | Says what isn't available and suggests the closest option |
| Ambiguous answer | "medium or large", "a coffee" | Asks which one you meant, with buttons for each |
| Correction | "actually make it almond milk" | Changes only the milk and carries on |
| Voice recognition problem | Mumble an answer | Shows what it heard and offers Try again by voice or Type it instead |
| Final confirmation | Fill in every detail | Reads back the order and total, then waits for yes |

## Project structure

```
index.html          The page: avatar, conversation, order panel, menu and info panels
css/styles.css      All styling, plus the avatar and drink drawings and animations
js/menu.js          Menu data: drinks, sizes, milks, extras, prices and the words people use for them
js/nlu.js           Picks out menu words, numbers, times, names and commands from a message
js/dialogue.js      Runs the conversation: fills the nine order details, checks answers, writes replies
js/speech.js        Listening, speaking, voice choice and voice speed
js/preview.js       The live drink drawing in the order panel
js/drinkart.js      Drink pictures for the menu, answer buttons and welcome screen
js/log.js           Usability test log (time, errors, retries), downloadable as a CSV file
js/app.js           Connects everything to the page: chat, avatar, buttons, order panel and tracker
tests/              Automated tests
docs/               Design documents, screenshots and usability test evidence
start-windows.bat   Starts a local server on Windows
start-mac.command   Starts a local server on a Mac
```

When you talk, `speech.js` turns your voice into text. Typed answers and buttons skip that step. `app.js` passes the text to `dialogue.js`, which uses `nlu.js` and `menu.js` to work out what you meant and decide what to say next. The reply comes back to `app.js`, which shows it, speaks it, changes the avatar's face and updates the order panel. The conversation code has no screen or audio code in it, which is why we can test it on its own.

## Tests

```
node tests/dialogue.test.js
```

This runs 91 conversation tests and doesn't need a browser.

```
python -m http.server 8123
python tests/browser_test.py
```

Start the server in one terminal, then run the browser test in a second terminal. It needs Playwright for Python installed, and it runs all six test cases in a real browser with a simulated microphone.

## Usability testing

During a test session, click Test log at the bottom right of the page. It records how each answer was given (voice, typing or button), misunderstandings, corrections, voice retries and the time taken to finish the order. You can download it as a CSV file.

## Usability test evidence

The `docs/testing` folder has our usability testing kit (tasks, script and questionnaires) and transcripts copied from BrewBot's chat window during sessions with our testers.

## Design documents

Our personas, user journey, task flow, conversation flowcharts and wireframes are in [`docs/BrewBot_Design_Documents.pdf`](docs/BrewBot_Design_Documents.pdf).

## Known limitations

- Each order is for one kind of drink. If you ask for a second, different drink, BrewBot keeps it and offers it as a new order right after the first one is placed.
- Voice input needs Edge or Chrome and an internet connection, because the browser's speech recognition runs online.
- BrewBot works from rules, so very unusual phrasing can still confuse it. When that happens it shows what it heard, and typing and buttons always work.
- Payment, the shop and order numbers are simulated, and nothing is saved after you close the tab.

## Built with

Plain HTML, CSS and JavaScript, with no frameworks and no build step. Voice input uses the browser's built-in Web Speech API. Spoken replies use Edge's built-in natural voices, or the browser's own voice in Chrome. There is also an optional open-source voice, [Kokoro](https://github.com/hexgrad/kokoro), that runs in the browser through `kokoro-js`. It is off by default because it made the page slow on some laptops, but you can try it by adding `?voice=natural` to the end of the address. The avatar and drink drawings are SVG, animated with CSS.

## Team

| Name | Student ID | Role |
|---|---|---|
| Omar Ahmed | 100919043 | UX research and usability testing |
| Zeyad Ghazal | 100822890 | Interaction and visual design |
| Abdullah Ahmed | 100821709 | Development and voice integration |

Bean & Brew is a made-up coffee shop created for this course project.
