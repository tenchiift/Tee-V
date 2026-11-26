###### Class com.ctc.wstx.shaded.msv_core.relaxns.verifier.ErrorHandlerAdaptor (com.ctc.wstx.shaded.msv_core.relaxns.verifier.ErrorHandlerAdaptor)
.class public Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/ErrorHandlerAdaptor;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ErrorHandler;


# instance fields
.field private final core:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/ErrorHandlerAdaptor;->core:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    return-void
.end method


# virtual methods
.method public error(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/ErrorHandlerAdaptor;->core:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->getErrorHandler()Lorg/xml/sax/ErrorHandler;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/xml/sax/ErrorHandler;->error(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method public fatalError(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/ErrorHandlerAdaptor;->core:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->getErrorHandler()Lorg/xml/sax/ErrorHandler;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/xml/sax/ErrorHandler;->fatalError(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method

.method public warning(Lorg/xml/sax/SAXParseException;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/relaxns/verifier/ErrorHandlerAdaptor;->core:Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;

    invoke-interface {v0}, Lcom/ctc/wstx/shaded/msv/org_isorelax/dispatcher/Dispatcher;->getErrorHandler()Lorg/xml/sax/ErrorHandler;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/xml/sax/ErrorHandler;->warning(Lorg/xml/sax/SAXParseException;)V

    return-void
.end method
