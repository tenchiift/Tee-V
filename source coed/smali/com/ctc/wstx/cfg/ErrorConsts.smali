###### Class com.ctc.wstx.cfg.ErrorConsts (com.ctc.wstx.cfg.ErrorConsts)
.class public Lcom/ctc/wstx/cfg/ErrorConsts;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/xml/stream/XMLStreamConstants;


# static fields
.field public static ERR_BRACKET_IN_TEXT:Ljava/lang/String; = "String \']]>\' not allowed in textual content, except as the end marker of CDATA section"

.field public static ERR_CDATA_IN_EPILOG:Ljava/lang/String; = " (CDATA not allowed in prolog/epilog)"

.field public static ERR_DTD_ATTR_TYPE:Ljava/lang/String; = "; expected one of type (CDATA, ID, IDREF, IDREFS, ENTITY, ENTITIES NOTATION, NMTOKEN or NMTOKENS)"

.field public static ERR_DTD_DEFAULT_TYPE:Ljava/lang/String; = "; expected #REQUIRED, #IMPLIED or #FIXED"

.field public static ERR_DTD_DUP:Ljava/lang/String; = "Duplicate DOCTYPE declaration"

.field public static ERR_DTD_ELEM_REDEFD:Ljava/lang/String; = "Trying to redefine element \"{0}\" (originally defined at {1})"

.field public static ERR_DTD_IN_EPILOG:Ljava/lang/String; = "Can not have DOCTYPE declaration in epilog"

.field public static ERR_DTD_MAINLEVEL_KEYWORD:Ljava/lang/String; = "; expected a keyword (ATTLIST, ELEMENT, ENTITY, NOTATION), comment, or conditional section"

.field public static ERR_DTD_NOTATION_REDEFD:Ljava/lang/String; = "Trying to redefine notation \"{0}\" (originally defined at {1})"

.field public static ERR_DTD_UNDECLARED_ENTITY:Ljava/lang/String; = "Undeclared {0} entity \"{1}\""

.field public static ERR_DTD_XML_ID:Ljava/lang/String; = "Attribute xml:id has to have attribute type of ID, as per Xml:id specification"

.field public static ERR_DTD_XML_SPACE:Ljava/lang/String; = "Attribute xml:space has to be defined of type enumerated, and have 1 or 2 values, \'default\' and/or \'preserve\'"

.field public static ERR_HYPHENS_IN_COMMENT:Ljava/lang/String; = "String \'--\' not allowed in comment (missing \'>\'?)"

.field public static ERR_INTERNAL:Ljava/lang/String; = "Internal error"

.field public static ERR_NS_EMPTY:Ljava/lang/String; = "Non-default namespace can not map to empty URI (as per Namespace 1.0 # 2) in XML 1.0 documents"

.field public static ERR_NS_REDECL_XML:Ljava/lang/String; = "Trying to redeclare prefix \"xml\" from its default URI \"http://www.w3.org/XML/1998/namespace\" to \"{0}\""

.field public static ERR_NS_REDECL_XMLNS:Ljava/lang/String; = "Trying to declare prefix \"xmlns\" (illegal as per NS 1.1 #4)"

.field public static ERR_NS_REDECL_XMLNS_URI:Ljava/lang/String; = "Trying to bind URI \"http://www.w3.org/2000/xmlns/\" to prefix \"{0}\" (can not be explicitly bound)"

.field public static ERR_NS_REDECL_XML_URI:Ljava/lang/String; = "Trying to bind URI \"http://www.w3.org/XML/1998/namespace\" to prefix \"{0}\" (can only bind to \"xml\")"

.field public static ERR_NS_UNDECLARED:Ljava/lang/String; = "Undeclared namespace prefix \"{0}\""

.field public static ERR_NS_UNDECLARED_FOR_ATTR:Ljava/lang/String; = "Undeclared namespace prefix \"{0}\" (for attribute \"{1}\")"

.field public static ERR_NULL_ARG:Ljava/lang/String; = "Illegal to pass null as argument"

.field public static ERR_STATE_NOT_ELEM:Ljava/lang/String; = "Current event not START_ELEMENT or END_ELEMENT"

.field public static ERR_STATE_NOT_ELEM_OR_TEXT:Ljava/lang/String; = "Current event ({0}) not START_ELEMENT, END_ELEMENT, CHARACTERS or CDATA"

.field public static ERR_STATE_NOT_PI:Ljava/lang/String; = "Current event not PROCESSING_INSTRUCTION"

.field public static ERR_STATE_NOT_STELEM:Ljava/lang/String; = "Current event not START_ELEMENT"

.field public static ERR_UNEXP_KEYWORD:Ljava/lang/String; = "Unexpected keyword \"{0}\"; expected \"{1}\""

.field public static ERR_UNKNOWN_FEATURE:Ljava/lang/String; = "Unrecognized feature \"{0}\""

.field public static ERR_VLD_ANY:Ljava/lang/String; = "Element <{0}> has ANY content specification; can not contain {1}"

.field public static ERR_VLD_EMPTY:Ljava/lang/String; = "Element <{0}> has EMPTY content specification; can not contain {1}"

.field public static ERR_VLD_NON_MIXED:Ljava/lang/String; = "Element <{0}> has non-mixed content specification; can not contain non-white space text, or any CDATA sections"

