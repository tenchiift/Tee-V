###### Class com.google.android.gms.net.PlayServicesCronetProvider (com.google.android.gms.net.PlayServicesCronetProvider)
.class public Lcom/google/android/gms/net/PlayServicesCronetProvider;
.super Lorg/chromium/net/CronetProvider;


# static fields
.field private static final NATIVE_CRONET_ENGINE_BUILDER_IMPL:Ljava/lang/String; = "org.chromium.net.impl.NativeCronetEngineBuilderImpl"

.field private static final TAG:Ljava/lang/String; = "PlayServicesCronet"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/google/android/apps/common/proguard/UsedByReflection;
        value = "CronetAPI"
    .end annotation

    invoke-direct {p0, p1}, Lorg/chromium/net/CronetProvider;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private tryToInstallCronetProvider()V
    .registers 4

    const-string v0, "PlayServicesCronet"

    const/4 v1, 0x4

    :try_start_3
    iget-object v2, p0, Lorg/chromium/net/CronetProvider;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lj8/a;->c(Landroid/content/Context;)V
    :try_end_8
    .catch Lq7/f; {:try_start_3 .. :try_end_8} :catch_b
    .catch Lq7/e; {:try_start_3 .. :try_end_8} :catch_9

    return-void

    :catch_9
    nop

    goto :goto_d

    :catch_b
    nop

    goto :goto_19

    :goto_d
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_24

    const-string v1, "Google-Play-Services-Cronet-Provider is unavailable."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :goto_19
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_24

    const-string v1, "Google-Play-Services-Cronet-Provider is not installed yet."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_24
    return-void
.end method


# virtual methods
.method public createBuilder()Lorg/chromium/net/CronetEngine$Builder;
    .registers 7
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    :try_start_0
    iget-object v0, p0, Lorg/chromium/net/CronetProvider;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lj8/a;->c(Landroid/content/Context;)V
    :try_end_5
    .catch Lq7/f; {:try_start_0 .. :try_end_5} :catch_63
    .catch Lq7/e; {:try_start_0 .. :try_end_5} :catch_61

    const/4 v0, 0x0

    :try_start_6
    sget-object v1, Lj8/a;->b:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6 .. :try_end_9} :catch_4a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_6 .. :try_end_9} :catch_48
    .catch Ljava/lang/IllegalAccessException; {:try_start_6 .. :try_end_9} :catch_46
    .catch Ljava/lang/InstantiationException; {:try_start_6 .. :try_end_9} :catch_44
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_6 .. :try_end_9} :catch_42

    :try_start_9
    sget-object v2, Lj8/a;->c:Lcom/google/android/gms/dynamite/DynamiteModule;

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_9 .. :try_end_c} :catchall_4c

    :try_start_c
    invoke-static {v2}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v1, v2, Lcom/google/android/gms/dynamite/DynamiteModule;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    const-string v2, "org.chromium.net.impl.NativeCronetEngineBuilderImpl"

    invoke-virtual {v1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v2, Lorg/chromium/net/ICronetEngineBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/content/Context;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    iget-object v3, p0, Lorg/chromium/net/CronetProvider;->mContext:Landroid/content/Context;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v5

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/chromium/net/ICronetEngineBuilder;

    new-instance v2, Lorg/chromium/net/ExperimentalCronetEngine$Builder;

    invoke-direct {v2, v1}, Lorg/chromium/net/ExperimentalCronetEngine$Builder;-><init>(Lorg/chromium/net/ICronetEngineBuilder;)V
    :try_end_41
    .catch Ljava/lang/ClassNotFoundException; {:try_start_c .. :try_end_41} :catch_4a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_c .. :try_end_41} :catch_48
    .catch Ljava/lang/IllegalAccessException; {:try_start_c .. :try_end_41} :catch_46
    .catch Ljava/lang/InstantiationException; {:try_start_c .. :try_end_41} :catch_44
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_c .. :try_end_41} :catch_42

    goto :goto_51

    :catch_42
    move-exception v1

    goto :goto_4f

    :catch_44
    move-exception v1

    goto :goto_4f

    :catch_46
    move-exception v1

    goto :goto_4f

    :catch_48
    move-exception v1

    goto :goto_4f

    :catch_4a
    move-exception v1

    goto :goto_4f

    :catchall_4c
    move-exception v2

    :try_start_4d
    monitor-exit v1
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    :try_start_4e
    throw v2
    :try_end_4f
    .catch Ljava/lang/ClassNotFoundException; {:try_start_4e .. :try_end_4f} :catch_4a
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4e .. :try_end_4f} :catch_48
    .catch Ljava/lang/IllegalAccessException; {:try_start_4e .. :try_end_4f} :catch_46
    .catch Ljava/lang/InstantiationException; {:try_start_4e .. :try_end_4f} :catch_44
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_4e .. :try_end_4f} :catch_42

    :goto_4f
    move-object v2, v0

    move-object v0, v1

    :goto_51
    if-nez v0, :cond_59

    const-string v0, "The value of the constructed builder should never be null"

    invoke-static {v2, v0}, Lt7/g;->g(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v2

    :cond_59
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Unable to construct the implementation of the Cronet Engine Builder: org.chromium.net.impl.NativeCronetEngineBuilderImpl"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_61
    move-exception v0

    goto :goto_65

    :catch_63
    move-exception v0

    goto :goto_6d

    :goto_65
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Google Play Services Cronet provider is unavailable on this device."

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :goto_6d
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Google Play Services Cronet provider is not enabled. Call com.google.android.gms.net.CronetProviderInstaller.installIfNeeded(Context) to enable it."

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5
    .param p1    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    const/4 v0, 0x1

    if-eq p1, p0, :cond_16

    instance-of v1, p1, Lcom/google/android/gms/net/PlayServicesCronetProvider;

    const/4 v2, 0x0

    if-eqz v1, :cond_15

    iget-object v1, p0, Lorg/chromium/net/CronetProvider;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/google/android/gms/net/PlayServicesCronetProvider;

    iget-object p1, p1, Lorg/chromium/net/CronetProvider;->mContext:Landroid/content/Context;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v0

    :cond_15
    return v2

    :cond_16
    return v0
.end method

.method public getName()Ljava/lang/String;
    .registers 2
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    const-string v0, "Google-Play-Services-Cronet-Provider"

    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 3
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/net/PlayServicesCronetProvider;->tryToInstallCronetProvider()V

    sget-object v0, Lj8/a;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_6
    sget-object v1, Lj8/a;->d:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public hashCode()I
    .registers 5

    iget-object v0, p0, Lorg/chromium/net/CronetProvider;->mContext:Landroid/content/Context;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const-class v2, Lcom/google/android/gms/net/PlayServicesCronetProvider;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object v0, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public isEnabled()Z
    .registers 3
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    invoke-direct {p0}, Lcom/google/android/gms/net/PlayServicesCronetProvider;->tryToInstallCronetProvider()V

    sget-object v0, Lj8/a;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_6
    sget-object v1, Lj8/a;->c:Lcom/google/android/gms/dynamite/DynamiteModule;

    monitor-exit v0

    if-eqz v1, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0

    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw v1
.end method
