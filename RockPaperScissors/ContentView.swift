//
//  ContentView.swift
//  RockPaperScissors
//
//  Created by Antonio Giroz on 3/10/25.
//

import SwiftUI

struct ContentView: View {
    let moves = ["👊", "🖐️", "✌️"]
    let winningMoves = [1, 2, 0]
    
    @State private var computerChoice = Int.random(in: 0...2)
    @State private var shouldWin = Bool.random()
    
    @State private var score = 0
    @State private var showingResults = false
    @State private var querstionCount = 1
    
    
    var body: some View {
        VStack {
            Spacer()
            
            Text("Computer has played...")
                .font(.headline)
            Text(moves[computerChoice])
                .font(.system(size: 200))
            
            if shouldWin {
                Text("Which one win?")
                    .font(.title)
                    .foregroundStyle(.green)
            } else {
                Text("Which one lose?")
                    .font(.title)
                    .foregroundStyle(.red)
            }
            
            HStack {
                ForEach(0...2, id: \.self) { number in
                    Button(moves[number]) {
                        play(choice: number)
                    }.font(.system(size: 80))
                }
            }
            
            Spacer()
            
            Text("Your score is \(score)")
                .font(.subheadline)
            
            Spacer()
        }
        .alert("Game Over", isPresented: $showingResults) {
            Button("Play Again", action: reset)
        } message: {
            Text("Your score was \(score)")
        }
    }
    
    func play(choice: Int) {
        let didWin: Bool
        
        if shouldWin {
            didWin = choice == winningMoves[computerChoice]
        } else {
            didWin = winningMoves[choice] == computerChoice
        }
        
        if didWin {
            score += 1
        } else {
            score -= score > 0 ? 1 : 0
        }
        
        if querstionCount == 10 {
            showingResults = true
        } else {
            computerChoice = Int.random(in: 0...2)
            shouldWin.toggle()
            querstionCount += 1
        }
    }
    
    func reset() {
        computerChoice = Int.random(in: 0...2)
        shouldWin =  Bool.random()
        querstionCount = 1
        score = 0
    }
}

#Preview {
    ContentView()
}
