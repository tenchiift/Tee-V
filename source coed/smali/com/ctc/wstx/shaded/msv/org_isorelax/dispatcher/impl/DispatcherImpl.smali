###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.DispatcherImpl (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.DispatcherImpl)
.class public Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;


# instance fields
.field protected contextStack:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

.field private currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

.field private depth:I

.field protected documentLocator:Lorg/xml/sax/Locator;

.field protected errorHandler:Lorg/xml/sax/ErrorHandler;

.field protected final notationDecls:Ljava/util/Vector;

.field protected final nsMap:Lorg/xml/sax/helpers/NamespaceSupport;

.field protected final schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

.field protected transponder:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;

.field protected final unparsedEntityDecls:Ljava/util/Vector;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->depth:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->documentLocator:Lorg/xml/sax/Locator;

    new-instance v1, Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-direct {v1}, Lorg/xml/sax/helpers/NamespaceSupport;-><init>()V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->nsMap:Lorg/xml/sax/helpers/NamespaceSupport;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->contextStack:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->unparsedEntityDecls:Ljava/util/Vector;

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1}, Ljava/util/Vector;-><init>()V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->notationDecls:Ljava/util/Vector;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;

    invoke-direct {v1, p0, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$1;)V

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->transponder:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;->createTopLevelVerifier()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;->setDispatcher(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;)V

    return-void
.end method

.method public static synthetic access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;
    .registers 1

    iget-object p0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    return-object p0
.end method

