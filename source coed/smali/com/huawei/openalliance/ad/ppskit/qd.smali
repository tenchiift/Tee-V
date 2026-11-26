###### Class com.huawei.openalliance.ad.ppskit.qd (com.huawei.openalliance.ad.ppskit.qd)
.class public Lcom/huawei/openalliance/ad/ppskit/qd;
.super Lcom/huawei/openalliance/ad/ppskit/qc;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qa;


# static fields
.field public static final a:I = 0xc8

.field private static final b:Ljava/lang/String; = "VideoEventAgent"

.field private static c:Z


# instance fields
.field private final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;",
            ">;"
        }
    .end annotation
.end field

.field private final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/iab/omid/library/huawei/adsession/AdEvents;",
            ">;"
        }
    .end annotation
.end field

.field private f:Lcom/huawei/openalliance/ad/ppskit/qh;

.field private g:Z

.field private h:I

.field private i:F


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.media.MediaEvents"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "com.iab.omid.library.huawei.adsession.AdEvents"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qd;->c:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qc;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->e:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->g:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->i:F

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/qd;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->h()V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/qd;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/qd;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->e:Ljava/util/List;

    return-object p0
.end method

.method public static f()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qd;->c:Z

    return v0
.end method

.method private h()V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->g:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "volumeChangeInner %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1b
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->g:Z

    if-eqz v0, :cond_21

    const/4 v0, 0x0

    goto :goto_23

    :cond_21
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_23
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->b(F)V

    return-void
.end method

.method private o()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "VideoEventAgent"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "firstQuartile, mVideoEventsList isEmpty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    :try_start_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_18

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "firstQuartile"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->firstQuartile()V
    :try_end_32
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_32} :catch_34

    goto :goto_18

    :cond_33
    return-void

    :catch_34
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "firstQuartile, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(F)V
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->i:F

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qg;->a(FF)I

    move-result p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onProgress %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1f
    const/16 v0, 0x19

    if-eq p1, v0, :cond_3a

    const/16 v0, 0x32

    if-eq p1, v0, :cond_33

    const/16 v0, 0x4b

    if-eq p1, v0, :cond_2c

    return-void

    :cond_2c
    int-to-float p1, p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->i:F

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->d()V

    return-void

    :cond_33
    int-to-float p1, p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->i:F

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->c()V

    return-void

    :cond_3a
    int-to-float p1, p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->i:F

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->a()V

    return-void
.end method

.method public a(FF)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_3a

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "start\uff0cduration %s"

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    invoke-static {v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_36
    invoke-virtual {v1, p1, p2}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->start(FF)V
    :try_end_39
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_39} :catch_3b

    goto :goto_f

    :cond_3a
    :goto_3a
    return-void

    :catch_3b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object p1

    const-string p2, "start, fail"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(FZ)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->g:Z

    if-eqz p2, :cond_9

    const/4 p2, 0x0

    goto :goto_b

    :cond_9
    const/high16 p2, 0x3f800000    # 1.0f

    :goto_b
    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(FF)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/qp;)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "setAdSessionAgent"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/qd;->c:Z

    if-nez v0, :cond_e

    goto :goto_67

    :cond_e
    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/pt;

    if-eqz v0, :cond_68

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/qd;->f()Z

    move-result v0

    if-eqz v0, :cond_68

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/pt;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/pt;->h()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_38

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Set VolumeChange observer"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/qh;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/qh;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->f:Lcom/huawei/openalliance/ad/ppskit/qh;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/qd$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/qd$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/qd;)V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/qh;->a(Lcom/huawei/openalliance/ad/ppskit/qh$b;)V

    :cond_38
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/pt;->g()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_67

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_46
    :goto_46
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_67

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iab/omid/library/huawei/adsession/AdSession;

    if-eqz v0, :cond_46

    invoke-static {v0}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->createMediaEvents(Lcom/iab/omid/library/huawei/adsession/AdSession;)Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Lcom/iab/omid/library/huawei/adsession/AdEvents;->createAdEvents(Lcom/iab/omid/library/huawei/adsession/AdSession;)Lcom/iab/omid/library/huawei/adsession/AdEvents;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->e:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_46

    :cond_67
    :goto_67
    return-void

    :cond_68
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object p1

    const-string v0, "adsessionAgent is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ra;)V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/ra;->a()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ra;->a(Lcom/huawei/openalliance/ad/ppskit/ra;)Lcom/iab/omid/library/huawei/adsession/media/InteractionType;

    move-result-object p1

    if-eqz p1, :cond_f

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(Lcom/iab/omid/library/huawei/adsession/media/InteractionType;)V

    :cond_f
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/rb;)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/rb;->a()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/rb;->a(Lcom/huawei/openalliance/ad/ppskit/rb;)Lcom/iab/omid/library/huawei/adsession/media/PlayerState;

    move-result-object v0

    if-eqz v0, :cond_28

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/rb;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "playerStateChange %s"

    invoke-static {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(Lcom/iab/omid/library/huawei/adsession/media/PlayerState;)V

    :cond_28
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/rd;)V
    .registers 3

    if-nez p1, :cond_3

    goto :goto_12

    :cond_3
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/rd;->a()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/rd;->b()Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    move-result-object p1

    if-eqz p1, :cond_12

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V

    :cond_12
    :goto_12
    return-void
