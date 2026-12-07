{ pkgs, ... }:
let
  # Dark+, same palette as the helix dark_plus_oled theme
  c = {
    text = "#d4d4d4";
    grey = "#808080";
    widget = "#252526";
    inline_code_bg = "#2d2d2d";
    selection = "#264f78";
    blue = "#569cd6";
    light_blue = "#9cdcfe";
    bright_blue = "#4fc1ff";
    link = "#3794ff";
    type = "#4ec9b0";
    function = "#dcdcaa";
    string = "#ce9178";
    gold = "#d7ba7d";
    gold2 = "#cca700";
    special = "#c586c0";
    green = "#6a9955";
    pale_green = "#b5cea8";
    red = "#f48771";
  };
in
{
  home.packages = [ pkgs.md-tui ];

  xdg.configFile."mdt/config.toml".source = (pkgs.formats.toml { }).generate "mdt-config.toml" {
    # Inline styling
    bold_color = c.blue;
    bold_italic_color = c.blue;
    italic_color = "reset";
    strikethrough_color = c.grey;
    code_fg_color = c.string;
    code_bg_color = c.inline_code_bg;
    link_color = c.link;
    link_selected_fg_color = c.text;
    link_selected_bg_color = c.selection;
    scrollbar_color = c.grey;
    critic_highlight_fg_color = c.text;
    critic_highlight_bg_color = c.selection;

    # Block styling
    code_block_bg_color = c.widget;
    quote_bg_color = "reset";
    table_header_fg_color = c.blue;
    table_header_bg_color = "reset";

    # Code block syntax highlighting
    code_hl_attribute = c.light_blue;
    code_hl_constant = c.bright_blue;
    code_hl_function = c.function;
    code_hl_function_builtin = c.function;
    code_hl_keyword = c.blue;
    code_hl_operator = c.text;
    code_hl_property = c.light_blue;
    code_hl_punctuation = c.text;
    code_hl_punctuation_bracket = c.text;
    code_hl_punctuation_delimiter = c.text;
    code_hl_string = c.string;
    code_hl_string_special = c.gold;
    code_hl_tag = c.blue;
    code_hl_type = c.type;
    code_hl_type_builtin = c.type;
    code_hl_variable = c.light_blue;
    code_hl_variable_builtin = c.blue;
    code_hl_variable_parameter = c.light_blue;

    # File tree
    file_tree_name_color = c.blue;
    file_tree_page_count_color = c.pale_green;
    file_tree_path_color = c.grey;
    file_tree_selected_fg_color = c.type;

    # Quote bar
    quote_caution = c.special;
    quote_default = c.green;
    quote_important = c.red;
    quote_note = c.link;
    quote_tip = c.green;
    quote_warning = c.gold2;

    # Headings, h_* is the H1 banner
    h_bg_color = c.selection;
    h_fg_color = c.text;
    h2_fg_color = c.blue;
    h3_fg_color = c.type;
    h4_fg_color = c.function;
    h5_fg_color = c.special;
    h6_fg_color = c.string;

    # Help box
    help_bg_color = c.widget;
    help_fg_color = c.text;
    help_title_color = c.blue;
  };
}
