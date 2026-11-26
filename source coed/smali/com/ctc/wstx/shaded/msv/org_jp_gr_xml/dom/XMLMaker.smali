###### Class com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.XMLMaker (com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.XMLMaker)
.class public Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;


# instance fields
.field protected buffer_:Ljava/lang/StringBuffer;

.field protected dom2_:Z

.field protected emptyElementTag_:Z

.field protected encoding_:Ljava/lang/String;

.field protected expandEntityReference_:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "UTF-8"

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->encoding_:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->dom2_:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->expandEntityReference_:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->emptyElementTag_:Z

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public enter(Lorg/w3c/dom/Attr;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/Attr;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v1, "=\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/Attr;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/xml/UXML;->escapeAttrQuot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const/16 v0, 0x22

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/CDATASection;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v1, "<![CDATA["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/CharacterData;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v0, "]]>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/Comment;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v1, "<!--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/CharacterData;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v0, "-->"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/Document;)Z
    .registers 3

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v0, "<?xml version=\"1.0\" encoding=\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->encoding_:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v0, "\" ?>\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/DocumentFragment;)Z
    .registers 2

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/DocumentType;)Z
    .registers 11

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->dom2_:Z

    const-string v1, ">\n"

    const-string v2, "]"

    const-string v3, " ["

    const-string v4, "<!DOCTYPE "

    const/4 v5, 0x1

    if-eqz v0, :cond_66

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getPublicId()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getSystemId()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getInternalSubset()Ljava/lang/String;

    move-result-object p1

    iget-object v8, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, "\""

    if-eqz v6, :cond_3c

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v8, " PUBLIC \""

    invoke-virtual {v4, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3c
    if-eqz v7, :cond_4f

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v6, " SYSTEM \""

    invoke-virtual {v4, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_4f
    if-eqz p1, :cond_60

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_60
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return v5

    :cond_66
    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getEntities()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v6

    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getNotations()Lorg/w3c/dom/NamedNodeMap;

    move-result-object p1

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz v6, :cond_84

    invoke-interface {v6}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v0

    if-gtz v0, :cond_8c

    :cond_84
    if-eqz p1, :cond_d1

    invoke-interface {p1}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v0

    if-lez v0, :cond_d1

    :cond_8c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {v6}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_97
    if-ge v4, v0, :cond_b1

    new-instance v7, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;

    invoke-direct {v7}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;-><init>()V

    invoke-interface {v6, v4}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v8

    invoke-static {v8, v7}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOMVisitor;->traverse(Lorg/w3c/dom/Node;Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;)V

    iget-object v8, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v7}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->getText()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_97

    :cond_b1
    invoke-interface {p1}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v0

    :goto_b5
    if-ge v3, v0, :cond_cc

    invoke-interface {p1, v3}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    check-cast v4, Lorg/w3c/dom/Notation;

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->enter(Lorg/w3c/dom/Notation;)Z

    invoke-interface {p1, v3}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    check-cast v4, Lorg/w3c/dom/Notation;

    invoke-virtual {p0, v4}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->leave(Lorg/w3c/dom/Notation;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_b5

    :cond_cc
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_d1
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return v5
.end method

.method public enter(Lorg/w3c/dom/Element;)Z
    .registers 7

    invoke-interface {p1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v2, "<"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object p1

    invoke-interface {p1}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v0

    const/4 v1, 0x0

    :goto_19
    if-ge v1, v0, :cond_37

    invoke-interface {p1, v1}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    check-cast v2, Lorg/w3c/dom/Attr;

    invoke-interface {v2}, Lorg/w3c/dom/Attr;->getSpecified()Z

    move-result v3

    if-eqz v3, :cond_34

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->enter(Lorg/w3c/dom/Attr;)Z

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->leave(Lorg/w3c/dom/Attr;)V

    :cond_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_37
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v0, ">"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/Entity;)Z
    .registers 8

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/w3c/dom/Entity;->getPublicId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/Entity;->getSystemId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Lorg/w3c/dom/Entity;->getNotationName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v5, "<!ENTITY "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, ">"

    if-eqz v2, :cond_6f

    const-string p1, "\">"

    if-eqz v1, :cond_46

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v5, " PUBLIC \""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v4, "\" \""

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/xml/UXML;->escapeSystemQuot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5b

    :cond_46
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v4, " SYSTEM \""

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-static {v2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/xml/UXML;->escapeSystemQuot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_5b
    if-eqz v3, :cond_97

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v1, " NDATA "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_97

    :cond_6f
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v2, " \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;

    invoke-direct {v1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;-><init>()V

    invoke-static {p1, v1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOMVisitor;->traverseChildren(Lorg/w3c/dom/Node;Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/xml/UXML;->escapeEntityQuot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v1, "\""

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_97
    :goto_97
    const/4 p1, 0x0

    return p1
.end method

.method public enter(Lorg/w3c/dom/EntityReference;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v1, "&"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v0, ";"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x0

    return p1
.end method

.method public enter(Lorg/w3c/dom/Node;)Z
    .registers 3

    new-instance v0, Ljava/lang/InternalError;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public enter(Lorg/w3c/dom/Notation;)Z
    .registers 6

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/w3c/dom/Notation;->getPublicId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lorg/w3c/dom/Notation;->getSystemId()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v3, "<!NOTATION "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, "\""

    if-eqz v1, :cond_45

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v3, " PUBLIC \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz p1, :cond_5c

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v2, " \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/xml/UXML;->escapeSystemQuot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5c

    :cond_45
    if-eqz p1, :cond_5c

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v2, " SYSTEM \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/xml/UXML;->escapeSystemQuot(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_5c
    :goto_5c
    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v0, ">"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/ProcessingInstruction;)Z
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v1, "<?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/ProcessingInstruction;->getTarget()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/ProcessingInstruction;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    const-string v0, "?>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public enter(Lorg/w3c/dom/Text;)Z
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-interface {p1}, Lorg/w3c/dom/CharacterData;->getData()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/xml/UXML;->escapeCharData(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const/4 p1, 0x1

    return p1
.end method

.method public getText()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/StringBuffer;)V

    return-object v0
.end method

.method public isParsedEntity(Lorg/w3c/dom/EntityReference;)Z
    .registers 4

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getOwnerDocument()Lorg/w3c/dom/Document;

    move-result-object p1

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDoctype()Lorg/w3c/dom/DocumentType;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_10

    return v1

    :cond_10
    invoke-interface {p1}, Lorg/w3c/dom/DocumentType;->getEntities()Lorg/w3c/dom/NamedNodeMap;

    move-result-object p1

    invoke-interface {p1, v0}, Lorg/w3c/dom/NamedNodeMap;->getNamedItem(Ljava/lang/String;)Lorg/w3c/dom/Node;

    move-result-object p1

    check-cast p1, Lorg/w3c/dom/Entity;

    if-nez p1, :cond_1d

    return v1

    :cond_1d
    invoke-interface {p1}, Lorg/w3c/dom/Entity;->getNotationName()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_25

    const/4 p1, 0x1

    return p1

    :cond_25
    return v1
.end method

.method public leave(Lorg/w3c/dom/Attr;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/CDATASection;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Comment;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Document;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/DocumentFragment;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/DocumentType;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Element;)V
    .registers 5

    invoke-interface {p1}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->buffer_:Ljava/lang/StringBuffer;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "</"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ">"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    return-void
.end method

.method public leave(Lorg/w3c/dom/Entity;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/EntityReference;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Node;)V
    .registers 3

    new-instance v0, Ljava/lang/InternalError;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public leave(Lorg/w3c/dom/Notation;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/ProcessingInstruction;)V
    .registers 2

    return-void
.end method

.method public leave(Lorg/w3c/dom/Text;)V
    .registers 2

    return-void
.end method

.method public setDOM2(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->dom2_:Z

    return-void
.end method

.method public setEmptyElementTag(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->emptyElementTag_:Z

    return-void
.end method

.method public setEncoding(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->encoding_:Ljava/lang/String;

    return-void
.end method

.method public setExpandEntityReference(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->expandEntityReference_:Z

    return-void
.end method
