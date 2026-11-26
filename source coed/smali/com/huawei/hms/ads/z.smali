###### Class com.huawei.hms.ads.z (com.huawei.hms.ads.z)
.class public Lcom/huawei/hms/ads/z;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/y;
.implements Lcom/huawei/openalliance/ad/inter/listeners/p;


# instance fields
.field private B:Lcom/huawei/hms/ads/instreamad/InstreamAdLoadListener;

.field private C:I

.field private D:Z

.field private F:Lcom/huawei/openalliance/ad/inter/o$a;

.field private I:Landroid/content/Context;

.field private L:I

.field private S:I

.field private V:Ljava/lang/String;

.field private Z:Lcom/huawei/openalliance/ad/inter/o;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/z;->D:Z

    iput-object p2, p0, Lcom/huawei/hms/ads/z;->V:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/z;->I:Landroid/content/Context;

    new-instance p2, Lcom/huawei/openalliance/ad/inter/o$a;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/inter/o$a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/hms/ads/z;->F:Lcom/huawei/openalliance/ad/inter/o$a;

    iget-object p1, p0, Lcom/huawei/hms/ads/z;->I:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/m;->I(Landroid/content/Context;)I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/z;->L:I

    return-void
.end method

.method private V(Lcom/huawei/hms/ads/AdParam;)V
    .registers 4

    if-eqz p1, :cond_6b

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->F:Lcom/huawei/openalliance/ad/inter/o$a;

    if-eqz v0, :cond_6b

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->V()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/z;->V:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o$a;->Code([Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v0

    iget v1, p0, Lcom/huawei/hms/ads/z;->L:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(I)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o$a;->Code(Z)Lcom/huawei/openalliance/ad/inter/o$a;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o$a;->V(Z)Lcom/huawei/openalliance/ad/inter/o$a;

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->F:Lcom/huawei/openalliance/ad/inter/o$a;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/o$a;->Code()Lcom/huawei/openalliance/ad/inter/o;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/z;->Z:Lcom/huawei/openalliance/ad/inter/o;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getTargetingContentUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o;->V(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->Z:Lcom/huawei/openalliance/ad/inter/o;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getGender()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o;->V(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->Z:Lcom/huawei/openalliance/ad/inter/o;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->getKeywords()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o;->Code(Ljava/util/Set;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->Z:Lcom/huawei/openalliance/ad/inter/o;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->I()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o;->I(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->Z:Lcom/huawei/openalliance/ad/inter/o;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->C()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/o;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->I:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->getInstance(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/IHiAd;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/hms/ads/AdParam;->Z()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/IHiAd;->setCountryCode(Ljava/lang/String;)V

    :cond_6b
    return-void
.end method

.method private Z(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->B:Lcom/huawei/hms/ads/instreamad/InstreamAdLoadListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamAdLoadListener;->onAdFailed(I)V

    :cond_7
    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/z;->C:I

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdParam;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/z;->V:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "InstreamAdLoadMediator"

    const/4 v2, 0x1

    if-eqz v0, :cond_14

    invoke-direct {p0, v2}, Lcom/huawei/hms/ads/z;->Z(I)V

    const-string p1, "ad unit id is invalid."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    iget v0, p0, Lcom/huawei/hms/ads/z;->C:I

    if-gtz v0, :cond_21

    invoke-direct {p0, v2}, Lcom/huawei/hms/ads/z;->Z(I)V

    const-string p1, "totalDuration is invalid."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_21
    iget-boolean v0, p0, Lcom/huawei/hms/ads/z;->D:Z

    if-eqz v0, :cond_2f

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/z;->Z(I)V

    const-string p1, "ad is loading."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2f
    invoke-static {}, Lcom/huawei/hms/ads/k;->Code()Lcom/huawei/hms/ads/k;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/z;->I:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/k;->Code(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/z;->V(Lcom/huawei/hms/ads/AdParam;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/z;->Z:Lcom/huawei/openalliance/ad/inter/o;

    if-eqz p1, :cond_48

    iput-boolean v2, p0, Lcom/huawei/hms/ads/z;->D:Z

    iget v0, p0, Lcom/huawei/hms/ads/z;->C:I

    iget v1, p0, Lcom/huawei/hms/ads/z;->S:I

    invoke-virtual {p1, p0, v0, v1}, Lcom/huawei/openalliance/ad/inter/o;->Code(Lcom/huawei/openalliance/ad/inter/listeners/p;II)V

    :cond_48
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/instreamad/InstreamAdLoadListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/z;->B:Lcom/huawei/hms/ads/instreamad/InstreamAdLoadListener;

    return-void
.end method

.method public Code(Ljava/util/Map;)V
    .registers 6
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

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/z;->D:Z

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/z;->V:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_14

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/z;->Z(I)V

    return-void

    :cond_14
    iget-object v0, p0, Lcom/huawei/hms/ads/z;->V:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_4a

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4a

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_44

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/data/h;

    new-instance v2, Lcom/huawei/hms/ads/x;

    iget-object v3, p0, Lcom/huawei/hms/ads/z;->I:Landroid/content/Context;

    invoke-direct {v2, v3, v1}, Lcom/huawei/hms/ads/x;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/h;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_44
    iget-object p1, p0, Lcom/huawei/hms/ads/z;->B:Lcom/huawei/hms/ads/instreamad/InstreamAdLoadListener;

    if-eqz p1, :cond_49

    nop

    :cond_49
    return-void

    :cond_4a
    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/z;->Z(I)V

    return-void
.end method

.method public Code()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/z;->D:Z

    return v0
.end method

.method public I(I)V
    .registers 2

    invoke-static {p1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/z;->Z(I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/hms/ads/z;->D:Z

    return-void
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/z;->S:I

    return-void
.end method
