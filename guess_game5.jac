"""A Number Guessing Game"""

walker GuessGame {
    has guess: int;

    can start with entry {
        report "Welcome to the Guessing Game!";
        take process_guess;
    }

    can process_guess with entry {
        if this.guess == here.correct_number {
            report "You guessed it right! The number was " + str(here.correct_number);
        } else {
            report "Wrong guess! You said " + str(this.guess) + ", but it was " + str(here.correct_number);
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
