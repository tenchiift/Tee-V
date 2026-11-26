###### Class com.huawei.openalliance.ad.inter.data.o (com.huawei.openalliance.ad.inter.data.o)
.class public Lcom/huawei/openalliance/ad/inter/data/o;
.super Lcom/huawei/openalliance/ad/inter/data/c;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/data/h;
.implements Ljava/lang/Comparable;


# instance fields
.field private B:Lcom/huawei/openalliance/ad/inter/data/q;

.field private F:Z

.field private S:Z

.field private Z:Z


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/o;->Z:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/o;->S:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/o;->F:Z

    return-void
.end method


# virtual methods
.method public B(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/o;->F:Z

    return-void
.end method

.method public B()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->S:Z

    return v0
.end method

.method public C()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->J()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public Code()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/o;->Z:Z

    return-void
.end method

.method public F()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public I()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->B:Lcom/huawei/openalliance/ad/inter/data/q;

    if-eqz v0, :cond_3c

    const-string v1, "image/jpeg"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->B:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "image/gif"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->B:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "image/jpg"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->B:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "image/png"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    :cond_3a
    const/4 v0, 0x1

    return v0

    :cond_3c
    const/4 v0, 0x0

    return v0
.end method

.method public S()Lcom/huawei/openalliance/ad/inter/data/q;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->B:Lcom/huawei/openalliance/ad/inter/data/q;

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->g()Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;

    move-result-object v1

    if-eqz v1, :cond_1b

    new-instance v2, Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->j()J

    move-result-wide v3

    invoke-direct {v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/inter/data/q;-><init>(Lcom/huawei/openalliance/ad/beans/metadata/MediaFile;J)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/inter/data/o;->B:Lcom/huawei/openalliance/ad/inter/data/q;

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->B:Lcom/huawei/openalliance/ad/inter/data/q;

    return-object v0
.end method

.method public V()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->B:Lcom/huawei/openalliance/ad/inter/data/q;

    if-eqz v0, :cond_12

    const-string v1, "video/mp4"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public Y()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->F:Z

    return v0
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/o;->Z:Z

    return v0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .registers 4

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/o;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/o;->C()I

    move-result p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/o;->C()I

    move-result v0

    if-le p1, v0, :cond_13

    return v1

    :cond_13
    const/4 p1, 0x1

    return p1
.end method

.method public l()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/AdvertiserInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/o;->F()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_12

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_12
    :goto_12
    const/4 v0, 0x0

    return-object v0
.end method
