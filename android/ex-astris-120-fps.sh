#!/usr/bin/env sh
if [[ -d "/storage/emulated/0/Android/data/com.gryphline.exastris.gp" ]]; then
	EX_ASTRIS_GRAPHICS_SETTINGS="/storage/emulated/0/Android/data/com.gryphline.exastris.gp/files/GraphicOptionSaveSetting"
	if [[ -f "$EX_ASTRIS_GRAPHICS_SETTINGS" ]]; then
		# Update frameRate to 120
		sed -i 's/^\([[:space:]]*\)"frameRate":[[:space:]]*[0-9][0-9]*,/\1"frameRate": 120,/' "$EX_ASTRIS_GRAPHICS_SETTINGS"

		# Display the updated file
		cat "$EX_ASTRIS_GRAPHICS_SETTINGS"
	else
		echo "Please open Ex Astris and let it reach at least the Gryphline/Nous Wave Studio logos, then fully close the game. (Error: Couldn't find $FILE)"
	fi
elif [[ -d "/storage/emulated/0/Android/data/com.hypergryph.exastris" ]]; then
	EX_ASTRIS_GRAPHICS_SETTINGS="/storage/emulated/0/Android/data/com.hypergryph.exastris/files/GraphicOptionSaveSetting"
	if [[ -f "$EX_ASTRIS_GRAPHICS_SETTINGS" ]]; then
		# Update frameRate to 120
		sed -i 's/^\([[:space:]]*\)"frameRate":[[:space:]]*[0-9][0-9]*,/\1"frameRate": 120,/' "$EX_ASTRIS_GRAPHICS_SETTINGS"

		# Display the updated file
		cat "$EX_ASTRIS_GRAPHICS_SETTINGS"
	else
		echo "Please open Ex Astris and let it reach at least the Hypergryph/Nous Wave Studio logos, then fully close the game. (Error: Couldn't find $FILE)"
	fi
else
	echo "Failed to find any Ex Astris installation (Global or China)."
fi

exit
