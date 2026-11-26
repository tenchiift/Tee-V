###### Class com.huawei.openalliance.ad.ppskit.wg (com.huawei.openalliance.ad.ppskit.wg)
.class public Lcom/huawei/openalliance/ad/ppskit/wg;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "RemoteInitializer"

.field private static final b:Ljava/lang/String; = "adsuiengine"

.field private static volatile c:Landroid/content/Context;

.field private static d:Lcom/huawei/openalliance/ad/ppskit/e;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/e;
    .registers 6

    const-string v0, "failed "

    const-string v1, "webViewClientCreator is null ? "

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/wg;

    monitor-enter v2

    :try_start_7
    const-string v3, "RemoteInitializer"

    const-string v4, "newCreator"

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    if-nez p0, :cond_1c

    const-string p0, "RemoteInitializer"

    const-string v0, "context is null return"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_1a

    monitor-exit v2

    return-object v3

    :catchall_1a
    move-exception p0

    goto :goto_84

    :cond_1c
    :try_start_1c
    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/wg;->d:Lcom/huawei/openalliance/ad/ppskit/e;

    if-eqz v4, :cond_2b

    const-string p0, "RemoteInitializer"

    const-string v0, "webViewClientCreator not null return"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/wg;->d:Lcom/huawei/openalliance/ad/ppskit/e;
    :try_end_29
    .catchall {:try_start_1c .. :try_end_29} :catchall_1a

    monitor-exit v2

    return-object p0

    :cond_2b
    :try_start_2b
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/wg;->b(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    if-nez p0, :cond_3c

    const-string p0, "RemoteInitializer"

    const-string v1, "remoteContext is null return"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_38
    .catchall {:try_start_2b .. :try_end_38} :catchall_3a

    monitor-exit v2

    return-object v3

    :catchall_3a
    move-exception p0

    goto :goto_6b

    :cond_3c
    :try_start_3c
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    const-string v3, "com.huawei.hms.ads.uiengine.vmall.VmallWebViewClientCreator"

    invoke-virtual {p0, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/IBinder;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/e$b;->a(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ppskit/e;

    move-result-object p0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/wg;->d:Lcom/huawei/openalliance/ad/ppskit/e;

    const-string p0, "RemoteInitializer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/wg;->d:Lcom/huawei/openalliance/ad/ppskit/e;

    if-nez v1, :cond_5f

    const/4 v1, 0x1

    goto :goto_60

    :cond_5f
    const/4 v1, 0x0

    :goto_60
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6a
    .catchall {:try_start_3c .. :try_end_6a} :catchall_3a

    goto :goto_80

    :goto_6b
    :try_start_6b
    const-string v1, "RemoteInitializer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_80
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/wg;->d:Lcom/huawei/openalliance/ad/ppskit/e;
    :try_end_82
    .catchall {:try_start_6b .. :try_end_82} :catchall_1a

    monitor-exit v2

    return-object p0

    :goto_84
    :try_start_84
    monitor-exit v2
    :try_end_85
    .catchall {:try_start_84 .. :try_end_85} :catchall_1a

    throw p0
.end method

.method private static b(Landroid/content/Context;)Landroid/content/Context;
    .registers 4

    const-string v0, "newRemoteContext"

    const-string v1, "RemoteInitializer"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/wg;->c:Landroid/content/Context;

    if-eqz v0, :cond_e

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/wg;->c:Landroid/content/Context;

    return-object p0

    :cond_e
    const/4 v0, 0x1

    :try_start_f
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "adsuiengine"

    invoke-static {p0, v0, v2}, Lcom/huawei/hms/ads/dynamic/DynamicModule;->load(Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/String;)Lcom/huawei/hms/ads/dynamic/DynamicModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/dynamic/DynamicModule;->getModuleContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/wg;->c:Landroid/content/Context;
    :try_end_1f
    .catchall {:try_start_f .. :try_end_1f} :catchall_20

    goto :goto_36

    :catchall_20
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "newRemoteContext failed "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_36
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/wg;->c:Landroid/content/Context;

    return-object p0
.end method
