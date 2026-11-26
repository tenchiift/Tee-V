###### Class com.ctc.wstx.io.InputBootstrapper (com.ctc.wstx.io.InputBootstrapper)
.class public abstract Lcom/ctc/wstx/io/InputBootstrapper;
.super Ljava/lang/Object;


# static fields
.field public static final BYTE_CR:B = 0xdt

.field public static final BYTE_LF:B = 0xat

.field public static final BYTE_NULL:B = 0x0t

.field public static final CHAR_CR:B = 0xdt

.field public static final CHAR_LF:B = 0xat

.field public static final CHAR_NEL:C = '\u0085'

.field public static final CHAR_NULL:C = '\u0000'

.field public static final CHAR_SPACE:C = ' '

.field protected static final ERR_XMLDECL_END_MARKER:Ljava/lang/String; = "; expected \"?>\" end marker"

.field protected static final ERR_XMLDECL_EXP_ATTRVAL:Ljava/lang/String; = "; expected a quote character enclosing value for "

.field protected static final ERR_XMLDECL_EXP_EQ:Ljava/lang/String; = "; expected \'=\' after "

.field protected static final ERR_XMLDECL_EXP_SPACE:Ljava/lang/String; = "; expected a white space"

.field protected static final ERR_XMLDECL_KW_ENCODING:Ljava/lang/String; = "; expected keyword \'encoding\'"

.field protected static final ERR_XMLDECL_KW_STANDALONE:Ljava/lang/String; = "; expected keyword \'standalone\'"

.field protected static final ERR_XMLDECL_KW_VERSION:Ljava/lang/String; = "; expected keyword \'version\'"


# instance fields
.field protected mDeclaredXmlVersion:I

.field protected mFoundEncoding:Ljava/lang/String;

.field protected mInputProcessed:I

.field protected mInputRow:I

.field protected mInputRowStart:I

