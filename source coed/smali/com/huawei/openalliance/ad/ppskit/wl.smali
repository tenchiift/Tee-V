###### Class com.huawei.openalliance.ad.ppskit.wl (com.huawei.openalliance.ad.ppskit.wl)
.class public Lcom/huawei/openalliance/ad/ppskit/wl;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "UserDetectService"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 3

    :try_start_0
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cv;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/wm;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/wm;->a()V
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    :cond_d
    return-void

    :catchall_e
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "UserDetectService"

    const-string v1, "release user detect ex: %s "

    invoke-static {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    const-string v0, "UserDetectService"

    :try_start_2
    const-string v1, "Init user detect, target app: %s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/wm;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_2 .. :try_end_14} :catchall_15

    return-void

    :catchall_15
    move-exception p0

    const-string p1, "Init user detect encounter "

    invoke-static {p1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "UserDetectService"

    const-string v2, "getRiskToken callerPkg: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_15

    return-object v2

    :cond_15
    :try_start_15
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/wm;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/wm;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wm;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_1e

    return-object p0

    :catchall_1e
    move-exception p0

    const-string p1, "UserDetectService getRiskToken encounter "

    invoke-static {p1, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v2
.end method
