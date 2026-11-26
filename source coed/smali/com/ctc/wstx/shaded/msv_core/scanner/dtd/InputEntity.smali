###### Class com.ctc.wstx.shaded.msv_core.scanner.dtd.InputEntity (com.ctc.wstx.shaded.msv_core.scanner.dtd.InputEntity)
.class public Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;
.super Ljava/lang/Object;


# static fields
.field private static final BUFSIZ:I = 0x2001

.field private static final newline:[C


# instance fields
.field private buf:[C

.field private errHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

.field private finish:I

.field private input:Lorg/xml/sax/InputSource;

.field private isClosed:Z

.field private isPE:Z

.field private lineNumber:I

.field private locale:Ljava/util/Locale;

.field private maybeInCRLF:Z

.field private name:Ljava/lang/String;

.field private next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

.field private reader:Ljava/io/Reader;

.field private rememberedText:Ljava/lang/StringBuffer;

.field private returnedFirstHalf:Z

.field private start:I

.field private startRemember:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [C

    const/16 v1, 0xa

    const/4 v2, 0x0

    aput-char v1, v0, v2

    sput-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->newline:[C

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->returnedFirstHalf:Z

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->maybeInCRLF:Z

    return-void
.end method

.method private checkRecursion(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_21

    :cond_3
    :goto_3
    iget-object p1, p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-eqz p1, :cond_21

    iget-object v0, p1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->name:Ljava/lang/String;

    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->name:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "P-069"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3

    :cond_21
    :goto_21
    return-void
.end method

.method private checkSurrogatePair(I)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    add-int/lit8 v0, p1, 0x1

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char p1, v1, p1

    aget-char v0, v1, v0

    const v1, 0xd800

    const/4 v3, 0x1

    if-lt p1, v1, :cond_21

    const v1, 0xdc00

    if-ge p1, v1, :cond_21

    if-lt v0, v1, :cond_21

    const v1, 0xdfff

    if-gt v0, v1, :cond_21

    return v3

    :cond_21
    const v1, 0xffff

    and-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    and-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    aput-object v0, v1, v3

    const-string p1, "P-074"

    invoke-direct {p0, p1, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method private fatal(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    new-instance v0, Lorg/xml/sax/SAXParseException;

    sget-object v1, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->locale:Ljava/util/Locale;

    invoke-virtual {v1, v2, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {v0, p1, p2}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->close()V

    iget-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->errHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    invoke-interface {p1, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->fatalError(Lorg/xml/sax/SAXParseException;)V

    throw v0
.end method

.method private fillbuf()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    if-eqz v0, :cond_94

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isClosed:Z

    if-eqz v0, :cond_a

    goto/16 :goto_94

    :cond_a
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->rememberedText:Ljava/lang/StringBuffer;

    if-nez v0, :cond_1c

    new-instance v0, Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    array-length v1, v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->rememberedText:Ljava/lang/StringBuffer;

    :cond_1c
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->rememberedText:Ljava/lang/StringBuffer;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int/2addr v3, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    :cond_28
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_34

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-lez v3, :cond_34

    const/4 v3, 0x1

    goto :goto_35

    :cond_34
    const/4 v3, 0x0

    :goto_35
    if-eqz v3, :cond_3c

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int/2addr v4, v2

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    :cond_3c
    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int/2addr v0, v4

    iget-object v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    invoke-static {v5, v4, v5, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    :try_start_48
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    array-length v5, v4
    :try_end_4b
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_48 .. :try_end_4b} :catch_5b
    .catch Ljava/io/CharConversionException; {:try_start_48 .. :try_end_4b} :catch_57

    sub-int/2addr v5, v0

    :try_start_4c
    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    invoke-virtual {v6, v4, v0, v5}, Ljava/io/Reader;->read([CII)I

    move-result v0
    :try_end_52
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_4c .. :try_end_52} :catch_55
    .catch Ljava/io/CharConversionException; {:try_start_4c .. :try_end_52} :catch_53

    goto :goto_7c

    :catch_53
    move-exception v0

    goto :goto_5f

    :catch_55
    move-exception v0

    goto :goto_6e

    :catch_57
    move-exception v4

    move v5, v0

    move-object v0, v4

    goto :goto_5f

    :catch_5b
    move-exception v4

    move v5, v0

    move-object v0, v4

    goto :goto_6e

    :goto_5f
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "P-076"

    invoke-direct {p0, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_6c
    move v0, v5

    goto :goto_7c

    :goto_6e
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "P-075"

    invoke-direct {p0, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_6c

    :goto_7c
    if-ltz v0, :cond_84

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    goto :goto_87

    :cond_84
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->close()V

    :goto_87
    if-eqz v3, :cond_8e

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    :cond_8e
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    if-eqz v0, :cond_94

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    :cond_94
    :goto_94
    return-void
.end method

.method public static getInputEntity(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;Ljava/util/Locale;)Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;
    .registers 3

    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;-><init>()V

    iput-object p0, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->errHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    iput-object p1, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->locale:Ljava/util/Locale;

    return-object v0
.end method

.method private getTopEntity()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;
    .registers 3

    move-object v0, p0

    :goto_1
    if-eqz v0, :cond_a

    iget-object v1, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->input:Lorg/xml/sax/InputSource;

    if-nez v1, :cond_a

    iget-object v0, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    goto :goto_1

    :cond_a
    if-nez v0, :cond_d

    return-object p0

    :cond_d
    return-object v0
.end method


# virtual methods
.method public close()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    if-eqz v0, :cond_b

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isClosed:Z

    if-nez v1, :cond_b

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isClosed:Z
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_e} :catch_e

    :catch_e
    return-void
.end method

.method public getColumnNumber()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method

.method public getEncoding()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    instance-of v2, v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;

    if-eqz v2, :cond_11

    check-cast v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;

    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->getEncoding()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_11
    instance-of v2, v0, Ljava/io/InputStreamReader;

    if-eqz v2, :cond_1c

    check-cast v0, Ljava/io/InputStreamReader;

    invoke-virtual {v0}, Ljava/io/InputStreamReader;->getEncoding()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1c
    return-object v1
.end method

.method public getLineNumber()I
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getTopEntity()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    if-ne v0, p0, :cond_9

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    return v0

    :cond_9
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getLineNumber()I

    move-result v0

    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNameChar()C
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-gt v0, v1, :cond_9

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    :cond_9
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-le v0, v1, :cond_24

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    aget-char v0, v0, v1

    invoke-static {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isNameChar(C)Z

    move-result v1

    if-eqz v1, :cond_1e

    return v0

    :cond_1e
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    :cond_24
    const/4 v0, 0x0

    return v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getTopEntity()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    if-ne v0, p0, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->input:Lorg/xml/sax/InputSource;

    invoke-virtual {v0}, Lorg/xml/sax/InputSource;->getPublicId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getPublicId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getTopEntity()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    move-result-object v0

    if-ne v0, p0, :cond_d

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->input:Lorg/xml/sax/InputSource;

    invoke-virtual {v0}, Lorg/xml/sax/InputSource;->getSystemId()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    invoke-virtual {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getSystemId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getc()C
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-gt v0, v1, :cond_9

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    :cond_9
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-le v0, v1, :cond_9b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    aget-char v0, v0, v1

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->returnedFirstHalf:Z

    const/4 v2, 0x0

    const v3, 0xdc00

    const/4 v4, 0x1

    if-eqz v1, :cond_37

    if-lt v0, v3, :cond_2a

    const v1, 0xdfff

    if-gt v0, v1, :cond_2a

    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->returnedFirstHalf:Z

    return v0

    :cond_2a
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    new-array v5, v4, [Ljava/lang/Object;

    aput-object v1, v5, v2

    const-string v1, "P-070"

    invoke-direct {p0, v1, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_37
    const/16 v1, 0x20

    if-lt v0, v1, :cond_40

    const v1, 0xd7ff

    if-le v0, v1, :cond_9a

    :cond_40
    const/16 v1, 0x9

    if-eq v0, v1, :cond_9a

    const v1, 0xe000

    if-lt v0, v1, :cond_4f

    const v1, 0xfffd

    if-gt v0, v1, :cond_4f

    goto :goto_9a

    :cond_4f
    const/16 v1, 0xd

    const/16 v5, 0xa

    if-ne v0, v1, :cond_6e

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v6

    if-nez v6, :cond_6e

    iput-boolean v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->maybeInCRLF:Z

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->getc()C

    move-result v0

    if-eq v0, v5, :cond_66

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->ungetc()V

    :cond_66
    iput-boolean v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->maybeInCRLF:Z

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v0, v4

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    return v5

    :cond_6e
    if-eq v0, v5, :cond_8b

    if-ne v0, v1, :cond_73

    goto :goto_8b

    :cond_73
    const v1, 0xd800

    if-lt v0, v1, :cond_7d

    if-ge v0, v3, :cond_7d

    iput-boolean v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->returnedFirstHalf:Z

    return v0

    :cond_7d
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v0, "P-071"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_9b

    :cond_8b
    :goto_8b
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v1

    if-nez v1, :cond_9a

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->maybeInCRLF:Z

    if-nez v1, :cond_9a

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v1, v4

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    :cond_9a
    :goto_9a
    return v0

    :cond_9b
    :goto_9b
    new-instance v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EndOfInputException;

    invoke-direct {v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/EndOfInputException;-><init>()V

    throw v0
.end method

.method public ignorableWhitespace(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-gt v3, v4, :cond_17

    if-eqz v2, :cond_12

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    sub-int/2addr v4, v0

    invoke-interface {p1, v3, v0, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->ignorableWhitespace([CII)V

    :cond_12
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    :cond_17
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-gt v3, v4, :cond_1e

    goto :goto_44

    :cond_1e
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    aget-char v3, v3, v4

    const/16 v4, 0x9

    const/4 v5, 0x1

    if-eq v3, v4, :cond_70

    const/16 v4, 0xa

    if-eq v3, v4, :cond_72

    const/16 v6, 0xd

    if-eq v3, v6, :cond_45

    const/16 v4, 0x20

    if-eq v3, v4, :cond_70

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->ungetc()V

    if-eqz v2, :cond_44

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int/2addr v3, v0

    invoke-interface {p1, v1, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->ignorableWhitespace([CII)V

    :cond_44
    :goto_44
    return v2

    :cond_45
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v2

    if-nez v2, :cond_50

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v2, v5

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    :cond_50
    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int/2addr v3, v5

    sub-int/2addr v3, v0

    invoke-interface {p1, v2, v0, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->ignorableWhitespace([CII)V

    sget-object v0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->newline:[C

    invoke-interface {p1, v0, v1, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->ignorableWhitespace([CII)V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    if-ge v0, v2, :cond_6e

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char v2, v2, v0

    if-ne v2, v4, :cond_6e

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    :cond_6e
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    :cond_70
    :goto_70
    const/4 v2, 0x1

    goto :goto_4

    :cond_72
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v2

    if-nez v2, :cond_70

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v2, v5

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    goto :goto_70
.end method

.method public init(Lorg/xml/sax/InputSource;Ljava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->input:Lorg/xml/sax/InputSource;

    iput-boolean p4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isPE:Z

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getCharacterStream()Ljava/io/Reader;

    move-result-object p4

    iput-object p4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    if-nez p4, :cond_45

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getByteStream()Ljava/io/InputStream;

    move-result-object p4

    if-nez p4, :cond_26

    new-instance p4, Ljava/net/URL;

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getSystemId()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p4, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;)Ljava/io/Reader;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    goto :goto_45

    :cond_26
    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getEncoding()Ljava/lang/String;

    move-result-object p4

    if-eqz p4, :cond_3b

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getByteStream()Ljava/io/InputStream;

    move-result-object p4

    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getEncoding()Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;Ljava/lang/String;)Ljava/io/Reader;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    goto :goto_45

    :cond_3b
    invoke-virtual {p1}, Lorg/xml/sax/InputSource;->getByteStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlReader;->createReader(Ljava/io/InputStream;)Ljava/io/Reader;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    :cond_45
    :goto_45
    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    const/16 p1, 0x2001

    new-array p1, p1, [C

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->name:Ljava/lang/String;

    invoke-direct {p0, p3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->checkRecursion(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    return-void
.end method

.method public init([CLjava/lang/String;Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iput-object p3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    iput-object p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    array-length p1, p1

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iput-object p2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->name:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isPE:Z

    invoke-direct {p0, p3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->checkRecursion(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;)V

    return-void
.end method

.method public isDocument()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isEOF()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    const/4 v2, 0x0

    if-lt v0, v1, :cond_12

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    if-lt v0, v1, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    return v2
.end method

.method public isInternal()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public isParameterEntity()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isPE:Z

    return v0
.end method

.method public maybeWhitespace()Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :cond_3
    :goto_3
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-gt v3, v4, :cond_c

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    :cond_c
    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-gt v3, v4, :cond_13

    return v1

    :cond_13
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    aget-char v3, v3, v4

    const/16 v5, 0x20

    const/16 v6, 0xd

    const/16 v7, 0xa

    if-eq v3, v5, :cond_2f

    const/16 v5, 0x9

    if-eq v3, v5, :cond_2f

    if-eq v3, v7, :cond_2f

    if-ne v3, v6, :cond_2c

    goto :goto_2f

    :cond_2c
    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    return v1

    :cond_2f
    :goto_2f
    const/4 v1, 0x1

    if-eq v3, v7, :cond_34

    if-ne v3, v6, :cond_3

    :cond_34
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v4

    if-nez v4, :cond_3

    if-ne v3, v7, :cond_3e

    if-nez v2, :cond_44

    :cond_3e
    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    const/4 v2, 0x0

    :cond_44
    if-ne v3, v6, :cond_3

    const/4 v2, 0x1

    goto :goto_3
.end method

.method public parsedContent(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;)Z
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    const/4 v1, 0x0

    move v2, v0

    const/4 v3, 0x0

    :goto_5
    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    const/4 v5, 0x1

    if-lt v0, v4, :cond_26

    if-le v0, v2, :cond_16

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    sub-int v4, v0, v2

    invoke-interface {p1, v3, v2, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    const/4 v3, 0x1

    :cond_16
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v0

    if-eqz v0, :cond_1d

    return v3

    :cond_1d
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    add-int/lit8 v2, v0, -0x1

    move v12, v2

    move v2, v0

    move v0, v12

    goto/16 :goto_13d

    :cond_26
    iget-object v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char v7, v6, v0

    const/16 v8, 0x5d

    if-le v7, v8, :cond_33

    const v9, 0xd7ff

    if-le v7, v9, :cond_13d

    :cond_33
    const/16 v9, 0x26

    if-ge v7, v9, :cond_3b

    const/16 v10, 0x20

    if-ge v7, v10, :cond_13d

    :cond_3b
    const/16 v10, 0x3c

    if-le v7, v10, :cond_41

    if-lt v7, v8, :cond_13d

    :cond_41
    if-le v7, v9, :cond_45

    if-lt v7, v10, :cond_13d

    :cond_45
    const/16 v11, 0x9

    if-eq v7, v11, :cond_13d

    const v11, 0xe000

    if-lt v7, v11, :cond_55

    const v11, 0xfffd

    if-gt v7, v11, :cond_55

    goto/16 :goto_13d

    :cond_55
    if-eq v7, v10, :cond_130

    if-ne v7, v9, :cond_5b

    goto/16 :goto_130

    :cond_5b
    const/16 v9, 0xa

    if-ne v7, v9, :cond_6c

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v4

    if-nez v4, :cond_13d

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v4, v5

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    goto/16 :goto_13d

    :cond_6c
    const/16 v10, 0xd

    if-ne v7, v10, :cond_9d

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v4

    if-eqz v4, :cond_78

    goto/16 :goto_13d

    :cond_78
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    sub-int v4, v0, v2

    invoke-interface {p1, v3, v2, v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    sget-object v2, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->newline:[C

    invoke-interface {p1, v2, v1, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v2, v5

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    add-int/lit8 v3, v0, 0x1

    if-le v2, v3, :cond_96

    iget-object v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char v2, v2, v3

    if-ne v2, v9, :cond_96

    move v0, v3

    :cond_96
    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    const/4 v3, 0x1

    goto/16 :goto_13d

    :cond_9d
    if-ne v7, v8, :cond_ea

    sub-int/2addr v4, v0

    if-eq v4, v5, :cond_c3

    const/4 v7, 0x2

    if-eq v4, v7, :cond_bb

    add-int/lit8 v4, v0, 0x1

    aget-char v4, v6, v4

    if-ne v4, v8, :cond_13d

    add-int/lit8 v4, v0, 0x2

    aget-char v4, v6, v4

    const/16 v6, 0x3e

    if-ne v4, v6, :cond_13d

    const-string v4, "P-072"

    const/4 v6, 0x0

    invoke-direct {p0, v4, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_13d

    :cond_bb
    add-int/lit8 v4, v0, 0x1

    aget-char v4, v6, v4

    if-eq v4, v8, :cond_c3

    goto/16 :goto_13d

    :cond_c3
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    if-eqz v4, :cond_13d

    iget-boolean v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isClosed:Z

    if-eqz v4, :cond_cd

    goto/16 :goto_13d

    :cond_cd
    if-eq v0, v2, :cond_e2

    add-int/lit8 v0, v0, -0x1

    if-le v0, v2, :cond_db

    sub-int v3, v0, v2

    invoke-interface {p1, v6, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    const/4 v3, 0x1

    :cond_db
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    :goto_e0
    move v2, v0

    goto :goto_13d

    :cond_e2
    new-instance p1, Ljava/lang/InternalError;

    const-string v0, "fillbuf"

    invoke-direct {p1, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_ea
    const v8, 0xd800

    if-lt v7, v8, :cond_122

    const v8, 0xdfff

    if-gt v7, v8, :cond_122

    add-int/lit8 v8, v0, 0x1

    if-lt v8, v4, :cond_117

    if-le v0, v2, :cond_101

    sub-int/2addr v0, v2

    invoke-interface {p1, v6, v2, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    iput v8, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    const/4 v3, 0x1

    :cond_101
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v0

    if-eqz v0, :cond_114

    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, "P-081"

    invoke-direct {p0, v0, v2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_114
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    goto :goto_e0

    :cond_117
    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->checkSurrogatePair(I)Z

    move-result v4

    if-eqz v4, :cond_11f

    move v0, v8

    goto :goto_13d

    :cond_11f
    add-int/lit8 v0, v0, -0x1

    goto :goto_130

    :cond_122
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v4, v6, v1

    const-string v4, "P-071"

    invoke-direct {p0, v4, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_13d

    :cond_130
    :goto_130
    if-ne v0, v2, :cond_133

    return v3

    :cond_133
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    sub-int v3, v0, v2

    invoke-interface {p1, v1, v2, v3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    return v5

    :cond_13d
    :goto_13d
    add-int/2addr v0, v5

    goto/16 :goto_5
.end method

.method public peek(Ljava/lang/String;[C)Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    if-eqz p2, :cond_4

    array-length v0, p2

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    :goto_8
    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-le v1, v2, :cond_11

    sub-int/2addr v1, v2

    if-ge v1, v0, :cond_14

    :cond_11
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    :cond_14
    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    const/4 v3, 0x0

    if-gt v1, v2, :cond_1c

    return v3

    :cond_1c
    if-eqz p2, :cond_36

    const/4 v1, 0x0

    :goto_1f
    if-ge v1, v0, :cond_50

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    add-int v4, v2, v1

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    if-ge v4, v5, :cond_50

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    add-int/2addr v2, v1

    aget-char v2, v4, v2

    aget-char v4, p2, v1

    if-eq v2, v4, :cond_33

    return v3

    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_36
    const/4 v1, 0x0

    :goto_37
    if-ge v1, v0, :cond_50

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    add-int v4, v2, v1

    iget v5, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    if-ge v4, v5, :cond_50

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    add-int/2addr v2, v1

    aget-char v2, v4, v2

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v2, v4, :cond_4d

    return v3

    :cond_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_37

    :cond_50
    const/4 v2, 0x1

    if-ge v1, v0, :cond_79

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->reader:Ljava/io/Reader;

    if-eqz v1, :cond_78

    iget-boolean v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isClosed:Z

    if-eqz v1, :cond_5c

    goto :goto_78

    :cond_5c
    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    array-length v4, v1

    if-le v0, v4, :cond_70

    new-instance v0, Ljava/lang/Integer;

    array-length v1, v1

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    new-array v1, v2, [Ljava/lang/Object;

    aput-object v0, v1, v3

    const-string v0, "P-077"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_70
    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    invoke-virtual {p0, p1, p2}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peek(Ljava/lang/String;[C)Z

    move-result p1

    return p1

    :cond_78
    :goto_78
    return v3

    :cond_79
    iget p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    return v2
.end method

.method public peekc(C)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-gt v0, v1, :cond_9

    invoke-direct {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fillbuf()V

    :cond_9
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    iget v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    const/4 v2, 0x0

    if-le v0, v1, :cond_1b

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char v0, v0, v1

    if-ne v0, p1, :cond_1b

    const/4 p1, 0x1

    add-int/2addr v1, p1

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    return p1

    :cond_1b
    return v2
.end method

.method public pop()Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->close()V

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->next:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;

    return-object v0
.end method

.method public rememberText()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->rememberedText:Ljava/lang/StringBuffer;

    if-eqz v0, :cond_15

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int/2addr v3, v2

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->rememberedText:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_21

    :cond_15
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v2, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    iget v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int/2addr v3, v2

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([CII)V

    :goto_21
    const/4 v1, 0x0

    iput v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->rememberedText:Ljava/lang/StringBuffer;

    return-object v0
.end method

.method public startRemembering()V
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    if-nez v0, :cond_9

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->startRemember:I

    return-void

    :cond_9
    new-instance v0, Ljava/lang/InternalError;

    invoke-direct {v0}, Ljava/lang/InternalError;-><init>()V

    throw v0
.end method

.method public ungetc()V
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    if-eqz v0, :cond_2a

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    iget-object v1, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char v0, v1, v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1d

    const/16 v1, 0xd

    if-ne v0, v1, :cond_15

    goto :goto_1d

    :cond_15
    iget-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->returnedFirstHalf:Z

    if-eqz v0, :cond_29

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->returnedFirstHalf:Z

    return-void

    :cond_1d
    :goto_1d
    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v0

    if-nez v0, :cond_29

    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    :cond_29
    return-void

    :cond_2a
    new-instance v0, Ljava/lang/InternalError;

    const-string v1, "ungetc"

    invoke-direct {v0, v1}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public unparsedContent(Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;ZLjava/lang/String;)Z
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/xml/sax/SAXException;
        }
    .end annotation

    const-string v0, "![CDATA["

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->peek(Ljava/lang/String;[C)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_b

    return v2

    :cond_b
    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->startCDATA()V

    :cond_e
    :goto_e
    iget v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    move v3, p2

    :goto_11
    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    const/4 v5, 0x1

    if-ge v0, v4, :cond_38

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char v4, v4, v0

    invoke-static {v4}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/XmlChars;->isChar(I)Z

    move-result v6

    if-nez v6, :cond_4d

    const v3, 0xd800

    if-lt v4, v3, :cond_3b

    const v3, 0xdfff

    if-gt v4, v3, :cond_3b

    invoke-direct {p0, v0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->checkSurrogatePair(I)Z

    move-result v3

    if-eqz v3, :cond_35

    add-int/lit8 v0, v0, 0x1

    :cond_32
    :goto_32
    const/4 v3, 0x0

    goto/16 :goto_d8

    :cond_35
    add-int/lit8 v0, v0, -0x1

    const/4 v3, 0x0

    :cond_38
    const/4 v4, 0x0

    goto/16 :goto_db

    :cond_3b
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char v3, v3, v0

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v3, v6, v2

    const-string v3, "P-071"

    invoke-direct {p0, v3, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v3, 0x0

    :cond_4d
    const/16 v6, 0xa

    if-ne v4, v6, :cond_5e

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v4

    if-nez v4, :cond_d8

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v4, v5

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    goto/16 :goto_d8

    :cond_5e
    const/16 v7, 0xd

    if-ne v4, v7, :cond_b4

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isInternal()Z

    move-result v4

    if-eqz v4, :cond_6a

    goto/16 :goto_d8

    :cond_6a
    if-eqz v3, :cond_8f

    if-eqz p3, :cond_80

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->errHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    new-instance v7, Lorg/xml/sax/SAXParseException;

    sget-object v8, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v9, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->locale:Ljava/util/Locale;

    invoke-virtual {v8, v9, p3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8, v1}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-interface {v4, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->error(Lorg/xml/sax/SAXParseException;)V

    :cond_80
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int v8, v0, v7

    invoke-interface {p1, v4, v7, v8}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->ignorableWhitespace([CII)V

    sget-object v4, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->newline:[C

    invoke-interface {p1, v4, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->ignorableWhitespace([CII)V

    goto :goto_9d

    :cond_8f
    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int v8, v0, v7

    invoke-interface {p1, v4, v7, v8}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    sget-object v4, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->newline:[C

    invoke-interface {p1, v4, v2, v5}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    :goto_9d
    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    add-int/2addr v4, v5

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->lineNumber:I

    iget v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    add-int/lit8 v7, v0, 0x1

    if-le v4, v7, :cond_af

    iget-object v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    aget-char v4, v4, v7

    if-ne v4, v6, :cond_af

    move v0, v7

    :cond_af
    add-int/lit8 v4, v0, 0x1

    iput v4, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    goto :goto_d8

    :cond_b4
    const/16 v6, 0x5d

    if-eq v4, v6, :cond_c2

    const/16 v6, 0x20

    if-eq v4, v6, :cond_d8

    const/16 v6, 0x9

    if-eq v4, v6, :cond_d8

    goto/16 :goto_32

    :cond_c2
    add-int/lit8 v4, v0, 0x2

    iget v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->finish:I

    if-ge v4, v7, :cond_38

    iget-object v7, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    add-int/lit8 v8, v0, 0x1

    aget-char v8, v7, v8

    if-ne v8, v6, :cond_32

    aget-char v4, v7, v4

    const/16 v6, 0x3e

    if-ne v4, v6, :cond_32

    const/4 v4, 0x1

    goto :goto_db

    :cond_d8
    :goto_d8
    add-int/2addr v0, v5

    goto/16 :goto_11

    :goto_db
    if-eqz v3, :cond_fb

    if-eqz p3, :cond_f1

    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->errHandler:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;

    new-instance v6, Lorg/xml/sax/SAXParseException;

    sget-object v7, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser;->messages:Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDParser$Catalog;

    iget-object v8, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->locale:Ljava/util/Locale;

    invoke-virtual {v7, v8, p3}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/MessageCatalog;->getMessage(Ljava/util/Locale;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7, v1}, Lorg/xml/sax/SAXParseException;-><init>(Ljava/lang/String;Lorg/xml/sax/Locator;)V

    invoke-interface {v3, v6}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->error(Lorg/xml/sax/SAXParseException;)V

    :cond_f1
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int v7, v0, v6

    invoke-interface {p1, v3, v6, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->ignorableWhitespace([CII)V

    goto :goto_104

    :cond_fb
    iget-object v3, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->buf:[C

    iget v6, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    sub-int v7, v0, v6

    invoke-interface {p1, v3, v6, v7}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->characters([CII)V

    :goto_104
    if-eqz v4, :cond_10e

    add-int/lit8 v0, v0, 0x3

    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    invoke-interface {p1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/DTDEventListener;->endCDATA()V

    return v5

    :cond_10e
    iput v0, p0, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->start:I

    invoke-virtual {p0}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->isEOF()Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "P-073"

    invoke-direct {p0, v0, v1}, Lcom/ctc/wstx/shaded/msv_core/scanner/dtd/InputEntity;->fatal(Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_e
.end method