.end method

.method public a(Lcom/iab/omid/library/huawei/adsession/media/InteractionType;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_30

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "adUserInteraction "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2c
    invoke-virtual {v1, p1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->adUserInteraction(Lcom/iab/omid/library/huawei/adsession/media/InteractionType;)V
    :try_end_2f
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_2f} :catch_31

    goto :goto_f

    :cond_30
    :goto_30
    return-void

    :catch_31
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object p1

    const-string v0, "adUserInteraction, fail"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/iab/omid/library/huawei/adsession/media/PlayerState;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_23

    :cond_9
    :try_start_9
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_f
    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v0, :cond_f

    sget-object v1, Lcom/iab/omid/library/huawei/adsession/media/PlayerState;->COLLAPSED:Lcom/iab/omid/library/huawei/adsession/media/PlayerState;

    invoke-virtual {v0, v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->playerStateChange(Lcom/iab/omid/library/huawei/adsession/media/PlayerState;)V
    :try_end_22
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_22} :catch_24

    goto :goto_f

    :cond_23
    :goto_23
    return-void

    :catch_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object p1

    const-string v0, "playerStateChange, fail"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2e

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdEvents;

    if-eqz v1, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "loaded "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2c
    nop
    :try_end_2d
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_2d} :catch_2f

    goto :goto_f

    :cond_2e
    :goto_2e
    return-void

    :catch_2f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object p1

    const-string v0, "loaded, fail"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "release "

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->f:Lcom/huawei/openalliance/ad/ppskit/qh;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/qh;->b()V

    :cond_19
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/qd$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/qd$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/qd;)V

    const-wide/16 v1, 0xc8

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public b(F)V
    .registers 7

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "volumeChange %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x322bcc77    # 1.0E-8f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_22

    const/4 v4, 0x1

    :cond_22
    iput-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->g:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_65

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    if-ne v0, v2, :cond_65

    :try_start_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_36
    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_36

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->f:Lcom/huawei/openalliance/ad/ppskit/qh;

    if-eqz v2, :cond_36

    const/high16 v3, -0x40800000    # -1.0f

    cmpl-float v3, p1, v3

    if-nez v3, :cond_58

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->g:Z

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/qh;->a(Z)F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->volumeChange(F)V

    goto :goto_36

    :cond_58
    invoke-virtual {v1, p1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->volumeChange(F)V
    :try_end_5b
    .catch Ljava/lang/IllegalStateException; {:try_start_30 .. :try_end_5b} :catch_5c

    goto :goto_36

    :catch_5c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object p1

    const-string v0, "volumeChange, fail"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_65
    return-void
.end method

.method public c()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "midpoint, mVideoEventsList isEmpty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    :try_start_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_18

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "midpoint "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->midpoint()V
    :try_end_32
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_32} :catch_34

    goto :goto_18

    :cond_33
    return-void

    :catch_34
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "midpoint, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "thirdQuartile, mVideoEventsList isEmpty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    :try_start_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_18

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "thirdQuartile "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->thirdQuartile()V
    :try_end_32
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_32} :catch_34

    goto :goto_18

    :cond_33
    return-void

    :catch_34
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "thirdQuartile, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "impressionOccurred, mAdEventList isEmpty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    :try_start_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/AdEvents;

    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/AdEvents;->impressionOccurred()V
    :try_end_27
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_27} :catch_29

    goto :goto_18

    :cond_28
    return-void

    :catch_29
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "impressionOccurred, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public g()Lcom/huawei/openalliance/ad/ppskit/qh;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->f:Lcom/huawei/openalliance/ad/ppskit/qh;

    return-object v0
