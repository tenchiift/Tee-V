###### Class com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity (com.huawei.openalliance.ad.ppskit.activity.PPSBaseActivity)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;


# static fields
.field private static final a:Ljava/lang/String; = "PPSBaseActivity"


# instance fields
.field protected x:Landroid/view/ViewGroup;

.field protected y:Lcom/huawei/openalliance/ad/ppskit/aj;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;-><init>()V

    return-void
.end method

.method private g()V
    .registers 4

    const/4 v0, 0x3

    :try_start_1
    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bt;->a(Landroid/content/Context;I)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    new-instance v0, Ld7/j;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/xs;->a(Lcom/huawei/openalliance/ad/ppskit/utils/be;)V

    goto :goto_15

    :catchall_13
    move-exception v0

    goto :goto_2c

    :cond_15
    :goto_15
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->d()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->y:Lcom/huawei/openalliance/ad/ppskit/aj;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->h()V
    :try_end_2b
    .catchall {:try_start_1 .. :try_end_2b} :catchall_13

    return-void

    :goto_2c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "error occurs,"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "PPSBaseActivity"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    return-void
.end method

.method private h()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/view/View;Landroid/app/Activity;)V

    return-void
.end method


# virtual methods
.method public abstract a()V
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 7

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Ljava/lang/String;)Z

    move-result p1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 p2, 0x1

    aput-object v1, v2, p2

    const-string p2, "isCallerAppEnabledPpsService %s %s"

    invoke-static {v0, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p1
.end method

.method public a(Landroid/content/Intent;)Z
    .registers 6

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    if-eqz p1, :cond_18

    const-string v0, "add_flag_activity_new_task"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v2

    const-string v2, "isInHmsTask: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_30
    return p1
.end method

.method public abstract b()Ljava/lang/String;
.end method

.method public b_()V
    .registers 1

    return-void
.end method

.method public c()Ljava/lang/String;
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

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->b()Ljava/lang/String;

    move-result-object v2

    const-string v3, "get caller error:"

    invoke-static {v3, v2, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_39
    return-object v0
.end method

.method public c_()V
    .registers 1

    return-void
.end method

.method public f()V
    .registers 1

    return-void
.end method

.method public n()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->y:Lcom/huawei/openalliance/ad/ppskit/aj;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/s;->a()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    return v0

    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method

.method public o()V
    .registers 7

    const-string v0, "PPSBaseActivity"

    :try_start_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-ge v1, v2, :cond_51

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    invoke-interface {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_51

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_51

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    if-eqz v1, :cond_51

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Landroid/view/View;)I

    move-result v1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_42

    const-string v2, "notchHeight:%s"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v3

    invoke-static {v0, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_42

    :catchall_40
    move-exception v1

    goto :goto_52

    :cond_42
    :goto_42
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->x:Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    invoke-virtual {v2, v4, v1, v5, v3}, Landroid/view/View;->setPadding(IIII)V
    :try_end_51
    .catchall {:try_start_2 .. :try_end_51} :catchall_40

    :cond_51
    return-void

    :goto_52
    const-string v2, "adapterONotch error:"

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->g()V

    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onNewIntent"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->setIntent(Landroid/content/Intent;)V

    :try_start_f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->b_()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->f()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->g()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSBaseActivity;->c_()V
    :try_end_1b
    .catchall {:try_start_f .. :try_end_1b} :catchall_1c

    return-void

    :catchall_1c
    move-exception p1

    const-string v0, "PPSBaseActivity"

    const-string v1, "onNewIntent error occurs,"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
