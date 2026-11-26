###### Class org.codehaus.stax2.ri.dom.DOMWrappingReader (org.codehaus.stax2.ri.dom.DOMWrappingReader)
.class public abstract Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/codehaus/stax2/XMLStreamReader2;
.implements Lorg/codehaus/stax2/AttributeInfo;
.implements Lorg/codehaus/stax2/DTDInfo;
.implements Lorg/codehaus/stax2/LocationInfo;
.implements Ljavax/xml/namespace/NamespaceContext;
.implements Ljavax/xml/stream/XMLStreamConstants;


# static fields
.field protected static final ERR_STATE_NOT_ELEM:I = 0x2

.field protected static final ERR_STATE_NOT_PI:I = 0x3

.field protected static final ERR_STATE_NOT_START_ELEM:I = 0x1

.field protected static final ERR_STATE_NOT_TEXTUAL:I = 0x4

.field protected static final ERR_STATE_NOT_TEXTUAL_OR_ELEM:I = 0x6

.field protected static final ERR_STATE_NOT_TEXTUAL_XXX:I = 0x5

.field protected static final ERR_STATE_NO_LOCALNAME:I = 0x7

.field protected static final INT_SPACE:I = 0x20

.field private static final MASK_GET_ELEMENT_TEXT:I = 0x1250

.field private static final MASK_GET_TEXT:I = 0x1a70

.field private static final MASK_GET_TEXT_XXX:I = 0x1070

.field protected static final MASK_TYPED_ACCESS_BINARY:I = 0x1052


# instance fields
.field protected _attrList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/w3c/dom/Node;",
            ">;"
        }
    .end annotation
.end field

.field protected _base64Decoder:Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

.field protected _cfgInternNames:Z

.field protected _cfgInternNsURIs:Z

.field protected final _cfgNsAware:Z

.field protected _coalescedText:Ljava/lang/String;

.field protected final _coalescing:Z

.field protected _currEvent:I

.field protected _currNode:Lorg/w3c/dom/Node;

.field protected _decoderFactory:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

.field protected _depth:I

.field protected _nsDeclList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected final _rootNode:Lorg/w3c/dom/Node;

.field protected final _systemId:Ljava/lang/String;

.field protected _textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;


# direct methods
.method public constructor <init>(Ljavax/xml/transform/dom/DOMSource;ZZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgInternNames:Z

    iput-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgInternNsURIs:Z

    const/4 v1, 0x7

    iput v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    iput v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_depth:I

    new-instance v0, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_base64Decoder:Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

    invoke-virtual {p1}, Ljavax/xml/transform/dom/DOMSource;->getNode()Lorg/w3c/dom/Node;

    move-result-object v0

    if-eqz v0, :cond_58

    iput-boolean p2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgNsAware:Z

    iput-boolean p3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescing:Z

    invoke-virtual {p1}, Ljavax/xml/transform/dom/DOMSource;->getSystemId()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_systemId:Ljava/lang/String;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_53

    const/16 p2, 0x9

    if-eq p1, p2, :cond_53

    const/16 p2, 0xb

    if-ne p1, p2, :cond_3b

    goto :goto_53

    :cond_3b
    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Can not create an XMLStreamReader for a DOM node of type "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_53
    :goto_53
    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_rootNode:Lorg/w3c/dom/Node;

    return-void

    :cond_58
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Can not pass null Node for constructing a DOM-based XMLStreamReader"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private _calcNsAndAttrLists(Z)V
    .registers 12

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v0

    invoke-interface {v0}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v1

    if-nez v1, :cond_13

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    iput-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    return-void

    :cond_13
    iget-boolean v2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgNsAware:Z

    const/4 v3, 0x0

    if-nez v2, :cond_32

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    :goto_1f
    if-ge v3, v1, :cond_2d

    iget-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0, v3}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_2d
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    return-void

    :cond_32
    const/4 v2, 0x0

    move-object v4, v2

    move-object v5, v4

    :goto_35
    if-ge v3, v1, :cond_9e

    invoke-interface {v0, v3}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getPrefix()Ljava/lang/String;

    move-result-object v7

    const-string v8, "xmlns"

    if-eqz v7, :cond_64

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_4a

    goto :goto_64

    :cond_4a
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5f

    if-eqz p1, :cond_9b

    if-nez v4, :cond_5b

    new-instance v4, Ljava/util/ArrayList;

    sub-int v7, v1, v3

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(I)V

    :cond_5b
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9b

    :cond_5f
    invoke-interface {v6}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v7

    goto :goto_7e

    :cond_64
    :goto_64
    invoke-interface {v6}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7d

    if-eqz p1, :cond_9b

    if-nez v4, :cond_79

    new-instance v4, Ljava/util/ArrayList;

    sub-int v7, v1, v3

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(I)V

    :cond_79
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9b

    :cond_7d
    move-object v7, v2

    :goto_7e
    if-nez v5, :cond_89

    new-instance v5, Ljava/util/ArrayList;

    sub-int v8, v1, v3

    mul-int/lit8 v8, v8, 0x2

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    :cond_89
    invoke-virtual {p0, v7}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internNsURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9b
    :goto_9b
    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_9e
    if-nez v4, :cond_a2

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_a2
    iput-object v4, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    if-nez v5, :cond_a8

    sget-object v5, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_a8
    iput-object v5, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    return-void
.end method

.method private _constructQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;
    .registers 5

    new-instance v0, Ljavax/xml/namespace/QName;

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internNsURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p3}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {v0, p1, p2, p3}, Ljavax/xml/namespace/QName;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private _safeGetLocalName(Lorg/w3c/dom/Node;)Ljava/lang/String;
    .registers 3

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    return-object v0
.end method

