###### Class com.ctc.wstx.shaded.msv_core.verifier.util.IgnoreErrorHandler (com.ctc.wstx.shaded.msv_core.verifier.util.IgnoreErrorHandler)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/util/IgnoreErrorHandler;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/ErrorHandler;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Lorg/xml/sax/SAXParseException;)V
    .registers 2

    return-void
.end method

.method public fatalError(Lorg/xml/sax/SAXParseException;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXParseException;
        }
    .end annotation

    throw p1
.end method

.method public warning(Lorg/xml/sax/SAXParseException;)V
    .registers 2

    return-void
.end method
