function ai-status --wraps='docker exec ollama ollama ps' --description 'alias ai-status docker exec ollama ollama ps'
    docker exec ollama ollama ps $argv
end
