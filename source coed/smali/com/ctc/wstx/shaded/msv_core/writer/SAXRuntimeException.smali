###### Class com.ctc.wstx.shaded.msv_core.writer.SAXRuntimeException (com.ctc.wstx.shaded.msv_core.writer.SAXRuntimeException)
.class public Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;
.super Ljava/lang/RuntimeException;


# instance fields
.field public final e:Lorg/xml/sax/SAXException;


# direct methods
.method public constructor <init>(Lorg/xml/sax/SAXException;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/writer/SAXRuntimeException;->e:Lorg/xml/sax/SAXException;

    return-void
.end method
