
#!/usr/bin/env bash

SRVPORT=4499

prerequisites() {
    for cmd in cowsay fortune nc; do
        if ! command -v "$cmd" >/dev/null 2>&1; then
            echo "Missing prerequisite: $cmd"
            exit 1
        fi
    done
}

handleRequest() {
    # Read the incoming HTTP request
    local request
    IFS= read -r request || true

    # Generate random fortune
    local mod
    mod=$(fortune | cowsay)

    # Return HTTP response
    printf 'HTTP/1.1 200 OK\r\n'
    printf 'Content-Type: text/html; charset=UTF-8\r\n'
    printf 'Connection: close\r\n'
    printf '\r\n'
    printf '<html><body><pre>%s</pre></body></html>\n' "$mod"
}

main() {
    prerequisites

    echo "Wisecow served on port=$SRVPORT..."

    while true; do
        handleRequest | nc -l -p "$SRVPORT" -q 1
    done
}

main
