###### Class com.huawei.hms.ads.g (com.huawei.hms.ads.g)
.class public Lcom/huawei/hms/ads/g;
.super Ljava/lang/Object;


# static fields
.field private static B:Ljava/lang/String; = null

.field private static C:Lcom/huawei/hms/ads/uiengine/d; = null

.field private static final Code:Ljava/lang/String; = "RemoteSdkInitializer"

.field private static volatile I:Landroid/content/Context; = null

.field private static final S:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final V:Ljava/lang/String; = "adsuiengine"

.field private static Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/g;->S:Ljava/util/List;

    const-string v1, "com.huawei.intelligent"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized Code(Landroid/content/Context;)Lcom/huawei/hms/ads/uiengine/IRemoteCreator;
    .registers 7

    const-string v0, "newCreator failed "

    const-string v1, "newRemoteContext: mRemoteCreator :"

    const-class v2, Lcom/huawei/hms/ads/g;

    monitor-enter v2

    :try_start_7
    const-string v3, "RemoteSdkInitializer"

    const-string v4, "newCreator: "

    invoke-static {v3, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v3, Lcom/huawei/hms/ads/g;->Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    if-eqz v3, :cond_20

    const-string p0, "RemoteSdkInitializer"

    const-string v0, "newCreator: mRemoteCreator != null return"

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p0, Lcom/huawei/hms/ads/g;->Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;
    :try_end_1b
    .catchall {:try_start_7 .. :try_end_1b} :catchall_1d

    monitor-exit v2

    return-object p0

    :catchall_1d
    move-exception p0

    goto/16 :goto_9c

    :cond_20
    :try_start_20
    invoke-static {p0}, Lcom/huawei/hms/ads/g;->V(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_32

    const-string p0, "RemoteSdkInitializer"

    const-string v1, "newCreator: remoteContext= null"

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2e
    .catchall {:try_start_20 .. :try_end_2e} :catchall_30

    monitor-exit v2

    return-object v4

    :catchall_30
    move-exception p0

    goto :goto_83

    :cond_32
    :try_start_32
    invoke-virtual {v3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    const-string v5, "com.huawei.hms.ads.uiengine.remote.RemoteCreator"

    invoke-virtual {v3, v5}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    invoke-static {v3}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator$b;->Code(Landroid/os/IBinder;)Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v3

    sput-object v3, Lcom/huawei/hms/ads/g;->Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    invoke-interface {v3}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->getVersion()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/huawei/hms/ads/g;->B:Ljava/lang/String;

    sget-object v3, Lcom/huawei/hms/ads/g;->Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/e;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/e;

    move-result-object v5

    invoke-interface {v3, v5}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->setGlobalUtil(Lcom/huawei/hms/ads/uiengine/IGlobalUtil;)V

    sget-object v3, Lcom/huawei/hms/ads/g;->Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->d(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const v5, 0x7c6c1fc

    invoke-interface {v3, p0, v5, v4}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->setSdkInfo(IILandroid/os/Bundle;)V

    sget-object p0, Lcom/huawei/hms/ads/g;->Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    invoke-interface {p0}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->getUiEngineUtil()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object p0

    sput-object p0, Lcom/huawei/hms/ads/g;->C:Lcom/huawei/hms/ads/uiengine/d;

    const-string p0, "RemoteSdkInitializer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/huawei/hms/ads/g;->Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_82
    .catchall {:try_start_32 .. :try_end_82} :catchall_30

    goto :goto_98

    :goto_83
    :try_start_83
    const-string v1, "RemoteSdkInitializer"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :goto_98
    sget-object p0, Lcom/huawei/hms/ads/g;->Z:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;
    :try_end_9a
    .catchall {:try_start_83 .. :try_end_9a} :catchall_1d

    monitor-exit v2

    return-object p0

    :goto_9c
    :try_start_9c
    monitor-exit v2
    :try_end_9d
    .catchall {:try_start_9c .. :try_end_9d} :catchall_1d

    throw p0
.end method

.method public static declared-synchronized Code()Ljava/lang/String;
    .registers 2

    const-class v0, Lcom/huawei/hms/ads/g;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/g;->B:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_7

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    :try_start_8
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private static I(Landroid/content/Context;)Ljava/lang/Integer;
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/g;->S:Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x2

    :goto_d
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_12
    const/4 p0, 0x1

    goto :goto_d
.end method

.method private static V(Landroid/content/Context;)Landroid/content/Context;
    .registers 4

    const-string v0, "newRemoteContext: "

    const-string v1, "RemoteSdkInitializer"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/hms/ads/g;->I:Landroid/content/Context;

    if-eqz v0, :cond_e

    sget-object p0, Lcom/huawei/hms/ads/g;->I:Landroid/content/Context;

    return-object p0

    :cond_e
    :try_start_e
    invoke-static {p0}, Lcom/huawei/hms/ads/g;->I(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    const-string v2, "adsuiengine"

    invoke-static {p0, v0, v2}, Lcom/huawei/hms/ads/dynamic/DynamicModule;->load(Landroid/content/Context;Ljava/lang/Integer;Ljava/lang/String;)Lcom/huawei/hms/ads/dynamic/DynamicModule;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/dynamic/DynamicModule;->getModuleContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/huawei/hms/ads/g;->I:Landroid/content/Context;
    :try_end_1e
    .catchall {:try_start_e .. :try_end_1e} :catchall_1f

    goto :goto_35

    :catchall_1f
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "newRemoteContext failed: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :goto_35
    sget-object p0, Lcom/huawei/hms/ads/g;->I:Landroid/content/Context;

    return-object p0
.end method

.method public static V()Lcom/huawei/hms/ads/uiengine/d;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/g;->C:Lcom/huawei/hms/ads/uiengine/d;

    return-object v0
.end method
