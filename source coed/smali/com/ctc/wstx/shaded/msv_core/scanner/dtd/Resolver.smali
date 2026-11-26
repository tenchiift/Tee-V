###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.Resolver (com.ctc.wstx.shaded.msv_core.scanner.dtd.Resolver)
.class public Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;
.super Ljava/lang/Object;

# interfaces
.implements Lorg/xml/sax/EntityResolver;


# static fields
.field private static final types:[Ljava/lang/String;


# instance fields
.field private id2loader:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/ClassLoader;",
            ">;"
        }
    .end annotation
.end field

.field private id2resource:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private id2uri:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private ignoringMIME:Z


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const-string v4, "application/x-netcdf"

    const-string v5, "content/unknown"

    const-string v0, "application/xml"

    const-string v1, "text/xml"

    const-string v2, "text/plain"

    const-string v3, "text/html"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->types:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createInputSource(Ljava/io/File;)Lorg/xml/sax/InputSource;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/InputSource;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;)Ljava/io/Reader;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    sget-char v2, Ljava/io/File;->separatorChar:C

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_1c

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    :cond_1c
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_28

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_28
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_38

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_38

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_38
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "file:"

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    return-object v0
.end method

.method public static createInputSource(Ljava/lang/String;Ljava/io/InputStream;ZLjava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_9e

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x3b

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eq v2, v4, :cond_67

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v2, "charset"

    invoke-virtual {v5, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v4, :cond_67

    add-int/lit8 v2, v2, 0x7

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-eq v1, v4, :cond_33

    invoke-virtual {v2, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :cond_33
    const/16 v1, 0x3d

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-eq v1, v4, :cond_67

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x28

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-eq v1, v4, :cond_4d

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_4d
    const/16 v1, 0x22

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-eq v2, v4, :cond_63

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_63
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :cond_67
    if-eqz p2, :cond_86

    :goto_69
    sget-object p2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->types:[Ljava/lang/String;

    array-length v1, p2

    if-ge v3, v1, :cond_7a

    aget-object p2, p2, v3

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_77

    goto :goto_86

    :cond_77
    add-int/lit8 v3, v3, 0x1

    goto :goto_69

    :cond_7a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Not XML: "

    invoke-static {p2, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_86
    :goto_86
    if-nez v0, :cond_9e

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string p2, "text/"

    invoke-virtual {p0, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9e

    const-string p0, "file"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_9e

    const-string v0, "US-ASCII"

    :cond_9e
    new-instance p0, Lorg/xml/sax/InputSource;

    invoke-static {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/Reader;

    move-result-object p2

    invoke-direct {p0, p2}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    invoke-virtual {p0, p1}, Lorg/xml/sax/InputSource;->setByteStream(Ljava/io/InputStream;)V

    invoke-virtual {p0, v0}, Lorg/xml/sax/InputSource;->setEncoding(Ljava/lang/String;)V

    return-object p0
.end method

.method public static createInputSource(Ljava/net/URL;Z)Lorg/xml/sax/InputSource;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    if-eqz p1, :cond_18

    invoke-virtual {v0}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v1, v2, p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->createInputSource(Ljava/lang/String;Ljava/io/InputStream;ZLjava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object p0

    goto :goto_25

    :cond_18
    new-instance p0, Lorg/xml/sax/InputSource;

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;)Ljava/io/Reader;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    :goto_25
    invoke-virtual {v0}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    move-result-object p1

    invoke-virtual {p1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    return-object p0
.end method

.method private mapResource(Ljava/lang/String;)Ljava/io/InputStream;
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_28

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2resource:Ljava/util/HashMap;

    if-nez v1, :cond_8

    goto :goto_28

    :cond_8
    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_11

    return-object v0

    :cond_11
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2loader:Ljava/util/HashMap;

    if-eqz v2, :cond_1c

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/lang/ClassLoader;

    :cond_1c
    if-nez v0, :cond_23

    invoke-static {v1}, Ljava/lang/ClassLoader;->getSystemResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    :cond_23
    invoke-virtual {v0, v1}, Ljava/lang/ClassLoader;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    :cond_28
    :goto_28
    return-object v0
.end method

.method private name2uri(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_e

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2uri:Ljava/util/HashMap;

    if-nez v0, :cond_7

    goto :goto_e

    :cond_7
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_e
    :goto_e
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public isIgnoringMIME()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->ignoringMIME:Z

    return v0
.end method

.method public registerCatalogEntry(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2uri:Ljava/util/HashMap;

    if-nez v0, :cond_d

    new-instance v0, Ljava/util/HashMap;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2uri:Ljava/util/HashMap;

    :cond_d
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2uri:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public registerCatalogEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/ClassLoader;)V
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2resource:Ljava/util/HashMap;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2resource:Ljava/util/HashMap;

    :cond_b
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2resource:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p3, :cond_22

    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2loader:Ljava/util/HashMap;

    if-nez p2, :cond_1d

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2loader:Ljava/util/HashMap;

    :cond_1d
    iget-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2loader:Ljava/util/HashMap;

    invoke-virtual {p2, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_22
    return-void
.end method

.method public resolveEntity(Ljava/lang/String;Ljava/lang/String;)Lorg/xml/sax/InputSource;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->name2uri(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2c

    invoke-direct {p0, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->mapResource(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_2c

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "java:resource:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->id2resource:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-static {v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;)Ljava/io/Reader;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    goto :goto_6a

    :cond_2c
    if-eqz v0, :cond_30

    move-object p2, v0

    goto :goto_34

    :cond_30
    if-nez p2, :cond_34

    const/4 p1, 0x0

    return-object p1

    :cond_34
    :goto_34
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p2

    invoke-virtual {p2}, Ljava/net/URLConnection;->getURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->ignoringMIME:Z

    if-eqz v2, :cond_58

    new-instance v0, Lorg/xml/sax/InputSource;

    invoke-virtual {p2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    invoke-static {p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;)Ljava/io/Reader;

    move-result-object p2

    invoke-direct {v0, p2}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    :goto_56
    move-object p2, v1

    goto :goto_6a

    :cond_58
    invoke-virtual {p2}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, p2, v3, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->createInputSource(Ljava/lang/String;Ljava/io/InputStream;ZLjava/lang/String;)Lorg/xml/sax/InputSource;

    move-result-object v0

    goto :goto_56

    :goto_6a
    invoke-virtual {v0, p2}, Lorg/xml/sax/InputSource;->setSystemId(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lorg/xml/sax/InputSource;->setPublicId(Ljava/lang/String;)V

    return-object v0
.end method

.method public setIgnoringMIME(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/Resolver;->ignoringMIME:Z

    return-void
.end method
