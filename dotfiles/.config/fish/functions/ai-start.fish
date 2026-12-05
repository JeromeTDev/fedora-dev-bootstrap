function ai-start --wraps='docker compose --project-directory "$HOME/dev/local-ai" up -d' --description 'alias ai-start docker compose --project-directory "$HOME/dev/local-ai" up -d'
    docker compose --project-directory "$HOME/dev/local-ai" up -d $argv
end
