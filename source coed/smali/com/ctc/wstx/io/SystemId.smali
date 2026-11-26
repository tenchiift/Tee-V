###### Class com.ctc.wstx.io.SystemId (com.ctc.wstx.io.SystemId)
.class public Lcom/ctc/wstx/io/SystemId;
.super Ljava/lang/Object;


# instance fields
.field protected mSystemId:Ljava/lang/String;

.field protected mURL:Ljava/net/URL;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/net/URL;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_10

    if-eqz p2, :cond_8

    goto :goto_10

    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Can not pass null for both systemId and url"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10
    :goto_10
    iput-object p1, p0, Lcom/ctc/wstx/io/SystemId;->mSystemId:Ljava/lang/String;

    iput-object p2, p0, Lcom/ctc/wstx/io/SystemId;->mURL:Ljava/net/URL;

    return-void
.end method

.method public static construct(Ljava/lang/String;)Lcom/ctc/wstx/io/SystemId;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    new-instance v1, Lcom/ctc/wstx/io/SystemId;

    invoke-direct {v1, p0, v0}, Lcom/ctc/wstx/io/SystemId;-><init>(Ljava/lang/String;Ljava/net/URL;)V

    return-object v1
.end method

.method public static construct(Ljava/lang/String;Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;
    .registers 3

    if-nez p0, :cond_6

    if-nez p1, :cond_6

    const/4 p0, 0x0

    return-object p0

    :cond_6
    new-instance v0, Lcom/ctc/wstx/io/SystemId;

    invoke-direct {v0, p0, p1}, Lcom/ctc/wstx/io/SystemId;-><init>(Ljava/lang/String;Ljava/net/URL;)V

    return-object v0
.end method

.method public static construct(Ljava/net/URL;)Lcom/ctc/wstx/io/SystemId;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    new-instance v1, Lcom/ctc/wstx/io/SystemId;

    invoke-direct {v1, v0, p0}, Lcom/ctc/wstx/io/SystemId;-><init>(Ljava/lang/String;Ljava/net/URL;)V

    return-object v1
.end method


# virtual methods
.method public asURL()Ljava/net/URL;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mURL:Ljava/net/URL;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mSystemId:Ljava/lang/String;

    invoke-static {v0}, Lcom/ctc/wstx/util/URLUtil;->urlFromSystemId(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mURL:Ljava/net/URL;

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mURL:Ljava/net/URL;

    return-object v0
.end method

.method public hasResolvedURL()Z
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mURL:Ljava/net/URL;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mSystemId:Ljava/lang/String;

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mURL:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mSystemId:Ljava/lang/String;

    :cond_c
    iget-object v0, p0, Lcom/ctc/wstx/io/SystemId;->mSystemId:Ljava/lang/String;

    return-object v0
.end method
