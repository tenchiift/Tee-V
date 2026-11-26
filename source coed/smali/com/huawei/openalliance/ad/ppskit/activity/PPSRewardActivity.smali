###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;


# static fields
.field private static final a:Ljava/lang/String; = "PPSRewardActivity"

.field private static final b:I = 0xb

.field private static final c:I = 0xc

.field private static final d:I = 0x64

.field private static final e:I = 0x3e8


# instance fields
.field private f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

.field private g:Ljava/lang/Integer;

.field private h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private i:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

.field private j:Ljava/lang/String;

.field private k:Z

.field private l:Ljava/lang/String;

.field private m:Z

.field private n:Z

.field private o:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

.field private p:Ljava/lang/String;

.field private q:I

.field private r:Z

.field private s:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

.field private t:Z

.field private u:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->k:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->m:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->n:Z

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->q:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->r:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->t:Z

    return-void
.end method

.method private a(Ljava/lang/String;)I
    .registers 5

    const/16 v0, 0x5a

    if-eqz p1, :cond_29

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto :goto_29

    :cond_f
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_16

    return v0

    :cond_16
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ltz v1, :cond_29

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x64

    if-gt v1, v2, :cond_29

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_29
    :goto_29
    return v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    return-object p0
.end method

.method private a(I)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1d
    .end annotation

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getWebViewSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0, p1}, Landroid/webkit/WebSettings;->setForceDark(I)V

    :cond_13
    return-void
.end method

.method private a(II)V
    .registers 5

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f13022b

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;I)V

    const v1, 0x7f13022c

    invoke-virtual {p2, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;I)V

    const p1, 0x7f13024b

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private a(III)V
    .registers 7

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.hms.pps.action.PPS_REWARD_STATUS_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "reward_ad_status"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v1, :cond_1e

    const-string v2, "show_id"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_1e
    const/4 v1, 0x6

    if-ne v1, p1, :cond_2b

    const-string p1, "reward_ad_error"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "reward_ad_extra"

    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_2b
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_35

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void

    :cond_35
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->l:Ljava/lang/String;

    const-string p2, "reward_status_receive"

    invoke-static {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$a;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$a;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Landroid/content/res/Configuration;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onConfigurationChanged newConfig.screenWidthDp="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", this.screenWidthDp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->g:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSRewardActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->g:Ljava/lang/Integer;

    if-eqz v0, :cond_2d

    iget v2, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v2, v0, :cond_2c

    goto :goto_2d

    :cond_2c
    return-void

    :cond_2d
    :goto_2d
    const-string v0, "onConfigurationChanged resetButtonWidth()"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget p1, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->g:Ljava/lang/Integer;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->g()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(III)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->j:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->i:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->k:Z

    return p1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)I
    .registers 7

    const-string v0, "PPSRewardActivity"

    const-string v1, "Reward close button input string is "

    :try_start_4
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->i:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->M()J

    move-result-wide v2

    long-to-int v3, v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aO()Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_2f

    const-string v2, "rwdCloseShowTm"

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Ljava/lang/String;)I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_31

    :catchall_2d
    move-exception p1

    goto :goto_3e

    :cond_2f
    const/16 v2, 0x5a

    :goto_31
    mul-int v3, v3, v2

    div-int/lit8 v3, v3, 0x64

    div-int/lit16 v3, v3, 0x3e8

    const/16 p1, 0x1b

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1
    :try_end_3d
    .catchall {:try_start_4 .. :try_end_3d} :catchall_2d

    return p1

    :goto_3e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "get reward close show time exception: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->o:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->k:Z

    return p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onBackPressed()V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->m:Z

    return p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->n:Z

    return p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private h()I
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->i:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->M()J

    move-result-wide v0

    long-to-int v1, v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->j:Ljava/lang/String;

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bf(Ljava/lang/String;)I

    move-result v0

    mul-int v0, v0, v1

    div-int/lit8 v0, v0, 0x64

    div-int/lit16 v0, v0, 0x3e8

    if-gtz v0, :cond_22

    mul-int/lit8 v1, v1, 0x5a

    div-int/lit8 v1, v1, 0x64

    div-int/lit16 v0, v1, 0x3e8

    goto :goto_22

    :catchall_20
    move-exception v0

    goto :goto_29

    :cond_22
    :goto_22
    const/16 v1, 0x1b

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0
    :try_end_28
    .catchall {:try_start_0 .. :try_end_28} :catchall_20

    return v0

    :goto_29
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSRewardActivity"

    const-string v3, "get reward gain time exception: %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->s:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 2

    const v0, 0x7f0d009b

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f0a0a09

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "PPSRewardActivity"

    return-object v0
