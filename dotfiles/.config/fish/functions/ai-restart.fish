function ai-restart --wraps='docker compose --project-directory "$HOME/dev/local-ai" restart' --description 'alias ai-restart docker compose --project-directory "$HOME/dev/local-ai" restart'
    docker compose --project-directory "$HOME/dev/local-ai" restart $argv
end