.end method

.method public i()V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->i:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_36

    :cond_f
    :try_start_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_15

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_32

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "complete "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_32
    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->complete()V
    :try_end_35
    .catch Ljava/lang/IllegalStateException; {:try_start_f .. :try_end_35} :catch_37

    goto :goto_15

    :cond_36
    :goto_36
    return-void

    :catch_37
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "complete, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public j()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_30

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "bufferStart "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2c
    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->bufferStart()V
    :try_end_2f
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_2f} :catch_31

    goto :goto_f

    :cond_30
    :goto_30
    return-void

    :catch_31
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bufferStart, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public k()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_30

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "bufferFinish "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2c
    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->bufferFinish()V
    :try_end_2f
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_2f} :catch_31

    goto :goto_f

    :cond_30
    :goto_30
    return-void

    :catch_31
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bufferFinish, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public l()V
    .registers 5

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "skipped, mVideoEventsList isEmpty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    :try_start_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1b
    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_1b

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "skipped "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->skipped()V
    :try_end_3b
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_3b} :catch_3d

    goto :goto_1b

    :cond_3c
    return-void

    :catch_3d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "skipped, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public m()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_40

    const/4 v0, 0x1

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    if-ne v0, v1, :cond_40

    const/4 v0, 0x2

    :try_start_e
    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_16

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "pause "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_33
    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->pause()V
    :try_end_36
    .catch Ljava/lang/IllegalStateException; {:try_start_e .. :try_end_36} :catch_37

    goto :goto_16

    :catch_37
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pause, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_40
    return-void
.end method

.method public n()V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->h:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "resume, mVideoEventsList isEmpty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    :try_start_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1b
    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;

    if-eqz v1, :cond_1b

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v2

    const-string v3, "resume "

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    invoke-virtual {v1}, Lcom/iab/omid/library/huawei/adsession/media/MediaEvents;->resume()V
    :try_end_3b
    .catch Ljava/lang/IllegalStateException; {:try_start_15 .. :try_end_3b} :catch_3d

    goto :goto_1b

    :cond_3c
    return-void

    :catch_3d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qd;->o()Ljava/lang/String;

    move-result-object v0

    const-string v1, "resume, fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.qd.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.qd$1)
.class Lcom/huawei/openalliance/ad/ppskit/qd$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qh$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/qd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/qd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qd$1;->a:Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd$1;->a:Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(Lcom/huawei/openalliance/ad/ppskit/qd;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.qd.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.qd$2)
.class Lcom/huawei/openalliance/ad/ppskit/qd$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/qd;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/qd;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qd$2;->a:Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd$2;->a:Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->b(Lcom/huawei/openalliance/ad/ppskit/qd;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qd$2;->a:Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->c(Lcom/huawei/openalliance/ad/ppskit/qd;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method
