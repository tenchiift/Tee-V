###### Class com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity (com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ys;


# static fields
.field private static final d:I = 0x1


# instance fields
.field protected a:Landroid/view/ViewGroup;

.field private b:I

.field private c:I

.field private e:Landroid/view/View;

.field private f:Landroid/view/View;

.field private g:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;

.field private h:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;

.field private i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private j:Ljava/lang/String;

.field private k:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

.field private l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private m:Lcom/huawei/openalliance/ad/ppskit/ay;

.field private n:Ljava/lang/String;

.field private o:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;

.field private p:Landroid/os/Handler;

.field private q:Z

.field private r:I

.field private s:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->l:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->q:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->s:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->r:I

    return p0
.end method

.method private a(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(Landroid/content/Context;)V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->p:Landroid/os/Handler;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->o:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->o:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private a(Landroid/content/Intent;)V
    .registers 6

    if-nez p1, :cond_f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "intent is null"

    :goto_8
    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void

    :cond_f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->d()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->y(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/app/Activity;I)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a(I)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->m:Lcom/huawei/openalliance/ad/ppskit/ay;

    const-string v0, "contentRecord"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v0, "unique_id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->j:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->t(Ljava/lang/String;)V

    :cond_50
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p1, :cond_bd

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p1

    if-nez p1, :cond_5b

    goto :goto_bd

    :cond_5b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bv(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->q()I

    move-result p1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(I)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_7d

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->r:I

    goto :goto_88

    :cond_7d
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(I)Z

    move-result v0

    if-eqz v0, :cond_86

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->r:I

    goto :goto_88

    :cond_86
    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->r:I

    :goto_88
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->r:I

    if-eq p1, v3, :cond_94

    const/4 v0, 0x2

    if-eq p1, v0, :cond_90

    goto :goto_97

    :cond_90
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->f()V

    goto :goto_97

    :cond_94
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->e()V

    :goto_97
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ax;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/ax;-><init>()V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->r:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ax;->d(Ljava/lang/String;)V

    const-string v0, "5"

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->q:Z

    if-eqz v0, :cond_b9

    const-string v0, "4"

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->q:Z

    :cond_b9
    invoke-direct {p0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a(Landroid/content/Context;)V

    return-void

    :cond_bd
    :goto_bd
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "contentRecord or appInfo is null"

    goto/16 :goto_8
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    return-object p0
.end method

.method private b(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->o:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;

    if-eqz v0, :cond_a

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->o:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;

    :cond_a
    return-void
.end method

.method private b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V
    .registers 6

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "report event in HMS"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/an;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->m:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->n:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1, v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    return-void
.end method

.method private b(I)Z
    .registers 4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_9

    const/4 v1, 0x2

    if-ne p1, v1, :cond_7

    goto :goto_9

    :cond_7
    const/4 p1, 0x0

    return p1

    :cond_9
    :goto_9
    return v0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i()V

    return-void
.end method

.method private e()V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "initView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->g()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->h()V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->e:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->j:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;->setOnCloseListener(Lcom/huawei/openalliance/ad/ppskit/ys;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b:I

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->c:I

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;->a(II)V

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->f:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->l:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->e:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->l:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->l:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->f:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v0, 0x7f0a0a1d

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/v;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->l:Ljava/util/List;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/v;-><init>(Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setAdapter(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setCurrentItem(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->s:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->a(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;->a()V

    return-void
.end method

.method private f()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "initOptimizeView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->g()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->h()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->j:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;->setOnCloseListener(Lcom/huawei/openalliance/ad/ppskit/ys;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->l:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v0, 0x7f0a0a1d

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/v;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->l:Ljava/util/List;

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/v;-><init>(Ljava/util/List;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setAdapter(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setCurrentItem(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;->a()V

    return-void
.end method

.method private g()V
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->l:Ljava/util/List;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->k:Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    if-eqz v1, :cond_13

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/download/v;

    invoke-direct {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/v;-><init>(Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->setAdapter(Lcom/huawei/openalliance/ad/ppskit/views/viewpager/e;)V

    :cond_13
    return-void
.end method

.method private h()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a:Landroid/view/ViewGroup;

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/view/View;Landroid/app/Activity;)V

    return-void
.end method

.method private i()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->p:Landroid/os/Handler;

    if-eqz v0, :cond_e

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_e
    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "PPSFullScreenNotifyActivity"

    return-object v0
.end method

.method public a(I)V
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->n(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->m(Landroid/content/Context;)I

    move-result v1

    if-eqz p1, :cond_2e

    const/16 v2, 0x8

    if-ne p1, v2, :cond_f

    goto :goto_2e

    :cond_f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1c

    :goto_15
    mul-int/lit8 p1, v1, 0x2

    div-int/lit8 p1, p1, 0x3

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b:I

    goto :goto_2b

    :cond_1c
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_29

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_29

    goto :goto_15

    :cond_29
    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b:I

    :goto_2b
    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->c:I

    return-void

    :cond_2e
    :goto_2e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3b

    :goto_34
    mul-int/lit8 p1, v0, 0x2

    div-int/lit8 p1, p1, 0x3

    :goto_38
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b:I

    goto :goto_4b

    :cond_3b
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->m(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_48

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->n(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_48

    goto :goto_34

    :cond_48
    div-int/lit8 p1, v0, 0x2

    goto :goto_38

    :goto_4b
    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->c:I

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    return-void
.end method

.method public b()V
    .registers 3

    const v0, 0x7f0d0096

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f0a09d2

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a:Landroid/view/ViewGroup;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyView;

    const/16 v1, 0x8

    if-eqz v0, :cond_9

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->h:Lcom/huawei/openalliance/ad/ppskit/views/PPSFullScreenNotifyOptimizeView;

    if-eqz v0, :cond_10

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_10
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getCallingPackage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    :cond_e
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/ic;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;

    move-result-object v1

    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/GlobalShareData;->c()Ljava/lang/String;

    move-result-object v0

    :cond_1e
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_39

    :try_start_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "caller_package_name"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_2e
    .catchall {:try_start_24 .. :try_end_2e} :catchall_2f

    return-object v0

    :catchall_2f
    move-exception v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "get caller error:"

    invoke-static {v3, v2, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_39
    return-object v0
.end method

.method public onBackPressed()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->i:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->bA(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const/4 v3, 0x1

    aput-object v0, v4, v3

    const-string v0, "onBackPressed dialogDismiss: %S; pkgName: %s"

    invoke-static {v2, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v1, :cond_29

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onBackPressed()V

    :cond_29
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    const/4 v0, 0x3

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bt;->a(Landroid/content/Context;I)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->d()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->n:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    :try_start_1a
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a(Landroid/content/Intent;)V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_1e

    return-void

    :catchall_1e
    move-exception p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "init error when create:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onDestroy()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onDestroy()V

    invoke-direct {p0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(Landroid/content/Context;)V

    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onNewIntent"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onNewIntent(Landroid/content/Intent;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->q:Z

    :try_start_f
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a(Landroid/content/Intent;)V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_13

    return-void

    :catchall_13
    move-exception p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "init error when create:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)I

    move-result p1

    const/4 v0, 0x1

    if-ne v0, p1, :cond_25

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ax;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/ax;-><init>()V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ax;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    const-string v1, "2"

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->c()V

    :cond_25
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/viewpager/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 2

    return-void
.end method

.method public a(IFI)V
    .registers 4

    return-void
.end method

.method public b(I)V
    .registers 6

    if-nez p1, :cond_42

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)Lcom/huawei/openalliance/ad/ppskit/views/viewpager/WrapContentHeightGalleryView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/viewpager/PPSGalleryView;->getCurrentItem()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_42

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onPageScrollStateChanged, state = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ax;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/ax;-><init>()V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ax;->d(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    const-string v1, "3"

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->c()V

    :cond_42
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity$3)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity.a (com.huawei.openalliance.ad.ppskit.activity.PPSFullScreenNotifyActivity$a)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# static fields
.field private static final b:Ljava/lang/String; = "reason"

.field private static final c:Ljava/lang/String; = "homekey"

.field private static final d:Ljava/lang/String; = "recentapps"


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5e

    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5e

    const-string p1, "reason"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object p2

    const-string v0, "systemReason:%s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_5e

    const-string p2, "homekey"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_4a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "closedialog SYSTEM_HOME_KEY"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_42
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;)V

    return-void

    :catchall_48
    move-exception p1

    goto :goto_5f

    :cond_4a
    const-string p2, "recentapps"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object p1

    const-string p2, "closedialog SYSTEM_RECENT_APPS"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5d
    .catchall {:try_start_0 .. :try_end_5d} :catchall_48

    goto :goto_42

    :cond_5e
    return-void

    :goto_5f
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity$a;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSFullScreenNotifyActivity;->a()Ljava/lang/String;

    move-result-object p2

    const-string v0, "onReceive ex: "

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
