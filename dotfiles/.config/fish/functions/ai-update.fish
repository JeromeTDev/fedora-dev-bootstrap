function ai-update --wraps='docker compose --project-directory "$HOME/dev/local-ai" pull; and docker compose --project-directory "$HOME/dev/local-ai" up -d' --description 'alias ai-update docker compose --project-directory "$HOME/dev/local-ai" pull; and docker compose --project-directory "$HOME/dev/local-ai" up -d'
    docker compose --project-directory "$HOME/dev/local-ai" pull; and docker compose --project-directory "$HOME/dev/local-ai" up -d $argv
end
