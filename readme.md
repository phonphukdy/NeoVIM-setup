> [!note] 
> setup on: C:\Users\ASUS\AppData\Local\nvim\ - clone it here

# plugin i install in nvim
21/8/2025
- alpha
- catppucin
- lualine
- lsp-config
    - 
- neo-tree
- telescope
- treesitter

# 

# go to definition
> using gd on variable it's will go to other position
ctrl + o : backward
ctrl + i : foreward

# format
> use space + gf

# virtual mode
v           : virtual normal
ctrl + v    : virtual line
ctrl + q    : virtual block

# Neotree
?: open help (see all keys)

<CR>: open folder
o: open folder
A: Add directory
a: add
c: copy
C: close node (collapse)
l: open node (expand)           (seem not work)
d: delete
r: rename
s: split with window picker
v: vertical split with window picker
y: copy path to clipboard       
x: cut path to clipboard        
p: paste path from clipboard    

R: refresh                      (seem not work)
H: <show/hide> 'hidden items'
P: <open/close> preview file
D: filter directories

ctrl + w, l: 
ctrl + w, h:

%% not check this key below yet %%
         KEY(S)    COMMAND
              # -> fuzzy_sorter
              . -> set_root
              / -> fuzzy_finder
              < -> prev_source
  <2-LeftMouse> -> open
          <C-b> -> scroll_preview
          <C-f> -> scroll_preview
          <C-x> -> clear_filter
           <bs> -> navigate_up
           <cr> -> open
          <esc> -> cancel
        <space> -> toggle_node
              > -> next_source
              ? -> show_help
              A -> add_directory
              C -> close_node
              D -> fuzzy_finder_directory
              H -> toggle_hidden
              P -> toggle_preview
              R -> refresh
              S -> open_split
             [g -> prev_git_modified
             ]g -> next_git_modified
              a -> add
              b -> rename_basename
              c -> copy
              d -> delete
              e -> toggle_auto_expand_width
              f -> filter_on_submit
              i -> show_file_details
              l -> focus_preview
              m -> move
              o -> show_help
             oc -> order_by_created
             od -> order_by_diagnostics
             og -> order_by_git_status
             om -> order_by_modified
             on -> order_by_name
             os -> order_by_size
             ot -> order_by_type
              p -> paste_from_clipboard
              q -> close_window
              r -> rename
              s -> open_vsplit
              t -> open_tabnew
              w -> open_with_window_picker
              x -> cut_to_clipboard
              y -> copy_to_clipboard
              z -> close_all_nodes
