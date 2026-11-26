###### Class com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.UDOMVisitor (com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.UDOMVisitor)
.class public final Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOMVisitor;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static traverse(Lorg/w3c/dom/Node;Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/DOMVisitorException;
        }
    .end annotation

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    packed-switch v0, :pswitch_data_c4

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/Node;)Z

    move-result v0

    goto :goto_6b

    :pswitch_c
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/Notation;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/Notation;)Z

    move-result v0

    goto :goto_6b

    :pswitch_14
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/DocumentFragment;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/DocumentFragment;)Z

    move-result v0

    goto :goto_6b

    :pswitch_1c
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/DocumentType;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/DocumentType;)Z

    move-result v0

    goto :goto_6b

    :pswitch_24
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/Document;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/Document;)Z

    move-result v0

    goto :goto_6b

    :pswitch_2c
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/Comment;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/Comment;)Z

    move-result v0

    goto :goto_6b

    :pswitch_34
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/ProcessingInstruction;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/ProcessingInstruction;)Z

    move-result v0

    goto :goto_6b

    :pswitch_3c
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/Entity;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/Entity;)Z

    move-result v0

    goto :goto_6b

    :pswitch_44
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/EntityReference;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/EntityReference;)Z

    move-result v0

    goto :goto_6b

    :pswitch_4c
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/CDATASection;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/CDATASection;)Z

    move-result v0

    goto :goto_6b

    :pswitch_54
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/Text;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/Text;)Z

    move-result v0

    goto :goto_6b

    :pswitch_5c
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/Attr;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/Attr;)Z

    move-result v0

    goto :goto_6b

    :pswitch_64
    move-object v0, p0

    check-cast v0, Lorg/w3c/dom/Element;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->enter(Lorg/w3c/dom/Element;)Z

    move-result v0

    :goto_6b
    if-eqz v0, :cond_c2

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOMVisitor;->traverseChildren(Lorg/w3c/dom/Node;Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;)V

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    packed-switch v0, :pswitch_data_e0

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/Node;)V

    return-void

    :pswitch_7b
    check-cast p0, Lorg/w3c/dom/Notation;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/Notation;)V

    return-void

    :pswitch_81
    check-cast p0, Lorg/w3c/dom/DocumentFragment;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/DocumentFragment;)V

    return-void

    :pswitch_87
    check-cast p0, Lorg/w3c/dom/DocumentType;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/DocumentType;)V

    return-void

    :pswitch_8d
    check-cast p0, Lorg/w3c/dom/Document;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/Document;)V

    return-void

    :pswitch_93
    check-cast p0, Lorg/w3c/dom/Comment;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/Comment;)V

    return-void

    :pswitch_99
    check-cast p0, Lorg/w3c/dom/ProcessingInstruction;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/ProcessingInstruction;)V

    return-void

    :pswitch_9f
    check-cast p0, Lorg/w3c/dom/Entity;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/Entity;)V

    return-void

    :pswitch_a5
    check-cast p0, Lorg/w3c/dom/EntityReference;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/EntityReference;)V

    return-void

    :pswitch_ab
    check-cast p0, Lorg/w3c/dom/CDATASection;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/CDATASection;)V

    return-void

    :pswitch_b1
    check-cast p0, Lorg/w3c/dom/Text;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/Text;)V

    return-void

    :pswitch_b7
    check-cast p0, Lorg/w3c/dom/Attr;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/Attr;)V

    return-void

    :pswitch_bd
    check-cast p0, Lorg/w3c/dom/Element;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;->leave(Lorg/w3c/dom/Element;)V

    :cond_c2
    return-void

    nop

    :pswitch_data_c4
    .packed-switch 0x1
        :pswitch_64
        :pswitch_5c
        :pswitch_54
        :pswitch_4c
        :pswitch_44
        :pswitch_3c
        :pswitch_34
        :pswitch_2c
        :pswitch_24
        :pswitch_1c
        :pswitch_14
        :pswitch_c
    .end packed-switch

    :pswitch_data_e0
    .packed-switch 0x1
        :pswitch_bd
        :pswitch_b7
        :pswitch_b1
        :pswitch_ab
        :pswitch_a5
        :pswitch_9f
        :pswitch_99
        :pswitch_93
        :pswitch_8d
        :pswitch_87
        :pswitch_81
        :pswitch_7b
    .end packed-switch
.end method

.method public static traverseChildren(Lorg/w3c/dom/Node;Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;)V
    .registers 5

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object p0

    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, v0, :cond_15

    invoke-interface {p0, v1}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOMVisitor;->traverse(Lorg/w3c/dom/Node;Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_15
    return-void
.end method
