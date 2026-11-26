###### Class com.ctc.wstx.shaded.msv_core.util.xml.DOMVisitor (com.ctc.wstx.shaded.msv_core.util.xml.DOMVisitor)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public visit(Lorg/w3c/dom/Document;)V
    .registers 2

    invoke-interface {p1}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;->visit(Lorg/w3c/dom/Element;)V

    return-void
.end method

.method public visit(Lorg/w3c/dom/Element;)V
    .registers 7

    invoke-interface {p1}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object p1

    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_22

    invoke-interface {p1, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    invoke-interface {v2}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1c

    check-cast v2, Lorg/w3c/dom/Element;

    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;->visit(Lorg/w3c/dom/Element;)V

    goto :goto_1f

    :cond_1c
    invoke-virtual {p0, v2}, Lcom/ctc/wstx/shaded/msv_core/util/xml/DOMVisitor;->visitNode(Lorg/w3c/dom/Node;)V

    :goto_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_22
    return-void
.end method

.method public visitNode(Lorg/w3c/dom/Node;)V
    .registers 2

    return-void
.end method