.method public static synthetic access$102(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    return-object p1
.end method

.method public static synthetic access$202(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;I)I
    .registers 2

    iput p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->depth:I

    return p1
.end method

.method public static synthetic access$206(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->depth:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->depth:I

    return v0
.end method

.method public static synthetic access$208(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->depth:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->depth:I

    return v0
.end method


# virtual methods
.method public attachXMLReader(Lorg/xml/sax/XMLReader;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->transponder:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;

    invoke-interface {p1, v0}, Lorg/xml/sax/XMLReader;->setContentHandler(Lorg/xml/sax/ContentHandler;)V

    return-void
.end method

.method public countNotationDecls()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->notationDecls:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public countUnparsedEntityDecls()I
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->unparsedEntityDecls:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public getErrorHandler()Lorg/xml/sax/ErrorHandler;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->errorHandler:Lorg/xml/sax/ErrorHandler;

    return-object v0
.end method

.method public getNotationDecl(I)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->notationDecls:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;

    return-object p1
.end method

.method public getSchemaProvider()Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->schema:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/SchemaProvider;

    return-object v0
.end method

.method public getUnparsedEntityDecl(I)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->unparsedEntityDecls:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;

    return-object p1
.end method

.method public setErrorHandler(Lorg/xml/sax/ErrorHandler;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->errorHandler:Lorg/xml/sax/ErrorHandler;

    return-void
.end method

.method public switchVerifier(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    iget v2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->depth:I

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->contextStack:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    invoke-direct {v0, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;ILcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->contextStack:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    invoke-interface {p1, p0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;->setDispatcher(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->documentLocator:Lorg/xml/sax/Locator;

    invoke-interface {p1, v0}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->depth:I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->nsMap:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {p1}, Lorg/xml/sax/helpers/NamespaceSupport;->getDeclaredPrefixes()Ljava/util/Enumeration;

    move-result-object p1

    :goto_22
    invoke-interface {p1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-interface {p1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->currentHandler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->nsMap:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v2, v0}, Lorg/xml/sax/helpers/NamespaceSupport;->getURI(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Lorg/xml/sax/ContentHandler;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_22

    :cond_3a
    return-void
.end method

###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.DispatcherImpl.AnonymousClass1 (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.DispatcherImpl$1)
.class synthetic Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.DispatcherImpl.Context (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.DispatcherImpl$Context)
.class public final Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Context"
.end annotation


# instance fields
.field public final depth:I

.field public final handler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

.field public final previous:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;ILcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;->handler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    iput p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;->depth:I

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;->previous:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    return-void
.end method

###### Class com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.DispatcherImpl.Transponder (com.ctc.wstx.shaded.msv.org_isorelax.dispatcher.impl.DispatcherImpl$Transponder)
.class Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ContentHandler;
.implements Lorg/xml/sax/DTDHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Transponder"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;


# direct methods
.method private constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)V
    .registers 2

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;-><init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)V

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ContentHandler;->characters([CII)V

    return-void
.end method

.method public endDocument()V
    .registers 1

    return-void
.end method

.method public endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->nsMap:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v0}, Lorg/xml/sax/helpers/NamespaceSupport;->popContext()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ContentHandler;->endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$206(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)I

    move-result p2

    if-nez p2, :cond_61

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object p2, p2, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->nsMap:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {p2}, Lorg/xml/sax/helpers/NamespaceSupport;->getDeclaredPrefixes()Ljava/util/Enumeration;

    move-result-object p2

    :goto_20
    invoke-interface {p2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result p3

    if-eqz p3, :cond_36

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {p3}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object p3

    invoke-interface {p2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p3, v0}, Lorg/xml/sax/ContentHandler;->endPrefixMapping(Ljava/lang/String;)V

    goto :goto_20

    :cond_36
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object p2

    invoke-interface {p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;->endIsland()[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;

    move-result-object p2

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object v0, p3, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->contextStack:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    iget v0, v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;->depth:I

    invoke-static {p3, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$202(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;I)I

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object v0, p3, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->contextStack:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;->handler:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    invoke-static {p3, v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$102(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    iget-object p3, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object v0, p3, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->contextStack:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;->previous:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    iput-object v0, p3, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->contextStack:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Context;

    invoke-static {p3}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object p3

    invoke-interface {p3, p1, p2}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;->endChildIsland(Ljava/lang/String;[Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/ElementDecl;)V

    :cond_61
    return-void
.end method

.method public endPrefixMapping(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/xml/sax/ContentHandler;->endPrefixMapping(Ljava/lang/String;)V

    return-void
.end method

.method public ignorableWhitespace([CII)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lorg/xml/sax/ContentHandler;->ignorableWhitespace([CII)V

    return-void
.end method

.method public notationDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->notationDecls:Ljava/util/Vector;

    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;

    invoke-direct {v1, p1, p2, p3}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$NotationDecl;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public processingInstruction(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lorg/xml/sax/ContentHandler;->processingInstruction(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setDocumentLocator(Lorg/xml/sax/Locator;)V
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->documentLocator:Lorg/xml/sax/Locator;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/xml/sax/ContentHandler;->setDocumentLocator(Lorg/xml/sax/Locator;)V

    return-void
.end method

.method public skippedEntity(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/xml/sax/ContentHandler;->skippedEntity(Ljava/lang/String;)V

    return-void
.end method

.method public startDocument()V
    .registers 1

    return-void
.end method

.method public startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Lorg/xml/sax/ContentHandler;->startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$208(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)I

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->nsMap:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {p1}, Lorg/xml/sax/helpers/NamespaceSupport;->pushContext()V

    return-void
.end method

.method public startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->nsMap:Lorg/xml/sax/helpers/NamespaceSupport;

    invoke-virtual {v0, p1, p2}, Lorg/xml/sax/helpers/NamespaceSupport;->declarePrefix(Ljava/lang/String;Ljava/lang/String;)Z

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->access$100(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;)Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/IslandVerifier;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lorg/xml/sax/ContentHandler;->startPrefixMapping(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public unparsedEntityDecl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl$Transponder;->this$0:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/impl/DispatcherImpl;->unparsedEntityDecls:Ljava/util/Vector;

    new-instance v1, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;

    invoke-direct {v1, p1, p2, p3, p4}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher$UnparsedEntityDecl;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    return-void
.end method
