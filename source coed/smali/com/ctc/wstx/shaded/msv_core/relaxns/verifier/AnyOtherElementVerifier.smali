###### Class com.ctc.wstx.shaded.msv_core.relaxns.verifier.AnyOtherElementVerifier (com.ctc.wstx.shaded.msv_core.relaxns.verifier.AnyOtherElementVerifier)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;
.super Lorg/xml/sax/helpers/DefaultHandler;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;


# static fields
.field public static final ERR_UNEXPECTED_NAMESPACE:Ljava/lang/String; = "AnyOtherElementVerifier.UnexpectedNamespace"


# instance fields
.field protected dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

.field private final exps:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

.field protected locator:Lorg/xml/sax/Locator;


# direct methods
.method public constructor <init>([Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;)V
    .registers 2

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->exps:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    return-void
.end method


# virtual methods
.method public endChildIsland(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)V
    .registers 3

    return-void
.end method

.method public endIsland()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->exps:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    array-length v4, v3

    if-ge v1, v4, :cond_11

    aget-object v3, v3, v1

    if-eqz v3, :cond_e

    add-int/lit8 v2, v2, 0x1

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_11
    new-array v1, v2, [Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    const/4 v2, 0x0

    :goto_14
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->exps:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    array-length v4, v3

    if-ge v0, v4, :cond_25

    aget-object v3, v3, v0

    if-eqz v3, :cond_22

    add-int/lit8 v4, v2, 0x1

    aput-object v3, v1, v2

    move v2, v4

    :cond_22
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    :cond_25
    return-object v1
.end method

.method public setDispatcher(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    return-void
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->locator:Lorg/xml/sax/Locator;

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->getSchemaProvider()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;->getSchemaByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->getElementDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->createNewVerifier(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->switchVerifier(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;)V

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void

    :cond_1d
    const/4 p3, 0x0

    const/4 p4, 0x0

    const/4 v0, 0x0

    :goto_20
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->exps:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    array-length v2, v1

    const/4 v3, 0x1

    if-ge p4, v2, :cond_3e

    aget-object v1, v1, p4

    if-eqz v1, :cond_3b

    invoke-virtual {v1}, Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;->getNameClass()Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/grammar/NameClass;->accepts(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_36

    const/4 v0, 0x1

    goto :goto_3b

    :cond_36
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->exps:[Lcom/ctc/wstx/shaded/msv_core/relaxns/grammar/relax/AnyOtherElementExp;

    const/4 v2, 0x0

    aput-object v2, v1, p4

    :cond_3b
    :goto_3b
    add-int/lit8 p4, p4, 0x1

    goto :goto_20

    :cond_3e
    if-nez v0, :cond_5a

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->getErrorHandler()Lorg/xml/sax/ErrorHandler;

    move-result-object p2

    new-instance p4, Lorg/xml/sax/SAXParseException;

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p1, v0, p3

    const-string p1, "AnyOtherElementVerifier.UnexpectedNamespace"

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/Localizer;->localize(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/AnyOtherElementVerifier;->locator:Lorg/xml/sax/Locator;

    invoke-direct {p4, p1, p3}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-interface {p2, p4}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    :cond_5a
    return-void
.end method
