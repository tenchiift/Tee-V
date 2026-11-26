###### Class com.huawei.openalliance.ad.inter.o (com.huawei.openalliance.ad.inter.o)
.class public Lcom/huawei/openalliance/ad/inter/o;
.super Ljava/lang/Object;


# instance fields
.field private B:Lcom/huawei/openalliance/ad/inter/listeners/p;

.field private C:I

.field private D:Z

.field private F:I

.field private I:Landroid/content/Context;

.field private L:Z

.field private S:Ljava/lang/String;

.field private V:Lcom/huawei/openalliance/ad/inter/o$b;

.field private final Z:[Ljava/lang/String;

.field private a:Lcom/huawei/hms/ads/RequestOptions;

.field private b:Landroid/location/Location;

.field private c:Ljava/lang/String;

.field private d:J

.field private e:J

.field private f:J

.field private g:I

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private k:Ljava/lang/Integer;

.field private l:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/inter/o$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/huawei/openalliance/ad/inter/o$b;->Code:Lcom/huawei/openalliance/ad/inter/o$b;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->V:Lcom/huawei/openalliance/ad/inter/o$b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(Lcom/huawei/openalliance/ad/inter/o$a;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_17

    new-array p1, v1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->Z:[Ljava/lang/String;

    return-void

    :cond_17
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->F()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->I:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->V()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code([Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_31

    array-length v2, v0

    new-array v2, v2, [Ljava/lang/String;

    iput-object v2, p0, Lcom/huawei/openalliance/ad/inter/o;->Z:[Ljava/lang/String;

    array-length v3, v0

    invoke-static {v0, v1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_35

    :cond_31
    new-array v0, v1, [Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->Z:[Ljava/lang/String;

    :goto_35
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->I()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/o;->C:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->Z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->S:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->B()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/o;->F:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->C()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/o;->D:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->S()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/o;->L:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->V(Lcom/huawei/openalliance/ad/inter/o$a;)Landroid/location/Location;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->b:Landroid/location/Location;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->I(Lcom/huawei/openalliance/ad/inter/o$a;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->a:Lcom/huawei/hms/ads/RequestOptions;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->Z(Lcom/huawei/openalliance/ad/inter/o$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->k:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/o$a;->B(Lcom/huawei/openalliance/ad/inter/o$a;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->l:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/inter/o$a;Lcom/huawei/openalliance/ad/inter/o$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/o;-><init>(Lcom/huawei/openalliance/ad/inter/o$a;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/inter/o;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/o;->e:J

    return-wide v0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/inter/o;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/o;->f:J

    return-wide v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/o;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/inter/o;->f:J

    return-wide p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/o;Lcom/huawei/openalliance/ad/inter/o$b;)Lcom/huawei/openalliance/ad/inter/o$b;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->V:Lcom/huawei/openalliance/ad/inter/o$b;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/o;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/o;->c:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/o;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->c:Ljava/lang/String;

    return-object p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->I:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/huawei/openalliance/ad/inter/o$2;

    invoke-direct {v4, p0}, Lcom/huawei/openalliance/ad/inter/o$2;-><init>(Lcom/huawei/openalliance/ad/inter/o;)V

    const-class v5, Ljava/lang/String;

    const-string v1, "reqPlaceAd"

    invoke-static/range {v0 .. v5}, Lcom/huawei/hms/ads/jd;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/o;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/o;->I(I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/o;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/o;Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/o;->Code(Ljava/util/Map;)V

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
            "Lcom/huawei/openalliance/ad/inter/data/h;",
            ">;>;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAdsLoaded, size:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_b

    const/4 v1, 0x0

    goto :goto_f

    :cond_b
    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    :goto_f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PlacementAdLoader"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->B:Lcom/huawei/openalliance/ad/inter/listeners/p;

    if-eqz v0, :cond_27

    new-instance v0, Lcom/huawei/openalliance/ad/inter/o$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/inter/o$3;-><init>(Lcom/huawei/openalliance/ad/inter/o;Ljava/util/Map;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_27
    return-void
.end method

.method private Code(ZII)V
    .registers 8

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/inter/o;->d:J

    const-string v0, "loadAds"

    const-string v1, "PlacementAdLoader"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->I:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string p1, "api level too low"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e9

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/o;->I(I)V

    return-void

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->S:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/inter/o;->Z(Ljava/lang/String;)Z

    move-result v0

    const/16 v2, 0x324

    if-nez v0, :cond_33

    const-string p1, "extra info is invalid"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/inter/o;->I(I)V

    return-void

    :cond_33
    sget-object v0, Lcom/huawei/openalliance/ad/inter/o$b;->V:Lcom/huawei/openalliance/ad/inter/o$b;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/o;->V:Lcom/huawei/openalliance/ad/inter/o$b;

    if-ne v0, v3, :cond_44

    const-string p1, "waiting for request finish"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x321

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/o;->I(I)V

    return-void

    :cond_44
    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/o;->Z:[Ljava/lang/String;

    if-eqz v3, :cond_f4

    array-length v3, v3

    if-nez v3, :cond_4d

    goto/16 :goto_f4

    :cond_4d
    if-gtz p2, :cond_58

    const-string p1, "invalid totalDuration."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/inter/o;->I(I)V

    return-void

    :cond_58
    if-gez p3, :cond_63

    const-string p1, "invalid maxCount"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/inter/o;->I(I)V

    return-void

    :cond_63
    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->V:Lcom/huawei/openalliance/ad/inter/o$b;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/o;->a:Lcom/huawei/hms/ads/RequestOptions;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/af;->Code(Landroid/content/Context;Lcom/huawei/hms/ads/RequestOptions;)V

    new-instance v0, Lcom/huawei/openalliance/ad/beans/metadata/Video;

    iget v1, p0, Lcom/huawei/openalliance/ad/inter/o;->F:I

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/beans/metadata/Video;-><init>(I)V

    new-instance v1, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/o;->Z:[Ljava/lang/String;

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v2

    iget v3, p0, Lcom/huawei/openalliance/ad/inter/o;->C:I

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->V(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Ljava/lang/Boolean;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/o;->I:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->I(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/o;->I:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/d;->B(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Z(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/inter/o;->D:Z

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Z)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/o;->a:Lcom/huawei/hms/ads/RequestOptions;

    invoke-static {v2}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/o;->b:Landroid/location/Location;

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->B(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->D(I)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/o;->l:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->C(Ljava/lang/String;)Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->Code(Lcom/huawei/openalliance/ad/beans/metadata/Video;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->k:Ljava/lang/Integer;

    if-eqz p1, :cond_d7

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;->S(Ljava/lang/Integer;)V

    :cond_d7
    new-instance p1, Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;-><init>()V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/inter/o;->S:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;->Code(Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/inter/o;->L:Z

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;->Code(Z)V

    iget-wide p2, p0, Lcom/huawei/openalliance/ad/inter/o;->d:J

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;->Code(J)V

    new-instance p2, Lcom/huawei/openalliance/ad/inter/o$1;

    invoke-direct {p2, p0, v1, p1}, Lcom/huawei/openalliance/ad/inter/o$1;-><init>(Lcom/huawei/openalliance/ad/inter/o;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    return-void

    :cond_f4
    :goto_f4
    const-string p1, "empty ad ids"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x322

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/o;->I(I)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/inter/o;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/o;->I:Landroid/content/Context;

    return-object p0
.end method

.method private I(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAdFailed, errorCode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PlacementAdLoader"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o;->B:Lcom/huawei/openalliance/ad/inter/listeners/p;

    if-eqz v0, :cond_1f

    new-instance v0, Lcom/huawei/openalliance/ad/inter/o$4;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/inter/o$4;-><init>(Lcom/huawei/openalliance/ad/inter/o;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_1f
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/o;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/inter/o;->e:J

    return-wide p1
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/o;)Lcom/huawei/openalliance/ad/inter/listeners/p;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/o;->B:Lcom/huawei/openalliance/ad/inter/listeners/p;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/inter/o;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/o;->d:J

    return-wide v0
.end method

.method private Z(Ljava/lang/String;)Z
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_16

    :try_start_7
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_c} :catch_d

    return v1

    :catch_d
    const-string p1, "PlacementAdLoader"

    const-string v0, "extra info is not json string"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_16
    return v1
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/p;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->B:Lcom/huawei/openalliance/ad/inter/listeners/p;

    const/16 p1, 0x12c

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/huawei/openalliance/ad/inter/o;->Code(ZII)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/p;I)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/listeners/p;II)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/p;II)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->B:Lcom/huawei/openalliance/ad/inter/listeners/p;

    const/4 p1, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/inter/o;->Code(ZII)V

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->l:Ljava/lang/String;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->j:Ljava/util/Set;

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->i:Ljava/lang/String;

    return-void
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/o;->g:I

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o;->h:Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.o.AnonymousClass1 (com.huawei.openalliance.ad.inter.o$1)
.class Lcom/huawei/openalliance/ad/inter/o$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

.field final synthetic I:Lcom/huawei/openalliance/ad/inter/o;

.field final synthetic V:Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/o;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$1;->I:Lcom/huawei/openalliance/ad/inter/o;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/o$1;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/inter/o$1;->V:Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$1;->I:Lcom/huawei/openalliance/ad/inter/o;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/o$1;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/o$1;->V:Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam$a;Lcom/huawei/openalliance/ad/beans/inner/PlacementAdReqParam;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.o.AnonymousClass2 (com.huawei.openalliance.ad.inter.o$2)
.class Lcom/huawei/openalliance/ad/inter/o$2;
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
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/o;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/o;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$2;->Code:Lcom/huawei/openalliance/ad/inter/o;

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

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$2;->Code:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;J)J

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

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/o$2;->Code:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_8b

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/o$2;->Code:Lcom/huawei/openalliance/ad/inter/o;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;Ljava/lang/String;)Ljava/lang/String;

    :cond_8b
    new-instance v5, Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-direct {v5, v4}, Lcom/huawei/openalliance/ad/inter/data/o;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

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
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$2;->Code:Lcom/huawei/openalliance/ad/inter/o;

    goto :goto_ad

    :cond_a1
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$2;->Code:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;Ljava/util/Map;)V

    goto :goto_b0

    :cond_a7
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$2;->Code:Lcom/huawei/openalliance/ad/inter/o;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p2

    :goto_ad
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;I)V

    :goto_b0
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$2;->Code:Lcom/huawei/openalliance/ad/inter/o;

    sget-object p2, Lcom/huawei/openalliance/ad/inter/o$b;->Code:Lcom/huawei/openalliance/ad/inter/o$b;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;Lcom/huawei/openalliance/ad/inter/o$b;)Lcom/huawei/openalliance/ad/inter/o$b;

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.o.AnonymousClass3 (com.huawei.openalliance.ad.inter.o$3)
.class Lcom/huawei/openalliance/ad/inter/o$3;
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

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/o;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/o;Ljava/util/Map;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$3;->V:Lcom/huawei/openalliance/ad/inter/o;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/o$3;->Code:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$3;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->V(Lcom/huawei/openalliance/ad/inter/o;)Lcom/huawei/openalliance/ad/inter/listeners/p;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/o$3;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/o;->V(Lcom/huawei/openalliance/ad/inter/o;J)J

    if-eqz v0, :cond_16

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/o$3;->Code:Ljava/util/Map;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/p;->Code(Ljava/util/Map;)V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$3;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->I(Lcom/huawei/openalliance/ad/inter/o;)Landroid/content/Context;

    move-result-object v1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$3;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;)Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/o$3;->Code:Ljava/util/Map;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$3;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->Z(Lcom/huawei/openalliance/ad/inter/o;)J

    move-result-wide v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$3;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->B(Lcom/huawei/openalliance/ad/inter/o;)J

    move-result-wide v8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$3;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->C(Lcom/huawei/openalliance/ad/inter/o;)J

    move-result-wide v10

    const/16 v2, 0xc8

    const/16 v4, 0x3c

    invoke-static/range {v1 .. v11}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.o.AnonymousClass4 (com.huawei.openalliance.ad.inter.o$4)
.class Lcom/huawei/openalliance/ad/inter/o$4;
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

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/o;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/o;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$4;->V:Lcom/huawei/openalliance/ad/inter/o;

    iput p2, p0, Lcom/huawei/openalliance/ad/inter/o$4;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$4;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->V(Lcom/huawei/openalliance/ad/inter/o;)Lcom/huawei/openalliance/ad/inter/listeners/p;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/o$4;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/inter/o;->V(Lcom/huawei/openalliance/ad/inter/o;J)J

    if-eqz v0, :cond_16

    iget v1, p0, Lcom/huawei/openalliance/ad/inter/o$4;->Code:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/listeners/p;->I(I)V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$4;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->I(Lcom/huawei/openalliance/ad/inter/o;)Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/inter/o$4;->Code:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$4;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/o;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$4;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->Z(Lcom/huawei/openalliance/ad/inter/o;)J

    move-result-wide v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$4;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->B(Lcom/huawei/openalliance/ad/inter/o;)J

    move-result-wide v8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$4;->V:Lcom/huawei/openalliance/ad/inter/o;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/o;->C(Lcom/huawei/openalliance/ad/inter/o;)J

    move-result-wide v10

    const/16 v4, 0x3c

    const/4 v5, 0x0

    invoke-static/range {v1 .. v11}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;ILjava/util/Map;JJJ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.o.a (com.huawei.openalliance.ad.inter.o$a)
.class public final Lcom/huawei/openalliance/ad/inter/o$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private B:I

.field private C:Z

.field private Code:Landroid/content/Context;

.field private D:Landroid/location/Location;

.field private F:Lcom/huawei/hms/ads/RequestOptions;

.field private I:I

.field private L:Ljava/lang/Integer;

.field private S:Z

.field private V:[Ljava/lang/String;

.field private Z:Ljava/lang/String;

.field private a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->I:I

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->Code:Landroid/content/Context;

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/inter/o$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->a:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/o$a;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->Code:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/inter/o$a;)Lcom/huawei/hms/ads/RequestOptions;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->F:Lcom/huawei/hms/ads/RequestOptions;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/inter/o$a;)Landroid/location/Location;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->D:Landroid/location/Location;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/inter/o$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->L:Ljava/lang/Integer;

    return-object p0
.end method


# virtual methods
.method public B()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->B:I

    return v0
.end method

.method public C()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->C:Z

    return v0
.end method

.method public Code(I)Lcom/huawei/openalliance/ad/inter/o$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->I:I

    return-object p0
.end method

.method public Code(Landroid/location/Location;)Lcom/huawei/openalliance/ad/inter/o$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->D:Landroid/location/Location;

    return-object p0
.end method

.method public Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/inter/o$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->F:Lcom/huawei/hms/ads/RequestOptions;

    return-object p0
.end method

.method public Code(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/o$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->L:Ljava/lang/Integer;

    return-object p0
.end method

.method public Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/o$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->Z:Ljava/lang/String;

    return-object p0
.end method

.method public Code(Z)Lcom/huawei/openalliance/ad/inter/o$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->C:Z

    return-object p0
.end method

.method public Code([Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/o$a;
    .registers 3

    if-eqz p1, :cond_c

    array-length v0, p1

    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->V:[Ljava/lang/String;

    return-object p0

    :cond_c
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->V:[Ljava/lang/String;

    return-object p0
.end method

.method public Code()Lcom/huawei/openalliance/ad/inter/o;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/inter/o;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/inter/o;-><init>(Lcom/huawei/openalliance/ad/inter/o$a;Lcom/huawei/openalliance/ad/inter/o$1;)V

    return-object v0
.end method

.method public F()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->Code:Landroid/content/Context;

    return-object v0
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->I:I

    return v0
.end method

.method public S()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->S:Z

    return v0
.end method

.method public V(Z)Lcom/huawei/openalliance/ad/inter/o$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/o$a;->S:Z

    return-object p0
.end method

.method public V()[Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->V:[Ljava/lang/String;

    if-eqz v0, :cond_c

    array-length v1, v0

    invoke-static {v0, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0

    :cond_c
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    return-object v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/o$a;->Z:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.inter.o.b (com.huawei.openalliance.ad.inter.o$b)
.class final enum Lcom/huawei/openalliance/ad/inter/o$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/inter/o$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum Code:Lcom/huawei/openalliance/ad/inter/o$b;

.field private static final synthetic I:[Lcom/huawei/openalliance/ad/inter/o$b;

.field public static final enum V:Lcom/huawei/openalliance/ad/inter/o$b;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/inter/o$b;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/inter/o$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/inter/o$b;->Code:Lcom/huawei/openalliance/ad/inter/o$b;

    new-instance v1, Lcom/huawei/openalliance/ad/inter/o$b;

    const-string v3, "LOADING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/inter/o$b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/inter/o$b;->V:Lcom/huawei/openalliance/ad/inter/o$b;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/huawei/openalliance/ad/inter/o$b;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/huawei/openalliance/ad/inter/o$b;->I:[Lcom/huawei/openalliance/ad/inter/o$b;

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

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/o$b;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/inter/o$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/inter/o$b;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/inter/o$b;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/inter/o$b;->I:[Lcom/huawei/openalliance/ad/inter/o$b;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/inter/o$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/inter/o$b;

    return-object v0
.end method
