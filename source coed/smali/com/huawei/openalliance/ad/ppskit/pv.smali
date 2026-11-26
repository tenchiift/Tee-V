###### Class com.huawei.openalliance.ad.ppskit.pv (com.huawei.openalliance.ad.ppskit.pv)
.class public Lcom/huawei/openalliance/ad/ppskit/pv;
.super Lcom/huawei/openalliance/ad/ppskit/pw;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qa;


# static fields
.field private static final a:Ljava/lang/String; = "DisplayEventAgent"

.field private static b:Z


# instance fields
.field private final c:Ljava/util/List;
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

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/pv;->b:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/pw;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

    return-void
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/pv;->b:Z

    return v0
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/qp;)V
    .registers 4

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/pt;

    if-eqz v0, :cond_2c

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/pt;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/pt;->g()Ljava/util/List;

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

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_2c
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/qy;)V
    .registers 3

    if-eqz p1, :cond_11

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qy;->a()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/qy;->f()Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    move-result-object p1

    if-eqz p1, :cond_11

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/pv;->a(Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V

    :cond_11
    return-void
.end method

.method public a(Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1d

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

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

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public g()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1f

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdEvents;

    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/AdEvents;->impressionOccurred()V
    :try_end_1e
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_1e} :catch_20

    goto :goto_f

    :cond_1f
    :goto_1f
    return-void

    :catch_20
    const-string v0, "DisplayEventAgent"

    const-string v1, "impressionOccurred, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public h()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_1d

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/pv;->c:Ljava/util/List;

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
    const-string v0, "DisplayEventAgent"

    const-string v1, "loaded, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
