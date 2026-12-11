SCRIPT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
case "$1" in
    --up)
        echo "used: docker compose -p penpot -f $SCRIPT_DIR/docker-compose.yaml up -d"
        docker compose -p penpot -f docker-compose.yaml up -d
        echo "listening on http://localhost:9001   Guidence on https://help.penpot.app/technical-guide/getting-started/docker/"
        ;;
    --down)
        docker compose -p penpot -f docker-compose.yaml down
        ;;
    *)
        echo "used: $0 --up | --down"
        exit 1
        ;;
esac
