###### Class com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryLoaderImpl (com.ctc.wstx.shaded.msv_core.verifier.jarv.FactoryLoaderImpl)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/FactoryLoaderImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactoryLoader;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFactory(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/verifier/VerifierFactory;
    .registers 3

    const-string v0, "http://relaxng.org/ns/structure/1.0"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXNGFactoryImpl;-><init>()V

    return-object p1

    :cond_e
    const-string v0, "http://www.xml.gr.jp/xmlns/relaxCore"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXCoreFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/RELAXCoreFactoryImpl;-><init>()V

    return-object p1

    :cond_1c
    const-string v0, "http://www.thaiopensource.com/trex"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TREXFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TREXFactoryImpl;-><init>()V

    return-object p1

    :cond_2a
    const-string v0, "http://www.w3.org/2001/XMLSchema"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_79

    const-string v0, "http://www.w3.org/2000/10/XMLSchema"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    goto :goto_79

    :cond_3b
    const-string v0, "http://www.xml.gr.jp/xmlns/relaxNamespace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TheFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TheFactoryImpl;-><init>()V

    return-object p1

    :cond_49
    const-string v0, "http://www.w3.org/XML/1998/namespace"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/DTDFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/DTDFactoryImpl;-><init>()V

    return-object p1

    :cond_57
    const-string v0, "relax"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TheFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/TheFactoryImpl;-><init>()V

    return-object p1

    :cond_65
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DTD"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_77

    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/DTDFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/DTDFactoryImpl;-><init>()V

    return-object p1

    :cond_77
    const/4 p1, 0x0

    return-object p1

    :cond_79
    :goto_79
    new-instance p1, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/XSFactoryImpl;

    invoke-direct {p1}, Lcom/ctc/wstx/shaded/msv_core/verifier/jarv/XSFactoryImpl;-><init>()V

    return-object p1
.end method
