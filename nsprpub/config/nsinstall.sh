#!/bin/sh
set -eu

mode=
while [ "$#" -gt 0 ]; do
    case "$1" in
        -D|-d)
            [ "$#" -eq 2 ] || {
                echo "usage: nsinstall -d directory" >&2
                exit 2
            }
            mkdir -p -- "$2"
            exit
            ;;
        -m)
            [ "$#" -ge 2 ] || {
                echo "usage: nsinstall -m mode source... directory" >&2
                exit 2
            }
            mode=$2
            shift 2
            ;;
        -*)
            echo "nsinstall: unsupported option: $1" >&2
            exit 2
            ;;
        *)
            break
            ;;
    esac
done

[ "$#" -ge 2 ] || {
    echo "usage: nsinstall [-m mode] source... directory" >&2
    exit 2
}

target=
for arg do
    target=$arg
done
mkdir -p -- "$target"

if [ -n "$mode" ]; then
    exec install -m "$mode" "$@"
fi
exec install "$@"
