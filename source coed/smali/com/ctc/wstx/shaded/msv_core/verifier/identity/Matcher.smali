###### Class com.ctc.wstx.shaded.msv_core.verifier.identity.Matcher (com.ctc.wstx.shaded.msv_core.verifier.identity.Matcher)
.class public abstract Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;
.super Ljava/lang/Object;


# instance fields
.field protected final owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/identity/Matcher;->owner:Lcom/ctc/wstx/shaded/msv_core/verifier/identity/IDConstraintChecker;

    return-void
.end method


# virtual methods
.method public characters([CII)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    return-void
.end method

.method public abstract endElement(Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation
.end method

.method public abstract onAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv/relaxng_datatype/Datatype;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation
.end method

.method public abstract startElement(Ljava/lang/String;Ljava/lang/String;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation
.end method
