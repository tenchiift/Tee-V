###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.ExternalEntity (com.ctc.wstx.shaded.msv_core.scanner.dtd.ExternalEntity)
.class Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;
.super Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;


# instance fields
.field notation:Ljava/lang/String;

.field publicId:Ljava/lang/String;

.field systemId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EntityDecl;-><init>()V

    return-void
.end method


# virtual methods
.method public getInputSource(Lorg/xml/sax/EntityResolver;)Lorg/xml/sax/InputSource;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->publicId:Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Lorg/xml/sax/EntityResolver;->resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p1

    if-nez p1, :cond_16

    new-instance p1, Ljava/net/URL;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/ExternalEntity;->systemId:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->createInputSource(Ljava/net/URL;Z)Lorg/xml/sax/InputSource;

    move-result-object p1

    :cond_16
    return-object p1
.end method
