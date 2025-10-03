"""A Number Guessing Game"""

import random;
import byllm.llm { Model };

glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

/* Provide a fun hint if guess is incorrect */
def give_hint(guess: int, correct_number: int) -> str by llm();

walker GuessGame {
    has guess: int;

    can start entry {
        report "Welcome to the Guessing Game!";
        take process_guess;
    }

    can process_guess entry {
        if this.guess == here.correct_number {
            report " You guessed it right! The number was " + str(here.correct_number);
        } else {
            let hint = give_hint(this.guess, here.correct_number);
            report " Wrong guess! You said " + str(this.guess) +
                   ", but it was " + str(here.correct_number) +
                   ". Here's a hint: " + hint;
        }
    }
}

node turn {
    has correct_number: int = rand.int(1, 10);
}

with entry:__main__ {
    root spawn GuessGame(3);
    root spawn GuessGame(4);
    root spawn GuessGame(5);
    root spawn GuessGame(6);
}
