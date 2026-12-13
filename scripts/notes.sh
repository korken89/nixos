#!/usr/bin/env bash
set -euo pipefail

# take-notes           Menu.
# take-notes here      Open the project note for the repository in the current directory.
# take-notes status    Print the mode and the project note for that repository.

# Where your notes live (substituted at build time)
NOTES_DIR="${NOTES_DIR:-@NOTES_DIR@}"

# Editor, diagram editor and terminal (adjust if you like)
EDITOR_CMD=(hx)
DIAGRAM_CMD=(xdg-open)
TERMINAL="${TERMINAL:-alacritty}"

PROJECTS_DIR="$NOTES_DIR/Projects"
HAVE_NOTE="$PROJECTS_DIR/have.md"
SELF="$(realpath "$0")"
COMMAND="${1:-menu}"

# The menu has no terminal, so it shows the error in a window.
fail() {
  echo "Error: $1" >&2
  if [ "$COMMAND" = menu ]; then
    rofi -e "$1" || true
  fi
  exit 1
}

rofi_pick() {
  rofi -dmenu -i -p "$1"
}

# Runs this script again in a new terminal.
in_terminal() {
  setsid -f "$TERMINAL" -e "$SELF" "$@" >/dev/null 2>&1
}

# The editor starts in the notes directory, so its file picker and search cover all notes.
edit() {
  cd "$NOTES_DIR"
  "${EDITOR_CMD[@]}" "$@"
}

# Removes a new note again when it is closed without a change.
edit_new() {
  local file="$1" before
  before="$(sha256sum < "$file")"
  edit "$file"
  if [ -f "$file" ] && [ "$(sha256sum < "$file")" = "$before" ]; then
    rm "$file"
  fi
}

clean_name() {
  printf '%s' "$1" | sed 's/[\/:*?"<>|]/-/g; s/  */ /g; s/^ *//; s/ *$//'
}

sed_escape() {
  printf '%s' "$1" | sed 's/[\/&]/\\&/g'
}

# Newest first. Hidden directories are left out.
list_newest() {
  (cd "$1" && find . -type f "${@:2}" -not -path '*/.*' -printf '%T@\t%P\n') | sort -rn | cut -f2-
}

list_diagrams() {
  list_newest "$NOTES_DIR" \( -name '*.svg' -o -name '*.png' -o -name '*.drawio' -o -name '*.excalidraw' \)
}

list_projects() {
  list_newest "$PROJECTS_DIR" -maxdepth 1 -name '*.md' | sed 's/\.md$//'
}

# --- Project notes ---
#
# A project note has these two lines. "mode" is "own" or "have".
#
#   mode: own
#   repos: first-repo, second-repo

create_project_note() {
  local file="$1" title="$2" repo="$3"
  mkdir -p "$PROJECTS_DIR"
  printf '# %s\n\nmode: own\nrepos: %s\n\n' "$title" "$repo" > "$file"
}

add_to_have() {
  mkdir -p "$PROJECTS_DIR"
  if [ ! -f "$HAVE_NOTE" ]; then
    printf '# Have\n\nmode: have\n' > "$HAVE_NOTE"
  fi
  printf 'repos: %s\n' "$1" >> "$HAVE_NOTE"
}

# The name of the directory that holds .jj or .git, or of the current directory.
repo_name() {
  local dir="$PWD"
  while [ "$dir" != "/" ]; do
    if [ -e "$dir/.jj" ] || [ -e "$dir/.git" ]; then
      basename "$dir"
      return
    fi
    dir="$(dirname "$dir")"
  done
  basename "$PWD"
}

note_lists_repo() {
  sed -n 's/^repos:[[:space:]]*//p' "$1" \
    | tr ',' '\n' \
    | sed 's/^[[:space:]]*//; s/[[:space:]]*$//' \
    | grep -xF -- "$2" >/dev/null
}

