###### Class com.huawei.openalliance.ad.inter.e (com.huawei.openalliance.ad.inter.e)
.class public Lcom/huawei/openalliance/ad/inter/e;
.super Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;


# static fields
.field private static final D:Ljava/lang/String; = "onActivityStartFinish"

.field private static final F:[B

.field private static L:Lcom/huawei/openalliance/ad/inter/e; = null

.field private static final S:Ljava/lang/String; = "GlobalUtil"


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/inter/e;->F:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/uiengine/IGlobalUtil$b;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/e;->a:Ljava/util/List;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/e;->b:Landroid/content/Context;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/e;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/inter/e;->b:Landroid/content/Context;

    return-object p0
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/e;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/e;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/e;

    move-result-object p0

    return-object p0
.end method

.method private static V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/e;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/inter/e;->F:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/inter/e;->L:Lcom/huawei/openalliance/ad/inter/e;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/inter/e;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/inter/e;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/inter/e;->L:Lcom/huawei/openalliance/ad/inter/e;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/inter/e;->L:Lcom/huawei/openalliance/ad/inter/e;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public V()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    if-eqz v1, :cond_6

    :try_start_14
    const-string v2, "onActivityStartFinish"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;->onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_1b

    goto :goto_6

    :catchall_1b
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "GlobalUtil"

    const-string v3, "onCallResult err: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_6

    :cond_32
    return-void
.end method

.method public getFilePath(Ljava/lang/String;Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/inter/e$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/e;->b:Landroid/content/Context;

    invoke-direct {v1, v2, p2, p1}, Lcom/huawei/openalliance/ad/inter/e$a;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;Ljava/lang/String;)V

    const-class p2, Ljava/lang/String;

    const-string v2, "queryContentPath"

    invoke-virtual {v0, v2, p1, v1, p2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public getFilePathDirect(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, "GlobalUtil"

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_5
    new-instance v4, Lcom/huawei/openalliance/ad/inter/e$1;

    invoke-direct {v4, p0, p1}, Lcom/huawei/openalliance/ad/inter/e$1;-><init>(Lcom/huawei/openalliance/ad/inter/e;Ljava/lang/String;)V

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v4, "filePath = %s"

    new-array v5, v2, [Ljava/lang/Object;

    aput-object p1, v5, v1

    invoke-static {v0, v4, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_20

    if-nez v0, :cond_32

    return-object p1

    :catchall_20
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    const-string p1, "getFilePath err: %s"

    invoke-static {v0, p1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_32
    return-object v3
.end method

.method public getFilePathDirectByCacheType(Ljava/lang/String;I)Ljava/lang/String;
    .registers 8

    const-string v0, "GlobalUtil"

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_5
    new-instance v4, Lcom/huawei/openalliance/ad/inter/e$2;

    invoke-direct {v4, p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/e$2;-><init>(Lcom/huawei/openalliance/ad/inter/e;Ljava/lang/String;I)V

    invoke-static {v4, v3}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string p2, "filePath = %s"

    new-array v4, v2, [Ljava/lang/Object;

    aput-object p1, v4, v1

    invoke-static {v0, p2, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_20

    if-nez p2, :cond_32

    return-object p1

    :catchall_20
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v2, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "getFilePath err: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_32
    return-object v3
.end method

.method public getMultiMediaPlayingManager()Lcom/huawei/hms/ads/uiengine/b;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ce;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ce;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/e;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->V()Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ce;->Code(Lcom/huawei/openalliance/ad/media/IMultiMediaPlayingManager;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/ce;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ce;

    move-result-object v0

    return-object v0
.end method

.method public registerActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 4

    const-string v0, "GlobalUtil"

    const-string v1, "registerActivityStartCallBack"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e
    return-void
.end method

.method public unregisterActivityStartCallBack(Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;)V
    .registers 4

    const-string v0, "GlobalUtil"

    const-string v1, "unregisterActivityStartCallBack"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_e
    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.e.AnonymousClass1 (com.huawei.openalliance.ad.inter.e$1)
.class Lcom/huawei/openalliance/ad/inter/e$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/openalliance/ad/inter/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/e;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/e$1;->V:Lcom/huawei/openalliance/ad/inter/e;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/e$1;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e$1;->V:Lcom/huawei/openalliance/ad/inter/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/e;->Code(Lcom/huawei/openalliance/ad/inter/e;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/e$1;->Code:Ljava/lang/String;

    const-class v2, Ljava/lang/String;

    const-string v3, "queryContentPath"

    invoke-virtual {v0, v3, v1, v2}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/e$1;->Code()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.inter.e.AnonymousClass2 (com.huawei.openalliance.ad.inter.e$2)
.class Lcom/huawei/openalliance/ad/inter/e$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic I:Lcom/huawei/openalliance/ad/inter/e;

.field final synthetic V:I


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/e;Ljava/lang/String;I)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/e$2;->I:Lcom/huawei/openalliance/ad/inter/e;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/e$2;->Code:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/inter/e$2;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e$2;->I:Lcom/huawei/openalliance/ad/inter/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/e;->Code(Lcom/huawei/openalliance/ad/inter/e;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->D(Landroid/content/Context;)Z

    move-result v0

    const-class v1, Ljava/lang/String;

    const-string v2, "queryContentPath"

    if-eqz v0, :cond_4d

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_15
    const-string v3, "url"

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/e$2;->Code:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v3, "apiVer"

    iget v4, p0, Lcom/huawei/openalliance/ad/inter/e$2;->V:I

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_23
    .catchall {:try_start_15 .. :try_end_23} :catchall_24

    goto :goto_3a

    :catchall_24
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "GlobalUtil"

    const-string v5, "make param err: %s"

    invoke-static {v3, v5, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_3a
    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/e$2;->I:Lcom/huawei/openalliance/ad/inter/e;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/inter/e;->Code(Lcom/huawei/openalliance/ad/inter/e;)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;

    move-result-object v3

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v2, v0, v1}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object v0

    goto :goto_5d

    :cond_4d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/e$2;->I:Lcom/huawei/openalliance/ad/inter/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/e;->Code(Lcom/huawei/openalliance/ad/inter/e;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/e$2;->Code:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object v0

    :goto_5d
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/e$2;->Code()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.inter.e.a (com.huawei.openalliance.ad.inter.e$a)
.class Lcom/huawei/openalliance/ad/inter/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field private Code:Landroid/content/Context;

.field private I:Ljava/lang/String;

.field private final V:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/e$a;->Code:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/inter/e$a;->V:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/inter/e$a;->I:Ljava/lang/String;

    return-void
.end method

.method private Code()Ljava/lang/String;
    .registers 9

    const-string v0, "GlobalUtil"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/e$a;->Code:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ipc/g;->Z()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/f;->Code(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_8b

    const/4 v1, 0x0

    const/4 v3, 0x1

    :try_start_15
    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/e$a;->I:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_79

    if-eqz v4, :cond_1e

    return-object v2

    :cond_1e
    :try_start_1e
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "url"

    iget-object v6, p0, Lcom/huawei/openalliance/ad/inter/e$a;->I:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/inter/e$a;->Code:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/b;

    move-result-object v5

    const-string v6, "queryFilePath"

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    const-class v7, Ljava/lang/String;

    invoke-virtual {v5, v6, v4, v7, v3}, Lcom/huawei/openalliance/ad/ipc/b;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;Z)Lcom/huawei/openalliance/ad/ipc/CallResult;

    move-result-object v4

    if-eqz v4, :cond_8b

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result v5

    const/16 v6, 0xc8

    if-ne v6, v5, :cond_8b

    const-string v5, "getFilePathFromKit success"

    invoke-static {v0, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v5, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "filePath"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "filepath from kit : %s"

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v4, v6, v1

    invoke-static {v0, v5, v6}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_65
    .catchall {:try_start_1e .. :try_end_65} :catchall_66

    return-object v4

    :catchall_66
    move-exception v4

    :try_start_67
    const-string v5, "getFilePathFromKit err: %s"

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v4, v6, v1

    invoke-static {v0, v5, v6}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_78
    .catchall {:try_start_67 .. :try_end_78} :catchall_79

    goto :goto_8b

    :catchall_79
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v4, v3, v1

    const-string v1, "get path err: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_8b
    :goto_8b
    return-object v2
.end method

.method private Code(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "filePath"

    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/e$a;->V:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    const-string v1, "getFilePath"

    invoke-interface {p1, v1, v0}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;->onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    sget-object v0, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    :goto_24
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/e$a;->Code(Ljava/lang/String;)V

    return-void

    :catchall_28
    move-exception p1

    goto :goto_3e

    :cond_2a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/e$a;->Code()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_35

    goto :goto_24

    :cond_35
    iget-object p1, p0, Lcom/huawei/openalliance/ad/inter/e$a;->V:Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;

    const-string p2, "getFilePath"

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Lcom/huawei/hms/ads/uiengine/IPPSUiEngineCallback;->onCallResult(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_3d
    .catchall {:try_start_0 .. :try_end_3d} :catchall_28

    return-void

    :goto_3e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "GlobalUtil"

    const-string v0, "getFilePath err: %s"

    invoke-static {p1, v0, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
