###### Class com.ctc.wstx.ent.UnparsedExtEntity (com.ctc.wstx.ent.UnparsedExtEntity)
.class public Lcom/ctc/wstx/ent/UnparsedExtEntity;
.super Lcom/ctc/wstx/ent/ExtEntity;


# instance fields
.field final mNotationId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-direct/range {p0 .. p5}, Lcom/ctc/wstx/ent/ExtEntity;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)V

    move-object p1, p0

    iput-object p6, p1, Lcom/ctc/wstx/ent/UnparsedExtEntity;->mNotationId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public expand(Lcom/ctc/wstx/io/WstxInputSource;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;
    .registers 5

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Internal error: createInputSource() called for unparsed (external) entity."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getNotationName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/ent/UnparsedExtEntity;->mNotationId:Ljava/lang/String;

    return-object v0
.end method

.method public isParsed()Z
    .registers 2

    const/4 v0, 0x0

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

    const-string v0, "\" NDATA "

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ctc/wstx/ent/UnparsedExtEntity;->mNotationId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/16 v0, 0x3e

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(I)V

    return-void
.end method
