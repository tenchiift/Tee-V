###### Class com.huawei.openalliance.ad.ppskit.utils.dj (com.huawei.openalliance.ad.ppskit.utils.dj)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/dj;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final a:Ljava/lang/String; = "TaskWrapper"


# instance fields
.field private b:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dj;->b:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "TaskWrapper"

    const-string v1, "run ex:"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dj;->b:Ljava/lang/Runnable;

    if-eqz v2, :cond_3d

    const/4 v3, 0x0

    :try_start_9
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_f

    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dj;->b:Ljava/lang/Runnable;

    return-void

    :catchall_f
    move-exception v2

    :try_start_10
    const-string v4, "exception in task run"

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x5

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-static {}, Lcom/huawei/hms/app/CoreApplication;->getCoreBaseContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-interface {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/Throwable;)V
    :try_end_25
    .catchall {:try_start_10 .. :try_end_25} :catchall_26

    goto :goto_36

    :catchall_26
    move-exception v2

    :try_start_27
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_36
    .catchall {:try_start_27 .. :try_end_36} :catchall_39

    :goto_36
    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dj;->b:Ljava/lang/Runnable;

    return-void

    :catchall_39
    move-exception v0

    iput-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/dj;->b:Ljava/lang/Runnable;

    throw v0

    :cond_3d
    return-void
.end method
