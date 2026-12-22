; What to colour in an env file, from the query that comes with tree-sitter-dotenv 1.1.4
; (LICENSE). The first part of a capture's name is what xmide goes by. Of several patterns
; for the same text, the last one wins: a reference is part of a string too.

; Values

[(string) (value)] @string
(number) @number
(boolean) @constant

; Names, where they are given a value and where it is used ($NAME, ${NAME})

(assignment key: (identifier) @property)
(variable) @attribute

"export" @keyword

(comment) @comment

"=" @operator
