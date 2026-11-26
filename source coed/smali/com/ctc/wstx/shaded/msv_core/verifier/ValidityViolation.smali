###### Class com.ctc.wstx.shaded.msv_core.verifier.ValidityViolation (com.ctc.wstx.shaded.msv_core.verifier.ValidityViolation)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;
.super Lorg/xml/sax/SAXParseException;


# instance fields
.field private errorInfo:Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;


# direct methods
.method public constructor <init>(Lorg/xml/sax/Locator;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;)V
    .registers 4

    invoke-direct {p0, p2, p1}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;->errorInfo:Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;

    return-void
.end method


# virtual methods
.method public getErrorInfo()Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/verifier/ValidityViolation;->errorInfo:Lcom/ctc/wstx/shaded/msv_core/verifier/ErrorInfo;

    return-object v0
.end method
