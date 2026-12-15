; General captures first: later, more specific patterns take precedence in Zed.

(variable) @variable

; Comments

(comment) @comment
(doc_comment) @comment.doc
(shebang) @preproc
(preprocessor_directive) @attribute

; Literals

(string) @string
(escape_sequence) @string.escape
(command) @string.special
(command_option) @constant
(integer) @number
(number) @number
(boolean) @boolean
(null) @constant
(status) @variable.special

(command
  "$" @punctuation.special)

; Types

(type_name_symbol) @type

; Parameters

(function_parameter_list_item
  name: (variable) @variable.parameter)

(main_block
  args: (variable) @variable.parameter)

(handler_failed
  (variable) @variable.parameter)

(handler_exited
  (variable) @variable.parameter)

; Functions

(function_definition
  name: (variable) @function)

(function_call
  name: (variable) @function)

(builtin) @function.builtin

(nameof
  "nameof" @function.builtin)

; Keywords

[
  "let"
  "const"
  "pub"
  "fun"
  "return"
  "import"
  "from"
  "if"
  "else"
  "then"
  "for"
  "in"
  "while"
  "loop"
  "break"
  "continue"
  "main"
  "test"
  "fail"
  "failed"
  "succeeded"
  "exited"
] @keyword

(import_item
  "as" @keyword)

(reference) @keyword
(command_modifier) @keyword
(handler_propagation) @operator

[
  "and"
  "or"
  "not"
  "is"
  "len"
] @keyword

(type_operation
  "as" @keyword)

; Operators

[
  "="
  "+="
  "-="
  "*="
  "/="
  "%="
  "+"
  "-"
  "*"
  "/"
  "%"
  "=="
  "!="
  "<"
  "<="
  ">"
  ">="
  ".."
  "..="
  "|"
] @operator

(function_definition
  "?" @operator)

; Punctuation

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  ":"
  ";"
] @punctuation.delimiter

; Interpolation braces come after the generic brackets so they take precedence

(interpolation
  "{" @punctuation.special
  "}" @punctuation.special)