.method private final checkExpand(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)Z
    .registers 3

    instance-of v0, p1, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;

    if-eqz v0, :cond_b

    check-cast p1, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;

    invoke-virtual {p1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BaseArrayDecoder;->expand()V

    const/4 p1, 0x1

    return p1

    :cond_b
    const/4 p1, 0x0

    return p1
.end method

.method private coalesceTypedText(Lorg/w3c/dom/Node;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->reset()V

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    :goto_8
    if-eqz p1, :cond_4c

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_39

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3e

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3e

    const/4 v1, 0x7

    if-eq v0, v1, :cond_47

    const/16 v1, 0x8

    if-eq v0, v1, :cond_47

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected DOM node type ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") when trying to decode Typed content"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    goto :goto_47

    :cond_39
    const-string v0, "Element content can not contain child START_ELEMENT when using Typed Access methods"

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    :cond_3e
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->append(Ljava/lang/String;)V

    :cond_47
    :goto_47
    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object p1

    goto :goto_8

    :cond_4c
    iget-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-virtual {p1}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->get()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private handleIllegalAttrIndex(I)V
    .registers 6

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    check-cast v0, Lorg/w3c/dom/Element;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v1

    invoke-interface {v1}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v1

    const-string v2, "Illegal attribute index "

    const-string v3, "; element <"

    invoke-static {p1, v2, v3}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "> has "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v1, :cond_25

    const-string v0, "no"

    goto :goto_29

    :cond_25
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_29
    const-string v1, " attributes"

    invoke-static {p1, v0, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private handleIllegalNsIndex(I)V
    .registers 4

    const-string v0, "Illegal namespace declaration index "

    const-string v1, " (has "

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getNamespaceCount()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ns declarations)"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public _base64Decoder()Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_base64Decoder:Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_base64Decoder:Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_base64Decoder:Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

    return-object v0
.end method

.method public _constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;
    .registers 5

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    const-string v0, ""

    :cond_8
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v1

    if-nez v1, :cond_14

    new-instance v1, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-direct {v1, p2, v0, p1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/IllegalArgumentException;)V

    return-object v1

    :cond_14
    new-instance p1, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-direct {p1, p2, v0, v1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-object p1
.end method

.method public _constructTypeException(Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;
    .registers 5

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    if-nez v0, :cond_c

    new-instance v0, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-direct {v0, p2, p1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_c
    new-instance v1, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-direct {v1, p2, p1, v0}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-object v1
.end method

.method public _decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;
    .registers 2

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    if-nez v0, :cond_b

    new-instance v0, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    invoke-direct {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;-><init>()V

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory:Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    return-object v0
.end method

.method public _getAttributeAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Ljava/lang/String;)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v2

    const/4 v2, 0x0

    :goto_8
    if-ge v1, v0, :cond_4b

    :cond_a
    :try_start_a
    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-gt v4, v5, :cond_17

    add-int/lit8 v1, v1, 0x1

    if-lt v1, v0, :cond_a

    goto :goto_4b

    :cond_17
    add-int/lit8 v4, v1, 0x1

    :goto_19
    if-ge v4, v0, :cond_26

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-le v6, v5, :cond_26

    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :catch_24
    move-exception p1

    goto :goto_3d

    :cond_26
    add-int/lit8 v5, v4, 0x1

    invoke-virtual {p2, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, v3}, Lorg/codehaus/stax2/typed/TypedArrayDecoder;->decodeValue(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->checkExpand(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)Z

    move-result v1
    :try_end_38
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_38} :catch_24

    if-nez v1, :cond_3b

    return v2

    :cond_3b
    move v1, v5

    goto :goto_8

    :goto_3d
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p2

    new-instance v0, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v3, v1, p2, p1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;Ljava/lang/IllegalArgumentException;)V

    throw v0

    :cond_4b
    :goto_4b
    return v2
.end method

.method public _internName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p1, :cond_5

    const-string p1, ""

    return-object p1

    :cond_5
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgInternNames:Z

    if-eqz v0, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object p1

    :cond_d
    return-object p1
.end method

.method public _internNsURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p1, :cond_5

    const-string p1, ""

    return-object p1

    :cond_5
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgInternNsURIs:Z

    if-eqz v0, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->intern()Ljava/lang/String;

    move-result-object p1

    :cond_d
    return-object p1
.end method

.method public close()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    return-void
.end method

.method public closeCompletely()V
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    return-void
.end method

.method public coalesceText(I)V
    .registers 5

    iget-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-virtual {p1}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->reset()V

    iget-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->append(Ljava/lang/String;)V

    :goto_10
    iget-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object p1

    const/4 v0, 0x4

    if-eqz p1, :cond_2f

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_23

    if-eq v1, v0, :cond_23

    goto :goto_2f

    :cond_23
    iput-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->append(Ljava/lang/String;)V

    goto :goto_10

    :cond_2f
    :goto_2f
    iget-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-virtual {p1}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->get()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescedText:Ljava/lang/String;

    iput v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return-void
.end method

.method public findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 10

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    check-cast v0, Lorg/w3c/dom/Element;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v0

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_19

    const/4 p1, 0x0

    :cond_19
    invoke-interface {v0}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1f
    if-ge v4, v2, :cond_50

    invoke-interface {v0, v4}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    invoke-direct {p0, v5}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_safeGetLocalName(Lorg/w3c/dom/Node;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4d

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3e

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_3c

    goto :goto_3e

    :cond_3c
    const/4 v6, 0x0

    goto :goto_3f

    :cond_3e
    :goto_3e
    const/4 v6, 0x1

    :goto_3f
    if-nez p1, :cond_44

    if-eqz v6, :cond_4d

    goto :goto_4c

    :cond_44
    if-nez v6, :cond_4d

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4d

    :goto_4c
    return v4

    :cond_4d
    add-int/lit8 v4, v4, 0x1

    goto :goto_1f

    :cond_50
    const/4 p1, -0x1

    return p1
.end method

.method public findErrorDesc(II)Ljava/lang/String;
    .registers 5

    invoke-static {p2}, Lorg/codehaus/stax2/ri/Stax2Util;->eventTypeDesc(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "Current event "

    const-string v1, "Current event ("

    packed-switch p1, :pswitch_data_46

    const-string p2, "Internal error (unrecognized error type: "

    const-string v0, ")"

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_14
    const-string p1, ") has no local name"

    invoke-static {v1, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1b
    const-string p1, " not START_ELEMENT, END_ELEMENT, CHARACTERS or CDATA"

    invoke-static {v1, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_22
    const-string p1, ", needs to be one of CHARACTERS, CDATA, SPACE or COMMENT"

    invoke-static {v0, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_29
    const-string p1, ") not a textual event"

    invoke-static {v1, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_30
    const-string p1, ") needs to be PROCESSING_INSTRUCTION"

    invoke-static {v1, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_37
    const-string p1, ", needs to be START_ELEMENT or END_ELEMENT"

    invoke-static {v0, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_3e
    const-string p1, ", needs to be START_ELEMENT"

    invoke-static {v0, p2, p1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_3e
        :pswitch_37
        :pswitch_30
        :pswitch_29
        :pswitch_22
        :pswitch_1b
        :pswitch_14
    .end packed-switch
.end method

.method public final getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/codehaus/stax2/ri/Stax2Util;->trimSpaces(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_10

    :try_start_a
    invoke-virtual {p2}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->handleEmptyValue()V

    return-void

    :catch_e
    move-exception p2

    goto :goto_14

    :cond_10
    invoke-virtual {p2, p1}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->decode(Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_13} :catch_e

    return-void

    :goto_14
    invoke-virtual {p0, p2, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    throw p1
.end method

.method public getAttributeAsArray(ILorg/codehaus/stax2/typed/TypedArrayDecoder;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_getAttributeAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getAttributeAsBinary(I)[B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lorg/codehaus/stax2/typed/Base64Variants;->getDefaultVariant()Lorg/codehaus/stax2/typed/Base64Variant;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAsBinary(ILorg/codehaus/stax2/typed/Base64Variant;)[B

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsBinary(ILorg/codehaus/stax2/typed/Base64Variant;)[B
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_base64Decoder()Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1, p1}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->init(Lorg/codehaus/stax2/typed/Base64Variant;ZLjava/lang/String;)V

    :try_start_c
    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->decodeCompletely()[B

    move-result-object p1
    :try_end_10
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_10} :catch_11

    return-object p1

    :catch_11
    move-exception p2

    invoke-virtual {p0, p2, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    throw p1
.end method

.method public getAttributeAsBoolean(I)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getBooleanDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->getValue()Z

    move-result p1

    return p1
.end method

.method public getAttributeAsDecimal(I)Ljava/math/BigDecimal;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDecimalDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;->getValue()Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsDouble(I)D
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->getValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getAttributeAsDoubleArray(I)[D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_getAttributeAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Ljava/lang/String;)I

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;->getValues()[D

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsFloat(I)F
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->getValue()F

    move-result p1

    return p1
.end method

.method public getAttributeAsFloatArray(I)[F
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_getAttributeAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Ljava/lang/String;)I

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;->getValues()[F

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsInt(I)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->getValue()I

    move-result p1

    return p1
.end method

.method public getAttributeAsIntArray(I)[I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_getAttributeAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Ljava/lang/String;)I

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;->getValues()[I

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsInteger(I)Ljava/math/BigInteger;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntegerDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;->getValue()Ljava/math/BigInteger;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsLong(I)J
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getAttributeAsLongArray(I)[J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongArrayDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeValue(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_getAttributeAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;Ljava/lang/String;)I

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;->getValues()[J

    move-result-object p1

    return-object p1
.end method

.method public getAttributeAsQName(I)Ljavax/xml/namespace/QName;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getQNameDecoder(Ljavax/xml/namespace/NamespaceContext;)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getAttributeAs(ILorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->getValue()Ljavax/xml/namespace/QName;

    move-result-object p1

    return-object p1
.end method

.method public getAttributeCount()I
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    if-nez v0, :cond_f

    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    invoke-virtual {p0, p1, p2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->findAttributeIndex(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public getAttributeInfo()Lorg/codehaus/stax2/AttributeInfo;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    return-object p0
.end method

.method public getAttributeLocalName(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    if-nez v0, :cond_f

    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2b

    if-gez p1, :cond_1a

    goto :goto_2b

    :cond_1a
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/Attr;

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_safeGetLocalName(Lorg/w3c/dom/Node;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2b
    :goto_2b
    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalAttrIndex(I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeName(I)Ljavax/xml/namespace/QName;
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    if-nez v0, :cond_f

    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_33

    if-gez p1, :cond_1a

    goto :goto_33

    :cond_1a
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/Attr;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_safeGetLocalName(Lorg/w3c/dom/Node;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, v1, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_constructQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object p1

    return-object p1

    :cond_33
    :goto_33
    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalAttrIndex(I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeNamespace(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    if-nez v0, :cond_f

    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2b

    if-gez p1, :cond_1a

    goto :goto_2b

    :cond_1a
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/Attr;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internNsURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2b
    :goto_2b
    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalAttrIndex(I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributePrefix(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    if-nez v0, :cond_f

    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_2b

    if-gez p1, :cond_1a

    goto :goto_2b

    :cond_1a
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/Attr;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2b
    :goto_2b
    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalAttrIndex(I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeType(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    if-nez v0, :cond_f

    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_1d

    if-gez p1, :cond_1a

    goto :goto_1d

    :cond_1a
    const-string p1, "CDATA"

    return-object p1

    :cond_1d
    :goto_1d
    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalAttrIndex(I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeValue(I)Ljava/lang/String;
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    if-nez v0, :cond_f

    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_27

    if-gez p1, :cond_1a

    goto :goto_27

    :cond_1a
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/Attr;

    invoke-interface {p1}, Lorg/w3c/dom/Attr;->getValue()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_27
    :goto_27
    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalAttrIndex(I)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    check-cast v0, Lorg/w3c/dom/Element;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_1a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1a

    move-object p1, v1

    :cond_1a
    invoke-interface {v0, p1, p2}, Lorg/w3c/dom/NamedNodeMap;->getNamedItemNS(Ljava/lang/String;Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/Attr;

    if-nez p1, :cond_23

    return-object v1

    :cond_23
    invoke-interface {p1}, Lorg/w3c/dom/Attr;->getValue()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getCharacterEncodingScheme()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getCurrentLocation()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 2

    sget-object v0, Lorg/codehaus/stax2/XMLStreamLocation2;->NOT_AVAILABLE:Lorg/codehaus/stax2/XMLStreamLocation2;

    return-object v0
.end method

.method public getDTDInfo()Lorg/codehaus/stax2/DTDInfo;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/16 v1, 0xb

    if-eq v0, v1, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    return-object p0
.end method

.method public getDTDInternalSubset()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getDTDPublicId()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    check-cast v0, Lorg/w3c/dom/DocumentType;

    invoke-interface {v0}, Lorg/w3c/dom/DocumentType;->getPublicId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDTDRootName()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    check-cast v0, Lorg/w3c/dom/DocumentType;

    invoke-interface {v0}, Lorg/w3c/dom/DocumentType;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_13
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDTDSystemId()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    check-cast v0, Lorg/w3c/dom/DocumentType;

    invoke-interface {v0}, Lorg/w3c/dom/DocumentType;->getSystemId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDepth()I
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_depth:I

    return v0
.end method

.method public getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementText()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/codehaus/stax2/ri/Stax2Util;->trimSpaces(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10

    :try_start_a
    invoke-virtual {p1}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->handleEmptyValue()V

    return-void

    :catch_e
    move-exception p1

    goto :goto_14

    :cond_10
    invoke-virtual {p1, v0}, Lorg/codehaus/stax2/typed/TypedValueDecoder;->decode(Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_13} :catch_e

    return-void

    :goto_14
    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object p1

    throw p1
.end method

.method public getElementAsBinary()[B
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lorg/codehaus/stax2/typed/Base64Variants;->getDefaultVariant()Lorg/codehaus/stax2/typed/Base64Variant;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAsBinary(Lorg/codehaus/stax2/typed/Base64Variant;)[B

    move-result-object v0

    return-object v0
.end method

.method public getElementAsBinary(Lorg/codehaus/stax2/typed/Base64Variant;)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_base64Decoder()Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->getByteAggregator()Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->startAggregation()[B

    move-result-object v1

    :goto_c
    array-length v2, v1

    const/4 v3, 0x0

    :cond_e
    invoke-virtual {p0, v1, v3, v2, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->readElementAsBinary([BIILorg/codehaus/stax2/typed/Base64Variant;)I

    move-result v4

    const/4 v5, 0x1

    if-ge v4, v5, :cond_1a

    invoke-virtual {v0, v1, v3}, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->aggregateAll([BI)[B

    move-result-object p1

    return-object p1

    :cond_1a
    add-int/2addr v3, v4

    sub-int/2addr v2, v4

    if-gtz v2, :cond_e

    invoke-virtual {v0, v1}, Lorg/codehaus/stax2/ri/Stax2Util$ByteAggregator;->addFullBlock([B)[B

    move-result-object v1

    goto :goto_c
.end method

.method public getElementAsBoolean()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getBooleanDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$BooleanDecoder;->getValue()Z

    move-result v0

    return v0
.end method

.method public getElementAsDecimal()Ljava/math/BigDecimal;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDecimalDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DecimalDecoder;->getValue()Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0
.end method

.method public getElementAsDouble()D
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleDecoder;->getValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public getElementAsFloat()F
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatDecoder;->getValue()F

    move-result v0

    return v0
.end method

.method public getElementAsInt()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntDecoder;->getValue()I

    move-result v0

    return v0
.end method

.method public getElementAsInteger()Ljava/math/BigInteger;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntegerDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntegerDecoder;->getValue()Ljava/math/BigInteger;

    move-result-object v0

    return-object v0
.end method

.method public getElementAsLong()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongDecoder()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongDecoder;->getValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getElementAsQName()Ljavax/xml/namespace/QName;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getQNameDecoder(Ljavax/xml/namespace/NamespaceContext;)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getElementAs(Lorg/codehaus/stax2/typed/TypedValueDecoder;)V

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$QNameDecoder;->getValue()Ljavax/xml/namespace/QName;

    move-result-object v0

    return-object v0
.end method

.method public getElementText()Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportParseProblem(I)V

    :cond_8
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescing:Z

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x5

    const/4 v5, 0x2

    if-eqz v0, :cond_41

    const/4 v0, 0x0

    :cond_11
    :goto_11
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->next()I

    move-result v6

    if-ne v6, v5, :cond_1c

    if-nez v0, :cond_1b

    const-string v0, ""

    :cond_1b
    return-object v0

    :cond_1c
    if-eq v6, v4, :cond_11

    if-ne v6, v3, :cond_21

    goto :goto_11

    :cond_21
    shl-int v6, v1, v6

    and-int/lit16 v6, v6, 0x1250

    if-nez v6, :cond_2a

    invoke-virtual {p0, v2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportParseProblem(I)V

    :cond_2a
    if-nez v0, :cond_31

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    :cond_31
    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_11

    :cond_41
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->reset()V

    :cond_46
    :goto_46
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->next()I

    move-result v0

    if-ne v0, v5, :cond_53

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-virtual {v0}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->get()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_53
    if-eq v0, v4, :cond_46

    if-ne v0, v3, :cond_58

    goto :goto_46

    :cond_58
    shl-int v0, v1, v0

    and-int/lit16 v0, v0, 0x1250

    if-nez v0, :cond_61

    invoke-virtual {p0, v2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportParseProblem(I)V

    :cond_61
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_textBuffer:Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lorg/codehaus/stax2/ri/Stax2Util$TextBuffer;->append(Ljava/lang/String;)V

    goto :goto_46
.end method

.method public getEncoding()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getCharacterEncodingScheme()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getEndLocation()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    sget-object v0, Lorg/codehaus/stax2/XMLStreamLocation2;->NOT_AVAILABLE:Lorg/codehaus/stax2/XMLStreamLocation2;

    return-object v0
.end method

.method public getEndingByteOffset()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getEndingCharOffset()J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getErrorLocation()Ljavax/xml/stream/Location;
    .registers 2

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getCurrentLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    :cond_a
    return-object v0
.end method

.method public getEventType()I
    .registers 2

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v0
.end method

.method public getFeature(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unrecognized feature \""

    const-string v2, "\""

    invoke-static {v1, p1, v2}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getIdAttributeIndex()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getLocalName()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1c

    const/4 v1, 0x2

    if-ne v0, v1, :cond_9

    goto :goto_1c

    :cond_9
    const/16 v1, 0x9

    if-eq v0, v1, :cond_11

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_11
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1c
    :goto_1c
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-direct {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_safeGetLocalName(Lorg/w3c/dom/Node;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getLocation()Ljavax/xml/stream/Location;
    .registers 2

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;

    move-result-object v0

    return-object v0
.end method

.method public final getLocationInfo()Lorg/codehaus/stax2/LocationInfo;
    .registers 1

    return-object p0
.end method

.method public getName()Ljavax/xml/namespace/QName;
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v2, 0x2

    if-eq v0, v2, :cond_b

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_safeGetLocalName(Lorg/w3c/dom/Node;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v2}, Lorg/w3c/dom/Node;->getPrefix()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v1, v2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_constructQName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljavax/xml/namespace/QName;

    move-result-object v0

    return-object v0
.end method

.method public getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 1

    return-object p0
.end method

.method public getNamespaceCount()I
    .registers 5

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_b

    if-eq v0, v1, :cond_b

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgNsAware:Z

    const/4 v3, 0x0

    if-nez v0, :cond_15

    return v3

    :cond_15
    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    if-ne v0, v2, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    invoke-direct {p0, v2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_1e
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    div-int/2addr v0, v1

    return v0
.end method

.method public getNamespacePrefix(I)Ljava/lang/String;
    .registers 5

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v2, 0x2

    if-eq v0, v2, :cond_b

    invoke-virtual {p0, v2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgNsAware:Z

    if-nez v0, :cond_16

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalNsIndex(I)V

    :cond_16
    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    if-ne v0, v1, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 v1, 0x0

    :goto_1c
    invoke-direct {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_1f
    if-ltz p1, :cond_2b

    add-int v0, p1, p1

    iget-object v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_2e

    :cond_2b
    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalNsIndex(I)V

    :cond_2e
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    add-int/2addr p1, p1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getNamespaceURI()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNamespaceURI()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internNsURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNamespaceURI(I)Ljava/lang/String;
    .registers 5

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v2, 0x2

    if-eq v0, v2, :cond_b

    invoke-virtual {p0, v2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    if-nez v0, :cond_20

    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgNsAware:Z

    if-nez v0, :cond_16

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalNsIndex(I)V

    :cond_16
    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    if-ne v0, v1, :cond_1c

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    invoke-direct {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_calcNsAndAttrLists(Z)V

    :cond_20
    if-ltz p1, :cond_2c

    add-int v0, p1, p1

    iget-object v2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v0, v2, :cond_2f

    :cond_2c
    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalNsIndex(I)V

    :cond_2f
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    add-int/2addr p1, p1

    add-int/2addr p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    const/4 v1, 0x0

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_c

    goto :goto_e

    :cond_c
    const/4 v2, 0x0

    goto :goto_f

    :cond_e
    :goto_e
    const/4 v2, 0x1

    :goto_f
    if-eqz v0, :cond_61

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v3

    if-eqz v3, :cond_5c

    invoke-interface {v3}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v4

    const/4 v5, 0x0

    :goto_1c
    if-ge v5, v4, :cond_5c

    invoke-interface {v3, v5}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v6

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getPrefix()Ljava/lang/String;

    move-result-object v7

    const-string v8, "xmlns"

    if-eqz v7, :cond_48

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_31

    goto :goto_48

    :cond_31
    if-nez v2, :cond_59

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_59

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_59

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_48
    :goto_48
    if-eqz v2, :cond_59

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_59

    invoke-interface {v6}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_59
    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    :cond_5c
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object v0

    goto :goto_f

    :cond_61
    const/4 p1, 0x0

    return-object p1
.end method

.method public getNonTransientNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 2

    invoke-static {}, Lorg/codehaus/stax2/ri/EmptyNamespaceContext;->getInstance()Lorg/codehaus/stax2/ri/EmptyNamespaceContext;

    move-result-object v0

    return-object v0
.end method

.method public getNotationAttributeIndex()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getPIData()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPITarget()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefix()Ljava/lang/String;
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_b
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getPrefix()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    const-string v1, ""

    if-nez p1, :cond_7

    move-object p1, v1

    :cond_7
    :goto_7
    if-eqz v0, :cond_59

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v2

    invoke-interface {v2}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v3

    const/4 v4, 0x0

    :goto_12
    if-ge v4, v3, :cond_54

    invoke-interface {v2, v4}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getPrefix()Ljava/lang/String;

    move-result-object v6

    const-string v7, "xmlns"

    if-eqz v6, :cond_3c

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_27

    goto :goto_3c

    :cond_27
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_51

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_51

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3c
    :goto_3c
    invoke-interface {v5}, Lorg/w3c/dom/Node;->getLocalName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_51

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_51

    return-object v1

    :cond_51
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_54
    invoke-interface {v0}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object v0

    goto :goto_7

    :cond_59
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPrefixedName()Ljava/lang/String;
    .registers 6

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_41

    const/4 v2, 0x2

    if-eq v0, v2, :cond_41

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3c

    const/16 v1, 0x9

    if-eq v0, v1, :cond_37

    const/16 v1, 0xb

    if-ne v0, v1, :cond_18

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getDTDRootName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Current state ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    invoke-static {v2}, Lorg/codehaus/stax2/ri/Stax2Util;->eventTypeDesc(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ") not START_ELEMENT, END_ELEMENT, ENTITY_REFERENCE, PROCESSING_INSTRUCTION or DTD"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_37
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getLocalName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3c
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getPITarget()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_41
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getPrefix()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-direct {p0, v2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_safeGetLocalName(Lorg/w3c/dom/Node;)Ljava/lang/String;

    move-result-object v2

    if-nez v0, :cond_54

    invoke-virtual {p0, v2}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_54
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/2addr v1, v4

    invoke-direct {v3, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/16 v0, 0x3a

    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_internName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPrefixes(Ljava/lang/String;)Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_b

    invoke-static {}, Lorg/codehaus/stax2/ri/EmptyIterator;->getInstance()Ljava/util/Iterator;

    move-result-object p1

    return-object p1

    :cond_b
    invoke-static {p1}, Lorg/codehaus/stax2/ri/SingletonIterator;->create(Ljava/lang/Object;)Lorg/codehaus/stax2/ri/SingletonIterator;

    move-result-object p1

    return-object p1
.end method

.method public getProcessedDTD()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getProcessedDTDSchema()Lorg/codehaus/stax2/validation/DTDValidationSchema;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getProperty(Ljava/lang/String;)Ljava/lang/Object;
.end method

.method public getStartLocation()Lorg/codehaus/stax2/XMLStreamLocation2;
    .registers 2

    sget-object v0, Lorg/codehaus/stax2/XMLStreamLocation2;->NOT_AVAILABLE:Lorg/codehaus/stax2/XMLStreamLocation2;

    return-object v0
.end method

.method public getStartingByteOffset()J
    .registers 3

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public getStartingCharOffset()J
    .registers 3

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getText(Ljava/io/Writer;Z)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p1

    return p1
.end method

.method public getText()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescedText:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const/4 v0, 0x1

    iget v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    shl-int/2addr v0, v1

    and-int/lit16 v0, v0, 0x1a70

    if-nez v0, :cond_11

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_11
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTextCharacters(I[CII)I
    .registers 7

    const/4 v0, 0x1

    iget v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    shl-int/2addr v0, v1

    and-int/lit16 v0, v0, 0x1070

    if-nez v0, :cond_c

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_c
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-le p4, v1, :cond_1a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p4

    :cond_1a
    add-int v1, p1, p4

    invoke-virtual {v0, p1, v1, p2, p3}, Ljava/lang/String;->getChars(II[CI)V

    return p4
.end method

.method public getTextCharacters()[C
    .registers 2

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    return-object v0
.end method

.method public getTextLength()I
    .registers 3

    const/4 v0, 0x1

    iget v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    shl-int/2addr v0, v1

    and-int/lit16 v0, v0, 0x1070

    if-nez v0, :cond_c

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_c
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public getTextStart()I
    .registers 3

    const/4 v0, 0x1

    iget v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    shl-int/2addr v0, v1

    and-int/lit16 v0, v0, 0x1070

    if-nez v0, :cond_c

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public hasName()Z
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_b

    const/4 v2, 0x2

    if-ne v0, v2, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    return v0

    :cond_b
    :goto_b
    return v1
.end method

.method public hasNext()Z
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public hasText()Z
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    shl-int v0, v1, v0

    and-int/lit16 v0, v0, 0x1a70

    if-eqz v0, :cond_a

    return v1

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public isAttributeSpecified(I)Z
    .registers 4

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    check-cast v0, Lorg/w3c/dom/Element;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/Attr;

    if-nez v0, :cond_1d

    invoke-direct {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->handleIllegalAttrIndex(I)V

    const/4 p1, 0x0

    return p1

    :cond_1d
    invoke-interface {v0}, Lorg/w3c/dom/Attr;->getSpecified()Z

    move-result p1

    return p1
.end method

.method public isCharacters()Z
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public isEmptyElement()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    return v0
.end method

.method public isEndElement()Z
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    return v0

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public abstract isPropertySupported(Ljava/lang/String;)Z
.end method

.method public isStandalone()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isStartElement()Z
    .registers 3

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isWhiteSpace()Z
    .registers 8

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_11

    const/16 v1, 0xc

    if-ne v0, v1, :cond_c

    goto :goto_11

    :cond_c
    const/4 v1, 0x6

    if-ne v0, v1, :cond_10

    return v3

    :cond_10
    return v2

    :cond_11
    :goto_11
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v4, 0x0

    :goto_1a
    if-ge v4, v1, :cond_28

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x20

    if-le v5, v6, :cond_25

    return v2

    :cond_25
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_28
    return v3
.end method

.method public next()I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescedText:Ljava/lang/String;

    iget v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const-string v2, "\'"

    const/16 v3, 0xb

    const/16 v4, 0x9

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eq v1, v6, :cond_ae

    const/16 v7, 0x8

    if-eq v1, v5, :cond_65

    const/4 v0, 0x7

    if-eq v1, v0, :cond_21

    if-eq v1, v7, :cond_19

    goto :goto_77

    :cond_19
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "Can not call next() after receiving END_DOCUMENT"

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_21
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    if-eq v0, v6, :cond_62

    if-eq v0, v4, :cond_55

    if-ne v0, v3, :cond_2e

    goto :goto_55

    :cond_2e
    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Internal error: unexpected DOM root node type "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " for node \'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_55
    :goto_55
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    if-nez v0, :cond_c4

    iput v7, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v7

    :cond_62
    iput v6, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v6

    :cond_65
    iget v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_depth:I

    sub-int/2addr v1, v6

    iput v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_depth:I

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_rootNode:Lorg/w3c/dom/Node;

    if-ne v0, v1, :cond_77

    iput v7, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v7

    :cond_77
    :goto_77
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v0

    if-eqz v0, :cond_82

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    goto :goto_c4

    :cond_82
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object v0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    if-ne v0, v6, :cond_93

    iput v5, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v5

    :cond_93
    iget-object v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    iget-object v2, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_rootNode:Lorg/w3c/dom/Node;

    if-ne v1, v2, :cond_a0

    if-eq v0, v4, :cond_9d

    if-ne v0, v3, :cond_a0

    :cond_9d
    iput v7, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v7

    :cond_a0
    new-instance v1, Ljavax/xml/stream/XMLStreamException;

    const-string v2, "Internal error: non-element parent node ("

    const-string v3, ") that is not the initial root node"

    invoke-static {v0, v2, v3}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_ae
    iget v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_depth:I

    add-int/2addr v1, v6

    iput v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_depth:I

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_attrList:Ljava/util/List;

    iget-object v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v1}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v1

    if-nez v1, :cond_c0

    iput v5, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v5

    :cond_c0
    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_nsDeclList:Ljava/util/List;

    iput-object v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    :cond_c4
    :goto_c4
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    packed-switch v0, :pswitch_data_148

    :pswitch_cd
    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Internal error: unrecognized DOM node type "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", for node \'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_f4
    iput v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    goto :goto_144

    :pswitch_f7
    const/4 v0, 0x5

    iput v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    goto :goto_144

    :pswitch_fb
    const/4 v0, 0x3

    iput v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    goto :goto_144

    :pswitch_ff
    iput v4, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    goto :goto_144

    :pswitch_102
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescing:Z

    const/16 v1, 0xc

    if-eqz v0, :cond_10c

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->coalesceText(I)V

    goto :goto_144

    :cond_10c
    iput v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    goto :goto_144

    :pswitch_10f
    iget-boolean v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescing:Z

    const/4 v1, 0x4

    if-eqz v0, :cond_118

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->coalesceText(I)V

    goto :goto_144

    :cond_118
    iput v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    goto :goto_144

    :pswitch_11b
    new-instance v0, Ljavax/xml/stream/XMLStreamException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Internal error: unexpected DOM node type "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v3}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " (attr/entity/notation?), for node \'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_142
    iput v6, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    :goto_144
    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v0

    nop

    :pswitch_data_148
    .packed-switch 0x1
        :pswitch_142
        :pswitch_11b
        :pswitch_10f
        :pswitch_102
        :pswitch_ff
        :pswitch_11b
        :pswitch_fb
        :pswitch_f7
        :pswitch_cd
        :pswitch_f4
        :pswitch_cd
        :pswitch_11b
    .end packed-switch
.end method

.method public nextTag()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    :goto_0
    :pswitch_0
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->next()I

    move-result v0

    const/16 v1, 0xc

    if-eq v0, v1, :cond_d

    packed-switch v0, :pswitch_data_34

    goto :goto_19

    :pswitch_c
    return v0

    :cond_d
    :pswitch_d
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->isWhiteSpace()Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_0

    :cond_14
    const-string v1, "Received non-all-whitespace CHARACTERS or CDATA event in nextTag()."

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    :goto_19
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received event "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/codehaus/stax2/ri/Stax2Util;->eventTypeDesc(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", instead of START_ELEMENT or END_ELEMENT."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    goto :goto_0

    :pswitch_data_34
    .packed-switch 0x1
        :pswitch_c
        :pswitch_c
        :pswitch_0
        :pswitch_d
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x4

    const/4 v2, -0x1

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-ne v0, v4, :cond_24

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v0

    if-nez v0, :cond_13

    iput v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    return v2

    :cond_13
    invoke-direct {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->coalesceTypedText(Lorg/w3c/dom/Node;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescedText:Ljava/lang/String;

    iput v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {v0}, Lorg/w3c/dom/Node;->getLastChild()Lorg/w3c/dom/Node;

    move-result-object v0

    iput-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    goto :goto_35

    :cond_24
    if-eq v0, v1, :cond_31

    const/16 v1, 0xc

    if-eq v0, v1, :cond_31

    if-ne v0, v3, :cond_2d

    return v2

    :cond_2d
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_31
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescedText:Ljava/lang/String;

    if-eqz v0, :cond_a6

    :goto_35
    iget-object v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescedText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v7, v6

    const/4 v6, 0x0

    :cond_3f
    const-string v8, ""

    if-ge v5, v1, :cond_8e

    :cond_43
    :try_start_43
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9
    :try_end_47
    .catch Ljava/lang/IllegalArgumentException; {:try_start_43 .. :try_end_47} :catch_74
    .catchall {:try_start_43 .. :try_end_47} :catchall_72

    const/16 v10, 0x20

    if-gt v9, v10, :cond_50

    add-int/lit8 v5, v5, 0x1

    if-lt v5, v1, :cond_43

    goto :goto_8e

    :cond_50
    add-int/lit8 v9, v5, 0x1

    :goto_52
    if-ge v9, v1, :cond_63

    :try_start_54
    invoke-virtual {v0, v9}, Ljava/lang/String;->charAt(I)C

    move-result v11

    if-le v11, v10, :cond_63

    add-int/lit8 v9, v9, 0x1

    goto :goto_52

    :catchall_5d
    move-exception p1

    move v5, v9

    goto :goto_83

    :catch_60
    move-exception p1

    move v5, v9

    goto :goto_75

    :cond_63
    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v0, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7
    :try_end_69
    .catch Ljava/lang/IllegalArgumentException; {:try_start_54 .. :try_end_69} :catch_60
    .catchall {:try_start_54 .. :try_end_69} :catchall_5d

    add-int/lit8 v5, v9, 0x1

    :try_start_6b
    invoke-virtual {p1, v7}, Lorg/codehaus/stax2/typed/TypedArrayDecoder;->decodeValue(Ljava/lang/String;)Z

    move-result v9
    :try_end_6f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6b .. :try_end_6f} :catch_74
    .catchall {:try_start_6b .. :try_end_6f} :catchall_72

    if-eqz v9, :cond_3f

    goto :goto_8e

    :catchall_72
    move-exception p1

    goto :goto_83

    :catch_74
    move-exception p1

    :goto_75
    :try_start_75
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v2

    new-instance v3, Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v7, v6, v2, p1}, Lorg/codehaus/stax2/typed/TypedXMLStreamException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/Location;Ljava/lang/IllegalArgumentException;)V

    throw v3
    :try_end_83
    .catchall {:try_start_75 .. :try_end_83} :catchall_72

    :goto_83
    sub-int/2addr v1, v5

    if-ge v1, v4, :cond_87

    goto :goto_8b

    :cond_87
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    :goto_8b
    iput-object v8, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescedText:Ljava/lang/String;

    throw p1

    :cond_8e
    :goto_8e
    sub-int/2addr v1, v5

    if-ge v1, v4, :cond_92

    goto :goto_96

    :cond_92
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    :goto_96
    iput-object v8, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_coalescedText:Ljava/lang/String;

    if-ge v6, v4, :cond_a5

    iput v3, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    iget-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object p1

    iput-object p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currNode:Lorg/w3c/dom/Node;

    return v2

    :cond_a5
    return v6

    :cond_a6
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "First call to readElementAsArray() must be for a START_ELEMENT, not directly for a textual event"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readElementAsBinary([BII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {}, Lorg/codehaus/stax2/typed/Base64Variants;->getDefaultVariant()Lorg/codehaus/stax2/typed/Base64Variant;

    move-result-object v0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->readElementAsBinary([BIILorg/codehaus/stax2/typed/Base64Variant;)I

    move-result p1

    return p1
.end method

.method public readElementAsBinary([BIILorg/codehaus/stax2/typed/Base64Variant;)I
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    const-string v5, ""

    if-eqz v0, :cond_d2

    if-ltz v2, :cond_bd

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-lt v3, v7, :cond_a4

    add-int v8, v2, v3

    array-length v9, v0

    if-le v8, v9, :cond_1b

    goto/16 :goto_a4

    :cond_1b
    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_base64Decoder()Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;

    move-result-object v8

    iget v9, v1, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    shl-int v10, v7, v9

    and-int/lit16 v10, v10, 0x1052

    const/4 v11, 0x6

    const/4 v12, -0x1

    const/4 v13, 0x2

    if-nez v10, :cond_36

    if-ne v9, v13, :cond_33

    invoke-virtual {v8}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->hasData()Z

    move-result v10

    if-nez v10, :cond_36

    return v12

    :cond_33
    invoke-virtual {v1, v11}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_36
    const/4 v10, 0x4

    const/4 v14, 0x3

    const/4 v15, 0x5

    if-ne v9, v7, :cond_57

    :cond_3b
    :goto_3b
    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->next()I

    move-result v9

    if-ne v9, v13, :cond_42

    return v12

    :cond_42
    if-eq v9, v15, :cond_3b

    if-ne v9, v14, :cond_47

    goto :goto_3b

    :cond_47
    shl-int v9, v7, v9

    and-int/lit16 v9, v9, 0x1250

    if-nez v9, :cond_50

    invoke-virtual {v1, v10}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportParseProblem(I)V

    :cond_50
    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v4, v7, v9}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->init(Lorg/codehaus/stax2/typed/Base64Variant;ZLjava/lang/String;)V

    :cond_57
    const/4 v9, 0x0

    :goto_58
    :try_start_58
    invoke-virtual {v8, v0, v2, v3}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->decode([BII)I

    move-result v16
    :try_end_5c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_58 .. :try_end_5c} :catch_9e

    add-int v2, v2, v16

    add-int v9, v9, v16

    sub-int v3, v3, v16

    if-lt v3, v7, :cond_9a

    const/16 v16, 0x1

    iget v7, v1, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    if-ne v7, v13, :cond_6b

    goto :goto_9a

    :cond_6b
    :goto_6b
    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->next()I

    move-result v7

    if-eq v7, v15, :cond_6b

    if-eq v7, v14, :cond_6b

    if-ne v7, v11, :cond_76

    goto :goto_6b

    :cond_76
    if-ne v7, v13, :cond_88

    invoke-virtual {v8}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->endOfContent()I

    move-result v7

    if-ltz v7, :cond_81

    if-lez v7, :cond_9a

    goto :goto_98

    :cond_81
    const-string v0, "Incomplete base64 triplet at the end of decoded content"

    invoke-virtual {v1, v0, v5}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_constructTypeException(Ljava/lang/String;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object v0

    throw v0

    :cond_88
    shl-int v7, v16, v7

    and-int/lit16 v7, v7, 0x1250

    if-nez v7, :cond_91

    invoke-virtual {v1, v10}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportParseProblem(I)V

    :cond_91
    invoke-virtual {v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v4, v6, v7}, Lorg/codehaus/stax2/ri/typed/StringBase64Decoder;->init(Lorg/codehaus/stax2/typed/Base64Variant;ZLjava/lang/String;)V

    :goto_98
    const/4 v7, 0x1

    goto :goto_58

    :cond_9a
    :goto_9a
    if-lez v9, :cond_9d

    return v9

    :cond_9d
    return v12

    :catch_9e
    move-exception v0

    invoke-virtual {v1, v0, v5}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_constructTypeException(Ljava/lang/IllegalArgumentException;Ljava/lang/String;)Lorg/codehaus/stax2/typed/TypedXMLStreamException;

    move-result-object v0

    throw v0

    :cond_a4
    :goto_a4
    if-nez v3, :cond_a7

    return v6

    :cond_a7
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v4, "Illegal maxLength ("

    const-string v5, "), has to be positive number, and offset+maxLength can not exceed"

    invoke-static {v3, v4, v5}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v0, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_bd
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Illegal offset ("

    const-string v5, "), must be [0, "

    invoke-static {v2, v4, v5}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    array-length v0, v0

    const-string v4, "["

    invoke-static {v2, v0, v4}, La0/g;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_d2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "resultBuffer is null"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public readElementAsDoubleArray([DII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getDoubleArrayDecoder([DII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$DoubleArrayDecoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    move-result p1

    return p1
.end method

.method public readElementAsFloatArray([FII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getFloatArrayDecoder([FII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$FloatArrayDecoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    move-result p1

    return p1
.end method

.method public readElementAsIntArray([III)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getIntArrayDecoder([III)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$IntArrayDecoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    move-result p1

    return p1
.end method

.method public readElementAsLongArray([JII)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_decoderFactory()Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory;->getLongArrayDecoder([JII)Lorg/codehaus/stax2/ri/typed/ValueDecoderFactory$LongArrayDecoder;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->readElementAsArray(Lorg/codehaus/stax2/typed/TypedArrayDecoder;)I

    move-result p1

    return p1
.end method

.method public reportParseProblem(I)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->findErrorDesc(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    return-void
.end method

.method public reportWrongState(I)V
    .registers 4

    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    invoke-virtual {p0, p1, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->findErrorDesc(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public require(ILjava/lang/String;Ljava/lang/String;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    if-eq v0, p1, :cond_f

    const/16 v1, 0xc

    const/4 v2, 0x4

    if-ne v0, v1, :cond_b

    :goto_9
    const/4 v0, 0x4

    goto :goto_f

    :cond_b
    const/4 v1, 0x6

    if-ne v0, v1, :cond_f

    goto :goto_9

    :cond_f
    :goto_f
    if-eq p1, v0, :cond_32

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Required type "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/codehaus/stax2/ri/Stax2Util;->eventTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", current type "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lorg/codehaus/stax2/ri/Stax2Util;->eventTypeDesc(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    :cond_32
    const-string p1, ")"

    const/4 v1, 0x2

    const/4 v2, 0x1

    const-string v3, "\'."

    if-eqz p3, :cond_73

    if-eq v0, v2, :cond_5c

    if-eq v0, v1, :cond_5c

    const/16 v4, 0x9

    if-eq v0, v4, :cond_5c

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Required a non-null local name, but current token not a START_ELEMENT, END_ELEMENT or ENTITY_REFERENCE (was "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    invoke-static {v5}, Lorg/codehaus/stax2/ri/Stax2Util;->eventTypeDesc(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    :cond_5c
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getLocalName()Ljava/lang/String;

    move-result-object v4

    if-eq v4, p3, :cond_73

    invoke-virtual {v4, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_73

    const-string v5, "Required local name \'"

    const-string v6, "\'; current local name \'"

    invoke-static {v5, p3, v6, v4, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    :cond_73
    if-eqz p2, :cond_cb

    if-eq v0, v2, :cond_91

    if-eq v0, v1, :cond_91

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "Required non-null NS URI, but current token not a START_ELEMENT or END_ELEMENT (was "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/codehaus/stax2/ri/Stax2Util;->eventTypeDesc(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    :cond_91
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getNamespaceURI()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    if-nez p3, :cond_b8

    if-eqz p1, :cond_cb

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_cb

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Required empty namespace, instead have \'"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    return-void

    :cond_b8
    if-eq p2, p1, :cond_cb

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_cb

    const-string p3, "Required namespace \'"

    const-string v0, "\'; have \'"

    invoke-static {p3, p2, v0, p1, v3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;)V

    :cond_cb
    return-void
.end method

.method public setFeature(Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance p2, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unrecognized feature \""

    const-string v1, "\""

    invoke-static {v0, p1, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public setInternNames(Z)V
    .registers 2

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgInternNames:Z

    return-void
.end method

.method public setInternNsURIs(Z)V
    .registers 2

    iput-boolean p1, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_cfgInternNsURIs:Z

    return-void
.end method

.method public abstract setProperty(Ljava/lang/String;Ljava/lang/Object;)Z
.end method

.method public setValidationProblemHandler(Lorg/codehaus/stax2/validation/ValidationProblemHandler;)Lorg/codehaus/stax2/validation/ValidationProblemHandler;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public skipElement()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget v0, p0, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->_currEvent:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_8

    invoke-virtual {p0, v1}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->reportWrongState(I)V

    :cond_8
    const/4 v0, 0x1

    :cond_9
    :goto_9
    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->next()I

    move-result v2

    if-ne v2, v1, :cond_12

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_12
    const/4 v3, 0x2

    if-ne v2, v3, :cond_9

    add-int/lit8 v0, v0, -0x1

    if-nez v0, :cond_9

    return-void
.end method

.method public standaloneSet()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public stopValidatingAgainst(Lorg/codehaus/stax2/validation/XMLValidator;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public throwStreamException(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->getErrorLocation()Ljavax/xml/stream/Location;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lorg/codehaus/stax2/ri/dom/DOMWrappingReader;->throwStreamException(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    return-void
.end method

.method public abstract throwStreamException(Ljava/lang/String;Ljavax/xml/stream/Location;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public validateAgainst(Lorg/codehaus/stax2/validation/XMLValidationSchema;)Lorg/codehaus/stax2/validation/XMLValidator;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method
