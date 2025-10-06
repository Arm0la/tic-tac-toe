//
//  main.swift
//  krestiki noliki
//
//  Created by Армен Оганесян on 03.10.2025.
//

import Foundation

class TicTacToe {
    private enum Player {
        case x, o
        
        var symbol : String {
            switch self {
            case .x: return "X"
            case .o: return "O"
            }
        }
        var name : String {
            switch self {
            case .x: return "Крестики"
            case .o: return "Нолики"
            }
        }
        
        init?(symbol : String) {
            switch symbol{
            case "X": self = .x
            case "O": self = .o
            default: return nil
            }
        }
    }
    
    private enum MoveError : Error {
        case invalidCoordinates
        case fieldOccupied
    }
    
    private enum InputError : Error {
        case emptyInput
        case invalidFormat
        case notNumber
    }
    
    
    private var board : [[String]] = [
        [" ", " ", " "],
        [" ", " ", " "],
        [" ", " ", " "]
    ]
    private var currentPlayer : Player = .x
    
    private func displayBoard(){
        print("┌───┬───┬───┐")
        print("│ \(board[0][0]) │ \(board[0][1]) │ \(board[0][2]) │")
        print("├───┼───┼───┤")
        print("│ \(board[1][0]) │ \(board[1][1]) │ \(board[1][2]) │")
        print("├───┼───┼───┤")
        print("│ \(board[2][0]) │ \(board[2][1]) │ \(board[2][2]) │")
        print("└───┴───┴───┘")
    }
    
    private func checkCoordinates(row : Int, column : Int) throws {
        guard 0 <= row && row <= 2 && 0 <= column && column <= 2 else {
            throw MoveError.invalidCoordinates
        }
        guard board[row][column] == " " else {
            throw MoveError.fieldOccupied
        }
    }
    
    private func getPlayerInput() throws -> (row: Int, column: Int) {
        print("Ходят \(currentPlayer.name)")
        print("Введите строку и столбец через пробел (1-3): ")
        
        guard let input = readLine() else {
            throw InputError.emptyInput
        }
        
        let components = input.split(separator: " ")
        
        guard components.count == 2 else {
            throw InputError.invalidFormat
        }
        
        guard let row = Int(components[0]), let column = Int(components[1]) else {
            throw InputError.notNumber
        }
        
        return (row - 1, column - 1)
    }
    
    private func makeMove(row : Int, column : Int, player : Player) {
        board[row][column] = player.symbol
    }
      
    private func isBoardFull() -> Bool {
        for i in 0..<board.count {
            for j in 0..<board[i].count {
                if board[i][j] == " " {
                    return false
                }
            }
        }
        return true
    }
    
    private func switchPlayer() {
        currentPlayer = (currentPlayer == .x) ? .o : .x
    }
    
    private func checkWinner() -> Player? {
        for row in 0..<board.count {
            if let winner = Player(symbol: board[row][0]), board[row][0] == board[row][1] && board[row][1] == board[row][2] {
                return winner            }
        }
        
        for column in 0..<board[0].count {
            if let winner = Player(symbol: board[0][column]), board[0][column] == board[1][column] && board[1][column] == board[2][column] {
                return winner
            }
        }
        
        if let winner = Player(symbol: board[0][0]), board[0][0] == board[1][1] && board[1][1] == board[2][2] {
            return winner
        }
        
        if let winner = Player(symbol: board[0][2]),  board[0][2] == board[1][1] && board[1][1] == board[2][0] {
            return winner
        }
        
        return nil
    }
    
    private func helloMessage() {
        print("=== Игра: Крестики - нолики ===")
        displayBoard()
    }

    
    
    func startGame() {
        helloMessage()
        
        while (true) {
            do {
                let input = try getPlayerInput()
                try checkCoordinates(row: input.row, column: input.column)
                
                makeMove(row: input.row, column: input.column, player: currentPlayer)
                displayBoard()
                
                if let winner = checkWinner() {
                    print("\(winner.name) победили!")
                    break
                }
                if isBoardFull() {
                    print("Ничья!")
                    break
                }
                
                switchPlayer()
                
            } catch InputError.emptyInput {
                print("Вы ничего не ввели")
            } catch InputError.invalidFormat {
                print("Нужно ввести 2 числа через пробел без лишних знаков")
            } catch InputError.notNumber {
                print("Нужно вводить числа")
            } catch MoveError.fieldOccupied {
                print("Поле уже занято")
            } catch MoveError.invalidCoordinates {
                print("Координаты должны быть от 1 до 3")
            } catch {
                print("Неизвестная ошибка: \(error)")
            }
        }
        
        print("Игра окончена!")
        print("Хочешь сыграть еще раз? y/n")
        
        if let answer = readLine(), answer.lowercased() == "y" {
            board = Array(repeating: Array(repeating: " ", count: 3), count: 3)
            currentPlayer = .x
            startGame()
        }
    }
}

let game = TicTacToe()
game.startGame()
