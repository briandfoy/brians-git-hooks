#!/bin/sh
# Run every other executable file in this directory, and fail if any fail

self=$(readlink -f "$0") || exit 1   # so a symlink to this file works
status=0

for hook in "${self%/*}"/*; do
	[ "$hook" = "$self" ] && continue
	[ -f "$hook" ] && [ -x "$hook" ] || continue
	"$hook" "$@" || status=1
done

exit $status
