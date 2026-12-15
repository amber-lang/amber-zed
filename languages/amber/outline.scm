(function_definition
  "pub"? @context
  "fun" @context
  name: (variable) @name) @item

(main_block
  "main" @name) @item

(test_block
  "test" @context
  name: (string)? @name) @item

(source_file
  (variable_init
    "pub"? @context
    ["let" "const"] @context
    name: (variable) @name) @item)

(source_file
  (variable_init_destruct
    "pub"? @context
    ["let" "const"] @context
    "[" @context
    (variable) @name
    ("," @context (variable) @name)*
    "]" @context) @item)
