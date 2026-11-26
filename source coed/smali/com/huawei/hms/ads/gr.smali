###### Class com.huawei.hms.ads.gr (com.huawei.hms.ads.gr)
.class public Lcom/huawei/hms/ads/gr;
.super Lcom/huawei/hms/ads/gs;

# interfaces
.implements Lcom/huawei/hms/ads/gw;


# static fields
.field private static final Code:Ljava/lang/String; = "DisplayEventAgent"

.field private static V:Z


# instance fields
.field private final I:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iab/omid/library/huawei/adsession/AdEvents;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.AdEvents"

    invoke-static {v0}, Lcom/huawei/hms/ads/hb;->Code(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/hms/ads/gr;->V:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/hms/ads/gs;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    return-void
.end method

.method public static Code()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/hms/ads/gr;->V:Z

    return v0
.end method


# virtual methods
.method public Code(Lcom/huawei/hms/ads/hl;)V
    .registers 4

    instance-of v0, p1, Lcom/huawei/hms/ads/gp;

    if-eqz v0, :cond_2c

    check-cast p1, Lcom/huawei/hms/ads/gp;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/gp;->V()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_14
    :goto_14
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iab/omid/library/huawei/adsession/AdSession;

    if-eqz v0, :cond_14

    invoke-static {v0}, Lcom/iab/omid/library/huawei/adsession/AdEvents;->createAdEvents(Lcom/iab/omid/library/huawei/adsession/AdSession;)Lcom/iab/omid/library/huawei/adsession/AdEvents;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_2c
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/hu;)V
    .registers 4

    const-string v0, "DisplayEventAgent"

    const-string v1, "load vastPropertiesWrapper"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_18

    invoke-static {}, Lcom/huawei/hms/ads/hu;->Code()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Lcom/huawei/hms/ads/hu;->C()Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    move-result-object p1

    if-eqz p1, :cond_18

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/gr;->Code(Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V

    :cond_18
    return-void
.end method

.method public Code(Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1d

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdEvents;

    nop
    :try_end_1c
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_1c} :catch_1e

    goto :goto_f

    :cond_1d
    :goto_1d
    return-void

    :catch_1e
    const-string p1, "DisplayEventAgent"

    const-string v0, "loaded, fail"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public D()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-string v1, "DisplayEventAgent"

    if-eqz v0, :cond_10

    const-string v0, "impressionOccurred, mAdEventList isEmpty"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    :try_start_10
    iget-object v0, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iab/omid/library/huawei/adsession/AdEvents;

    invoke-virtual {v2}, Lcom/iab/omid/library/huawei/adsession/AdEvents;->impressionOccurred()V
    :try_end_25
    .catch Ljava/lang/IllegalStateException; {:try_start_10 .. :try_end_25} :catch_27

    goto :goto_16

    :cond_26
    return-void

    :catch_27
    const-string v0, "impressionOccurred, fail"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public L()V
    .registers 4

    const-string v0, "load"

    const-string v1, "DisplayEventAgent"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "load, AdEventList isEmpty"

    :goto_11
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    :try_start_15
    iget-object v0, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/iab/omid/library/huawei/adsession/AdEvents;

    nop
    :try_end_28
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_28} :catch_2a

    goto :goto_1b

    :cond_29
    return-void

    :catch_2a
    const-string v0, "loaded, fail"

    goto :goto_11
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/gr;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method
