###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoreVerifier (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.IgnoreVerifier)
.class public final Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;
.super Lorg/xml/sax/helpers/DefaultHandler;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;


# instance fields
.field private dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

.field private final namespaceToIgnore:Ljava/lang/String;

.field private final rules:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;


# direct methods
.method public constructor <init>(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)V
    .registers 3

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;->namespaceToIgnore:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;->rules:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    return-void
.end method


# virtual methods
.method public endChildIsland(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)V
    .registers 3

    return-void
.end method

.method public endIsland()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;->rules:[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    return-object v0
.end method

.method public setDispatcher(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;->namespaceToIgnore:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_15

    :cond_9
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->getSchemaProvider()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;->getSchemaByNamespace(Ljava/lang/String;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;

    move-result-object v0

    if-nez v0, :cond_16

    :goto_15
    return-void

    :cond_16
    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->getElementDecls()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandSchema;->createNewVerifier(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/IgnoreVerifier;->dispatcher:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v1, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->switchVerifier(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;)V

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    return-void
.end method
