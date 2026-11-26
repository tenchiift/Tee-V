###### Class com.huawei.hms.ads.ii (com.huawei.hms.ads.ii)
.class public Lcom/huawei/hms/ads/ii;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/iu;


# instance fields
.field private B:Lcom/huawei/openalliance/ad/inter/data/l;

.field private C:Lcom/huawei/openalliance/ad/inter/listeners/a;

.field private D:Z

.field private F:Z

.field private S:Z

.field private Z:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/jx;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ii;->S:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ii;->F:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ii;->D:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/uriaction/q;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V
    .registers 13

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ii;->V()Lcom/huawei/hms/ads/jx;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ii;->V()Lcom/huawei/hms/ads/jx;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->V(Lcom/huawei/hms/ads/gb;)[I

    move-result-object v8

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v5, p2

    move-object v6, p3

    invoke-static/range {v0 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    return-void
.end method

.method private Code(Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_a3

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a3

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v0, :cond_a3

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    if-nez v0, :cond_14

    goto/16 :goto_a3

    :cond_14
    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/u;->L()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0x3e8

    const/4 v3, 0x0

    if-ge v1, v2, :cond_33

    const/4 v0, 0x0

    :cond_33
    iget-object v1, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->I()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v3

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const-string v1, "PPSLinkedVideoViewPresenter"

    const-string v2, "buildLinkedAdConfig, duration: %s, set progress from LinkedSplash view:%s "

    invoke-static {v1, v2, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->h()Z

    move-result v1

    if-eqz v1, :cond_63

    const-string v1, "true"

    goto :goto_65

    :cond_63
    const-string v1, "false"

    :goto_65
    const-string v2, "linked_custom_return_ad_direct"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/u;->a()Ljava/lang/String;

    move-result-object v1

    const-string v2, "linked_custom_mute_state"

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "linked_custom_video_progress"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->ab()Ljava/lang/String;

    move-result-object v0

    const-string v1, "linked_splash_media_path"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/l;->p()Ljava/lang/String;

    move-result-object v0

    const-string v1, "linked_custom_show_id"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "linked_custom_linked_video_mode"

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a3
    :goto_a3
    return-void
.end method

.method private Z(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/ii;->S:Z

    return-void
.end method

.method private a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ii;->S:Z

    return v0
.end method


# virtual methods
.method public C()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public Code(JI)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1, p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V

    return-void
.end method

.method public Code(JJJJ)V
    .registers 11

    move-wide v0, p1

    iget-object p1, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    long-to-int p4, p5

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    long-to-int p4, p7

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    move-object p5, p3

    const-string p3, "playEnd"

    move-object p4, v0

    invoke-static/range {p1 .. p7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/ii;->C:Lcom/huawei/openalliance/ad/inter/listeners/a;

    return-void
.end method

.method public Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 13

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->b_()Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    move-result-object v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/utils/c;->Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z

    move-result v0

    invoke-direct {p0}, Lcom/huawei/hms/ads/ii;->a()Z

    move-result v1

    const-string v2, "PPSLinkedVideoViewPresenter"

    if-eqz v1, :cond_24

    if-eqz v0, :cond_1e

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ii;->Code()Z

    move-result v1

    if-eqz v1, :cond_24

    :cond_1e
    const-string p1, "show event already reported before, ignore this"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_24
    new-instance v1, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v1}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    if-eqz p4, :cond_36

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v1, p4}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    :cond_36
    invoke-virtual {p0}, Lcom/huawei/hms/ads/ii;->V()Lcom/huawei/hms/ads/jx;

    move-result-object p4

    const/4 v3, 0x1

    if-eqz p4, :cond_60

    invoke-interface {p4}, Lcom/huawei/hms/ads/jx;->getSplashViewSlotPosition()Ljava/lang/String;

    move-result-object p4

    iget-object v4, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz v4, :cond_62

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/l;->n()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/l;->L()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    aput-object v5, v6, v3

    const/4 v4, 0x2

    aput-object p4, v6, v4

    const-string v4, "slotId: %s, contentId: %s, slot pos: %s"

    invoke-static {v2, v4, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_62

    :cond_60
    const-string p4, ""

    :cond_62
    :goto_62
    invoke-static {p4}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6b

    invoke-virtual {v1, p4}, Lcom/huawei/hms/ads/jg$a;->I(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    :cond_6b
    invoke-virtual {v1, p1}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ii;->V()Lcom/huawei/hms/ads/jx;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    iget-object p1, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;)V

    if-eqz v0, :cond_92

    invoke-virtual {p0, v3}, Lcom/huawei/hms/ads/ii;->Code(Z)V

    :cond_92
    invoke-direct {p0}, Lcom/huawei/hms/ads/ii;->a()Z

    move-result p1

    if-eqz p1, :cond_99

    goto :goto_a3

    :cond_99
    invoke-direct {p0, v3}, Lcom/huawei/hms/ads/ii;->Z(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ii;->C:Lcom/huawei/openalliance/ad/inter/listeners/a;

    if-eqz p1, :cond_a3

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/listeners/a;->Code()V

    :cond_a3
    :goto_a3
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/hms/ads/fz;->Code(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ii;->Z(Z)V

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ii;->Code(Z)V

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/ii;->F:Z

    return-void
.end method

.method public Code()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ii;->F:Z

    return v0
.end method

.method public Code(ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/data/l;->V(Z)V

    const-string v0, "PPSLinkedVideoViewPresenter"

    const-string v2, "begin to deal click"

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iget-object v2, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/l;->am()Ljava/lang/String;

    move-result-object v2

    const-string v3, "appId"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/huawei/hms/ads/ii;->B:Lcom/huawei/openalliance/ad/inter/data/l;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/l;->al()Ljava/lang/String;

    move-result-object v2

    const-string v3, "thirdId"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ii;->Code(Ljava/util/Map;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/ii;->C:Lcom/huawei/openalliance/ad/inter/listeners/a;

    if-eqz v2, :cond_36

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/inter/listeners/a;->V()V

    :cond_36
    invoke-virtual {p0}, Lcom/huawei/hms/ads/ii;->V()Lcom/huawei/hms/ads/jx;

    move-result-object v2

    instance-of v2, v2, Landroid/view/View;

    if-eqz v2, :cond_49

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ii;->V()Lcom/huawei/hms/ads/jx;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    goto :goto_4b

    :cond_49
    iget-object v2, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    :goto_4b
    iget-object v3, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v2, v3, v0}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-direct {p0, v0, p1, p2}, Lcom/huawei/hms/ads/ii;->Code(Lcom/huawei/openalliance/ad/uriaction/q;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    :cond_5a
    iget-object p1, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/inter/d;->Code(Z)V

    return v2
.end method

.method public D()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "playResume"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public F()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "playStart"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public synthetic I()Lcom/huawei/hms/ads/gb;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ii;->V()Lcom/huawei/hms/ads/jx;

    move-result-object v0

    return-object v0
.end method

.method public V()Lcom/huawei/hms/ads/jx;
    .registers 2

    invoke-super {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/jx;

    return-object v0
.end method

.method public V(JJJJ)V
    .registers 11

    move-wide v0, p1

    iget-object p1, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    long-to-int p4, p5

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    long-to-int p4, p7

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p7

    move-object p5, p3

    const-string p3, "playPause"

    move-object p4, v0

    invoke-static/range {p1 .. p7}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method public V(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/ii;->Z:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1, p1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    return-void
.end method
