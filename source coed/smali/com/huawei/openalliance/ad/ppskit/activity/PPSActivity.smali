###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity (com.huawei.openalliance.ad.ppskit.activity.PPSActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/n;
.implements Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$a;,
        Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;,
        Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;
    }
.end annotation


# static fields
.field public static final a:I = 0x3

.field private static final b:Ljava/lang/String; = "PPSActivity"

.field private static final c:I = 0xb

.field private static final d:I = 0xc


# instance fields
.field private A:I

.field private B:I

.field private C:Ljava/lang/String;

.field private D:Ljava/lang/String;

.field private E:Ljava/lang/String;

.field private F:Ljava/lang/String;

.field private G:Z

.field private H:I

.field private I:Lcom/huawei/openalliance/ad/ppskit/lr;

.field private J:Z

.field private K:Z

.field private L:Ljava/lang/String;

.field private M:Ljava/lang/String;

.field private N:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

.field private O:Z

.field private P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

.field private Q:Ljava/lang/String;

.field private R:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

.field private S:J

.field private T:Lcom/huawei/openalliance/ad/ppskit/utils/s;

.field private U:Lcom/huawei/openalliance/ad/ppskit/wh;

.field private V:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

.field private W:Lcom/huawei/openalliance/ad/ppskit/ya;

.field private final e:Lcom/huawei/openalliance/ad/ppskit/sb;

.field private f:Landroid/content/Context;

.field private g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

.field private h:Lcom/huawei/openalliance/ad/ppskit/lk;

.field private i:Landroid/app/ActionBar;

.field private j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private k:Landroid/content/ClipboardManager;

.field private l:Lcom/huawei/openalliance/ad/ppskit/kl;

.field private m:Ljava/lang/Boolean;

.field private n:Landroid/widget/PopupMenu;

.field private o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

.field private p:Ljava/lang/Integer;

.field private q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

.field private r:Landroid/widget/LinearLayout;

.field private s:Landroid/widget/ImageView;

.field private t:Lcom/huawei/openalliance/ad/ppskit/aw;

.field private u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private v:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;

.field private w:Landroid/os/Handler;

.field private z:Lcom/huawei/openalliance/ad/ppskit/utils/bf;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;-><init>()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sb;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sb;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->e:Lcom/huawei/openalliance/ad/ppskit/sb;

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->A:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->B:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->H:I

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/lr;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/lr;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->I:Lcom/huawei/openalliance/ad/ppskit/lr;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->K:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->L:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->M:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->O:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->V:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->W:Lcom/huawei/openalliance/ad/ppskit/ya;

    return-void
.end method

.method private A()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-nez v0, :cond_b

    return v1

    :cond_b
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-eq v0, v2, :cond_1f

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-eq v0, v2, :cond_1f

    const-string v0, "PPSActivity"

    const-string v2, "current app status not support scan animation."

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_1f
    const/4 v0, 0x1

    return v0
.end method

.method private B()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->e:Lcom/huawei/openalliance/ad/ppskit/sb;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sb;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    goto :goto_11

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    :goto_11
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Z)V

    return-void
.end method

.method private C()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->G:Z

    return v0
.end method

