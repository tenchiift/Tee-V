###### Class com.huawei.openalliance.ad.ppskit.sc (com.huawei.openalliance.ad.ppskit.sc)
.class public Lcom/huawei/openalliance/ad/ppskit/sc;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "PPSAppActivatePresenter"


# instance fields
.field private b:Landroid/content/Context;

.field private c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private e:Lcom/huawei/openalliance/ad/ppskit/ys;

.field private f:Z

.field private g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->f:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->b:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->g:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/sc;->b()V

    return-void
.end method

.method private b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->e:Lcom/huawei/openalliance/ad/ppskit/ys;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/ys;->c()V

    :cond_7
    return-void
.end method

.method public a(I)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_5

    goto :goto_75

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->b:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/n;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/n;-><init>()V

    goto :goto_22

    :cond_1d
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/b;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/b;-><init>()V

    :goto_22
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->d:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v1, v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/download/app/h;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :cond_75

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->f:Z

    if-nez v0, :cond_61

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->e:Lcom/huawei/openalliance/ad/ppskit/ys;

    if-eqz v0, :cond_5f

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ax;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ax;-><init>()V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ax;->d(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ax;->e(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->e:Lcom/huawei/openalliance/ad/ppskit/ys;

    const-string v1, "1"

    invoke-interface {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ys;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    :cond_5f
    iput-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->f:Z

    :cond_61
    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.huawei.hms.pps.action.OPEN_IN_ADREWARD"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->b:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->notifyMessage(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    :cond_75
    :goto_75
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ys;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->e:Lcom/huawei/openalliance/ad/ppskit/ys;

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->e:Lcom/huawei/openalliance/ad/ppskit/ys;

    if-eqz v0, :cond_c

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ys;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sc;->e:Lcom/huawei/openalliance/ad/ppskit/ys;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/ys;->c()V

    :cond_c
    return-void
.end method