.field public static ERR_VLD_UNKNOWN_ATTR:Ljava/lang/String; = "Element <{0}> has no attribute \"{1}\""

.field public static ERR_VLD_UNKNOWN_ELEM:Ljava/lang/String; = "Undefined element <{0}> encountered"

.field public static ERR_VLD_WRONG_ROOT:Ljava/lang/String; = "Unexpected root element <{0}>; expected <{0}> as per DOCTYPE declaration"

.field public static ERR_WF_ENTITY_EXT_DECLARED:Ljava/lang/String; = "Entity \"{0}\" declared externally, but referenced from a document declared \'standalone=\"yes\"\'"

.field public static ERR_WF_GE_UNDECLARED:Ljava/lang/String; = "Undeclared general entity \"{0}\""

.field public static ERR_WF_GE_UNDECLARED_SA:Ljava/lang/String; = "Undeclared general entity \"{0}\" (document in stand-alone mode; perhaps declared externally?)"

.field public static ERR_WF_PI_MISSING_TARGET:Ljava/lang/String; = "Missing processing instruction target"

.field public static ERR_WF_PI_XML_MISSING_SPACE:Ljava/lang/String; = "expected either space or \"?>\" after PI target"

.field public static ERR_WF_PI_XML_TARGET:Ljava/lang/String; = "Illegal processing instruction target (\"{0}\"); \'xml\' (case insensitive) is reserved by the specs."

.field public static ERR_XML_10_VS_11:Ljava/lang/String; = "XML 1.0 document can not refer to XML 1.1 parsed external entities"

.field public static WERR_ATTR_NO_ELEM:Ljava/lang/String; = "Trying to write an attribute when there is no open start element."

.field public static WERR_CDATA_CONTENT:Ljava/lang/String; = "Illegal input: CDATA block has embedded \']]>\' in it (index {0})"

.field public static WERR_COMMENT_CONTENT:Ljava/lang/String; = "Illegal input: comment content has embedded \'--\' in it (index {0})"

.field public static WERR_NAME_EMPTY:Ljava/lang/String; = "Illegal to pass empty name"

.field public static WERR_NAME_ILLEGAL_CHAR:Ljava/lang/String; = "Illegal name character {0} in name \"{1}\" (index #{2})"

.field public static WERR_NAME_ILLEGAL_FIRST_CHAR:Ljava/lang/String; = "Illegal first name character {0} in name \"{1}\""

.field public static WERR_PROLOG_CDATA:Ljava/lang/String; = "Trying to output a CDATA block outside main element tree (in prolog or epilog)"

.field public static WERR_PROLOG_NONWS_TEXT:Ljava/lang/String; = "Trying to output non-whitespace characters outside main element tree (in prolog or epilog)"

.field public static WERR_PROLOG_SECOND_ROOT:Ljava/lang/String; = "Trying to output second root, <{0}>"

.field public static WT_ATTR_DECL:Ljava/lang/String; = "attribute declaration"

.field public static WT_DT_DECL:Ljava/lang/String; = "doctype declaration"

.field public static WT_ELEM_DECL:Ljava/lang/String; = "element declaration"

.field public static WT_ENT_DECL:Ljava/lang/String; = "entity declaration"

.field public static WT_NS_DECL:Ljava/lang/String; = "namespace declaration"

.field public static WT_VALIDATION:Ljava/lang/String; = "schema validation"

.field public static WT_XML_DECL:Ljava/lang/String; = "xml declaration"

.field public static W_DTD_ATTR_REDECL:Ljava/lang/String; = "Attribute \"{0}\" already declared for element <{1}>; ignoring re-declaration"

.field public static W_DTD_DUP_ATTR:Ljava/lang/String; = "Attribute \"{0}\" (for element <{1}>) declared multiple times"

.field public static W_MISSING_DTD:Ljava/lang/String; = "Missing DOCTYPE declaration in validating mode; can not validate elements or attributes"

.field public static W_MIXED_ENCODINGS:Ljava/lang/String; = "Inconsistent text encoding; declared as \"{0}\" in xml declaration, application had passed \"{1}\""

.field public static W_UNDEFINED_ELEM:Ljava/lang/String; = "Undefined element \"{0}\"; referred to by attribute(s)"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static tokenTypeDesc(I)Ljava/lang/String;
    .registers 3

    packed-switch p0, :pswitch_data_2e

    :pswitch_3
    const-string v0, "["

    const-string v1, "]"

    invoke-static {p0, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_c
    const-string p0, "CDATA"

    return-object p0

    :pswitch_f
    const-string p0, "DTD"

    return-object p0

    :pswitch_12
    const-string p0, "ENTITY_REFERENCE"

    return-object p0

    :pswitch_15
    const-string p0, "END_DOCUMENT"

    return-object p0

    :pswitch_18
    const-string p0, "START_DOCUMENT"

    return-object p0

    :pswitch_1b
    const-string p0, "SPACE"

    return-object p0

    :pswitch_1e
    const-string p0, "COMMENT"

    return-object p0

    :pswitch_21
    const-string p0, "CHARACTERS"

    return-object p0

    :pswitch_24
    const-string p0, "PROCESSING_INSTRUCTION"

    return-object p0

    :pswitch_27
    const-string p0, "END_ELEMENT"

    return-object p0

    :pswitch_2a
    const-string p0, "START_ELEMENT"

    return-object p0

    nop

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_3
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method
