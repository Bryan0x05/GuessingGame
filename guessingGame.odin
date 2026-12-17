package guess_number_game

import "core:fmt"
import "core:math/rand"
import "core:os"
import "core:strconv"
import "core:strings"

GuessStatus::enum{ LOW, COR, HIG }

main :: proc(){
    fmt.println("Hello world!")
    for {
        target := rand.uint32_range(0,101) // [0,100]
        restartGame := runGame( target )
        if !restartGame do break
    }
    fmt.println("Bye-bye world!")
}

runGame :: proc( target : u32 )->bool{
    checkGuess :: proc( guess, target : u32 )->GuessStatus{
        switch{
            case guess < target:
                return .LOW
            case guess == target:
                return .COR
            case: return .HIG
        }
    }
    readGuess :: proc()->(val: u32, ok: bool){
        buf:[64]byte
        n := os.read(os.stdin, buf[:]) or_else 0
        text := strings.trim_space(string(buf[:n]))
        parsed := strconv.parse_uint(text,10) or_return
        return u32(parsed), true
    }

    guessLoop: for {
        fmt.println("Guess a number [0,100]:")
        guess := readGuess() or_continue
        switch checkGuess( guess, target ) {
            case .LOW:
                fmt.println("Too low!")
            case .COR:
                fmt.println("Exactly!")
                break guessLoop
            case .HIG:
                fmt.println("Too high!")
        }
    }
    for{
        fmt.println("Would you like to play again?[1/0]:")
        return ( readGuess() or_continue ) != 0
    }
}