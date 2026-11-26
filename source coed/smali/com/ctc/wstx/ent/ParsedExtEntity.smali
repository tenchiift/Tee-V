###### Class com.ctc.wstx.ent.ParsedExtEntity (com.ctc.wstx.ent.ParsedExtEntity)
.class public Lcom/ctc/wstx/ent/ParsedExtEntity;
.super Lcom/ctc/wstx/ent/ExtEntity;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/ctc/wstx/ent/ExtEntity;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public expand(Lcom/ctc/wstx/io/WstxInputSource;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    if-nez p4, :cond_7

    const/16 p4, 0x100

    const/16 v7, 0x100

    goto :goto_8

    :cond_7
    move v7, p4

    :goto_8
    iget-object v1, p0, Lcom/ctc/wstx/ent/EntityDecl;->mContext:Ljava/net/URL;

    iget-object v2, p0, Lcom/ctc/wstx/ent/EntityDecl;->mName:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/ctc/wstx/ent/ExtEntity;->getPublicId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/ctc/wstx/ent/ExtEntity;->getSystemId()Ljava/lang/String;

    move-result-object v4

    move-object v0, p1

    move-object v5, p2

    move-object v6, p3

    invoke-static/range {v0 .. v7}, Lcom/ctc/wstx/io/DefaultInputResolver;->resolveEntity(Lcom/ctc/wstx/io/WstxInputSource;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;

    move-result-object p1

    return-object p1
.end method

.method public getNotationName()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public isParsed()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public writeEnc(Ljava/io/Writer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "<!ENTITY "

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/ent/EntityDecl;->mName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/ctc/wstx/ent/ExtEntity;->getPublicId()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e

    const-string v1, "PUBLIC \""

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v0, "\" "

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_23

    :cond_1e
    const-string v0, "SYSTEM "

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :goto_23
    const/16 v0, 0x22

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    invoke-virtual {p0}, Lcom/ctc/wstx/ent/ExtEntity;->getSystemId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v0, "\">"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method
