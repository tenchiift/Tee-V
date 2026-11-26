###### Class com.huawei.openalliance.ad.ppskit.rk (com.huawei.openalliance.ad.ppskit.rk)
.class public Lcom/huawei/openalliance/ad/ppskit/rk;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "TvInstallChecker"

.field private static b:Lcom/huawei/openalliance/ad/ppskit/rk;

.field private static final c:[B


# instance fields
.field private d:Landroid/content/Context;

.field private e:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/rk;->c:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->d:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/rk;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->d:Landroid/content/Context;

    return-object p0
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/rk;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/rk;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/rk;->b:Lcom/huawei/openalliance/ad/ppskit/rk;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/rk;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/rk;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/rk;->b:Lcom/huawei/openalliance/ad/ppskit/rk;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/rk;->b:Lcom/huawei/openalliance/ad/ppskit/rk;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "TvInstallChecker"

    const-string v1, "checkAllInstalledApkInMgt"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/rk$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/rk$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/rk;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/y;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/y;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/y;->d()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_12

    return v2

    :cond_12
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/MgtCertRecord;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/MgtCertRecord;->a()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_16

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->d:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/MgtCertRecord;->a()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_16

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/MgtCertRecord;->b()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_16

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/MgtCertRecord;->b()Ljava/util/List;

    move-result-object v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_64

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/MgtCertRecord;->b()Ljava/util/List;

    move-result-object v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    :cond_64
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_7a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/MgtCertRecord;->a()Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const-string v0, "TvInstallChecker"

    const-string v2, "package: %s installed"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7a
    return v3

    :cond_7b
    return v2
.end method

.method public c()V
    .registers 5

    const-string v0, "TvInstallChecker"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->d:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->j(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_13

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->d:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_46

    :cond_13
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->e:Landroid/content/BroadcastReceiver;

    if-nez v1, :cond_1f

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/rk$a;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/rk$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/rk;Lcom/huawei/openalliance/ad/ppskit/rk$1;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->e:Landroid/content/BroadcastReceiver;

    :cond_1f
    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "package"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    const-string v2, "register install receiver"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->d:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->e:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_3c
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_3c} :catch_43
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_3c} :catch_3d

    return-void

    :catch_3d
    const-string v1, "registerReceiver Exception"

    :goto_3f
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_46

    :catch_43
    const-string v1, "registerReceiver IllegalStateException"

    goto :goto_3f

    :goto_46
    return-void
.end method

.method public d()V
    .registers 4

    const-string v0, "TvInstallChecker"

    :try_start_2
    const-string v1, "unregister install receiver"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->e:Landroid/content/BroadcastReceiver;

    if-eqz v1, :cond_1d

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->d:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rk;->e:Landroid/content/BroadcastReceiver;
    :try_end_13
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_13} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_13} :catch_14

    return-void

    :catch_14
    const-string v1, "unregisterReceiver exception"

    :goto_16
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d

    :catch_1a
    const-string v1, "unregisterReceiver IllegalStateException"

    goto :goto_16

    :cond_1d
    :goto_1d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.rk.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.rk$1)
.class Lcom/huawei/openalliance/ad/ppskit/rk$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/rk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/rk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rk$1;->a:Lcom/huawei/openalliance/ad/ppskit/rk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rk$1;->a:Lcom/huawei/openalliance/ad/ppskit/rk;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/rk;->b()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rk$1;->a:Lcom/huawei/openalliance/ad/ppskit/rk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/rk;->a(Lcom/huawei/openalliance/ad/ppskit/rk;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v0

    const/16 v1, 0x10

    const-string v2, "already installed mgtApk"

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(ILjava/lang/String;)V

    :cond_19
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.rk.a (com.huawei.openalliance.ad.ppskit.rk$a)
.class Lcom/huawei/openalliance/ad/ppskit/rk$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/rk;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/rk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rk$a;->a:Lcom/huawei/openalliance/ad/ppskit/rk;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/rk;Lcom/huawei/openalliance/ad/ppskit/rk$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/rk$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/rk;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 12

    const-string v0, "TvInstallChecker"

    const-string v1, "new install mgtApk "

    const-string v2, "installReceiver.onReceive, package:"

    const-string v3, "duplicate broadcast to "

    const-string v4, "installReceiver.onReceive, dataString is empty, action:"

    if-nez p2, :cond_e

    goto/16 :goto_b9

    :cond_e
    :try_start_e
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    const-string v6, "onReceive action: %s"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    invoke-static {v0, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3b

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_37
    move-exception p1

    goto :goto_a2

    :catch_39
    move-exception p1

    goto :goto_a8

    :cond_3b
    invoke-virtual {p2}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_59

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_59
    const/16 p2, 0x8

    invoke-virtual {v6, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7e

    const-string v2, "android.intent.action.PACKAGE_REPLACED"

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b9

    :cond_7e
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/y;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/y;

    move-result-object v3

    invoke-virtual {v3, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/y;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b9

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 v1, 0x10

    invoke-virtual {p1, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(ILjava/lang/String;)V
    :try_end_a1
    .catch Ljava/lang/IllegalStateException; {:try_start_e .. :try_end_a1} :catch_39
    .catchall {:try_start_e .. :try_end_a1} :catchall_37

    return-void

    :goto_a2
    const-string p2, "installReceiver.onReceive Exception:"

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_b9

    :goto_a8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "installReceiver.onReceive IllegalStateException:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b9
    :goto_b9
    return-void
.end method
