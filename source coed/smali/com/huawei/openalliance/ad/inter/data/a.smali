###### Class com.huawei.openalliance.ad.inter.data.a (com.huawei.openalliance.ad.inter.data.a)
.class public Lcom/huawei/openalliance/ad/inter/data/a;
.super Lcom/huawei/openalliance/ad/inter/data/c;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/data/e;


# static fields
.field private static final I:Ljava/lang/String; = "AwardAd"

.field private static final Z:J = 0x1d03cecL


# instance fields
.field private B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

.field private C:Z

.field private F:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

.field private S:Z


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->C:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->M()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->N()I

    move-result v0

    if-eqz v0, :cond_21

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->M()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->N()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/inter/data/RewardItem;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->F:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    :cond_21
    return-void
.end method

.method private Code()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->V()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    return-object v0
.end method


# virtual methods
.method public B()Lcom/huawei/openalliance/ad/inter/data/RewardItem;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->F:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    return-object v0
.end method

.method public C()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->S:Z

    return v0
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/RewardItem;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/a;->F:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/a;->S:Z

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/a;->C:Z

    return-void
.end method

.method public V()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/a;->C:Z

    return v0
.end method
