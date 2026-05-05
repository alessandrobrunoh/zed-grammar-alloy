; Literals
; --------

(boolean) @boolean
(comment) @comment
(string) @string
(number) @constant.number
(null) @constant.builtin

; Punctuation
; -----------

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
]  @punctuation.bracket

[
  "."
  ","
] @punctuation.delimiter

[
  "="
] @operator

; Function definitions
;---------------------

(function
  name: (identifier) @function)

(block 
  name: (identifier) @type.builtin
  label: (string)? @label)

(attribute name: (identifier) @variable.other.member)

(identifier) @variable
