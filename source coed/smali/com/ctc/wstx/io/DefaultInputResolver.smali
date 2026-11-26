###### Class com.ctc.wstx.io.DefaultInputResolver (com.ctc.wstx.io.DefaultInputResolver)
.class public final Lcom/ctc/wstx/io/DefaultInputResolver;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static constructOptimizedReader(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;ZLjava/lang/String;)Ljava/io/Reader;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/api/ReaderConfig;->getInputBufferLength()I

    move-result v0

    invoke-static {p3}, Lcom/ctc/wstx/io/CharsetNames;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    const/4 v9, 0x1

    if-ne v1, v2, :cond_1b

    new-instance v3, Lcom/ctc/wstx/io/UTF8Reader;

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/api/ReaderConfig;->allocFullBBuffer(I)[B

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v3 .. v9}, Lcom/ctc/wstx/io/UTF8Reader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    goto :goto_59

    :cond_1b
    move-object v4, p0

    move-object v5, p1

    const-string p0, "ISO-8859-1"

    if-ne v1, p0, :cond_2d

    new-instance v3, Lcom/ctc/wstx/io/ISOLatinReader;

    invoke-virtual {v4, v0}, Lcom/ctc/wstx/api/ReaderConfig;->allocFullBBuffer(I)[B

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/ctc/wstx/io/ISOLatinReader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    goto :goto_59

    :cond_2d
    const-string p0, "US-ASCII"

    if-ne v1, p0, :cond_3d

    new-instance v3, Lcom/ctc/wstx/io/AsciiReader;

    invoke-virtual {v4, v0}, Lcom/ctc/wstx/api/ReaderConfig;->allocFullBBuffer(I)[B

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v9}, Lcom/ctc/wstx/io/AsciiReader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZ)V

    goto :goto_59

    :cond_3d
    const-string p0, "UTF-32"

    invoke-virtual {v1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_61

    const-string p0, "UTF-32BE"

    if-ne v1, p0, :cond_4c

    const/4 p0, 0x1

    const/4 v10, 0x1

    goto :goto_4e

    :cond_4c
    const/4 p0, 0x0

    const/4 v10, 0x0

    :goto_4e
    new-instance v3, Lcom/ctc/wstx/io/UTF32Reader;

    invoke-virtual {v4, v0}, Lcom/ctc/wstx/api/ReaderConfig;->allocFullBBuffer(I)[B

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v10}, Lcom/ctc/wstx/io/UTF32Reader;-><init>(Lcom/ctc/wstx/api/ReaderConfig;Ljava/io/InputStream;[BIIZZ)V

    :goto_59
    if-eqz p2, :cond_60

    const/16 p0, 0x110

    invoke-virtual {v3, p0}, Lcom/ctc/wstx/io/BaseReader;->setXmlCompliancy(I)V

    :cond_60
    return-object v3

    :cond_61
    :try_start_61
    new-instance p0, Ljava/io/InputStreamReader;

    invoke-direct {p0, v5, p3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_66
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_61 .. :try_end_66} :catch_67

    return-object p0

    :catch_67
    move-exception v0

    move-object p0, v0

    new-instance p1, Ljavax/xml/stream/XMLStreamException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[unsupported encoding]: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static resolveEntity(Lcom/ctc/wstx/io/WstxInputSource;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p1, :cond_c

    invoke-virtual {p0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object p1

    if-nez p1, :cond_c

    invoke-static {}, Lcom/ctc/wstx/util/URLUtil;->urlFromCurrentDir()Ljava/net/URL;

    move-result-object p1

    :cond_c
    if-eqz p5, :cond_1d

    invoke-virtual {p1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p5, p3, p4, v0, p2}, Ljavax/xml/stream/XMLResolver;->resolveEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p5

    if-eqz p5, :cond_1d

    invoke-static {p0, p6, p2, p7, p5}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFrom(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/lang/Object;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0

    :cond_1d
    if-nez p4, :cond_41

    new-instance p0, Ljavax/xml/stream/XMLStreamException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p4, "Can not resolve "

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p2, :cond_2d

    const-string p2, "[External DTD subset]"

    goto :goto_35

    :cond_2d
    const-string p4, "entity \'"

    const-string p5, "\'"

    invoke-static {p4, p2, p5}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_35
    const-string p4, " without a system id (public id \'"

    const-string p5, "\')"

    invoke-static {p1, p2, p4, p3, p5}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljavax/xml/stream/XMLStreamException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_41
    invoke-static {p4, p1}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object p1

    move-object p4, p2

    move p5, p7

    move-object p2, p0

    move-object p7, p3

    move-object p3, p6

    move-object p6, p1

    invoke-static/range {p2 .. p7}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFromURL(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/net/URL;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0
.end method

.method public static resolveEntityUsing(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_5

    move-object v1, v0

    goto :goto_9

    :cond_5
    invoke-virtual {p0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v1

    :goto_9
    if-nez v1, :cond_f

    invoke-static {}, Lcom/ctc/wstx/util/URLUtil;->urlFromCurrentDir()Ljava/net/URL;

    move-result-object v1

    :cond_f
    invoke-virtual {v1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p4, p2, p3, v1, p1}, Ljavax/xml/stream/XMLResolver;->resolveEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_1a

    return-object v0

    :cond_1a
    invoke-static {p0, p5, p1, p6, p2}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFrom(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/lang/Object;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0
.end method

.method public static sourceFrom(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/lang/Object;)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;,
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    instance-of v0, p4, Ljavax/xml/transform/Source;

    if-eqz v0, :cond_27

    instance-of v0, p4, Ljavax/xml/transform/stream/StreamSource;

    if-eqz v0, :cond_f

    check-cast p4, Ljavax/xml/transform/stream/StreamSource;

    invoke-static {p0, p1, p2, p3, p4}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFromSS(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjavax/xml/transform/stream/StreamSource;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0

    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Can not use other Source objects than StreamSource: got "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_27
    instance-of v0, p4, Ljava/net/URL;

    if-eqz v0, :cond_38

    move-object v5, p4

    check-cast v5, Ljava/net/URL;

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    invoke-static/range {v1 .. v6}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFromURL(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/net/URL;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0

    :cond_38
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    instance-of p0, p4, Ljava/io/InputStream;

    if-eqz p0, :cond_4a

    move-object v4, p4

    check-cast v4, Ljava/io/InputStream;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFromIS(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0

    :cond_4a
    instance-of p0, p4, Ljava/io/Reader;

    if-eqz p0, :cond_58

    move-object v4, p4

    check-cast v4, Ljava/io/Reader;

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFromR(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/io/Reader;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0

    :cond_58
    instance-of p0, p4, Ljava/lang/String;

    if-eqz p0, :cond_63

    check-cast p4, Ljava/lang/String;

    invoke-static {v0, v1, v2, v3, p4}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFromString(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0

    :cond_63
    instance-of p0, p4, Ljava/io/File;

    if-eqz p0, :cond_73

    check-cast p4, Ljava/io/File;

    invoke-static {p4}, Lcom/ctc/wstx/util/URLUtil;->toURL(Ljava/io/File;)Ljava/net/URL;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFromURL(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/net/URL;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0

    :cond_73
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Unrecognized input argument type for sourceFrom(): "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static sourceFromIS(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p6}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v0

    invoke-static {p5, v0, p4}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v4

    const/4 p4, 0x0

    invoke-virtual {v4, p1, p4, p3}, Lcom/ctc/wstx/io/StreamBootstrapper;->bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;

    move-result-object v8

    invoke-virtual {p0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object p4

    if-eqz p6, :cond_1d

    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1d

    invoke-static {p6, p4}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object p4

    :cond_1d
    invoke-static {p6, p4}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v6

    move-object v2, p0

    move-object v1, p1

    move-object v3, p2

    move v7, p3

    move-object v5, p5

    invoke-static/range {v1 .. v8}, Lcom/ctc/wstx/io/InputSourceFactory;->constructEntitySource(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;ILjava/io/Reader;)Lcom/ctc/wstx/io/ReaderSource;

    move-result-object p0

    return-object p0
.end method

.method private static sourceFromR(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/io/Reader;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    move-object/from16 v0, p6

    invoke-static {v0}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v1

    const/4 v2, 0x0

    move-object/from16 v7, p5

    invoke-static {v7, v1, p4, v2}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)Lcom/ctc/wstx/io/ReaderBootstrapper;

    move-result-object v6

    const/4 p4, 0x0

    invoke-virtual {v6, p1, p4, p3}, Lcom/ctc/wstx/io/ReaderBootstrapper;->bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;

    move-result-object v10

    if-nez p0, :cond_15

    goto :goto_19

    :cond_15
    invoke-virtual {p0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v2

    :goto_19
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p4

    if-lez p4, :cond_25

    invoke-static {v0, v2}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object v2

    :cond_25
    invoke-static {v0, v2}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v8

    move-object v4, p0

    move-object v3, p1

    move-object v5, p2

    move v9, p3

    invoke-static/range {v3 .. v10}, Lcom/ctc/wstx/io/InputSourceFactory;->constructEntitySource(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;ILjava/io/Reader;)Lcom/ctc/wstx/io/ReaderSource;

    move-result-object p0

    return-object p0
.end method

.method private static sourceFromSS(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjavax/xml/transform/stream/StreamSource;)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-virtual {p4}, Ljavax/xml/transform/stream/StreamSource;->getReader()Ljava/io/Reader;

    move-result-object v0

    invoke-virtual {p4}, Ljavax/xml/transform/stream/StreamSource;->getPublicId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p4}, Ljavax/xml/transform/stream/StreamSource;->getSystemId()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-nez p0, :cond_11

    move-object v3, v2

    goto :goto_15

    :cond_11
    invoke-virtual {p0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v3

    :goto_15
    if-eqz v1, :cond_23

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_1e

    goto :goto_23

    :cond_1e
    invoke-static {v1, v3}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;Ljava/net/URL;)Ljava/net/URL;

    move-result-object v4

    goto :goto_24

    :cond_23
    :goto_23
    move-object v4, v2

    :goto_24
    if-nez v4, :cond_27

    goto :goto_28

    :cond_27
    move-object v3, v4

    :goto_28
    invoke-static {v1, v3}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/lang/String;Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v6

    if-nez v0, :cond_49

    invoke-virtual {p4}, Ljavax/xml/transform/stream/StreamSource;->getInputStream()Ljava/io/InputStream;

    move-result-object p4

    if-nez p4, :cond_43

    if-eqz v4, :cond_3b

    invoke-static {v4}, Lcom/ctc/wstx/util/URLUtil;->inputStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;

    move-result-object p4

    goto :goto_43

    :cond_3b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can not create Stax reader for a StreamSource -- neither reader, input stream nor system id was set."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_43
    :goto_43
    invoke-static {v5, v6, p4}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object p4

    :goto_47
    move-object v4, p4

    goto :goto_4e

    :cond_49
    invoke-static {v5, v6, v0, v2}, Lcom/ctc/wstx/io/ReaderBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/Reader;Ljava/lang/String;)Lcom/ctc/wstx/io/ReaderBootstrapper;

    move-result-object p4

    goto :goto_47

    :goto_4e
    const/4 p4, 0x0

    invoke-virtual {v4, p1, p4, p3}, Lcom/ctc/wstx/io/InputBootstrapper;->bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;

    move-result-object v8

    move-object v2, p0

    move-object v1, p1

    move-object v3, p2

    move v7, p3

    invoke-static/range {v1 .. v8}, Lcom/ctc/wstx/io/InputSourceFactory;->constructEntitySource(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;ILjava/io/Reader;)Lcom/ctc/wstx/io/ReaderSource;

    move-result-object p0

    return-object p0
.end method

.method public static sourceFromString(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    new-instance v4, Ljava/io/StringReader;

    invoke-direct {v4, p4}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    move-object v6, p2

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    invoke-static/range {v0 .. v6}, Lcom/ctc/wstx/io/DefaultInputResolver;->sourceFromR(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/io/Reader;Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p0

    return-object p0
.end method

.method private static sourceFromURL(Lcom/ctc/wstx/io/WstxInputSource;Lcom/ctc/wstx/api/ReaderConfig;Ljava/lang/String;ILjava/net/URL;Ljava/lang/String;)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    invoke-static {p4}, Lcom/ctc/wstx/util/URLUtil;->inputStreamFromURL(Ljava/net/URL;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {p4}, Lcom/ctc/wstx/io/SystemId;->construct(Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;

    move-result-object v6

    invoke-static {p5, v6, v0}, Lcom/ctc/wstx/io/StreamBootstrapper;->getInstance(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;Ljava/io/InputStream;)Lcom/ctc/wstx/io/StreamBootstrapper;

    move-result-object v4

    const/4 p4, 0x0

    invoke-virtual {v4, p1, p4, p3}, Lcom/ctc/wstx/io/StreamBootstrapper;->bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;

    move-result-object v8

    move-object v2, p0

    move-object v1, p1

    move-object v3, p2

    move v7, p3

    move-object v5, p5

    invoke-static/range {v1 .. v8}, Lcom/ctc/wstx/io/InputSourceFactory;->constructEntitySource(Lcom/ctc/wstx/api/ReaderConfig;Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;Lcom/ctc/wstx/io/InputBootstrapper;Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;ILjava/io/Reader;)Lcom/ctc/wstx/io/ReaderSource;

    move-result-object p0

    return-object p0
.end method
