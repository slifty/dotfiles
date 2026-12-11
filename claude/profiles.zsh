CLAUDE_PERMANENT_ROOT="${CLAUDE_PERMANENT_ROOT:-$HOME/Code/permanent}"
CLAUDE_PERMANENT_PLUGINS_DIR="$CLAUDE_PERMANENT_ROOT/tank/plugins"
CLAUDE_PERMANENT_PLUGINS=(
	permanent-dozer
	permanent-data
	permanent-engineering
	permanent-archive
)

CLAUDE_PDC_ROOT="${CLAUDE_PDC_ROOT:-$HOME/Code/open-tech-strategies/philanthropy-data-commons}"

_claude_pwd_within() {
	[[ "${PWD:A}/" == "${1:A}/"* ]]
}

claude() {
	local profile
	if _claude_pwd_within "$CLAUDE_PERMANENT_ROOT"; then
		profile=permanent
	elif _claude_pwd_within "$CLAUDE_PDC_ROOT"; then
		profile=pdc
	else
		command claude "$@"
		return
	fi

	local profile_args=(--settings "$HOME/.dotfiles/claude/$profile/settings.json")
	local plugin
	if [[ "$profile" == permanent ]]; then
		for plugin in $CLAUDE_PERMANENT_PLUGINS; do
			profile_args+=(--plugin-dir "$CLAUDE_PERMANENT_PLUGINS_DIR/$plugin")
		done
	fi

	CLAUDE_CONFIG_DIR="$HOME/.claude-$profile" command claude \
		"${profile_args[@]}" \
		"$@"
}
