###### Class com.ctc.wstx.sax.WrappedSaxException (com.ctc.wstx.sax.WrappedSaxException)
.class public final Lcom/ctc/wstx/sax/WrappedSaxException;
.super Ljava/lang/RuntimeException;


# instance fields
.field final mCause:Lorg/xml/sax/SAXException;


# direct methods
.method public constructor <init>(Lorg/xml/sax/SAXException;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/sax/WrappedSaxException;->mCause:Lorg/xml/sax/SAXException;

    return-void
.end method


# virtual methods
.method public getSaxException()Lorg/xml/sax/SAXException;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WrappedSaxException;->mCause:Lorg/xml/sax/SAXException;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/sax/WrappedSaxException;->mCause:Lorg/xml/sax/SAXException;

    invoke-virtual {v0}, Lorg/xml/sax/SAXException;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
