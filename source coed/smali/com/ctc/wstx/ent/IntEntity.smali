###### Class com.ctc.wstx.ent.IntEntity (com.ctc.wstx.ent.IntEntity)
.class public Lcom/ctc/wstx/ent/IntEntity;
.super Lcom/ctc/wstx/ent/EntityDecl;


# instance fields
.field protected final mContentLocation:Ljavax/xml/stream/Location;

.field final mRepl:[C

.field mReplText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;[CLjavax/xml/stream/Location;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/ent/EntityDecl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/ctc/wstx/ent/IntEntity;->mReplText:Ljava/lang/String;

    iput-object p4, p0, Lcom/ctc/wstx/ent/IntEntity;->mRepl:[C

    iput-object p5, p0, Lcom/ctc/wstx/ent/IntEntity;->mContentLocation:Ljavax/xml/stream/Location;

    return-void
.end method

.method public static create(Ljava/lang/String;Ljava/lang/String;)Lcom/ctc/wstx/ent/IntEntity;
    .registers 2

    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object p1

    invoke-static {p0, p1}, Lcom/ctc/wstx/ent/IntEntity;->create(Ljava/lang/String;[C)Lcom/ctc/wstx/ent/IntEntity;

    move-result-object p0

    return-object p0
.end method

.method public static create(Ljava/lang/String;[C)Lcom/ctc/wstx/ent/IntEntity;
    .registers 8

    invoke-static {}, Lcom/ctc/wstx/io/WstxInputLocation;->getEmptyLocation()Lcom/ctc/wstx/io/WstxInputLocation;

    move-result-object v1

    new-instance v0, Lcom/ctc/wstx/ent/IntEntity;

    const/4 v3, 0x0

    move-object v5, v1

    move-object v2, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/ctc/wstx/ent/IntEntity;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;[CLjavax/xml/stream/Location;)V

    return-object v0
.end method


# virtual methods
.method public expand(Lcom/ctc/wstx/io/WstxInputSource;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 12

    iget-object v1, p0, Lcom/ctc/wstx/ent/EntityDecl;->mName:Ljava/lang/String;

    iget-object v2, p0, Lcom/ctc/wstx/ent/IntEntity;->mRepl:[C

    array-length v4, v2

    iget-object v5, p0, Lcom/ctc/wstx/ent/IntEntity;->mContentLocation:Ljavax/xml/stream/Location;

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v6}, Lcom/ctc/wstx/io/InputSourceFactory;->constructCharArraySource(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;[CIILjavax/xml/stream/Location;Ljava/net/URL;)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p1

    return-object p1
.end method

.method public getNotationName()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getReplacementChars()[C
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/ent/IntEntity;->mRepl:[C

    return-object v0
.end method

.method public getReplacementText(Ljava/io/Writer;)I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/ent/IntEntity;->mRepl:[C

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write([C)V

    iget-object p1, p0, Lcom/ctc/wstx/ent/IntEntity;->mRepl:[C

    array-length p1, p1

    return p1
.end method

.method public getReplacementText()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/ctc/wstx/ent/IntEntity;->mReplText:Ljava/lang/String;

    if-nez v0, :cond_14

    iget-object v0, p0, Lcom/ctc/wstx/ent/IntEntity;->mRepl:[C

    array-length v1, v0

    if-nez v1, :cond_c

    const-string v0, ""

    goto :goto_12

    :cond_c
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, v0}, Ljava/lang/String;-><init>([C)V

    move-object v0, v1

    :goto_12
    iput-object v0, p0, Lcom/ctc/wstx/ent/IntEntity;->mReplText:Ljava/lang/String;

    :cond_14
    iget-object v0, p0, Lcom/ctc/wstx/ent/IntEntity;->mReplText:Ljava/lang/String;

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public isExternal()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public isParsed()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public writeEnc(Ljava/io/Writer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<!ENTITY "

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/ent/EntityDecl;->mName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v0, " \""

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/ent/IntEntity;->mRepl:[C

    const/4 v1, 0x0

    array-length v2, v0

    invoke-static {p1, v0, v1, v2}, Lcom/ctc/wstx/io/TextEscaper;->outputDTDText(Ljava/io/Writer;[CII)V

    const-string v0, "\">"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method
