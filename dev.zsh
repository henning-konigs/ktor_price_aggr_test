#!/bin/zsh
test="$1"

if [[ "$test" == "restart" ]]; then
    ./dev.zsh build && ./dev.zsh run
elif [[ "$test" == "build" ]]; then
    cd ./backend && ./gradlew build && cd .. && docker build -t backend .        
elif [[ "$test" == "run" ]]; then
    docker run --rm -p 8080:8080 backend
else
    echo "Not a valid instruction"
fi