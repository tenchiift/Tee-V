###### Class com.huawei.openalliance.ad.inter.p (com.huawei.openalliance.ad.inter.p)
.class public Lcom/huawei/openalliance/ad/inter/p;
.super Ljava/lang/Object;


# instance fields
.field private B:Lcom/huawei/openalliance/ad/inter/listeners/q;

.field private C:Lcom/huawei/hms/ads/RequestOptions;

.field private D:Ljava/lang/String;

.field private F:I

.field private final I:[Ljava/lang/String;

.field private L:Ljava/lang/String;

.field private S:Landroid/location/Location;

.field private V:Landroid/content/Context;

.field private Z:Lcom/huawei/openalliance/ad/inter/p$a;

.field private a:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/lang/String;

.field private c:J

.field private d:J

.field private e:J

.field private f:Lcom/huawei/hms/ads/App;

.field private g:Ljava/lang/Integer;

.field private h:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/huawei/openalliance/ad/inter/p$a;->Code:Lcom/huawei/openalliance/ad/inter/p$a;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/p;->Z:Lcom/huawei/openalliance/ad/inter/p$a;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    new-array p1, v1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->I:[Ljava/lang/String;

    return-void

    :cond_13
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->V:Landroid/content/Context;

    if-eqz p2, :cond_28

    array-length p1, p2

    if-lez p1, :cond_28

    array-length p1, p2

    new-array p1, p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->I:[Ljava/lang/String;

    array-length v0, p2

    invoke-static {p2, v1, p1, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_28
    new-array p1, v1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->I:[Ljava/lang/String;

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/inter/p;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/p;->d:J

    return-wide v0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/inter/p;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/p;->e:J

    return-wide v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/p;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/inter/p;->e:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/p;Lcom/huawei/openalliance/ad/inter/p$a;)Lcom/huawei/openalliance/ad/inter/p$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->Z:Lcom/huawei/openalliance/ad/inter/p$a;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/p;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/p;->b:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/p;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->b:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/p;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/p;->V(I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/p;Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/p;->Code(Ljava/util/Map;)V

    return-void
.end method

.method private Code(Ljava/util/Map;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/i;",
            ">;>;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAdsLoaded, size:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_12

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", listener:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p;->B:Lcom/huawei/openalliance/ad/inter/listeners/q;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RewardAdLoader"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p;->B:Lcom/huawei/openalliance/ad/inter/listeners/q;

    if-nez v0, :cond_2e

    return-void

    :cond_2e
    new-instance v0, Lcom/huawei/openalliance/ad/inter/p$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/inter/p$2;-><init>(Lcom/huawei/openalliance/ad/inter/p;Ljava/util/Map;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/inter/p;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/p;->V:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/p;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/inter/p;->d:J

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/p;)Lcom/huawei/openalliance/ad/inter/listeners/q;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/p;->B:Lcom/huawei/openalliance/ad/inter/listeners/q;

    return-object p0
.end method

.method private V(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAdFailed, errorCode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RewardAdLoader"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p;->B:Lcom/huawei/openalliance/ad/inter/listeners/q;

    if-nez v0, :cond_18

    return-void

    :cond_18
    new-instance v0, Lcom/huawei/openalliance/ad/inter/p$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/inter/p$3;-><init>(Lcom/huawei/openalliance/ad/inter/p;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/inter/p;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/p;->c:J

    return-wide v0
.end method


# virtual methods
.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/p;->F:I

    return-void
.end method

.method public Code(IZ)V
    .registers 12

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/inter/p;->c:J

    const-string v0, "loadAds"

    const-string v1, "RewardAdLoader"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1b

    const/16 p1, 0x3e9

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/p;->V(I)V

    return-void

    :cond_1b
    sget-object v0, Lcom/huawei/openalliance/ad/inter/p$a;->V:Lcom/huawei/openalliance/ad/inter/p$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/p;->Z:Lcom/huawei/openalliance/ad/inter/p$a;

    if-ne v0, v2, :cond_2c

    const-string p1, "waiting for request finish"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x385

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/p;->V(I)V

    return-void

    :cond_2c
    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/p;->I:[Ljava/lang/String;

    if-eqz v2, :cond_dc

    array-length v2, v2

    if-nez v2, :cond_35

    goto/16 :goto_dc

    :cond_35
    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/p;->f:Lcom/huawei/hms/ads/App;

    if-eqz v2, :cond_4c

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/p;->V:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_4c

    const-string p1, "hms ver not support set appInfo."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x2c2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/p;->V(I)V

    return-void

    :cond_4c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p;->V:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/p;->C:Lcom/huawei/hms/ads/RequestOptions;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/p;->Z:Lcom/huawei/openalliance/ad/inter/p$a;

    new-instance v0, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p;->I:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p;->V:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p;->V:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/d;->B(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p;->S:Landroid/location/Location;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p;->C:Lcom/huawei/hms/ads/RequestOptions;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Z)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget p2, p0, Lcom/huawei/openalliance/ad/inter/p;->F:I

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/p;->D:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/p;->a:Ljava/util/Set;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/Set;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/p;->f:Lcom/huawei/hms/ads/App;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/hms/ads/App;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/p;->L:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/p;->h:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->g:Ljava/lang/Integer;

    if-eqz p1, :cond_bb

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(Ljava/lang/Integer;)V

    :cond_bb
    new-instance p1, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;-><init>()V

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/inter/p;->c:J

    invoke-virtual {p1, v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;->Code(J)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/p;->V:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcom/huawei/openalliance/ad/inter/p$1;

    invoke-direct {v7, p0}, Lcom/huawei/openalliance/ad/inter/p$1;-><init>(Lcom/huawei/openalliance/ad/inter/p;)V

    const-class v8, Ljava/lang/String;

    const-string v4, "reqRewardAd"

    invoke-static/range {v3 .. v8}, Lcom/huawei/hms/ads/jd;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void

    :cond_dc
    :goto_dc
    const-string p1, "empty ad ids"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x386

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/p;->V(I)V

    return-void
.end method

.method public Code(Landroid/location/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->S:Landroid/location/Location;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->C:Lcom/huawei/hms/ads/RequestOptions;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/RequestOptions;->getApp()Lcom/huawei/hms/ads/App;

    move-result-object p1

    if-eqz p1, :cond_a

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->f:Lcom/huawei/hms/ads/App;

    :cond_a
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/q;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->B:Lcom/huawei/openalliance/ad/inter/listeners/q;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->g:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->h:Ljava/lang/String;

    return-void
.end method

.method public Code(Ljava/util/Set;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->a:Ljava/util/Set;

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->L:Ljava/lang/String;

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p;->D:Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.p.AnonymousClass1 (com.huawei.openalliance.ad.inter.p$1)
.class Lcom/huawei/openalliance/ad/inter/p$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/p;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/p;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p$1;->Code:Lcom/huawei/openalliance/ad/inter/p;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/p$1;->Code:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/p;J)J

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_a7

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Class;

    const-class v0, Ljava/util/List;

    const/4 v1, 0x0

    aput-object v0, p2, v1

    const-class v0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x1

    aput-object v0, p2, v1

    const-class v0, Ljava/util/Map;

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    const/16 p2, 0xcc

    if-eqz p1, :cond_9e

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_9e

    new-instance v0, Ljava/util/HashMap;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_47
    :goto_47
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_47

    new-instance v3, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_94

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/p$1;->Code:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/p;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_8b

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/p$1;->Code:Lcom/huawei/openalliance/ad/inter/p;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/p;Ljava/lang/String;)Ljava/lang/String;

    :cond_8b
    new-instance v5, Lcom/huawei/openalliance/ad/inter/data/r;

    invoke-direct {v5, v4}, Lcom/huawei/openalliance/ad/inter/data/r;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6e

    :cond_94
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_47

    :cond_98
    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result p1

    if-eqz p1, :cond_a1

    :cond_9e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/p$1;->Code:Lcom/huawei/openalliance/ad/inter/p;

    goto :goto_ad

    :cond_a1
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/p$1;->Code:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/p;Ljava/util/Map;)V

    goto :goto_b0

    :cond_a7
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/p$1;->Code:Lcom/huawei/openalliance/ad/inter/p;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p2

    :goto_ad
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/p;I)V

    :goto_b0
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/p$1;->Code:Lcom/huawei/openalliance/ad/inter/p;

    sget-object p2, Lcom/huawei/openalliance/ad/inter/p$a;->Code:Lcom/huawei/openalliance/ad/inter/p$a;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/p;Lcom/huawei/openalliance/ad/inter/p$a;)Lcom/huawei/openalliance/ad/inter/p$a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.p.AnonymousClass2 (com.huawei.openalliance.ad.inter.p$2)
.class Lcom/huawei/openalliance/ad/inter/p$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/util/Map;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/p;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/p;Ljava/util/Map;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p$2;->V:Lcom/huawei/openalliance/ad/inter/p;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/p$2;->Code:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$2;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->V(Lcom/huawei/openalliance/ad/inter/p;)Lcom/huawei/openalliance/ad/inter/listeners/q;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p$2;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/p;->V(Lcom/huawei/openalliance/ad/inter/p;J)J

    if-eqz v0, :cond_16

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p$2;->Code:Ljava/util/Map;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/q;->Code(Ljava/util/Map;)V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$2;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->I(Lcom/huawei/openalliance/ad/inter/p;)Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$2;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/p;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/p$2;->Code:Ljava/util/Map;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$2;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->Z(Lcom/huawei/openalliance/ad/inter/p;)J

    move-result-wide v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$2;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->B(Lcom/huawei/openalliance/ad/inter/p;)J

    move-result-wide v8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$2;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->C(Lcom/huawei/openalliance/ad/inter/p;)J

    move-result-wide v10

    const/16 v2, 0xc8

    const/4 v4, 0x7

    invoke-static/range {v1 .. v11}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.p.AnonymousClass3 (com.huawei.openalliance.ad.inter.p$3)
.class Lcom/huawei/openalliance/ad/inter/p$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/p;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/p;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/p$3;->V:Lcom/huawei/openalliance/ad/inter/p;

    iput p2, p0, Lcom/huawei/openalliance/ad/inter/p$3;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$3;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->V(Lcom/huawei/openalliance/ad/inter/p;)Lcom/huawei/openalliance/ad/inter/listeners/q;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/p$3;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/p;->V(Lcom/huawei/openalliance/ad/inter/p;J)J

    if-eqz v0, :cond_16

    iget v1, p0, Lcom/huawei/openalliance/ad/inter/p$3;->Code:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/q;->Code(I)V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$3;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->I(Lcom/huawei/openalliance/ad/inter/p;)Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/inter/p$3;->Code:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$3;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->Code(Lcom/huawei/openalliance/ad/inter/p;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$3;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->Z(Lcom/huawei/openalliance/ad/inter/p;)J

    move-result-wide v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$3;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->B(Lcom/huawei/openalliance/ad/inter/p;)J

    move-result-wide v8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/p$3;->V:Lcom/huawei/openalliance/ad/inter/p;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/p;->C(Lcom/huawei/openalliance/ad/inter/p;)J

    move-result-wide v10

    const/4 v4, 0x7

    const/4 v5, 0x0

    invoke-static/range {v1 .. v11}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.p.a (com.huawei.openalliance.ad.inter.p$a)
.class final enum Lcom/huawei/openalliance/ad/inter/p$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/inter/p$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum Code:Lcom/huawei/openalliance/ad/inter/p$a;

.field private static final synthetic I:[Lcom/huawei/openalliance/ad/inter/p$a;

.field public static final enum V:Lcom/huawei/openalliance/ad/inter/p$a;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/inter/p$a;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/inter/p$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/inter/p$a;->Code:Lcom/huawei/openalliance/ad/inter/p$a;

    new-instance v1, Lcom/huawei/openalliance/ad/inter/p$a;

    const-string v3, "LOADING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/inter/p$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/inter/p$a;->V:Lcom/huawei/openalliance/ad/inter/p$a;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/huawei/openalliance/ad/inter/p$a;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/huawei/openalliance/ad/inter/p$a;->I:[Lcom/huawei/openalliance/ad/inter/p$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/p$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/inter/p$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/inter/p$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/inter/p$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/inter/p$a;->I:[Lcom/huawei/openalliance/ad/inter/p$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/inter/p$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/inter/p$a;

    return-object v0
.end method
