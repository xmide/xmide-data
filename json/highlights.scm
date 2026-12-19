; What to colour in a JSON file, from the query that comes with tree-sitter-json 0.24.8
; (LICENSE). The first part of a capture's name is what xmide goes by. Of several patterns
; for the same text, the last one wins: a key is a string too.

(string) @string
(pair key: (string) @property)
(escape_sequence) @escape

(number) @number
[(true) (false) (null)] @constant

; Not in the standard, but many tools take them in their settings.
(comment) @comment

[":" ","] @punctuation.delimiter
["[" "]" "{" "}"] @punctuation.bracket
