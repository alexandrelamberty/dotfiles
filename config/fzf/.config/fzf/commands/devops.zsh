# Read-only selectors for common DevOps tools.

fzf-docker-container() {
    _has docker || { print -u2 'docker not found'; return 1; }
    docker ps -a --format '{{.ID}}\t{{.Names}}\t{{.Status}}\t{{.Image}}' \
    | fzf --ansi --delimiter=$'\t' --with-nth=2.. \
    --prompt='container❯ ' --header='Select a container' \
    --preview='docker inspect --format="{{json .}}" {1} | jq .' \
    --preview-window=right,70%,border-left \
    | cut -f1
}

fzf-docker() {
    local id
    id="$(fzf-docker-container)" || return
    [[ -n "$id" ]] && print -r -- "$id"
}

fzf-kube-context() {
    _has kubectl || { print -u2 'kubectl not found'; return 1; }
    kubectl config get-contexts -o name \
    | fzf --prompt='context❯ ' --header='Select a Kubernetes context' \
    --preview='kubectl config view --minify --context {}' \
    --preview-window=right,70%,border-left
}

fzf-kube-use-context() {
    local context
    context="$(fzf-kube-context)" || return
    [[ -n "$context" ]] && kubectl config use-context "$context"
}

fzf-systemd-unit() {
    _has systemctl || { print -u2 'systemctl not found'; return 1; }
    systemctl list-unit-files --type=service --no-legend --no-pager \
    | awk '{print $1}' \
    | fzf --prompt='Systemd service❯ ' \
    --header='Select a systemd service' \
    --border=none \
    --preview='systemctl status --no-pager --full {}' \
    --preview-window=right,70%,border-left
}
