; What to colour in a YAML file, from the query that comes with tree-sitter-yaml 0.7.2
; (LICENSE). The first part of a capture's name is what xmide goes by. Of several patterns
; for the same text, the last one wins: a key is a string, or a number, too.

; Values

[
  (string_scalar)
  (double_quote_scalar)
  (single_quote_scalar)
  (block_scalar)
] @string
(escape_sequence) @escape
[(integer_scalar) (float_scalar)] @number
[(boolean_scalar) (null_scalar) (timestamp_scalar)] @constant

; Keys, of mappings written in lines and in braces

(block_mapping_pair key: (flow_node (plain_scalar (_) @property)))
(block_mapping_pair key: (flow_node [(double_quote_scalar) (single_quote_scalar)] @property))
(flow_mapping (_ key: (flow_node (plain_scalar (_) @property))))
(flow_mapping (_ key: (flow_node [(double_quote_scalar) (single_quote_scalar)] @property)))
(flow_sequence (flow_pair key: (flow_node (plain_scalar (_) @property))))
(flow_sequence
  (flow_pair key: (flow_node [(double_quote_scalar) (single_quote_scalar)] @property)))

; A value with a name, where it is given (&name) and where it is used (*name)

[(anchor) (alias)] @attribute
(tag) @type
[(yaml_directive) (tag_directive) (reserved_directive)] @keyword

(comment) @comment

; Punctuation

["," "-" ":" "?" "|" ">" "---" "..."] @punctuation.delimiter
["[" "]" "{" "}"] @punctuation.bracket
