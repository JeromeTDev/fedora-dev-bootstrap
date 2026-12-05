function ai-models --wraps='docker exec ollama ollama list' --description 'alias ai-models docker exec ollama ollama list'
    docker exec ollama ollama list $argv
end
