###### Class com.ctc.wstx.dtd.DTDId (com.ctc.wstx.dtd.DTDId)
.class public final Lcom/ctc/wstx/dtd/DTDId;
.super Ljava/lang/Object;


# instance fields
.field protected final mConfigFlags:I

.field protected mHashCode:I

.field protected final mPublicId:Ljava/lang/String;

.field protected final mSystemId:Ljava/net/URI;

.field protected final mXml11:Z


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/net/URI;IZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/ctc/wstx/dtd/DTDId;->mHashCode:I

    iput-object p1, p0, Lcom/ctc/wstx/dtd/DTDId;->mPublicId:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/dtd/DTDId;->mSystemId:Ljava/net/URI;

    iput p3, p0, Lcom/ctc/wstx/dtd/DTDId;->mConfigFlags:I

    iput-boolean p4, p0, Lcom/ctc/wstx/dtd/DTDId;->mXml11:Z

    return-void
.end method

.method public static construct(Ljava/lang/String;Ljava/net/URI;IZ)Lcom/ctc/wstx/dtd/DTDId;
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_f

    new-instance p1, Lcom/ctc/wstx/dtd/DTDId;

    invoke-direct {p1, p0, v0, p2, p3}, Lcom/ctc/wstx/dtd/DTDId;-><init>(Ljava/lang/String;Ljava/net/URI;IZ)V

    return-object p1

    :cond_f
    if-eqz p1, :cond_17

    new-instance p0, Lcom/ctc/wstx/dtd/DTDId;

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/ctc/wstx/dtd/DTDId;-><init>(Ljava/lang/String;Ljava/net/URI;IZ)V

    return-object p0

    :cond_17
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Illegal arguments; both public and system id null/empty."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static constructFromPublicId(Ljava/lang/String;IZ)Lcom/ctc/wstx/dtd/DTDId;
    .registers 5

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_f

    new-instance v0, Lcom/ctc/wstx/dtd/DTDId;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/ctc/wstx/dtd/DTDId;-><init>(Ljava/lang/String;Ljava/net/URI;IZ)V

    return-object v0

    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Empty/null public id."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static constructFromSystemId(Ljava/net/URI;IZ)Lcom/ctc/wstx/dtd/DTDId;
    .registers 5

    if-eqz p0, :cond_9

    new-instance v0, Lcom/ctc/wstx/dtd/DTDId;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1, p2}, Lcom/ctc/wstx/dtd/DTDId;-><init>(Ljava/lang/String;Ljava/net/URI;IZ)V

    return-object v0

    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Null system id."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_38

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/ctc/wstx/dtd/DTDId;

    if-eq v2, v3, :cond_10

    goto :goto_38

    :cond_10
    check-cast p1, Lcom/ctc/wstx/dtd/DTDId;

    iget v2, p1, Lcom/ctc/wstx/dtd/DTDId;->mConfigFlags:I

    iget v3, p0, Lcom/ctc/wstx/dtd/DTDId;->mConfigFlags:I

    if-ne v2, v3, :cond_38

    iget-boolean v2, p1, Lcom/ctc/wstx/dtd/DTDId;->mXml11:Z

    iget-boolean v3, p0, Lcom/ctc/wstx/dtd/DTDId;->mXml11:Z

    if-eq v2, v3, :cond_1f

    goto :goto_38

    :cond_1f
    iget-object v2, p0, Lcom/ctc/wstx/dtd/DTDId;->mPublicId:Ljava/lang/String;

    if-eqz v2, :cond_2f

    iget-object p1, p1, Lcom/ctc/wstx/dtd/DTDId;->mPublicId:Ljava/lang/String;

    if-eqz p1, :cond_2e

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2e

    return v0

    :cond_2e
    return v1

    :cond_2f
    iget-object v0, p0, Lcom/ctc/wstx/dtd/DTDId;->mSystemId:Ljava/net/URI;

    iget-object p1, p1, Lcom/ctc/wstx/dtd/DTDId;->mSystemId:Ljava/net/URI;

    invoke-virtual {v0, p1}, Ljava/net/URI;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_38
    :goto_38
    return v1
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDId;->mHashCode:I

    if-nez v0, :cond_1f

    iget v0, p0, Lcom/ctc/wstx/dtd/DTDId;->mConfigFlags:I

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDId;->mPublicId:Ljava/lang/String;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_e
    xor-int/2addr v0, v1

    goto :goto_17

    :cond_10
    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDId;->mSystemId:Ljava/net/URI;

    invoke-virtual {v1}, Ljava/net/URI;->hashCode()I

    move-result v1

    goto :goto_e

    :goto_17
    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDId;->mXml11:Z

    if-eqz v1, :cond_1d

    xor-int/lit8 v0, v0, 0x1

    :cond_1d
    iput v0, p0, Lcom/ctc/wstx/dtd/DTDId;->mHashCode:I

    :cond_1f
    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x3c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "Public-id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDId;->mPublicId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", system-id: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/ctc/wstx/dtd/DTDId;->mSystemId:Ljava/net/URI;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " [config flags: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/ctc/wstx/dtd/DTDId;->mConfigFlags:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "], xml11: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/ctc/wstx/dtd/DTDId;->mXml11:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