.field protected final mKeywordBuffer:[C

.field protected final mPublicId:Ljava/lang/String;

.field protected mStandalone:Ljava/lang/String;

.field protected final mSystemId:Lcom/ctc/wstx/io/SystemId;

.field protected mXml11Handling:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/ctc/wstx/io/SystemId;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mDeclaredXmlVersion:I

    iput-boolean v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mXml11Handling:Z

    const/16 v0, 0x3c

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    iput-object p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mPublicId:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mSystemId:Lcom/ctc/wstx/io/SystemId;

    return-void
.end method

.method private final getWsOrChar(I)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->getNext()I

    move-result v0

    if-ne v0, p1, :cond_7

    return v0

    :cond_7
    const/16 v1, 0x20

    if-le v0, v1, :cond_22

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "; expected either \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-char p1, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string p1, "\' or white space"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_22
    const/16 p1, 0xa

    if-eq v0, p1, :cond_2a

    const/16 p1, 0xd

    if-ne v0, p1, :cond_2d

    :cond_2a
    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->pushback()V

    :cond_2d
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/InputBootstrapper;->getNextAfterWs(Z)I

    move-result p1

    return p1
.end method

.method private final handleEq(Ljava/lang/String;)I
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->getNextAfterWs(Z)I

    move-result v1

    const/16 v2, 0x3d

    const-string v3, "\'"

    if-eq v1, v2, :cond_1f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "; expected \'=\' after \'"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_1f
    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->getNextAfterWs(Z)I

    move-result v0

    const/16 v1, 0x22

    if-eq v0, v1, :cond_3f

    const/16 v1, 0x27

    if-eq v0, v1, :cond_3f

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "; expected a quote character enclosing value for \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_3f
    return v0
.end method

.method private final readXmlEncoding()Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const-string v0, "encoding"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->checkKeyword(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_b
    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->handleEq(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    invoke-virtual {p0, v2, v1}, Lcom/ctc/wstx/io/InputBootstrapper;->readQuotedValue([CI)I

    move-result v1

    if-nez v1, :cond_1b

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v2, v2}, Lcom/ctc/wstx/io/InputBootstrapper;->reportPseudoAttrProblem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1b
    if-gez v1, :cond_25

    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0

    :cond_25
    new-instance v0, Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Ljava/lang/String;-><init>([CII)V

    return-object v0
.end method

.method private final readXmlStandalone()Ljava/lang/String;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const-string v0, "standalone"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->checkKeyword(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_b
    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->handleEq(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    invoke-virtual {p0, v2, v1}, Lcom/ctc/wstx/io/InputBootstrapper;->readQuotedValue([CI)I

    move-result v1

    const-string v2, "yes"

    const-string v3, "no"

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-ne v1, v5, :cond_2d

    iget-object v5, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    aget-char v7, v5, v6

    const/16 v8, 0x6e

    if-ne v7, v8, :cond_45

    aget-char v4, v5, v4

    const/16 v5, 0x6f

    if-ne v4, v5, :cond_45

    return-object v3

    :cond_2d
    const/4 v7, 0x3

    if-ne v1, v7, :cond_45

    iget-object v7, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    aget-char v8, v7, v6

    const/16 v9, 0x79

    if-ne v8, v9, :cond_45

    aget-char v4, v7, v4

    const/16 v8, 0x65

    if-ne v4, v8, :cond_45

    aget-char v4, v7, v5

    const/16 v5, 0x73

    if-ne v4, v5, :cond_45

    return-object v2

    :cond_45
    const-string v4, "\'"

    if-gez v1, :cond_5c

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/String;

    iget-object v5, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    invoke-direct {v4, v5}, Ljava/lang/String;-><init>([C)V

    const-string v5, "[..]\'"

    invoke-static {v1, v4, v5}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_71

    :cond_5c
    if-nez v1, :cond_61

    const-string v1, "<empty>"

    goto :goto_71

    :cond_61
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/lang/String;

    iget-object v8, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    invoke-direct {v7, v8, v6, v1}, Ljava/lang/String;-><init>([CII)V

    invoke-static {v5, v7, v4}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_71
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/ctc/wstx/io/InputBootstrapper;->reportPseudoAttrProblem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private final readXmlVersion()I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const-string v0, "version"

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->checkKeyword(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p0, v1, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_b
    invoke-direct {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->handleEq(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    invoke-virtual {p0, v2, v1}, Lcom/ctc/wstx/io/InputBootstrapper;->readQuotedValue([CI)I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-ne v1, v2, :cond_37

    iget-object v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    aget-char v4, v2, v3

    const/16 v5, 0x31

    if-ne v4, v5, :cond_37

    const/4 v4, 0x1

    aget-char v4, v2, v4

    const/16 v6, 0x2e

    if-ne v4, v6, :cond_37

    const/4 v4, 0x2

    aget-char v2, v2, v4

    const/16 v4, 0x30

    if-ne v2, v4, :cond_32

    const/16 v0, 0x100

    return v0

    :cond_32
    if-ne v2, v5, :cond_37

    const/16 v0, 0x110

    return v0

    :cond_37
    const-string v2, "\'"

    if-gez v1, :cond_4e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/String;

    iget-object v4, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    invoke-direct {v2, v4}, Ljava/lang/String;-><init>([C)V

    const-string v4, "[..]\'"

    invoke-static {v1, v2, v4}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_63

    :cond_4e
    if-nez v1, :cond_53

    const-string v1, "<empty>"

    goto :goto_63

    :cond_53
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/lang/String;

    iget-object v6, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mKeywordBuffer:[C

    invoke-direct {v5, v6, v3, v1}, Ljava/lang/String;-><init>([CII)V

    invoke-static {v4, v5, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_63
    const-string v2, "1.0"

    const-string v4, "1.1"

    invoke-direct {p0, v0, v1, v2, v4}, Lcom/ctc/wstx/io/InputBootstrapper;->reportPseudoAttrProblem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method

.method private final reportPseudoAttrProblem(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    if-nez p3, :cond_5

    const-string p3, ""

    goto :goto_f

    :cond_5
    const-string v0, "\" or \""

    const-string v1, "\""

    const-string v2, "; expected \""

    invoke-static {v2, p3, v0, p4, v1}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :goto_f
    if-eqz p2, :cond_2a

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p4

    if-nez p4, :cond_18

    goto :goto_2a

    :cond_18
    new-instance p4, Lcom/ctc/wstx/exc/WstxParsingException;

    const-string v0, "Invalid XML pseudo-attribute \'"

    const-string v1, "\' value "

    invoke-static {v0, p1, v1, p2, p3}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p2

    invoke-direct {p4, p1, p2}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw p4

    :cond_2a
    :goto_2a
    new-instance p2, Lcom/ctc/wstx/exc/WstxParsingException;

    const-string p4, "Missing XML pseudo-attribute \'"

    const-string v0, "\' value"

    invoke-static {p4, p1, v0, p3}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw p2
.end method


# virtual methods
.method public abstract bootstrapInput(Lcom/ctc/wstx/api/ReaderConfig;ZI)Ljava/io/Reader;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract checkKeyword(Ljava/lang/String;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation
.end method

.method public declaredXml11()Z
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mDeclaredXmlVersion:I

    const/16 v1, 0x110

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public getDeclaredEncoding()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    return-object v0
.end method

.method public getDeclaredVersion()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mDeclaredXmlVersion:I

    return v0
.end method

.method public abstract getInputColumn()I
.end method

.method public abstract getInputEncoding()Ljava/lang/String;
.end method

.method public getInputRow()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    return v0
.end method

.method public abstract getInputTotal()I
.end method

.method public abstract getLocation()Ljavax/xml/stream/Location;
.end method

.method public abstract getNext()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation
.end method

.method public abstract getNextAfterWs(Z)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mPublicId:Ljava/lang/String;

    return-object v0
.end method

.method public getStandalone()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mStandalone:Ljava/lang/String;

    return-object v0
.end method

.method public getSystemId()Lcom/ctc/wstx/io/SystemId;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mSystemId:Lcom/ctc/wstx/io/SystemId;

    return-object v0
.end method

.method public initFrom(Lcom/ctc/wstx/io/InputBootstrapper;)V
    .registers 3

    iget v0, p1, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputProcessed:I

    iget v0, p1, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRow:I

    iget v0, p1, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mInputRowStart:I

    iget v0, p1, Lcom/ctc/wstx/io/InputBootstrapper;->mDeclaredXmlVersion:I

    iput v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mDeclaredXmlVersion:I

    iget-object v0, p1, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    iget-object v0, p1, Lcom/ctc/wstx/io/InputBootstrapper;->mStandalone:Ljava/lang/String;

    iput-object v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mStandalone:Ljava/lang/String;

    iget-boolean p1, p1, Lcom/ctc/wstx/io/InputBootstrapper;->mXml11Handling:Z

    iput-boolean p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mXml11Handling:Z

    return-void
.end method

.method public abstract pushback()V
.end method

.method public abstract readQuotedValue([CI)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation
.end method

.method public readXmlDecl(ZI)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/ctc/wstx/io/InputBootstrapper;->getNextAfterWs(Z)I

    move-result v1

    const/16 v2, 0x76

    const/16 v3, 0x3f

    if-eq v1, v2, :cond_13

    if-eqz p1, :cond_1d

    const-string v2, "; expected keyword \'version\'"

    invoke-virtual {p0, v1, v2}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    goto :goto_1d

    :cond_13
    invoke-direct {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->readXmlVersion()I

    move-result v1

    iput v1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mDeclaredXmlVersion:I

    invoke-direct {p0, v3}, Lcom/ctc/wstx/io/InputBootstrapper;->getWsOrChar(I)I

    move-result v1

    :cond_1d
    :goto_1d
    iget v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mDeclaredXmlVersion:I

    const/4 v4, 0x1

    const/16 v5, 0x110

    if-ne v2, v5, :cond_26

    const/4 v2, 0x1

    goto :goto_27

    :cond_26
    const/4 v2, 0x0

    :goto_27
    if-eqz p2, :cond_38

    if-ne v5, p2, :cond_2c

    const/4 v0, 0x1

    :cond_2c
    iput-boolean v0, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mXml11Handling:Z

    if-eqz v2, :cond_3a

    if-nez v0, :cond_3a

    sget-object p2, Lcom/ctc/wstx/cfg/ErrorConsts;->ERR_XML_10_VS_11:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/ctc/wstx/io/InputBootstrapper;->reportXmlProblem(Ljava/lang/String;)V

    goto :goto_3a

    :cond_38
    iput-boolean v2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mXml11Handling:Z

    :cond_3a
    :goto_3a
    const/16 p2, 0x65

    if-eq v1, p2, :cond_46

    if-nez p1, :cond_50

    const-string p2, "; expected keyword \'encoding\'"

    invoke-virtual {p0, v1, p2}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    goto :goto_50

    :cond_46
    invoke-direct {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->readXmlEncoding()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mFoundEncoding:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/ctc/wstx/io/InputBootstrapper;->getWsOrChar(I)I

    move-result v1

    :cond_50
    :goto_50
    if-eqz p1, :cond_60

    const/16 p1, 0x73

    if-ne v1, p1, :cond_60

    invoke-direct {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->readXmlStandalone()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ctc/wstx/io/InputBootstrapper;->mStandalone:Ljava/lang/String;

    invoke-direct {p0, v3}, Lcom/ctc/wstx/io/InputBootstrapper;->getWsOrChar(I)I

    move-result v1

    :cond_60
    const-string p1, "; expected \"?>\" end marker"

    if-eq v1, v3, :cond_67

    invoke-virtual {p0, v1, p1}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_67
    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->getNext()I

    move-result p2

    const/16 v0, 0x3e

    if-eq p2, v0, :cond_72

    invoke-virtual {p0, p2, p1}, Lcom/ctc/wstx/io/InputBootstrapper;->reportUnexpectedChar(ILjava/lang/String;)V

    :cond_72
    return-void
.end method

.method public reportNull()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/exc/WstxException;

    const-string v1, "Illegal null byte in input stream"

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/ctc/wstx/exc/WstxException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method

.method public reportUnexpectedChar(ILjava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    int-to-char v0, p1

    invoke-static {v0}, Ljava/lang/Character;->isISOControl(C)Z

    move-result v1

    const-string v2, ")"

    if-eqz v1, :cond_1e

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected character (CTRL-CHAR, code "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3a

    :cond_1e
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected character \'"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v3, "\' (code "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3a
    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->getLocation()Ljavax/xml/stream/Location;

    move-result-object p2

    new-instance v1, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;

    invoke-direct {v1, p1, p2, v0}, Lcom/ctc/wstx/exc/WstxUnexpectedCharException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;C)V

    throw v1
.end method

.method public reportXmlProblem(Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/ctc/wstx/exc/WstxException;
        }
    .end annotation

    new-instance v0, Lcom/ctc/wstx/exc/WstxParsingException;

    invoke-virtual {p0}, Lcom/ctc/wstx/io/InputBootstrapper;->getLocation()Ljavax/xml/stream/Location;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/ctc/wstx/exc/WstxParsingException;-><init>(Ljava/lang/String;Ljavax/xml/stream/Location;)V

    throw v0
.end method
