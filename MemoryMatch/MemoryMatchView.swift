//
//  MemoryMatchView.swift
//  MemoryMatch
//
//  WHAT THIS GAME DOES NOW
//  Memory Match is a game for one player.
//  Twelve cards lie face down: six pairs of animals.
//  Click a card to turn it over, then click a second card.
//  If the two cards match, they stay face up.
//  If they do not match, they stay up so you can look at them.
//  They turn back over when you click your next card.
//  The game counts your moves. One move is one pair of cards turned over.
//  Start Over turns every card face down and sets the moves back to 0.
//  The cards are a list of Card. Each Card remembers whether it is matched.
//
//  WHAT IT DOES NOT DO YET
//  The cards are never shuffled. Each animal is in the same place every game.
//  There is no best score.
//

import SwiftUI

// The game itself: what it remembers, what it shows on the screen,
// and what it does when you click a card or a button.
struct MemoryMatchView: View {

    // MARK: - Stored properties

    // Each @State variable is something the game remembers.
    // When one of them changes, the screen updates by itself.

    // The cards on the table, in order from the top left, row by row.
    // TRY: Change the animals to your own theme. Keep exactly two of each,
    //      or a card will never find its partner.
    @State var cards: [Card] = [
        Card(picture: "🐶"), Card(picture: "🐱"), Card(picture: "🦊"), Card(picture: "🐼"),
        Card(picture: "🐸"), Card(picture: "🐧"), Card(picture: "🐶"), Card(picture: "🐱"),
        Card(picture: "🦊"), Card(picture: "🐼"), Card(picture: "🐸"), Card(picture: "🐧")
    ]

    // How many pairs of cards the player has turned over so far.
    @State var moves: Int = 0

    // A message that tells the player what to do, or what just happened.
    @State var message: String = "Find every pair."

    // The four columns of the grid, used by the code that draws the cards.
    let columns: [GridItem] = [GridItem(), GridItem(), GridItem(), GridItem()]

    // MARK: - Computed properties

    var body: some View {
        VStack(spacing: 20) {

            // The title.
            Text("Memory Match")
                .font(.system(.largeTitle, design: .rounded, weight: .heavy))

            // The number of moves so far.
            Text("Moves: \(moves)")
                .font(.system(.title2, design: .rounded, weight: .bold))
                .padding(.horizontal, 20)
                .padding(.vertical, 8)
                .background(Capsule().fill(Color.purple.opacity(0.2)))

            // The message for the player.
            Text(message)
                .font(.system(.headline, design: .rounded))
                .foregroundStyle(Color.secondary)
                .multilineTextAlignment(.center)

            // The cards.
            // You do not need to change this. It draws one card for each item in
            // the cards list, four in a row. When a card is clicked, it calls
            // turnOver(cardAt:) with that card's index. A card that is face up
            // cannot be clicked.
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(0..<cards.count, id: \.self) { index in
                    CardView(card: cards[index])
                        .onTapGesture {
                            turnOver(cardAt: index)
                        }
                        .disabled(cards[index].isFaceUp)
                }
            }
            .frame(maxWidth: 380)

            // More of the game can show here, under the cards.

            // The Spacer takes up the room that is left over, and keeps the button at the bottom.
            Spacer()

            // Put every card face down and begin again.
            Button("Start Over", systemImage: "arrow.counterclockwise") {
                startOver()
            }
            .font(.system(.title2, design: .rounded, weight: .bold))
            .buttonStyle(.borderedProminent)
            .controlSize(.extraLarge)
            .tint(Color.purple)
        }
        .padding(24)
        // How big the game's window is on the Mac. It can be made taller or wider.
        .frame(minWidth: 480, minHeight: 800)
        .background(
            // TRY: Change the background colours. Keep the opacity low so the cards stand out.
            LinearGradient(
                colors: [Color.purple.opacity(0.25), Color.pink.opacity(0.15)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
    }

    // MARK: - Functions

    // Runs when the player clicks a card that is face down.
    // You do not need to change this function. To add to what happens
    // after a move, write your code in foundPair() or missedPair() below.
    // index is the card's index in the cards list.
    func turnOver(cardAt index: Int) {

        // Make a list of the indexes of the cards that are face up but not matched yet.
        // position counts along beside the loop: 0 for the first card, 1 for the next, and so on.
        var faceUpIndexes: [Int] = []
        var position: Int = 0
        for card in cards {
            if card.isFaceUp && card.isMatched == false {
                faceUpIndexes.append(position)
            }
            position += 1
        }

        // Two cards that did not match are still showing, so turn them back over first.
        if faceUpIndexes.count == 2 {
            for faceUpIndex in faceUpIndexes {
                cards[faceUpIndex].isFaceUp = false
            }
        }

        // Turn over the card that was clicked.
        cards[index].isFaceUp = true

        // If one other card was already showing, this card is the second card of a move.
        if faceUpIndexes.count == 1 {
            moves += 1
            checkForPair(firstIndex: faceUpIndexes[0], secondIndex: index)
        }
    }

    // Compares the two cards of a move. If their pictures match, both cards
    // are marked as matched and foundPair() runs. If not, missedPair() runs.
    // You do not need to change this function.
    // firstIndex is the index of the card turned over first.
    // secondIndex is the index of the card turned over second.
    func checkForPair(firstIndex: Int, secondIndex: Int) {
        if cards[firstIndex].picture == cards[secondIndex].picture {
            cards[firstIndex].isMatched = true
            cards[secondIndex].isMatched = true
            foundPair()
        } else {
            missedPair()
        }
    }

    // Runs each time the player turns over two cards that match.
    func foundPair() {
        message = "Cards matched: \(matchedCount(cards: cards)) of \(cards.count)"
        if matchedCount(cards: cards) == cards.count {
            message = "You matched every card in \(moves) moves!"
        }
    }
    
    // Gives back how many cards in the list are matched.
    // cards is the list of cards to count.
    func matchedCount(cards: [Card]) -> Int {
        var count: Int = 0
        for card in cards {
            if card.isMatched {
                count += 1
            }
        }
        return count
    }

    // Runs each time the player turns over two cards that do not match.
    // It does nothing yet.
    func missedPair() {

    }

    // Turns every card face down, sets the moves back to 0, and resets the message.
    // The cards stay in the same places.
    func startOver() {

        // Build a new list with a face-down copy of each card, in the same order.
        var faceDownCards: [Card] = []
        for card in cards {
            faceDownCards.append(Card(picture: card.picture))
        }
        cards = faceDownCards

        moves = 0
        message = "Find every pair."
    }
}

#Preview {
    MemoryMatchView()
}
