###### Class com.ctc.wstx.shaded.msv_core.verifier.ValidationUnrecoverableException (com.ctc.wstx.shaded.msv_core.verifier.ValidationUnrecoverableException)
.class public Lcom/ctc/wstx/shaded/msv_core/verifier/ValidationUnrecoverableException;
.super Lorg/xml/sax/SAXParseException;


# direct methods
.method public constructor <init>(Lorg/xml/sax/SAXParseException;)V
    .registers 9

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getPublicId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getSystemId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getLineNumber()I

    move-result v4

    invoke-virtual {p1}, Lorg/xml/sax/SAXParseException;->getColumnNumber()I

    move-result v5

    move-object v0, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/Exception;)V

    return-void
.end method
