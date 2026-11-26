###### Class com.ctc.wstx.io.WstxInputSource (com.ctc.wstx.io.WstxInputSource)
.class public abstract Lcom/ctc/wstx/io/WstxInputSource;
.super Ljava/lang/Object;


# instance fields
.field protected mEntityDepth:I

.field protected final mFromEntity:Ljava/lang/String;

.field protected final mParent:Lcom/ctc/wstx/io/WstxInputSource;

.field protected mScopeId:I


# direct methods
.method public constructor <init>(Lcom/ctc/wstx/io/WstxInputSource;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/io/WstxInputSource;->mScopeId:I

    iput-object p1, p0, Lcom/ctc/wstx/io/WstxInputSource;->mParent:Lcom/ctc/wstx/io/WstxInputSource;

    iput-object p2, p0, Lcom/ctc/wstx/io/WstxInputSource;->mFromEntity:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract close()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract closeCompletely()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract doInitInputLocation(Lcom/ctc/wstx/io/WstxInputData;)V
.end method

.method public abstract fromInternalEntity()Z
.end method

.method public getEntityDepth()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputSource;->mEntityDepth:I

    return v0
.end method

.method public getEntityId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputSource;->mFromEntity:Ljava/lang/String;

    return-object v0
.end method

.method public abstract getLocation()Lcom/ctc/wstx/io/WstxInputLocation;
.end method

.method public abstract getLocation(JII)Lcom/ctc/wstx/io/WstxInputLocation;
.end method

.method public final getParent()Lcom/ctc/wstx/io/WstxInputSource;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/WstxInputSource;->mParent:Lcom/ctc/wstx/io/WstxInputSource;

    return-object v0
.end method

.method public abstract getPublicId()Ljava/lang/String;
.end method

.method public getScopeId()I
    .registers 2

    iget v0, p0, Lcom/ctc/wstx/io/WstxInputSource;->mScopeId:I

    return v0
.end method

.method public abstract getSource()Ljava/net/URL;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getSystemId()Ljava/lang/String;
.end method

.method public final initInputLocation(Lcom/ctc/wstx/io/WstxInputData;II)V
    .registers 4

    iput p2, p0, Lcom/ctc/wstx/io/WstxInputSource;->mScopeId:I

    iput p3, p0, Lcom/ctc/wstx/io/WstxInputSource;->mEntityDepth:I

    invoke-virtual {p0, p1}, Lcom/ctc/wstx/io/WstxInputSource;->doInitInputLocation(Lcom/ctc/wstx/io/WstxInputData;)V

    return-void
.end method

.method public isOrIsExpandedFrom(Ljava/lang/String;)Z
    .registers 4

    if-eqz p1, :cond_e

    move-object v0, p0

    :goto_3
    if-eqz v0, :cond_e

    iget-object v1, v0, Lcom/ctc/wstx/io/WstxInputSource;->mFromEntity:Ljava/lang/String;

    if-ne p1, v1, :cond_b

    const/4 p1, 0x1

    return p1

    :cond_b
    iget-object v0, v0, Lcom/ctc/wstx/io/WstxInputSource;->mParent:Lcom/ctc/wstx/io/WstxInputSource;

    goto :goto_3

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public abstract overrideSource(Ljava/net/URL;)V
.end method

.method public abstract readInto(Lcom/ctc/wstx/io/WstxInputData;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract readMore(Lcom/ctc/wstx/io/WstxInputData;I)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation
.end method

.method public abstract restoreContext(Lcom/ctc/wstx/io/WstxInputData;)V
.end method

.method public abstract saveContext(Lcom/ctc/wstx/io/WstxInputData;)V
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "<WstxInputSource [class "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]; systemId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/ctc/wstx/io/WstxInputSource;->getSystemId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", source: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_28
    invoke-virtual {p0}, Lcom/ctc/wstx/io/WstxInputSource;->getSource()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_33} :catch_34

    goto :goto_4f

    :catch_34
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[ERROR: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_4f
    const/16 v1, 0x3e

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
