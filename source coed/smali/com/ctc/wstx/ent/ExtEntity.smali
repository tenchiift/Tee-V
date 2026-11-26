###### Class com.ctc.wstx.ent.ExtEntity (com.ctc.wstx.ent.ExtEntity)
.class public abstract Lcom/ctc/wstx/ent/ExtEntity;
.super Lcom/ctc/wstx/ent/EntityDecl;


# instance fields
.field final mPublicId:Ljava/lang/String;

.field final mSystemId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/ctc/wstx/ent/EntityDecl;-><init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;)V

    iput-object p4, p0, Lcom/ctc/wstx/ent/ExtEntity;->mPublicId:Ljava/lang/String;

    iput-object p5, p0, Lcom/ctc/wstx/ent/ExtEntity;->mSystemId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract expand(Lcom/ctc/wstx/io/WstxInputSource;Ljavax/xml/stream/XMLResolver;Lcom/ctc/wstx/api/ReaderConfig;I)Lcom/ctc/wstx/io/WstxInputSource;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract getNotationName()Ljava/lang/String;
.end method

.method public getPublicId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/ent/ExtEntity;->mPublicId:Ljava/lang/String;

    return-object v0
.end method

.method public getReplacementChars()[C
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getReplacementText(Ljava/io/Writer;)I
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public getReplacementText()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSystemId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/ent/ExtEntity;->mSystemId:Ljava/lang/String;

    return-object v0
.end method

.method public isExternal()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public abstract isParsed()Z
.end method

.method public abstract writeEnc(Ljava/io/Writer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
