function ai-stop --wraps='docker compose --project-directory "$HOME/dev/local-ai" stop' --description 'alias ai-stop docker compose --project-directory "$HOME/dev/local-ai" stop'
    docker compose --project-directory "$HOME/dev/local-ai" stop $argv
end