note_for_repo() {
  local note
  for note in "$PROJECTS_DIR"/*.md; do
    if [ -f "$note" ] && note_lists_repo "$note" "$1"; then
      printf '%s\n' "$note"
      return
    fi
  done
  return 1
}

note_mode() {
  sed -n 's/^mode:[[:space:]]*//p' "$1" | head -n 1
}

status() {
  local note
  if note="$(note_for_repo "$(repo_name)")"; then
    printf '%s\t%s\n' "$(note_mode "$note")" "$note"
  else
    echo "none"
  fi
}

here() {
  local repo note answer
  repo="$(repo_name)"
  if note="$(note_for_repo "$repo")"; then
    edit "$note"
    return
  fi

  printf "No project note lists '%s'. [o]wn, [h]ave or [c]ancel? " "$repo"
  read -r answer
  case "$answer" in
    o | own)
      note="$PROJECTS_DIR/$repo.md"
      if [ -e "$note" ]; then
        fail "$note exists, but has no repos: line with '$repo'."
      fi
      create_project_note "$note" "$repo" "$repo"
      edit_new "$note"
      ;;
    h | have)
      add_to_have "$repo"
      echo "Added '$repo' to $HAVE_NOTE"
      ;;
  esac
}

# --- Menu ---

open_diagram() {
  local file
  file="$(list_diagrams | rofi_pick "Diagram:  ")" || exit 0
  [ -f "$NOTES_DIR/$file" ] || exit 0
  setsid -f "${DIAGRAM_CMD[@]}" "$NOTES_DIR/$file" >/dev/null 2>&1
}

# An unknown name makes a new project note.
project_note() {
  local name note
  mkdir -p "$PROJECTS_DIR"
  name="$(list_projects | rofi_pick "Project:  ")" || exit 0
  name="$(clean_name "$name")"
  [ -n "$name" ] || exit 0

  note="$PROJECTS_DIR/$name.md"
  if [ -f "$note" ]; then
    in_terminal edit "$note"
  else
    create_project_note "$note" "$name" ""
    in_terminal edit-new "$note"
  fi
}

new_note() {
  local template template_file name title file
  template="$(printf '%s\n' "Meeting" "Quick Note" "New Idea" | rofi_pick "Template type:  ")" || exit 0
  case "$template" in
    "Meeting") template_file="meeting.md" ;;
    "Quick Note") template_file="quick-note.md" ;;
    "New Idea") template_file="new-idea.md" ;;
    *) exit 0 ;;
  esac

  name="$(rofi_pick "Name:  " < /dev/null)" || exit 0
  [ -n "$name" ] || exit 0

  file="$NOTES_DIR/$(date +%F) $(clean_name "$name").md"
  if [ -e "$file" ]; then
    in_terminal edit "$file"
    return
  fi

  if [ -f "$NOTES_DIR/.templates/$template_file" ]; then
    title="$(sed_escape "$name")"
    sed "s/{{TITLE}}/$title/g; s/{{DATE}}/$(date +%F)/g" \
      "$NOTES_DIR/.templates/$template_file" > "$file"
  else
    printf '# %s\n\n**Date:** %s\n' "$name" "$(date +%F)" > "$file"
  fi
  in_terminal edit-new "$file"
}

menu() {
  local choice
  choice="$(printf '%s\n' "Open TODO.md" "Search notes" "Project note" "New note" "Open diagram" \
    | rofi_pick "Work notes:  ")" || exit 0
  case "$choice" in
    "Open TODO.md") in_terminal edit TODO.md ;;
    "Search notes") in_terminal edit ;;
    "Project note") project_note ;;
    "New note") new_note ;;
    "Open diagram") open_diagram ;;
  esac
}

if [ ! -d "$NOTES_DIR" ]; then
  fail "Notes directory does not exist: $NOTES_DIR"
fi
export NOTES_DIR

case "$COMMAND" in
  menu) menu ;;
  here) here ;;
  status) status ;;
  edit) edit "${@:2}" ;;
  edit-new) edit_new "$2" ;;
  *) fail "Unknown command: $COMMAND" ;;
esac
