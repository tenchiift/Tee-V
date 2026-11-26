###### Class com.huawei.hms.ads.cg (com.huawei.hms.ads.cg)
.class public Lcom/huawei/hms/ads/cg;
.super Lcom/huawei/hms/ads/uiengine/ISplashApi$b;


# instance fields
.field private m:Lcom/huawei/hms/ads/fs;

.field private n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private o:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private p:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/fs;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/hms/ads/uiengine/ISplashApi$b;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/cg;->o:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    iput-object p3, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method

.method private Code(I)I
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->a(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->I()Z

    move-result v1

    if-nez v1, :cond_31

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v1, 0x1d0b154

    if-lt v0, v1, :cond_18

    goto :goto_31

    :cond_18
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "SplashProxy"

    const-string v3, "HMS version is low, interactMode is %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2d

    const/4 p1, 0x1

    :cond_2d
    const/4 v0, 0x3

    if-ne p1, v0, :cond_31

    const/4 p1, 0x2

    :cond_31
    :goto_31
    return p1
.end method

.method private Code(Landroid/os/Bundle;)V
    .registers 5

    const-string v0, "isMute"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0}, Lcom/huawei/hms/ads/jh;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->I(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "rptSoundBtnEvent"

    invoke-virtual {p1, v2, v0, v1, v1}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method private I(Landroid/os/Bundle;)V
    .registers 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "startTime"

    invoke-virtual {v1, v2}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    const-string v4, "endTime"

    invoke-virtual {v1, v4}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v4

    const-string v6, "startProgress"

    invoke-virtual {v1, v6}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v6

    const-string v8, "endProgress"

    invoke-virtual {v1, v8}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    iget-object v10, v0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    iget-object v11, v0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    long-to-int v1, v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    long-to-int v1, v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const-string v12, "playEnd"

    invoke-static/range {v10 .. v16}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method private V(Landroid/os/Bundle;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v2, "playStart"

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v0 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V

    return-void
.end method

.method private Z(Landroid/os/Bundle;)V
    .registers 5

    const-string v0, "errCode"

    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "reason"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v1, v0, p1, v2}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method


# virtual methods
.method public isDestroyed()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-eqz v0, :cond_15

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_15

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    return v0

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public isFinishing()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->o:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-eqz v0, :cond_15

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_15

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    return v0

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public notifyAdDismissed()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->a()V

    :cond_7
    return-void
.end method

.method public notifyAdFailedToLoad(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->I(I)V

    :cond_7
    return-void
.end method

.method public notifyAdLoaded()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public onAdFailToDisplay()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->m()V

    :cond_7
    return-void
.end method

.method public onAdShowEnd(JI)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-interface {v0, v1, p1, p2, p3}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V

    :cond_9
    return-void
.end method

.method public onDisplayTimeUp()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->j()V

    :cond_7
    return-void
.end method

.method public onEasterEggPrepare()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/jk;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public onFeedback(I)V
    .registers 4

    const-string v0, "SplashProxy"

    const-string v1, "onFeedback"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/dj;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/dj;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/dj;->Code()V

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.huawei.hms.pps.action.PPS_SPLASH_FEEDBACK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/w;->Z(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "splash_clickable_type"

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/cg;->Code(I)I

    move-result p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    instance-of p1, p1, Landroid/app/Activity;

    if-nez p1, :cond_3c

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_3c
    iget-object p1, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/content/Context;Landroid/content/Intent;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz p1, :cond_48

    invoke-interface {p1}, Lcom/huawei/hms/ads/fs;->C()V

    :cond_48
    return-void
.end method

.method public onMaterialLoadFailed()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/fs;->Z(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_9
    return-void
.end method

.method public onMaterialLoaded()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->F()V

    :cond_7
    return-void
.end method

.method public onSkipAd(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fs;->Code(II)V

    :cond_7
    return-void
.end method

.method public onStartEasterEggFailed(Landroid/os/Bundle;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/hms/ads/jk;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Landroid/os/Bundle;)V

    return-void
.end method

.method public onTouch(IIJLjava/lang/String;I)Z
    .registers 16

    const-string v0, "SplashProxy"

    const-string v1, "onTouch"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    const/4 v0, 0x0

    if-eqz v2, :cond_25

    iget-object v5, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-class p3, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    new-array p4, v0, [Ljava/lang/Class;

    invoke-static {p5, p3, p4}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    move-object v7, p3

    check-cast v7, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move v3, p1

    move v4, p2

    move v8, p6

    invoke-interface/range {v2 .. v8}, Lcom/huawei/hms/ads/fs;->Code(IILcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)Z

    move-result p1

    return p1

    :cond_25
    return v0
.end method

.method public processWhyEventUnified()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/cg;->n:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v0

    return v0
.end method

.method public removeExSplashBlock()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->p:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;)V

    return-void
.end method

.method public reportEvents(Ljava/lang/String;Landroid/os/Bundle;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_41

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_52

    goto :goto_3e

    :sswitch_13
    const-string v0, "rptSoundBtnEvent"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    goto :goto_3e

    :cond_1c
    const/4 v1, 0x3

    goto :goto_3e

    :sswitch_1e
    const-string v0, "playEnd"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_27

    goto :goto_3e

    :cond_27
    const/4 v1, 0x2

    goto :goto_3e

    :sswitch_29
    const-string v0, "rptImageLoadFailedEvent"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    goto :goto_3e

    :cond_32
    const/4 v1, 0x1

    goto :goto_3e

    :sswitch_34
    const-string v0, "playStart"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3d

    goto :goto_3e

    :cond_3d
    const/4 v1, 0x0

    :goto_3e
    packed-switch v1, :pswitch_data_64

    :goto_41
    return-void

    :pswitch_42
    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/cg;->Code(Landroid/os/Bundle;)V

    return-void

    :pswitch_46
    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/cg;->I(Landroid/os/Bundle;)V

    return-void

    :pswitch_4a
    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/cg;->Z(Landroid/os/Bundle;)V

    return-void

    :pswitch_4e
    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/cg;->V(Landroid/os/Bundle;)V

    return-void

    :sswitch_data_52
    .sparse-switch
        -0x7091d672 -> :sswitch_34
        -0x64f8d82e -> :sswitch_29
        -0x1d6bb6f9 -> :sswitch_1e
        0x34dd2177 -> :sswitch_13
    .end sparse-switch

    :pswitch_data_64
    .packed-switch 0x0
        :pswitch_4e
        :pswitch_4a
        :pswitch_46
        :pswitch_42
    .end packed-switch
.end method

.method public reportShowStartEvent()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->L()V

    :cond_7
    return-void
.end method

.method public toShowSpare(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->V(I)V

    :cond_7
    return-void
.end method

.method public updatePhyShowStart(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/cg;->m:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/fs;->Code(J)V

    :cond_7
    return-void
.end method
