###### Class com.huawei.hms.ads.fz (com.huawei.hms.ads.fz)
.class public Lcom/huawei/hms/ads/fz;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ga;


# instance fields
.field protected Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private I:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private V:Lcom/huawei/hms/ads/gb;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/fz;->I:Ljava/util/Map;

    return-void
.end method

.method private V(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fz;->I:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/hms/ads/fz;->I:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public B()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Lcom/huawei/hms/ads/gb;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public Code(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z(J)V

    :cond_7
    return-void
.end method

.method public Code(Landroid/content/Context;JJ)V
    .registers 11

    cmp-long v0, p2, p4

    if-ltz v0, :cond_1a

    const-string p2, "complete"

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fz;->V(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_d

    goto :goto_5b

    :cond_d
    :goto_d
    iget-object p3, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p1, p3, p2}, Lcom/huawei/hms/ads/jh;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fz;->I:Ljava/util/Map;

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1a
    const-wide/16 v0, 0x4

    div-long v0, p4, v0

    const-wide/16 v2, 0x3

    mul-long v2, v2, v0

    cmp-long v4, p2, v2

    if-lez v4, :cond_2f

    const-string p2, "thirdQuartile"

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fz;->V(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_d

    goto :goto_5b

    :cond_2f
    const-wide/16 v2, 0x2

    div-long/2addr p4, v2

    cmp-long v2, p2, p4

    if-lez v2, :cond_3f

    const-string p2, "midpoint"

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fz;->V(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_d

    goto :goto_5b

    :cond_3f
    cmp-long p4, p2, v0

    if-lez p4, :cond_4c

    const-string p2, "firstQuartile"

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fz;->V(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_d

    goto :goto_5b

    :cond_4c
    const-wide/16 p4, 0x0

    cmp-long v0, p2, p4

    if-lez v0, :cond_5b

    const-string p2, "start"

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fz;->V(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_5b

    goto :goto_d

    :cond_5b
    :goto_5b
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/gb;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/hms/ads/fz;->V:Lcom/huawei/hms/ads/gb;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->Z()V

    return-void
.end method

.method public I()Lcom/huawei/hms/ads/gb;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/fz;->V:Lcom/huawei/hms/ads/gb;

    return-object v0
.end method

.method public Z()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fz;->I:Ljava/util/Map;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method
