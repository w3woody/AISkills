#!/bin/sh
set -eu
mkdir -p zip
out="$PWD/zip"

while IFS=: read -r dir name; do
	(
		cd "$dir"
		rm -f "$out/$name.zip"
		zip -r "$out/$name.zip" . -x '.*' '*/.*'
	)
done <<'EOF'
SoftwareComposition/Software Composition:softwarecomposition
SoftwareDocumentation/Software Documentation:softwaredocumentation
SoftwarePlanning/Software Planning:softwareplanning
SoftwarePRAuthoring/Software PR Authoring:softwareprauthoring
SoftwareReview/Software Review:softwarereview
SoftwareTeaching/Software Teaching:softwareteaching
EOF
