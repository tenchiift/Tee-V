###### Class k8.a (k8.a)
.class public final Lk8/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lq7/d;

.field public static final b:Ljava/lang/Object;

.field public static c:Ljava/lang/reflect/Method;

.field public static d:Ljava/lang/reflect/Method;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lq7/d;->b:Lq7/d;

    sput-object v0, Lk8/a;->a:Lq7/d;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lk8/a;->b:Ljava/lang/Object;

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lq7/f;,
            Lq7/e;
        }
    .end annotation

    const-string v0, "Context must not be null"

    invoke-static {p0, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lk8/a;->a:Lq7/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lq7/d;->c(Landroid/content/Context;)V

    sget-object v0, Lk8/a;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_10
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1
    :try_end_14
    .catchall {:try_start_10 .. :try_end_14} :catchall_20

    const/4 v3, 0x0

    :try_start_15
    sget-object v4, Lcom/google/android/gms/dynamite/DynamiteModule;->c:Lcom/google/android/gms/dynamite/c;

    const-string v5, "com.google.android.gms.providerinstaller.dynamite"

    invoke-static {p0, v4, v5}, Lcom/google/android/gms/dynamite/DynamiteModule;->a(Landroid/content/Context;Lcom/google/android/gms/dynamite/DynamiteModule$b;Ljava/lang/String;)Lcom/google/android/gms/dynamite/DynamiteModule;

    move-result-object v4

    iget-object v4, v4, Lcom/google/android/gms/dynamite/DynamiteModule;->a:Landroid/content/Context;
    :try_end_1f
    .catch Lcom/google/android/gms/dynamite/DynamiteModule$a; {:try_start_15 .. :try_end_1f} :catch_23
    .catchall {:try_start_15 .. :try_end_1f} :catchall_20

    goto :goto_44

    :catchall_20
    move-exception p0

    goto/16 :goto_d2

    :catch_23
    move-exception v4

    :try_start_24
    const-string v5, "ProviderInstaller"

    const-string v6, "Failed to load providerinstaller module: "

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_3b

    invoke-virtual {v6, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_40

    :cond_3b
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v6}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_40
    invoke-static {v5, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v4, v3

    :goto_44
    if-nez v4, :cond_cb

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-object v6, Lq7/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;
    :try_end_4c
    .catchall {:try_start_24 .. :try_end_4c} :catchall_20

    const/4 v6, 0x3

    :try_start_4d
    const-string v7, "com.google.android.gms"

    invoke-virtual {p0, v7, v6}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v7
    :try_end_53
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4d .. :try_end_53} :catch_54
    .catchall {:try_start_4d .. :try_end_53} :catchall_20

    goto :goto_56

    :catch_54
    nop

    move-object v7, v3

    :goto_56
    if-eqz v7, :cond_b5

    :try_start_58
    sget-object v8, Lk8/a;->d:Ljava/lang/reflect/Method;

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v8, :cond_80

    new-array v8, v6, [Ljava/lang/Class;

    const-class v12, Landroid/content/Context;

    aput-object v12, v8, v11

    sget-object v12, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v12, v8, v10

    aput-object v12, v8, v9

    const-string v12, "com.google.android.gms.common.security.ProviderInstallerImpl"

    const-string v13, "reportRequestStats"

    invoke-virtual {v7}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v14

    invoke-virtual {v14, v12}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    invoke-virtual {v12, v13, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    sput-object v8, Lk8/a;->d:Ljava/lang/reflect/Method;

    goto :goto_80

    :catch_7e
    move-exception p0

    goto :goto_96

    :cond_80
    :goto_80
    sget-object v8, Lk8/a;->d:Ljava/lang/reflect/Method;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    new-array v4, v6, [Ljava/lang/Object;

    aput-object p0, v4, v11

    aput-object v1, v4, v10

    aput-object v2, v4, v9

    invoke-virtual {v8, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_95} :catch_7e
    .catchall {:try_start_58 .. :try_end_95} :catchall_20

    goto :goto_b5

    :goto_96
    :try_start_96
    const-string v1, "ProviderInstaller"

    const-string v2, "Failed to report request stats: "

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_ad

    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_b2

    :cond_ad
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v2}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_b2
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_b5
    :goto_b5
    if-eqz v7, :cond_be

    const-string p0, "com.google.android.gms.common.security.ProviderInstallerImpl"

    invoke-static {v7, p0}, Lk8/a;->b(Landroid/content/Context;Ljava/lang/String;)V

    monitor-exit v0

    goto :goto_d1

    :cond_be
    const-string p0, "ProviderInstaller"

    const-string v1, "Failed to get remote context"

    invoke-static {p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p0, Lq7/e;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    throw p0

    :cond_cb
    const-string p0, "com.google.android.gms.providerinstaller.ProviderInstallerImpl"

    invoke-static {v4, p0}, Lk8/a;->b(Landroid/content/Context;Ljava/lang/String;)V

    monitor-exit v0

    :goto_d1
    return-void

    :goto_d2
    monitor-exit v0
    :try_end_d3
    .catchall {:try_start_96 .. :try_end_d3} :catchall_20

    throw p0
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lq7/e;
        }
    .end annotation

    :try_start_0
    sget-object v0, Lk8/a;->c:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1c

    new-array v0, v2, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    aput-object v3, v0, v1

    const-string v3, "insertProvider"

    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1, v3, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    sput-object p1, Lk8/a;->c:Ljava/lang/reflect/Method;

    :cond_1c
    sget-object p1, Lk8/a;->c:Ljava/lang/reflect/Method;

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p0, v0, v1

    const/4 p0, 0x0

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_26} :catch_27

    return-void

    :catch_27
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    const/4 v0, 0x6

    const-string v1, "ProviderInstaller"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_59

    if-nez p1, :cond_3c

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    goto :goto_40

    :cond_3c
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    :goto_40
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const-string v0, "Failed to install provider: "

    if-eqz p1, :cond_51

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_56

    :cond_51
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    :goto_56
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_59
    new-instance p0, Lq7/e;

    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    throw p0
.end method
