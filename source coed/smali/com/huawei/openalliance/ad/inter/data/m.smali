###### Class com.huawei.openalliance.ad.inter.data.m (com.huawei.openalliance.ad.inter.data.m)
.class public Lcom/huawei/openalliance/ad/inter/data/m;
.super Lcom/huawei/openalliance/ad/inter/data/c;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/data/g;


# instance fields
.field private B:Z

.field private C:Ljava/lang/String;

.field private D:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/k;",
            ">;"
        }
    .end annotation
.end field

.field private F:Lcom/huawei/openalliance/ad/inter/data/k;

.field private L:Lcom/huawei/openalliance/ad/inter/data/u;

.field private S:Ljava/lang/String;

.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Z

.field private d:Z

.field private e:Z

.field private f:I

.field private g:Ljava/lang/String;

.field private h:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

.field private i:J
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private j:Ljava/lang/Integer;

.field private k:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->B:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->c:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->d:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->e:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->f:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->j:Ljava/lang/Integer;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/m;->k:Ljava/lang/String;

    return-void
.end method

.method private C(Landroid/content/Context;Landroid/os/Bundle;)Z
    .registers 4

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Landroid/content/Context;Landroid/os/Bundle;)Z

    move-result p1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method private Code(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 15

    const-string v0, "INativeAd"

    const-string v1, "api report click event."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/inter/data/m;->V(Landroid/os/Bundle;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v10

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v8, 0xc

    move-object v2, p1

    move-object v7, p2

    invoke-static/range {v2 .. v10}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;IILjava/lang/String;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    return-void
.end method

.method private F(Landroid/content/Context;Landroid/os/Bundle;)V
    .registers 12

    const-string v0, "INativeAd"

    const-string v1, "api adShow called."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/inter/data/m;->i:J

    sub-long/2addr v0, v2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v3

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->t()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 p2, 0x7

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    move-object v2, p1

    invoke-static/range {v2 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    return-void
.end method

.method private S(Landroid/content/Context;Landroid/os/Bundle;)V
    .registers 5

    const-string v0, "INativeAd"

    const-string v1, "api report adShowStart event."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-static {p1, v0, p2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public B()Lcom/huawei/openalliance/ad/inter/data/u;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_28

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->L:Lcom/huawei/openalliance/ad/inter/data/u;

    if-nez v0, :cond_25

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/u;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/u;-><init>(Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->L:Lcom/huawei/openalliance/ad/inter/data/u;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->G()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Z)V

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->L:Lcom/huawei/openalliance/ad/inter/data/u;

    return-object v0

    :cond_28
    :goto_28
    const/4 v0, 0x0

    return-object v0
.end method

.method public B(Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/m;->g:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public B(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/m;->d:Z

    return-void
.end method

.method public B(Landroid/content/Context;Landroid/os/Bundle;)Z
    .registers 5

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->ak()Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_21
    return v1
.end method

.method public C(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/m;->e:Z

    return-void
.end method

.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->C:Ljava/lang/String;

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->C:Ljava/lang/String;

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->C:Ljava/lang/String;

    return-object v0
.end method

.method public Code(Landroid/content/Context;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Lcom/huawei/hms/ads/h;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/m;)V

    invoke-virtual {v0, p2}, Lcom/huawei/hms/ads/h;->Code(Ljava/util/List;)V

    :cond_10
    return-void
.end method

.method public Code(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/m;->h:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/m;->B:Z

    return-void
.end method

.method public Code(Landroid/content/Context;Landroid/os/Bundle;)Z
    .registers 5

    if-eqz p1, :cond_23

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->i:J

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Ljava/lang/String;)V

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->i:J

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/inter/data/m;->V(J)V

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/m;->S(Landroid/content/Context;Landroid/os/Bundle;)V

    const/4 p1, 0x1

    return p1

    :cond_23
    const/4 p1, 0x0

    return p1
.end method

.method public E()Ljava/util/List;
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

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->g_()Z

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

.method public I()Lcom/huawei/openalliance/ad/inter/data/k;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->F:Lcom/huawei/openalliance/ad/inter/data/k;

    if-nez v0, :cond_24

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->C()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_24

    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/k;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/inter/data/k;-><init>(Lcom/huawei/openalliance/ad/beans/metadata/ImageInfo;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/m;->F:Lcom/huawei/openalliance/ad/inter/data/k;

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->F:Lcom/huawei/openalliance/ad/inter/data/k;

    return-object v0
.end method

.method public I(Landroid/content/Context;Landroid/os/Bundle;)Z
    .registers 4

    if-eqz p1, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_10

    :cond_9
    const-string v0, "adcontentinterface"

    invoke-direct {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/inter/data/m;->Code(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 p1, 0x1

    return p1

    :cond_10
    :goto_10
    const-string p1, "INativeAd"

    const-string p2, "record click event failed."

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public V(Landroid/os/Bundle;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
    .registers 16

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "clickX"

    const v1, -0x1b207

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "clickY"

    invoke-virtual {p1, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v5, "creativeSize"

    const-string v6, ""

    invoke-virtual {p1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "density"

    const-string v7, "-111111"

    invoke-virtual {p1, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v7, -0x3826fc80    # -111111.0f

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-static {v6, v8}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;Ljava/lang/Float;)Ljava/lang/Float;

    move-result-object v6

    const-string v8, "upX"

    invoke-virtual {p1, v8, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v10, "upY"

    invoke-virtual {p1, v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const-string v12, "sld"

    invoke-virtual {p1, v12, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v13, 0x0

    if-ne v0, v1, :cond_58

    move-object v2, v13

    :cond_58
    if-ne v3, v1, :cond_5b

    move-object v4, v13

    :cond_5b
    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/ax;->D(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_62

    move-object v5, v13

    :cond_62
    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, v7

    if-nez v0, :cond_6b

    move-object v6, v13

    :cond_6b
    if-ne v8, v1, :cond_6e

    move-object v9, v13

    :cond_6e
    if-ne v10, v1, :cond_71

    move-object v11, v13

    :cond_71
    if-ne p1, v1, :cond_74

    move-object v12, v13

    :cond_74
    new-instance p1, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;-><init>()V

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->V(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1, v5}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1, v6}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code(Ljava/lang/Float;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1, v12}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->I(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1, v9}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Z(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1, v11}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->B(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code()Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p1

    return-object p1
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->S:Ljava/lang/String;

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->B()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->S:Ljava/lang/String;

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->S:Ljava/lang/String;

    return-object v0
.end method

.method public V(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z(J)V

    :cond_7
    return-void
.end method

.method public V(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ck;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/m;->c:Z

    return-void
.end method

.method public V(Landroid/content/Context;Landroid/os/Bundle;)Z
    .registers 4

    if-eqz p1, :cond_d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->y()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/m;->F(Landroid/content/Context;Landroid/os/Bundle;)V

    const/4 p1, 0x1

    return p1

    :cond_d
    const/4 p1, 0x0

    return p1
.end method

.method public Y()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->c:Z

    return v0
.end method

.method public Z()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/k;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->D:Ljava/util/List;

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->c()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->Code(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->D:Ljava/util/List;

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->D:Ljava/util/List;

    return-object v0
.end method

.method public Z(Landroid/content/Context;Landroid/os/Bundle;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/m;->C(Landroid/content/Context;Landroid/os/Bundle;)Z

    move-result p1

    return p1
.end method

.method public aa()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->d:Z

    return v0
.end method

.method public ab()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->e:Z

    return v0
.end method

.method public ac()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const-string v0, ""

    return-object v0
.end method

.method public ad()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->d()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public ae()Ljava/lang/Double;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public af()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public ag()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public ah()Landroid/os/Bundle;
    .registers 2

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    return-object v0
.end method

.method public ai()V
    .registers 1

    return-void
.end method

.method public aj()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->h:Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    return-object v0
.end method

.method public ak()Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "appId"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->u()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "thirdId"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->ac()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    if-nez v1, :cond_1e

    return-object v0

    :cond_1e
    const-string v1, "linked_custom_show_id"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->p()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->L()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buildLinkedAdConfig, set progress from native view "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "INativeAd"

    invoke-static {v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->ap()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "linked_custom_linked_video_mode"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/u;->h()Z

    move-result v2

    if-eqz v2, :cond_5c

    const-string v2, "true"

    goto :goto_5e

    :cond_5c
    const-string v2, "false"

    :goto_5e
    const-string v3, "linked_custom_return_ad_direct"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/m;->B()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "linked_custom_mute_state"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "linked_custom_video_progress"

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public ao()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->j:Ljava/lang/Integer;

    return-object v0
.end method

.method public ap()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->H()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->f:I

    :cond_a
    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->f:I

    return v0
.end method

.method public aq()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->an()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public d_()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ak()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_d

    return v2

    :cond_d
    return v1
.end method

.method public f_()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aB()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public g_()Z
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

.method public l()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->a:Ljava/util/List;

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->n()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_16

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->a:Ljava/util/List;

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->a:Ljava/util/List;

    return-object v0
.end method

.method public o()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->b:Ljava/util/List;

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->U()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_1a

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1a

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->b:Ljava/util/List;

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->b:Ljava/util/List;

    return-object v0
.end method

.method public p()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/m;->g:Ljava/lang/String;

    return-object v0
.end method

.method public r()Ljava/util/Map;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ax()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ay()Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_3b

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/beans/metadata/ContentExt;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/metadata/ContentExt;->Code()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/metadata/ContentExt;->V()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1f

    :cond_3b
    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_61

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;->Code()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;->V()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_45

    :cond_61
    return-object v2
.end method
