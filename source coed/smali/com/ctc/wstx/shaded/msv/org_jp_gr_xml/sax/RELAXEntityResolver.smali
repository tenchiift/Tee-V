###### Class com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax.RELAXEntityResolver (com.ctc.wstx.shaded.msv.org_jp_gr_xml.sax.RELAXEntityResolver)
.class public Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/RELAXEntityResolver;
.super Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "/com/ctc/wstx/shaded/msv/org_jp_gr_xml/lib/relaxCore.dtd"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "/com/ctc/wstx/shaded/msv/org_jp_gr_xml/lib/relaxNamespace.dtd"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "/com/ctc/wstx/shaded/msv/org_jp_gr_xml/lib/relax.dtd"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getResource(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v2

    const-string v3, "http://www.xml.gr.jp/relax/core1/relaxCore.dtd"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addSystemId(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "relaxCore.dtd"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addSystemId(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "relaxNamespace.dtd"

    invoke-virtual {p0, v3, v1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addSystemId(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "relax.dtd"

    invoke-virtual {p0, v3, v2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addSystemId(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "-//RELAX//DTD RELAX Core 1.0//JA"

    invoke-virtual {p0, v3, v0}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addPublicId(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "-//RELAX//DTD RELAX Namespace 1.0//JA"

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addPublicId(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "-//RELAX//DTD RELAX Grammar 1.0//JA"

    invoke-virtual {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv/org_jp_gr_xml/sax/SimpleEntityResolver;->addPublicId(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