.end method

.method public b_()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_f
    return-void
.end method

.method public c_()V
    .registers 14

    const-string v0, "unique_id"

    const/4 v1, 0x5

    const/4 v2, 0x1

    :try_start_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "content_id"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "slotid"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "request_id"

    invoke-virtual {v4, v7}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "show_id"

    invoke-virtual {v4, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "custom_data_key"

    invoke-virtual {v4, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "user_id_key"

    invoke-virtual {v4, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "sdk_version"

    invoke-virtual {v4, v11}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->p:Ljava/lang/String;

    const-string v11, "audio_focus_type"

    invoke-virtual {v4, v11, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v11

    iput v11, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->q:I

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v11

    const-string v12, "is_mute"

    invoke-virtual {v11, v12, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v11

    iput-boolean v11, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->r:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v11

    const-string v12, "mobile_data_alert_switch"

    invoke-virtual {v11, v12, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v11

    iput-boolean v11, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->t:Z

    invoke-virtual {v4, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v11

    invoke-virtual {v11, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->u:Ljava/lang/String;

    goto :goto_6c

    :catchall_69
    move-exception v0

    goto/16 :goto_105

    :cond_6c
    :goto_6c
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;

    invoke-direct {v0, p0, v3, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_e0

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->p:Ljava/lang/String;

    invoke-virtual {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->B(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->a(Landroid/content/Intent;)Z

    move-result v4

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->t:Z

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v9}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->J(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v10}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->K(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_bb

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->u:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->s(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    :cond_bb
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->j:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/yv;->a(I)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/yv;->b(I)V

    :cond_e0
    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->l:Ljava/lang/String;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->p:Ljava/lang/String;

    invoke-direct {v0, v5, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->o:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "reward_key_nonwifi_action_play"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->m:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "reward_key_nonwifi_action_download"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->n:Z
    :try_end_104
    .catchall {:try_start_4 .. :try_end_104} :catchall_69

    goto :goto_114

    :goto_105
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->b()Ljava/lang/String;

    move-result-object v3

    const-string v4, "fail to get contentRecord"

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    :goto_114
    :try_start_114
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_129

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v2, "reward ad is null, finish, this should not happen"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    goto/16 :goto_1d4

    :catchall_126
    move-exception v0

    goto/16 :goto_1b9

    :cond_129
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v3, "begin to init reward"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-nez v0, :cond_13d

    const-string v0, "1"

    goto :goto_147

    :cond_13d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->y()Ljava/lang/String;

    move-result-object v0

    :goto_147
    const-string v3, "2"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/app/Activity;I)V

    const v2, 0x7f0a0a09

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setOrientation(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$e;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$e;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;

    invoke-direct {v2, p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$c;

    invoke-direct {v2, p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$c;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->l:Ljava/lang/String;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->p:Ljava/lang/String;

    iget v9, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->q:I

    iget-boolean v10, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->r:Z

    const/4 v8, 0x1

    invoke-virtual/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/String;ZIZ)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppointJs()Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->s:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_1d4

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    if-eqz v2, :cond_1b1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->g:Ljava/lang/Integer;

    :cond_1b1
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V
    :try_end_1b8
    .catchall {:try_start_114 .. :try_end_1b8} :catchall_126

    goto :goto_1d4

    :goto_1b9
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "onCreate ex: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    :cond_1d4
    :goto_1d4
    return-void
.end method

.method public g()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$9;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onBackPressed()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Landroid/app/Activity;)V

    if-nez p1, :cond_6

    return-void

    :cond_6
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget v0, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->b()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "currentNightMode="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x20

    if-ne v1, v0, :cond_2b

    const/4 v0, 0x2

    :goto_27
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(I)V

    goto :goto_2d

    :cond_2b
    const/4 v0, 0x0

    goto :goto_27

    :goto_2d
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1504

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :cond_13
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->n(Landroid/content/Context;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->b()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->c_()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->o()V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$b;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$b;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    invoke-direct {p0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Landroid/content/Context;)V

    return-void
.end method

.method public onDestroy()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onDestroy()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/yv;->f()V

    return-void
.end method

.method public onPause()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 8

    invoke-static {p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string p2, "PPSRewardActivity"

    const-string v3, "requestPermissions, result= %s"

    invoke-static {p2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 p2, 0xb

    if-eq p1, p2, :cond_19

    const/16 v1, 0xc

    if-ne p1, v1, :cond_64

    :cond_19
    array-length v1, p3

    if-le v1, v0, :cond_32

    aget v1, p3, v2

    if-nez v1, :cond_32

    aget p3, p3, v0

    if-nez p3, :cond_32

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->s:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    if-eqz p3, :cond_64

    if-ne p1, p2, :cond_2e

    invoke-virtual {p3, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(ZZ)V

    return-void

    :cond_2e
    invoke-virtual {p3, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(ZZ)V

    return-void

    :cond_32
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt p3, v1, :cond_64

    const-string p3, "android.permission.WRITE_CALENDAR"

    invoke-virtual {p0, p3}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_57

    const-string p3, "android.permission.READ_CALENDAR"

    invoke-virtual {p0, p3}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_49

    goto :goto_57

    :cond_49
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->s:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    if-eqz p3, :cond_64

    if-ne p1, p2, :cond_53

    invoke-virtual {p3, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(ZZ)V

    return-void

    :cond_53
    invoke-virtual {p3, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(ZZ)V

    return-void

    :cond_57
    :goto_57
    if-ne p1, p2, :cond_60

    const p2, 0x7f130228

    :goto_5c
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(II)V

    return-void

    :cond_60
    const p2, 0x7f130229

    goto :goto_5c

    :cond_64
    return-void
.end method

.method public onResume()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onResume()V

    return-void
.end method

.method public onStop()V
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onStop()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->d:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->d:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->g()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->q()V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$3)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p()V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$4)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->j()V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$5)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->g()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->l()V

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$6)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;->CLOSE:Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/RewardEvent;)V

    :cond_1b
    return-void

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x4

    const/4 v2, -0x1

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->d(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$7)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    if-eqz p1, :cond_26

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;->a:I

    const/16 p2, 0xb

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, p2, :cond_1d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(ZZ)V

    return-void

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$7;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(ZZ)V

    :cond_26
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$8)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "package"

    invoke-static {v2, v0, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->startActivity(Landroid/content/Intent;)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    if-eqz p1, :cond_41

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;->a:I

    const/16 p2, 0xb

    const/4 v0, 0x0

    if-ne p1, p2, :cond_38

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    invoke-virtual {p1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(ZZ)V

    return-void

    :cond_38
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    invoke-virtual {p1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(ZZ)V

    :cond_41
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$9)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "PPSRewardActivity"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v1

    if-eqz v1, :cond_48

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v1

    instance-of v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    if-eqz v1, :cond_48

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v1

    if-eqz v1, :cond_48

    const-string v2, "reSetButtonWidth"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setLayoutParamsSkipSizeReset(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_45
    .catchall {:try_start_2 .. :try_end_45} :catchall_46

    return-void

    :catchall_46
    move-exception v1

    goto :goto_49

    :cond_48
    return-void

    :goto_49
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "resetButtonWidth exception: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.a (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$a)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/at;->a()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->getInstance()Lcom/huawei/hag/abilitykit/api/KitSdkManager;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$a;->a:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->initSync(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSRewardActivity"

    const-string v2, "init abilitySDK retCode is %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.b (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$b)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$b;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$b;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mu;->a(Landroid/content/Context;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.c (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$c)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/inter/listeners/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$c;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$c;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    return-void
.end method


# virtual methods
.method public a(J)Z
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$c;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->e(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Z

    move-result p1

    return p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;J)Z
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$c;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Z

    move-result p1

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.d (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$d)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/inter/listeners/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x1

    const/4 v2, -0x1

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    return-void
.end method

.method public a(II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x6

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    return-void
.end method

.method public b()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x2

    const/4 v2, -0x1

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    return-void
.end method

.method public c()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x3

    const/4 v2, -0x1

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    return-void
.end method

.method public d()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x4

    const/4 v2, -0x1

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finishAndRemoveTask()V

    return-void
.end method

.method public e()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->g(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;->e(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$d;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/4 v1, 0x5

    const/4 v2, -0x1

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity.e (com.huawei.openalliance.ad.ppskit.activity.PPSRewardActivity$e)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$e;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$e;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$e;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/16 v1, 0x9

    const/4 v2, -0x1

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    return-void
.end method

.method public b()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity$e;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    const/16 v1, 0x8

    const/4 v2, -0x1

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;III)V

    return-void
.end method
