###### Class com.ctc.wstx.ent.EntityDecl (com.ctc.wstx.ent.EntityDecl)
.class public abstract Lcom/ctc/wstx/ent/EntityDecl;
.super Lcom/ctc/wstx/evt/WEntityDeclaration;


# instance fields
.field final mContext:Ljava/net/URL;

.field protected mDeclaredExternally:Z

.field final mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/stream/Location;Ljava/lang/String;Ljava/net/URL;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/ctc/wstx/evt/WEntityDeclaration;-><init>(Ljavax/xml/stream/Location;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/ctc/wstx/ent/EntityDecl;->mDeclaredExternally:Z

    iput-object p2, p0, Lcom/ctc/wstx/ent/EntityDecl;->mName:Ljava/lang/String;

    iput-object p3, p0, Lcom/ctc/wstx/ent/EntityDecl;->mContext:Ljava/net/URL;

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

.method public final getBaseURI()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/ent/EntityDecl;->mContext:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/ent/EntityDecl;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public abstract getNotationName()Ljava/lang/String;
.end method

.method public abstract getPublicId()Ljava/lang/String;
.end method

.method public abstract getReplacementChars()[C
.end method

.method public abstract getReplacementText(Ljava/io/Writer;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getReplacementText()Ljava/lang/String;
.end method

.method public final getReplacementTextLength()I
    .registers 2

    invoke-virtual {p0}, Lcom/ctc/wstx/ent/EntityDecl;->getReplacementText()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return v0

    :cond_8
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public abstract getSystemId()Ljava/lang/String;
.end method

.method public abstract isExternal()Z
.end method

.method public abstract isParsed()Z
.end method

.method public markAsExternallyDeclared()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/ctc/wstx/ent/EntityDecl;->mDeclaredExternally:Z

    return-void
.end method

.method public wasDeclaredExternally()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ctc/wstx/ent/EntityDecl;->mDeclaredExternally:Z

    return v0
.end method

.method public abstract writeEnc(Ljava/io/Writer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
