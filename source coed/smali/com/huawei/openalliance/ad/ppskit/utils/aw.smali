###### Class com.huawei.openalliance.ad.ppskit.utils.aw (com.huawei.openalliance.ad.ppskit.utils.aw)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/aw;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HarmonyUtils"

.field private static final b:I = 0x100000


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Z
    .registers 2

    :try_start_0
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xf;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/xf;-><init>()V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xf;->a()Z

    move-result v0
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return v0

    :catchall_a
    const-string v0, "HarmonyUtils"

    const-string v1, "AZ connect support: false"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private static a(I)Z
    .registers 2

    const/high16 v0, 0x100000

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Ljava/lang/String;)Z
    .registers 8

    const-string v0, "openHarmonyApp intent"

    const-string v1, "HarmonyUtils"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p1, :cond_b

    return v0

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->B()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3e

    :try_start_15
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->B()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    new-instance v4, Landroid/content/ComponentName;

    invoke-direct {v4, p2, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    instance-of v2, p0, Landroid/app/Activity;

    if-nez v2, :cond_2f

    const/high16 v2, 0x10000000

    invoke-virtual {v3, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_2f
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/xf;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/xf;-><init>()V

    invoke-virtual {v2, p0, v3}, Lcom/huawei/openalliance/ad/ppskit/xf;->a(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_37
    .catchall {:try_start_15 .. :try_end_37} :catchall_39

    const/4 v0, 0x1

    goto :goto_3e

    :catchall_39
    const-string v2, "handle harmony intent url fail"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3e
    :goto_3e
    if-nez v0, :cond_53

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIntentUri()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_53

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIntentUri()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_53
    return v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_c

    return v0

    :cond_c
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/xf;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/xf;-><init>()V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/xf;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p0
    :try_end_19
    .catchall {:try_start_0 .. :try_end_19} :catchall_1c

    if-nez p0, :cond_23

    return v0

    :catchall_1c
    const-string p0, "HarmonyUtils"

    const-string p1, "check app installed fail"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_23
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    :try_start_0
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xf;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/xf;-><init>()V

    invoke-virtual {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/xf;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_a

    const/4 p0, 0x1

    return p0

    :catchall_a
    move-exception p0

    const-string p1, "HarmonyUtils"

    const-string p2, "handle harmony intent url fail: "

    invoke-static {p2, p1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)Z
    .registers 2

    if-eqz p0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->aa()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ac()Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static b()Ljava/lang/String;
    .registers 1

    const-string v0, "harmonyos,android"

    return-object v0
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 8

    const-string v0, "open harmony app main page"

    const-string v1, "HarmonyUtils"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_8
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->k(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_d

    goto :goto_13

    :catchall_d
    const-string v2, "open app main page fail"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    :goto_13
    const/4 v3, 0x1

    if-eqz v2, :cond_17

    return v3

    :cond_17
    :try_start_17
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/xf;

    invoke-direct {v4}, Lcom/huawei/openalliance/ad/ppskit/xf;-><init>()V

    invoke-virtual {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/xf;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_39

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    instance-of v0, p0, Landroid/app/Activity;

    if-nez v0, :cond_35

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_35
    invoke-virtual {v4, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/xf;->a(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_38
    .catchall {:try_start_17 .. :try_end_38} :catchall_3b

    const/4 v0, 0x1

    :cond_39
    move v2, v0

    goto :goto_40

    :catchall_3b
    const-string p0, "open harmony app main page fail"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_40
    return v2
.end method

.method public static c()Z
    .registers 4

    const-string v0, "hw_sc.build.os.enable"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_19

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "HarmonyUtils"

    const-string v3, "hmftype: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_19
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->j(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/xg;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/xg;-><init>()V

    invoke-virtual {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/xg;->a(Landroid/content/pm/ApplicationInfo;Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->a(I)Z

    move-result p0
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_1e

    return p0

    :catchall_1e
    const-string p0, "HarmonyUtils"

    const-string p1, "isHarmonyApp exception"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method

.method public static d()Ljava/lang/Integer;
    .registers 4

    const-string v0, "hw_sc.build.os.apiversion"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_19

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v2, "HarmonyUtils"

    const-string v3, "hmSdkInt: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_19
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
