###### Class com.ctc.wstx.evt.CompactStartElement (com.ctc.wstx.evt.CompactStartElement)
.class public Lcom/ctc/wstx/evt/CompactStartElement;
.super Lcom/ctc/wstx/evt/BaseStartElement;


# static fields
.field private static final OFFSET_NS_PREFIX:I = 0x2

.field private static final OFFSET_NS_URI:I = 0x1

.field private static final OFFSET_VALUE:I = 0x3


# instance fields
.field private mAttrList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljavax/xml/stream/events/Attribute;",
            ">;"
        }
    .end annotation
.end field

.field final mAttrs:Lcom/ctc/wstx/sr/ElemAttrs;

.field final mRawAttrs:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;Lcom/ctc/wstx/sr/ElemAttrs;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/evt/BaseStartElement;-><init>(Ljavax/xml/stream/Location;Ljavax/xml/namespace/QName;Lcom/ctc/wstx/util/BaseNsContext;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mAttrList:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mAttrs:Lcom/ctc/wstx/sr/ElemAttrs;

    if-nez p4, :cond_b

    goto :goto_f

    :cond_b
    invoke-virtual {p4}, Lcom/ctc/wstx/sr/ElemAttrs;->getRawAttrs()[Ljava/lang/String;

    move-result-object p1

    :goto_f
    iput-object p1, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mRawAttrs:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public bridge synthetic asStartElement()Ljavax/xml/stream/events/StartElement;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->asStartElement()Ljavax/xml/stream/events/StartElement;

    move-result-object v0

    return-object v0
.end method

.method public constructAttr([Ljava/lang/String;IZ)Ljavax/xml/stream/events/Attribute;
    .registers 11

    new-instance v0, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;

    invoke-virtual {p0}, Lorg/codehaus/stax2/ri/evt/BaseEventImpl;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    aget-object v2, p1, p2

    add-int/lit8 v3, p2, 0x1

    aget-object v3, p1, v3

    add-int/lit8 v4, p2, 0x2

    aget-object v4, p1, v4

    add-int/lit8 p2, p2, 0x3

    aget-object v5, p1, p2

    xor-int/lit8 v6, p3, 0x1

    invoke-direct/range {v0 .. v6}, Lorg/codehaus/stax2/ri/evt/AttributeEventImpl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public bridge synthetic equals(Ljava/lang/Object;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/evt/BaseStartElement;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public getAttributeByName(Ljavax/xml/namespace/QName;)Ljavax/xml/stream/events/Attribute;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mAttrs:Lcom/ctc/wstx/sr/ElemAttrs;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    invoke-virtual {v0, p1}, Lcom/ctc/wstx/sr/ElemAttrs;->findIndex(Ljavax/xml/namespace/QName;)I

    move-result p1

    if-gez p1, :cond_d

    return-object v1

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mRawAttrs:[Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mAttrs:Lcom/ctc/wstx/sr/ElemAttrs;

    invoke-virtual {v1, p1}, Lcom/ctc/wstx/sr/ElemAttrs;->isDefault(I)Z

    move-result v1

    invoke-virtual {p0, v0, p1, v1}, Lcom/ctc/wstx/evt/CompactStartElement;->constructAttr([Ljava/lang/String;IZ)Ljavax/xml/stream/events/Attribute;

    move-result-object p1

    return-object p1
.end method

.method public getAttributes()Ljava/util/Iterator;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljavax/xml/stream/events/Attribute;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mAttrList:Ljava/util/ArrayList;

    if-nez v0, :cond_41

    iget-object v0, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mAttrs:Lcom/ctc/wstx/sr/ElemAttrs;

    if-nez v0, :cond_d

    invoke-static {}, Lcom/ctc/wstx/util/DataUtil;->emptyIterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    :cond_d
    iget-object v1, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mRawAttrs:[Ljava/lang/String;

    array-length v2, v1

    invoke-virtual {v0}, Lcom/ctc/wstx/sr/ElemAttrs;->getFirstDefaultOffset()I

    move-result v0

    const/4 v3, 0x1

    const/4 v4, 0x4

    const/4 v5, 0x0

    if-ne v2, v4, :cond_26

    if-nez v0, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 v3, 0x0

    :goto_1d
    invoke-virtual {p0, v1, v5, v3}, Lcom/ctc/wstx/evt/CompactStartElement;->constructAttr([Ljava/lang/String;IZ)Ljavax/xml/stream/events/Attribute;

    move-result-object v0

    invoke-static {v0}, Lcom/ctc/wstx/util/DataUtil;->singletonIterator(Ljava/lang/Object;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0

    :cond_26
    new-instance v4, Ljava/util/ArrayList;

    shr-int/lit8 v6, v2, 0x2

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v6, 0x0

    :goto_2e
    if-ge v6, v2, :cond_3f

    if-lt v6, v0, :cond_34

    const/4 v7, 0x1

    goto :goto_35

    :cond_34
    const/4 v7, 0x0

    :goto_35
    invoke-virtual {p0, v1, v6, v7}, Lcom/ctc/wstx/evt/CompactStartElement;->constructAttr([Ljava/lang/String;IZ)Ljavax/xml/stream/events/Attribute;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x4

    goto :goto_2e

    :cond_3f
    iput-object v4, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mAttrList:Ljava/util/ArrayList;

    :cond_41
    iget-object v0, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mAttrList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getEventType()I
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->getEventType()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->getNamespaceContext()Ljavax/xml/namespace/NamespaceContext;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-super {p0, p1}, Lcom/ctc/wstx/evt/BaseStartElement;->getNamespaceURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getNamespaces()Ljava/util/Iterator;
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->getNamespaces()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic hashCode()I
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->hashCode()I

    move-result v0

    return v0
.end method

.method public bridge synthetic isStartElement()Z
    .registers 2

    invoke-super {p0}, Lcom/ctc/wstx/evt/BaseStartElement;->isStartElement()Z

    move-result v0

    return v0
.end method

.method public outputNsAndAttr(Ljava/io/Writer;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/BaseStartElement;->mNsCtxt:Lcom/ctc/wstx/util/BaseNsContext;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/BaseNsContext;->outputNamespaceDeclarations(Ljava/io/Writer;)V

    :cond_7
    iget-object v0, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mRawAttrs:[Ljava/lang/String;

    if-eqz v0, :cond_41

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_41

    const/16 v3, 0x20

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v3, v2, 0x2

    aget-object v3, v0, v3

    if-eqz v3, :cond_28

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_28

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v3, 0x3a

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    :cond_28
    aget-object v3, v0, v2

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v3, "=\""

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    add-int/lit8 v3, v2, 0x3

    aget-object v3, v0, v3

    invoke-static {p1, v3}, Lcom/ctc/wstx/io/TextEscaper;->writeEscapedAttrValue(Ljava/io/Writer;Ljava/lang/String;)V

    const/16 v3, 0x22

    invoke-virtual {p1, v3}, Ljava/io/Writer;->write(I)V

    add-int/lit8 v2, v2, 0x4

    goto :goto_d

    :cond_41
    return-void
.end method

.method public outputNsAndAttr(Ljavax/xml/stream/XMLStreamWriter;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/evt/BaseStartElement;->mNsCtxt:Lcom/ctc/wstx/util/BaseNsContext;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/ctc/wstx/util/BaseNsContext;->outputNamespaceDeclarations(Ljavax/xml/stream/XMLStreamWriter;)V

    :cond_7
    iget-object v0, p0, Lcom/ctc/wstx/evt/CompactStartElement;->mRawAttrs:[Ljava/lang/String;

    if-eqz v0, :cond_23

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_23

    aget-object v3, v0, v2

    add-int/lit8 v4, v2, 0x2

    aget-object v4, v0, v4

    add-int/lit8 v5, v2, 0x1

    aget-object v5, v0, v5

    add-int/lit8 v6, v2, 0x3

    aget-object v6, v0, v6

    invoke-interface {p1, v4, v5, v3, v6}, Ljavax/xml/stream/XMLStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x4

    goto :goto_d

    :cond_23
    return-void
.end method

.method public bridge synthetic writeAsEncodedUnicode(Ljava/io/Writer;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/ctc/wstx/evt/BaseStartElement;->writeAsEncodedUnicode(Ljava/io/Writer;)V

    return-void
.end method

.method public bridge synthetic writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-super {p0, p1}, Lcom/ctc/wstx/evt/BaseStartElement;->writeUsing(Lorg/codehaus/stax2/XMLStreamWriter2;)V

    return-void
.end method
