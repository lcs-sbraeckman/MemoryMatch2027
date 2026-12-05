# Memory Match

Memory Match is a game for one player. Twelve cards lie face down: six pairs of animals. Click a card to turn it over, then click a second card. If the two cards match, they stay face up. Try to find every pair in as few moves as you can.

## Make your own copy

1. On GitHub, fork this repository, so that you have your own copy in your account.
2. In Xcode, choose **Integrate > Clone…**, and clone your fork, not mine.

The page **Copy a Game from GitHub** on our class website shows each step.

## How to run the game

1. Open the game's folder and double-click **MemoryMatch.xcodeproj**. Xcode opens.
2. At the top of the Xcode window, find the menu that names a device. Make sure it says **My Mac**.
3. Press **Command-R**, or click the triangle-shaped **Run** button.

The first run takes a minute while Xcode builds the app. After that, the game opens in its own window on your Mac, and you can play.

## How the game plays now

- Twelve cards lie face down in rows of four.
- Click a card to turn it over, then click a second card. That is one move.
- If the two cards match, they stay face up and turn pale green, with a green border.
- If they do not match, they stay face up so that you can look at them. They turn back over when you click your next card.
- A card that is face up cannot be clicked.
- The game counts your moves.
- A message under the moves says "Find every pair."
- **Start Over** turns every card face down and sets the moves back to 0.

## What the game does not do yet
- The cards are never shuffled. Each animal is in the same place every game, so the game is easy once you know where they are.
- There is no best score.

## The code

The code is in four files, listed on the left in Xcode.

- **MemoryMatchView.swift** is the game. Start reading here.
  - `cards` is a list of `Card`.
  - `moves` is an `Int`.
  - `message` is a `String`. The screen shows it under the moves.
  - `turnOver(cardAt:)` runs when a card is clicked. After the second card of a move, it runs `foundPair()` if the two cards match, or `missedPair()` if they do not. 
  -  `startOver()` runs when **Start Over** is clicked.
- **Card.swift** describes one card. A `Card` remembers its `picture`, whether it is face up (`isFaceUp`), and whether it has been matched (`isMatched`).
- **CardView.swift** draws one card and makes it spin over.
- **MemoryMatchApp.swift** starts the app.

Some code only draws the screen or turns the cards. You do not need to change it, or to understand every line of it. Each part like this has a comment that says "You do not need to change this":

- in **MemoryMatchView.swift**, the code under the comment `// The cards.`, from `LazyVGrid` to `.frame(maxWidth: 380)`, which draws the cards in rows of four,
- in **MemoryMatchView.swift**, the functions `turnOver(cardAt:)` and `checkForPair(firstIndex:secondIndex:)`,
- all of **CardView.swift**, except its two `// TRY:` comments,
- all of **MemoryMatchApp.swift**.

## Three things to try

Look for comments that start with `// TRY:`. They mark safe places to experiment. Here are three to start with.

1. **Change the animals.** In **MemoryMatchView.swift**, find the list of cards near the top. Change the animals to your own theme: food, sports, flags, or anything you like. Keep exactly two of each. What happens if you do not?
2. **Change the back of the cards.** In **CardView.swift**, find `Color.purple, Color.pink`. Try two other colours.
3. **Slow it down.** In **CardView.swift**, find `let turnSeconds: Double = 0.4` near the top. Change 0.4 to 1.5, and watch a card turn slowly.

If something stops working, press **Command-Z** to undo, or ask a classmate or me. Every programmer breaks things, and we learn from it.

## Credits

I wrote this starter game for my ICS3U course at Lakefield College School.

When you change the game, add to this list. Name any AI tool you used and what you used it for. Name any code, images, or sounds that came from somewhere else, and say where they came from.

- Starter game: Mr. Gordon, ICS3U
