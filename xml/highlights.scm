; What to colour in an XML file, from the query that comes with tree-sitter-xml 0.7.0
; (LICENSE). The first part of a capture's name is what xmide goes by. Of several patterns
; for the same text, the last one wins. The text between the tags has no colour.

; Tags and their attributes

(STag (Name) @type)
(ETag (Name) @type)
(EmptyElemTag (Name) @type)
(Attribute (Name) @attribute)
(AttValue) @string

; What stands for a character or a text: &amp; &#233; &name; %name;

[(EntityRef) (CharRef) (PEReference)] @escape

[(CDStart) "]]>"] @keyword
(CData) @string

; The declaration at the top, and other instructions for programs

"xml" @keyword
["version" "encoding" "standalone"] @attribute
[(VersionNum) (EncName) "yes" "no"] @string
(XMLDecl ["\"" "'"] @string)
(PI) @string
(PI (PITarget) @keyword)
(XmlModelPI "xml-model" @keyword)
(StyleSheetPI "xml-stylesheet" @keyword)
(PseudoAtt (Name) @attribute)
(PseudoAttValue) @string

; The type of the document, and what it declares

["DOCTYPE" "ELEMENT" "ATTLIST" "ENTITY" "NOTATION" "NDATA" "PUBLIC" "SYSTEM"] @keyword
["EMPTY" "ANY" "#PCDATA" "#REQUIRED" "#IMPLIED" "#FIXED"] @keyword
[(StringType) (TokenizedType)] @keyword
(doctypedecl (Name) @type)
(elementdecl (Name) @type)
(contentspec (_ (Name) @type))
(AttlistDecl (Name) @type)
(AttDef (Name) @attribute)
(Enumeration (Nmtoken) @constant)
(GEDecl (Name) @constant)
(PEDecl (Name) @constant)
(NotationDecl (Name) @constant)
(NDataDecl (Name) @constant)
[(EntityValue) (PubidLiteral) (SystemLiteral)] @string

(Comment) @comment

; Punctuation

["=" "|" "*" "?" "+" "%"] @operator
["<" ">" "</" "/>" "<?" "?>" "<!" ","] @punctuation.delimiter
["(" ")" "[" "]"] @punctuation.bracket
(CDStart "[" @keyword)
