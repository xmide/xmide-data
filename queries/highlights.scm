; What to colour in a TOML file, from the query that comes with tree-sitter-toml-ng 0.7.0
; (grammar/LICENSE). The first part of a capture's name is what xmide goes by. Of several
; patterns for the same text, the last one wins.

; Keys. Those that name a table stand out from those of its values. The key `a.b.c` is a
; dotted key inside another, however many parts it has, and a query cannot say "at any
; depth": so a key is a table's unless it is a value's, of up to five parts.

(bare_key) @type
(quoted_key) @string

(pair (bare_key) @property)
(pair (dotted_key (bare_key) @property))
(pair (dotted_key (dotted_key (bare_key) @property)))
(pair (dotted_key (dotted_key (dotted_key (bare_key) @property))))
(pair (dotted_key (dotted_key (dotted_key (dotted_key (bare_key) @property)))))

; Values

(string) @string
(escape_sequence) @escape
(boolean) @constant
[(integer) (float)] @number
[(offset_date_time) (local_date_time) (local_date) (local_time)] @constant

(comment) @comment

; Punctuation

"=" @operator
["." ","] @punctuation.delimiter
["[" "]" "[[" "]]" "{" "}"] @punctuation.bracket