.method private D()Z
    .registers 3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_d

    return v1

    :cond_d
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->p(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private E()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private F()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->m:Ljava/lang/Boolean;

    if-nez v0, :cond_13

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->m:Ljava/lang/Boolean;

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->m:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private G()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e()V

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->e()V

    :cond_15
    return-void
.end method

.method private H()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h:Lcom/huawei/openalliance/ad/ppskit/lk;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/lk;->b()V

    :cond_7
    return-void
.end method

.method private I()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->w:Landroid/os/Handler;

    if-eqz v0, :cond_e

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$6;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_e
    return-void
.end method

.method private J()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_2e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-nez v0, :cond_c

    goto :goto_2e

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->A()Ljava/lang/String;

    move-result-object v0

    const-string v2, "4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    const/4 v0, 0x1

    return v0

    :cond_2e
    :goto_2e
    return v1
.end method

.method private K()V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "package"

    invoke-static {v3, v1, v2}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private L()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$9;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

.method private M()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$10;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$10;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private N()Z
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->be()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->e:Lcom/huawei/openalliance/ad/ppskit/sb;

    if-eqz v0, :cond_19

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/sb;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    return v2

    :cond_19
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v3

    const-string v4, "PPSActivity"

    if-nez v3, :cond_3f

    const-string v0, "appInfo is null"

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_3f
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f:Landroid/content/Context;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_57

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a()Z

    move-result v5

    if-eqz v5, :cond_57

    const-string v0, "app not installed, need download"

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_57
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f:Landroid/content/Context;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIntentUri()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9f

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-direct {v3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;-><init>()V

    const-string v4, "app"

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->bg()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->f(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/d;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a()Lcom/huawei/openalliance/ad/ppskit/ul;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/ul;)V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "intentSuccess"

    invoke-virtual {v0, v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    :cond_9f
    return v1
.end method

.method private O()Z
    .registers 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->S:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-gez v4, :cond_f

    const/4 v0, 0x1

    return v0

    :cond_f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->S:J

    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Landroid/widget/LinearLayout;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->r:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->N:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    return-object p1
.end method

.method private a(I)V
    .registers 4
    .annotation build Landroid/annotation/TargetApi;
        value = 0x1d
    .end annotation

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getSettings()Landroid/webkit/WebSettings;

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

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;I)V

    const v1, 0x7f13022c

    invoke-virtual {p2, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;I)V

    const p1, 0x7f13024b

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private a(I[I)V
    .registers 4

    const/16 v0, 0x15

    if-ne p1, v0, :cond_3f

    array-length p1, p2

    if-lez p1, :cond_19

    const/4 p1, 0x0

    aget v0, p2, p1

    if-nez v0, :cond_19

    const/4 v0, 0x1

    aget p2, p2, v0

    if-nez p2, :cond_19

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->T:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    if-eqz p2, :cond_19

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(I)V

    return-void

    :cond_19
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x17

    if-lt p1, p2, :cond_3f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->T:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    if-eqz p1, :cond_3f

    const-string p1, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3b

    const-string p1, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_34

    goto :goto_3b

    :cond_34
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->T:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    const/4 p2, 0x2

    :goto_37
    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/s;->a(I)V

    return-void

    :cond_3b
    :goto_3b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->T:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    const/4 p2, 0x3

    goto :goto_37

    :cond_3f
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 6

    const-string v0, "com.huawei.intelligent"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2d

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->w:Landroid/os/Handler;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->v:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->v:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    :cond_2d
    return-void
.end method

.method private a(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 4

    const-string v0, "accessToken"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->U:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/wh;->a(Ljava/lang/String;)V

    :cond_11
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->U:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/wh;->b(Ljava/lang/String;)V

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

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->p:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->p:Ljava/lang/Integer;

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

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->p:Ljava/lang/Integer;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h()V

    return-void
.end method

.method private a(Landroid/net/Uri;)V
    .registers 7

    const-string v0, "intent data not null, parseApiData"

    const-string v1, "PPSActivity"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v2, 0x1

    :try_start_9
    const-string v3, "cnt"

    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "sig"

    invoke-virtual {p1, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_27

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_27

    invoke-direct {p0, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_27

    :catchall_25
    move-exception p1

    goto :goto_37

    :cond_27
    :goto_27
    const-string p1, "parseApiData finish, isValid: %s"

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v3, v4, v0

    invoke-static {v1, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_36
    .catchall {:try_start_9 .. :try_end_36} :catchall_25

    return-void

    :goto_37
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v0

    const-string p1, "get intent data error: %s"

    invoke-static {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private a(Landroid/view/View;)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    if-nez v0, :cond_49

    new-instance v0, Landroid/widget/PopupMenu;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->g(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    const v2, 0x800005

    invoke-direct {v0, v1, p1, v2}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz p1, :cond_2f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->u()Z

    move-result p1

    if-eqz p1, :cond_2f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    const v1, 0x7f0f0002

    :goto_2b
    invoke-virtual {p1, v1, v0}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    goto :goto_3f

    :cond_2f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    const v1, 0x7f0f0003

    goto :goto_2b

    :goto_3f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$15;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$15;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    :cond_49
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->q()Z

    move-result p1

    if-eqz p1, :cond_62

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const v0, 0x7f0a09f6

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    if-eqz p1, :cond_62

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_62
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n:Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Z)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 9

    if-eqz p1, :cond_c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->D:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSdkVersion(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    :cond_c
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v5, :cond_77

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->V:Lcom/huawei/openalliance/ad/ppskit/constant/dw;

    move-object v2, p0

    move-object v4, p1

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/utils/bg;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;Lcom/huawei/openalliance/ad/ppskit/constant/dw;)V

    iput-object v1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->R:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    iget-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    const-string v0, "HwPPS"

    invoke-virtual {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bd;

    iget-object v1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bd;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const-string v1, "HwLandingPage"

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    iget-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    iget-object v1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v3, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p1, p0, v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->z:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    iget-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    const-string v1, "HwPPSAppoint"

    invoke-virtual {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object p1

    const-string v0, "2"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_60

    iget-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/tf;->D(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_78

    :cond_60
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iget-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    iget-object v1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/s;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;Ljava/lang/String;)V

    iput-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->T:Lcom/huawei/openalliance/ad/ppskit/utils/s;

    iget-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    const-string v1, "HwPPSSystemInfo"

    invoke-virtual {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Ljava/lang/Object;Ljava/lang/String;)V

    return-void

    :cond_77
    move-object v2, p0

    :cond_78
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;)V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setNeedShowDspInfo(Z)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setNeedPerBeforDownload(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAdLandingData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->W:Lcom/huawei/openalliance/ad/ppskit/ya;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppDetailClickListener(Lcom/huawei/openalliance/ad/ppskit/ya;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setDetailViewType(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz p1, :cond_30

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->z()Z

    move-result p1

    if-eqz p1, :cond_30

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/m;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/m;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/ppskit/views/a;)V

    :cond_30
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz p1, :cond_38

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSource(I)V

    :cond_38
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_11

    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_11

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setScrollListener(Landroid/view/View$OnScrollChangeListener;)V

    :cond_11
    :goto_11
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "PPSActivity"

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->t:Lcom/huawei/openalliance/ad/ppskit/aw;

    if-nez v0, :cond_d

    goto :goto_26

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "report Type is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->t:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void

    :cond_26
    :goto_26
    const-string p1, "invalid parameter"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_28

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->e:Lcom/huawei/openalliance/ad/ppskit/sb;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sb;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1d

    const-string p1, "PPSActivity"

    const-string p2, "api verify failed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1d
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J:Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->e:Lcom/huawei/openalliance/ad/ppskit/sb;

    invoke-virtual {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sb;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    :cond_28
    :goto_28
    return-void
.end method

.method private a(Z)V
    .registers 4

    if-eqz p1, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->u(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_16

    const-string p1, "PPSActivity"

    const-string v0, "not allow confirm"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-nez v0, :cond_1b

    goto :goto_59

    :cond_1b
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->h()Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_59

    :cond_22
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->O:Z

    if-nez v0, :cond_59

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v0, v1, :cond_59

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->O:Z

    if-nez p1, :cond_45

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->R:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    if-eqz p1, :cond_45

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bg;->a()Z

    move-result p1

    if-eqz p1, :cond_40

    goto :goto_59

    :cond_40
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->R:Lcom/huawei/openalliance/ad/ppskit/utils/bg;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bg;->a(Z)V

    :cond_45
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->w()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->N:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->setAdPopupData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->N:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->a()V

    const-string p1, "127"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Ljava/lang/String;)V

    :cond_59
    :goto_59
    return-void
.end method

.method private a(ZLandroid/content/Intent;Lcom/huawei/openalliance/ad/ppskit/lr;)V
    .registers 9

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSActivity"

    const-string v4, "parseLinkedAdConfig, isFromApi: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p3, :cond_15

    goto/16 :goto_a6

    :cond_15
    if-nez p1, :cond_6d

    if-eqz p2, :cond_6d

    const-string p1, "linked_custom_linked_video_mode"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-virtual {p2, p1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lr;->b(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p1, :cond_41

    const-string v0, "4"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J()Z

    move-result p1

    if-eqz p1, :cond_41

    :cond_3e
    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/lr;->b(I)V

    :cond_41
    const-string p1, "linked_custom_show_id"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lr;->b(Ljava/lang/String;)V

    const-string p1, "linked_custom_video_progress"

    invoke-virtual {p2, p1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lr;->a(I)V

    const-string p1, "linked_custom_return_ad_direct"

    invoke-virtual {p2, p1, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lr;->a(Z)V

    const-string p1, "linked_custom_mute_state"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_62
    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lr;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lr;->c(Ljava/lang/String;)V

    return-void

    :cond_6d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p1, :cond_a6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->e:Lcom/huawei/openalliance/ad/ppskit/sb;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sb;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;)Z

    move-result p1

    if-eqz p1, :cond_a6

    const-string p1, "api parse linkedVideo"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xa

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lr;->b(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-nez p1, :cond_95

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J()Z

    move-result p1

    if-eqz p1, :cond_98

    :cond_95
    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/lr;->b(I)V

    :cond_98
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->E:Ljava/lang/String;

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lr;->b(Ljava/lang/String;)V

    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/lr;->a(I)V

    invoke-virtual {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/lr;->a(Z)V

    const-string p1, "y"

    goto :goto_62

    :cond_a6
    :goto_a6
    return-void
.end method

.method private a(Landroid/view/MenuItem;)Z
    .registers 4

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x7f0a09f7

    const/4 v1, 0x1

    if-ne p1, v0, :cond_e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u()V

    return v1

    :cond_e
    const v0, 0x7f0a09f3

    if-ne p1, v0, :cond_17

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->s()V

    return v1

    :cond_17
    const v0, 0x7f0a09f4

    if-ne p1, v0, :cond_20

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->r()V

    return v1

    :cond_20
    const v0, 0x7f0a09f5

    if-ne p1, v0, :cond_2b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return v1

    :cond_2b
    const v0, 0x7f0a09f6

    if-ne p1, v0, :cond_34

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->t()V

    return v1

    :cond_34
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Landroid/view/MenuItem;)Z
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    return-object p0
.end method

.method private b(I[I)V
    .registers 7

    const/16 v0, 0xb

    if-eq p1, v0, :cond_8

    const/16 v1, 0xc

    if-ne p1, v1, :cond_55

    :cond_8
    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v1, v3, :cond_23

    aget v1, p2, v2

    if-nez v1, :cond_23

    aget p2, p2, v3

    if-nez p2, :cond_23

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->z:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    if-eqz p2, :cond_55

    if-ne p1, v0, :cond_1f

    invoke-virtual {p2, v3, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(ZZ)V

    return-void

    :cond_1f
    invoke-virtual {p2, v3, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(ZZ)V

    return-void

    :cond_23
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt p2, v1, :cond_55

    const-string p2, "android.permission.WRITE_CALENDAR"

    invoke-virtual {p0, p2}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_48

    const-string p2, "android.permission.READ_CALENDAR"

    invoke-virtual {p0, p2}, Landroid/app/Activity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_3a

    goto :goto_48

    :cond_3a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->z:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    if-eqz p2, :cond_55

    if-ne p1, v0, :cond_44

    invoke-virtual {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(ZZ)V

    return-void

    :cond_44
    invoke-virtual {p2, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(ZZ)V

    return-void

    :cond_48
    :goto_48
    if-ne p1, v0, :cond_51

    const p2, 0x7f130228

    :goto_4d
    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(II)V

    return-void

    :cond_51
    const p2, 0x7f130229

    goto :goto_4d

    :cond_55
    return-void
.end method

.method private b(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->v:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;

    if-eqz v0, :cond_a

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->v:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;

    :cond_a
    return-void
.end method

.method private b(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 10

    const-string v0, "content_id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "sdk_version"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->D:Ljava/lang/String;

    const-string v1, "show_id"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->E:Ljava/lang/String;

    const-string v1, "request_id"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->F:Ljava/lang/String;

    const-string v1, "need_app_download"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->G:Z

    const-string v1, "splash_type"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->H:I

    :cond_35
    const-string v1, "custom_data_key"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->L:Ljava/lang/String;

    const-string v1, "user_id_key"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->M:Ljava/lang/String;

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/constant/ga;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_84

    const-string v1, "contentRecord"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_67

    new-array v3, v4, [Ljava/lang/Object;

    aput-object v1, v3, v2

    const-string v5, "PPSActivity"

    const-string v6, "adcontent from intent:%s"

    invoke-static {v5, v6, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_67
    const-class v3, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-array v2, v2, [Ljava/lang/Class;

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v1, :cond_84

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_84

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    iput-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->K:Z

    :cond_84
    const-string v1, "unique_id"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_96

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->Q:Ljava/lang/String;

    :cond_96
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v1, :cond_a7

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;

    invoke-direct {v1, p0, p2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    :cond_a7
    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->I:Lcom/huawei/openalliance/ad/ppskit/lr;

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(ZLandroid/content/Intent;Lcom/huawei/openalliance/ad/ppskit/lr;)V

    return-void
.end method

.method private b(Z)V
    .registers 3

    if-nez p1, :cond_15

    const-string p1, "PPSActivity"

    const-string v0, "not need app download, hide download area."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->O:Z

    return p1
.end method

.method private b(Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, -0x1

    sparse-switch v1, :sswitch_data_3e

    goto :goto_39

    :sswitch_e
    const-string v1, "130"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    goto :goto_39

    :cond_17
    const/4 v3, 0x3

    goto :goto_39

    :sswitch_19
    const-string v1, "129"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    goto :goto_39

    :cond_22
    const/4 v3, 0x2

    goto :goto_39

    :sswitch_24
    const-string v1, "128"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    goto :goto_39

    :cond_2d
    const/4 v3, 0x1

    goto :goto_39

    :sswitch_2f
    const-string v1, "127"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_38

    goto :goto_39

    :cond_38
    const/4 v3, 0x0

    :goto_39
    packed-switch v3, :pswitch_data_50

    return v0

    :pswitch_3d
    return v2

    :sswitch_data_3e
    .sparse-switch
        0xbe36 -> :sswitch_2f
        0xbe37 -> :sswitch_24
        0xbe38 -> :sswitch_19
        0xbe4e -> :sswitch_e
    .end sparse-switch

    :pswitch_data_50
    .packed-switch 0x0
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
        :pswitch_3d
    .end packed-switch
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->N:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->O()Z

    move-result p0

    return p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->y()Z

    move-result p0

    return p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/sb;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->e:Lcom/huawei/openalliance/ad/ppskit/sb;

    return-object p0
.end method

.method private i()Z
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->c()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_10

    :cond_e
    const/4 v0, 0x0

    return v0

    :cond_10
    :goto_10
    const/4 v0, 0x1

    return v0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    return-object p0
.end method

.method private j()V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/wh;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->U:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/wh;->a()V

    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    return-object p0
.end method

.method private k()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->U:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-virtual {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/wh;->a(Lcom/huawei/openalliance/ad/ppskit/n;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    return-object p0
.end method

.method private l()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->m()Z

    move-result v0

    if-eqz v0, :cond_40

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "auto download app"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_36

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->D:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSdkVersion(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v1, v0, :cond_35

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSource(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->P:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_35
    return-void

    :cond_36
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "there is no download button"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_40
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "do not auto download app"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/kl;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-object p0
.end method

.method private m()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_1c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v1, :cond_1c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->Z()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->e(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->I()V

    return-void
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->z:Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    return-object p0
.end method

.method private p()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i:Landroid/app/ActionBar;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->L()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_16

    const v1, 0x7f130245

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_18

    :cond_16
    const-string v1, " "

    :goto_18
    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$14;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$14;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i:Landroid/app/ActionBar;

    const/4 v4, 0x0

    invoke-interface {v1, v3, v2, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/al;->a(Landroid/app/ActionBar;ZLandroid/graphics/drawable/Drawable;Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic p(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->K()V

    return-void
.end method

.method private q()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_14

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v1, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ab()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method private r()V
    .registers 5

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    return-void

    :catchall_39
    move-exception v0

    const-string v1, "PPSActivity"

    const-string v2, "openLinkInBrowser "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private s()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v0

    const-string v1, "text"

    invoke-static {v1, v0}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->k:Landroid/content/ClipboardManager;

    if-eqz v1, :cond_22

    invoke-virtual {v1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f13027a

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_22
    return-void
.end method

.method private t()V
    .registers 5

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ab()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const v1, 0x10008000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_38
    .catchall {:try_start_0 .. :try_end_38} :catchall_39

    return-void

    :catchall_39
    move-exception v0

    const-string v1, "PPSActivity"

    const-string v2, "openPrivacyPolicyInBrowser "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private u()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h()V

    :cond_7
    return-void
.end method

.method private v()V
    .registers 12

    :try_start_0
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ll;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->I:Lcom/huawei/openalliance/ad/ppskit/lr;

    invoke-direct {v1, p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ll;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/lr;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i:Landroid/app/ActionBar;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->F()Z

    move-result v9

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ll;->T()Z

    move-result v10
    :try_end_1c
    .catchall {:try_start_0 .. :try_end_1c} :catchall_5c

    move-object v8, p0

    move-object v5, p0

    :try_start_1e
    invoke-direct/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;-><init>(Landroid/content/Context;Landroid/app/ActionBar;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;ZZ)V

    iput-object v4, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->k()V

    iget-object v2, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h()V

    iget-object v2, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/lk;

    iget-object v3, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {v2, v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lk;-><init>(Lcom/huawei/openalliance/ad/ppskit/lm;Lcom/huawei/openalliance/ad/ppskit/nz;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object v2, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h:Lcom/huawei/openalliance/ad/ppskit/lk;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/lk;->a()Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a09da

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-boolean v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->K:Z

    if-eqz v0, :cond_65

    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/uv;

    iget-object v2, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/uv;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setPPSWebEventCallback(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;)V
    :try_end_59
    .catchall {:try_start_1e .. :try_end_59} :catchall_5a

    goto :goto_65

    :catchall_5a
    move-exception v0

    goto :goto_5e

    :catchall_5c
    move-exception v0

    move-object v5, p0

    :goto_5e
    const-string v1, "PPSActivity"

    const-string v2, "init webview failed "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_65
    :goto_65
    const v0, 0x7f0a09d6

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    iput-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    const v0, 0x7f0a09d8

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    iput-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    const v0, 0x7f0a0090

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->r:Landroid/widget/LinearLayout;

    const v0, 0x7f0a008f

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->s:Landroid/widget/ImageView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$16;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$16;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ctrlSwitchs:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->B()V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_d6

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    if-eqz v1, :cond_cf

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->screenWidthDp:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->p:Ljava/lang/Integer;

    :cond_cf
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_d6
    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    iget-object v1, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setAdLandingPageData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$17;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$17;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setOnShowCloseCallBck(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$b;)V

    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    if-eqz v0, :cond_105

    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    iget-object v1, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setCallerPackageName(Ljava/lang/String;)V

    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    iget-object v1, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->D:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSdkVersion(Ljava/lang/String;)V

    :cond_105
    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    if-eqz v0, :cond_119

    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o:Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->q:Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_119
    return-void
.end method

.method private w()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->N:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    if-nez v0, :cond_22

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->N:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->setPopUpClickListener(Lcom/huawei/openalliance/ad/ppskit/yu;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->N:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->getDialog()Landroid/app/AlertDialog;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$19;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$19;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    :cond_22
    return-void
.end method

.method private x()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->z(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-string v4, "PPSActivity"

    if-eq v0, v1, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->z(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v0, "no need popup strategy %s."

    invoke-static {v4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_29
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_94

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_36

    goto :goto_94

    :cond_36
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->m()Z

    move-result v0

    if-eqz v0, :cond_42

    const-string v0, "no need popup auto download."

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_42
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_64

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_64

    const-string v0, "landing type no need pop."

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_64
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->F()J

    move-result-wide v0

    const-wide/16 v5, 0x0

    cmp-long v7, v0, v5

    if-gez v7, :cond_7e

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v0, "delay time error:%s"

    invoke-static {v4, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_7e
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v5, v3, v2

    const-string v2, "show app download dialog start delayTime %s"

    invoke-static {v4, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$a;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V

    return-void

    :cond_94
    :goto_94
    const-string v0, "app or pageType para error."

    invoke-static {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private y()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->A()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->v(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method private z()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->A()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->w(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public a()V
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_f

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V

    const/16 v0, 0xe

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/app/Activity;I)V

    :cond_f
    const v0, 0x7f0d0192

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    const v0, 0x7f0a09d9

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    return-void
.end method

.method public a(Landroid/webkit/WebViewClient;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setVmallWebViewClient(Landroid/webkit/WebViewClient;)V

    :cond_7
    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "PPSActivity"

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

.method public c()Ljava/lang/String;
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public c_()V
    .registers 8

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f:Landroid/content/Context;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_8
    invoke-virtual {p0}, Landroid/app/Activity;->getActionBar()Landroid/app/ActionBar;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i:Landroid/app/ActionBar;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_1b

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Landroid/net/Uri;)V

    :cond_1b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->c()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Landroid/content/Intent;Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J:Z

    if-nez v4, :cond_32

    const-string v4, "is_auto_download"

    invoke-virtual {v2, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Landroid/content/Intent;Ljava/lang/String;)V

    goto :goto_79

    :cond_32
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->L()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->M()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->N()Z

    move-result v3

    if-eqz v3, :cond_49

    const-string v2, "PPSActivity"

    const-string v3, "open true"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void

    :cond_49
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/tf;->e(Ljava/lang/String;)Z

    move-result v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->E:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->F:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v3

    if-eqz v3, :cond_6f

    const/4 v3, 0x1

    goto :goto_70

    :cond_6f
    const/4 v3, 0x0

    :goto_70
    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->G:Z

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J:Z

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->I:Lcom/huawei/openalliance/ad/ppskit/lr;

    invoke-direct {p0, v3, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(ZLandroid/content/Intent;Lcom/huawei/openalliance/ad/ppskit/lr;)V

    :goto_79
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v3, :cond_cf

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Z)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->D:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->B(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->E:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->F:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->L:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->J(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->M:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->K(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->a(Landroid/content/Intent;)Z

    move-result v2

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    if-eqz v2, :cond_cf

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->Q:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->s(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    :try_end_c5
    .catchall {:try_start_8 .. :try_end_c5} :catchall_c6

    goto :goto_cf

    :catchall_c6
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v2

    const-string v3, "fail to get contentRecord"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_cf
    :goto_cf
    :try_start_cf
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v2, :cond_e3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v2, "content record null, don\'t show ad detail web page"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    goto/16 :goto_184

    :catchall_e1
    move-exception v0

    goto :goto_148

    :cond_e3
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->l:Lcom/huawei/openalliance/ad/ppskit/kl;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->t:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->D:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i:Landroid/app/ActionBar;

    if-eqz v2, :cond_109

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i()Z

    move-result v2

    if-eqz v2, :cond_109

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->p()V

    goto :goto_112

    :cond_109
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i:Landroid/app/ActionBar;

    if-eqz v2, :cond_112

    invoke-virtual {v2}, Landroid/app/ActionBar;->hide()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i:Landroid/app/ActionBar;

    :cond_112
    :goto_112
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->k:Landroid/content/ClipboardManager;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->v()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->l()V

    invoke-direct {p0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->t:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->J:Z

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    if-eqz v0, :cond_144

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    const/4 v2, 0x7

    if-ne v0, v2, :cond_144

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->setRealOpenTime(J)V

    :cond_144
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->x()V
    :try_end_147
    .catchall {:try_start_cf .. :try_end_147} :catchall_e1

    goto :goto_160

    :goto_148
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "oncreate ex: "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    :goto_160
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a()Z

    move-result v0

    if-eqz v0, :cond_184

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_184

    const-string v2, "3"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_184

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f1302b4

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_184
    :goto_184
    return-void
.end method

.method public f()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method public g()V
    .registers 3

    const-string v0, "PPSActivity"

    const-string v1, "onClose"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finishAndRemoveTask()V

    return-void
.end method

.method public h()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$11;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$11;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->u(Landroid/content/Context;)Z

    move-result v0

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    iget v1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "currentNightMode="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PPSActivity"

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x20

    if-eq v2, v1, :cond_31

    if-eqz v0, :cond_2c

    goto :goto_31

    :cond_2c
    const/4 v0, 0x0

    :goto_2d
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(I)V

    goto :goto_33

    :cond_31
    :goto_31
    const/4 v0, 0x2

    goto :goto_2d

    :goto_33
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->E()Z

    move-result v0

    if-eqz v0, :cond_c

    const v0, 0x7f140191

    invoke-virtual {p0, v0}, Landroid/content/Context;->setTheme(I)V

    :cond_c
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->n(Landroid/content/Context;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v0, "PPSActivity"

    const-string v1, "onCreate"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j()V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->c_()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v1, :cond_6

    return v0

    :cond_6
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->u:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->u()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-virtual {p0}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v1

    const v2, 0x7f0f0002

    invoke-virtual {v1, v2, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    goto :goto_27

    :catchall_1b
    move-exception p1

    goto :goto_48

    :cond_1d
    invoke-virtual {p0}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v1

    const v2, 0x7f0f0003

    invoke-virtual {v1, v2, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    :goto_27
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->q()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3a

    const v1, 0x7f0a09f6

    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    if-eqz p1, :cond_3a

    invoke-interface {p1, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_3a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->F()Z

    move-result p1

    if-eqz p1, :cond_47

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->E()Z

    move-result p1
    :try_end_44
    .catchall {:try_start_1 .. :try_end_44} :catchall_1b

    if-nez p1, :cond_47

    return v2

    :cond_47
    return v0

    :goto_48
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v1

    const-string v2, "onCreateOptionsMenu ex: "

    invoke-static {v2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method public onDestroy()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSActivity"

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onDestroy()V

    :try_start_10
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->H()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->G()V

    invoke-direct {p0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Landroid/content/Context;)V
    :try_end_19
    .catchall {:try_start_10 .. :try_end_19} :catchall_1a

    goto :goto_24

    :catchall_1a
    move-exception v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v1

    const-string v2, "onDestroy ex: "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->U:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/wh;->d()V

    return-void
.end method

.method public onMenuBtnClick(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Landroid/view/View;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 4

    :try_start_0
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Landroid/view/MenuItem;)Z

    move-result p1
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_5

    return p1

    :catchall_5
    move-exception p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onOptionsItemSelected ex: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public onPause()V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSActivity"

    const-string v1, "onPause"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onPause()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_45

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_45

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.hms.pps.action.AD_DETAIL_CLOSED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_45

    :cond_3a
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    const-string v3, "linked_landing_status_receive"

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    :cond_45
    :goto_45
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h:Lcom/huawei/openalliance/ad/ppskit/lk;

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/lk;->c()V

    :cond_4c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->U:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/wh;->c()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .registers 6

    invoke-static {p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "PPSActivity"

    const-string v1, "requestPermissions, result= %s"

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(I[I)V

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(I[I)V

    return-void
.end method

.method public onResume()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSActivity"

    const-string v1, "onResume"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onResume()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h:Lcom/huawei/openalliance/ad/ppskit/lk;

    if-eqz v0, :cond_1f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/lk;->d()V

    :cond_1f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->U:Lcom/huawei/openalliance/ad/ppskit/wh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/wh;->b()V

    return-void
.end method

.method public onStop()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const-string v1, "PPSActivity"

    if-eqz v0, :cond_d

    const-string v0, "onStop"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onStop()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->H:I

    if-ne v0, v2, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->C:Ljava/lang/String;

    const-string v2, "com.huawei.hms.ads.EXSPLASH_DISMISS"

    invoke-static {v0, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/am;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->D()Z

    move-result v0

    if-eqz v0, :cond_32

    const-string v0, "checkFinish true"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    :cond_32
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/constant/dw;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(I)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass1.RunnableC01471 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass1.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$2;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$2;->a:I

    const/16 v1, 0x64

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1$2;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)V

    :cond_e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$10)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$10;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$10;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$10;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$10;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->l(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->k(Ljava/lang/String;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/te;->b(J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass11 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$11)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$11;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v0, "PPSActivity"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$11;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    move-result-object v1

    if-eqz v1, :cond_36

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$11;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_36

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$11;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v1

    if-eqz v1, :cond_36

    const-string v2, "reSetButtonWidth"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x1

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setLayoutParamsSkipSizeReset(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_33
    .catchall {:try_start_2 .. :try_end_33} :catchall_34

    return-void

    :catchall_34
    move-exception v1

    goto :goto_37

    :cond_36
    return-void

    :goto_37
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

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass12 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$12)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ya;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/xz;)V
    .registers 7

    const-string v0, "PPSActivity"

    if-eqz p1, :cond_2a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->e()Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_2a

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->e()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const-string p1, "click action: %d"

    invoke-static {v0, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eq v1, v2, :cond_21

    return-void

    :cond_21
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_2a
    :goto_2a
    const-string p1, "click action invalid"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass12.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$12$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$12;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass13 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$13)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;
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

.field final synthetic c:Landroid/content/Intent;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->d:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->c:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->d:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->c:Landroid/content/Intent;

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$13;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass14 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$14)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$14;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$14;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$14;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass15 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$15)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$15;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/PopupMenu$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$15;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$15;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass16 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$16)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$16;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$16;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string p1, "PPSActivity"

    const-string v0, "onClose"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$16;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finishAndRemoveTask()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass17 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$17)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$17;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$17;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Z)V
    .registers 3

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$17;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$17;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    const/16 v0, 0x8

    goto :goto_9
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass18 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$18)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yu;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const-string v1, "128"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setSource(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)Z

    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const-string v1, "129"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->c(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$18;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)Z

    return-void
.end method

.method public c()V
    .registers 1

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass19 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$19)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$19;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$19;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$19;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$19;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardPopUpView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$19;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    const-string v0, "130"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$2)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnScrollChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollChange(Landroid/view/View;IIII)V
    .registers 6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->d(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Z

    move-result p1

    if-nez p1, :cond_63

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->e(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_63

    :cond_11
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    move-result-object p1

    if-eqz p1, :cond_3a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/sb;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sb;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-eqz p1, :cond_3a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->f(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSExpandButtonDetailView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d()V

    :cond_3a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object p1

    if-eqz p1, :cond_63

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->i(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/sb;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->g(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Landroid/content/Context;

    move-result-object p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sb;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-nez p1, :cond_63

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$2;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->j(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->d()V

    :cond_63
    :goto_63
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$3)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->k(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$3;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->k(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f()V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$4)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->k(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$4;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->k(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->g()V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$5)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$5;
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
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Boolean;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->m(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$5;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->l(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->A(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$5;->a()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$6)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "PPSActivity"

    const-string v1, "finishSelfDelayed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$6;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$7)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    if-eqz p1, :cond_26

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;->a:I

    const/16 p2, 0xb

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, p2, :cond_1d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(ZZ)V

    return-void

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$7;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    invoke-virtual {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(ZZ)V

    :cond_26
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$8)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->p(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    if-eqz p1, :cond_2a

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;->a:I

    const/16 p2, 0xb

    const/4 v0, 0x0

    if-ne p1, p2, :cond_21

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    invoke-virtual {p1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->a(ZZ)V

    return-void

    :cond_21
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$8;->b:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->o(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/utils/bf;

    move-result-object p1

    invoke-virtual {p1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bf;->b(ZZ)V

    :cond_2a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$9)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_5
    const-string v1, "caller_package_name"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->l(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "slotid"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->h(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$9;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object v1

    const-string v2, "apiReqConfig"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v0, v3, v3}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_2f
    .catchall {:try_start_5 .. :try_end_2f} :catchall_30

    return-void

    :catchall_30
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSActivity"

    const-string v2, "updateConfig error: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.a (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$a)
.class Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$a;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    if-nez v0, :cond_b

    return-void

    :cond_b
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.b (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$b)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# static fields
.field private static final b:Ljava/lang/String; = "reason"

.field private static final c:Ljava/lang/String; = "homekey"

.field private static final d:Ljava/lang/String; = "recentapps"


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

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

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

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

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object p1

    const-string p2, "closedialog SYSTEM_HOME_KEY"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_42
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->n(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;)V

    return-void

    :catchall_48
    move-exception p1

    goto :goto_5f

    :cond_4a
    const-string p2, "recentapps"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object p1

    const-string p2, "closedialog SYSTEM_RECENT_APPS"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5d
    .catchall {:try_start_0 .. :try_end_5d} :catchall_48

    goto :goto_42

    :cond_5e
    return-void

    :goto_5f
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$b;->a:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;->b()Ljava/lang/String;

    move-result-object p2

    const-string v0, "onReceive ex: "

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.PPSActivity.c (com.huawei.openalliance.ad.ppskit.activity.PPSActivity$c)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a(Z)V
.end method
