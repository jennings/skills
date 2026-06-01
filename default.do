exec >&2

redo-ifchange vars
. ./vars

if [ ! -d "skills/$1" ]; then
	echo "unknown skill: $1"
	echo "usage: redo <skill_name>"
	exit 44
fi

pnpx skills add . --global --skill $1 --agent '*' --agent "$AGENT" -y
