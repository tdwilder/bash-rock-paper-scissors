
#!/bin/bash

# Initialize scores and statistics
player_score=0
computer_score=0
ties=0
total_games=0

# Welcome the player
echo "================================"
echo "   🪨📄✂️ BASH BATTLE! ✂️📄🪨"
echo "================================"
echo "Welcome to Rock, Paper, Scissors!"
echo "Player: $(whoami)"

# Main game loop
while true
do
    echo ""
    echo "Choose your weapon!"
    echo "1) Rock"
    echo "2) Paper"
    echo "3) Scissors"
    echo "Q) Quit"
    echo ""

    read -r -p "Your choice: " choice

    # Convert player input into a weapon
    case "$choice" in
        1)
            player="Rock"
            ;;
        2)
            player="Paper"
            ;;
        3)
            player="Scissors"
            ;;
        q|Q)
            break
            ;;
        *)
            echo "Invalid choice. Please try again."
            continue
            ;;
    esac

    # Generate a random number between 1 and 3
    random=$((RANDOM % 3 + 1))

    # Determine the computer's weapon
    case "$random" in
        1)
            computer="Rock"
            ;;
        2)
            computer="Paper"
            ;;
        3)
            computer="Scissors"
            ;;
    esac

    # Display both choices
    echo ""
    echo "You chose: $player"
    echo "Computer chose: $computer"
    echo ""

    # Increase the total number of games
    ((total_games++))

    # Determine the winner
    if [[ "$player" == "$computer" ]]
    then
        echo "IT'S A TIE!"
        ((ties++))

    elif [[ "$player" == "Rock" && "$computer" == "Scissors" ]]
    then
        echo "ROCK CRUSHES SCISSORS!"
        echo "YOU WIN!"
        ((player_score++))

    elif [[ "$player" == "Paper" && "$computer" == "Rock" ]]
    then
        echo "PAPER COVERS ROCK!"
        echo "YOU WIN!"
        ((player_score++))

    elif [[ "$player" == "Scissors" && "$computer" == "Paper" ]]
    then
        echo "SCISSORS CUT PAPER!"
        echo "YOU WIN!"
        ((player_score++))

    else
        echo "COMPUTER WINS!"
        echo "Better luck next time!"
        ((computer_score++))
    fi

    # Display the current score
    echo ""
    echo "---------- SCORE ----------"
    echo "You: $player_score"
    echo "Computer: $computer_score"
    echo "Ties: $ties"
    echo "---------------------------"

done

# Calculate win percentage
if [[ $total_games -gt 0 ]]
then
    win_percentage=$((player_score * 100 / total_games))
else
    win_percentage=0
fi

# Display final statistics
echo ""
echo "================================"
echo "         FINAL SCORE"
echo "================================"
echo "Total games: $total_games"
echo "Wins: $player_score"
echo "Losses: $computer_score"
echo "Ties: $ties"
echo "Win percentage: $win_percentage%"

# Announce the overall winner
if [[ $player_score -gt $computer_score ]]
then
    echo "YOU ARE THE BASH BATTLE CHAMPION!"
elif [[ $player_score -lt $computer_score ]]
then
    echo "THE COMPUTER WINS THE BATTLE!"
else
    echo "THE BATTLE ENDS IN A TIE!"
fi

echo "Thanks for playing!Have a Good Day!"

