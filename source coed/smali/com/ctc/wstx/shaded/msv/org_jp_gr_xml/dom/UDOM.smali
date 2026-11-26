###### Class com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.UDOM (com.ctc.wstx.shaded.msv.org_jp_gr_xml.dom.UDOM)
.class public final Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOM;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getXMLText(Lorg/w3c/dom/Document;)Ljava/lang/String;
    .registers 2

    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOM;->getXMLText(Lorg/w3c/dom/Document;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getXMLText(Lorg/w3c/dom/Document;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    new-instance p1, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;-><init>()V

    invoke-static {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOMVisitor;->traverse(Lorg/w3c/dom/Node;Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;)V

    invoke-virtual {p1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getXMLText(Lorg/w3c/dom/Node;)Ljava/lang/String;
    .registers 2

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;-><init>()V

    invoke-static {p0, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/UDOMVisitor;->traverse(Lorg/w3c/dom/Node;Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/IDOMVisitor;)V

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/dom/XMLMaker;->getText()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
