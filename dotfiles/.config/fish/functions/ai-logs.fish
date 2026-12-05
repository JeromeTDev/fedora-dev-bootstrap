function ai-logs --wraps='docker compose --project-directory "$HOME/dev/local-ai" logs -f' --description 'alias ai-logs docker compose --project-directory "$HOME/dev/local-ai" logs -f'
    docker compose --project-directory "$HOME/dev/local-ai" logs -f $argv
end
