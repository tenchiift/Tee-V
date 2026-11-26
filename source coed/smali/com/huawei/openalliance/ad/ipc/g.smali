###### Class com.huawei.openalliance.ad.ipc.g (com.huawei.openalliance.ad.ipc.g)
.class public Lcom/huawei/openalliance/ad/ipc/g;
.super Lcom/huawei/openalliance/ad/ipc/c;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ipc/c<",
        "Lcom/huawei/openalliance/ad/ipc/f;",
        ">;"
    }
.end annotation


# static fields
.field private static final B:Ljava/lang/String; = "com.huawei.android.hms.ppskit.PpsCoreService"

.field private static final C:Ljava/lang/String; = "Decouple.PPSApiServiceManager"

.field private static final D:[B

.field private static F:Lcom/huawei/openalliance/ad/ipc/g; = null

.field private static final S:Ljava/lang/String; = "AidlConnectMonitorMethod"

.field private static final Z:Ljava/lang/String; = "com.huawei.android.hms.ppskit.PPS_API_SERVICE"


# instance fields
.field private L:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ipc/g;->D:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ipc/c;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ipc/g;->D:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ipc/g;->F:Lcom/huawei/openalliance/ad/ipc/g;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ipc/g;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ipc/g;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ipc/g;->F:Lcom/huawei/openalliance/ad/ipc/g;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ipc/g;->F:Lcom/huawei/openalliance/ad/ipc/g;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public B()V
    .registers 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ipc/g;->L:J

    return-void
.end method

.method public synthetic Code(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ipc/f;

    move-result-object p1

    return-object p1
.end method

.method public Code(Landroid/content/ComponentName;)V
    .registers 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ipc/g;->L:J

    sub-long/2addr v0, v2

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->V(Ljava/lang/String;)V

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "AidlConnectMonitorMethod"

    invoke-virtual {p0, v1, p1, v0, v0}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/g;->V()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "call remote method: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ipc/g;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "paramContent: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2e
    new-instance v0, Lcom/huawei/openalliance/ad/ipc/g$a;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ipc/g$a;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    const-wide/16 p1, 0xbb8

    invoke-virtual {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ipc/c;->Code(Lcom/huawei/openalliance/ad/ipc/c$a;J)V

    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.android.hms.ppskit.PpsCoreService"

    return-object v0
.end method

.method public I()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.android.hms.ppskit.PPS_API_SERVICE"

    return-object v0
.end method

.method public V(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ipc/f;
    .registers 2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/f$a;->Code(Landroid/os/IBinder;)Lcom/huawei/openalliance/ad/ipc/f;

    move-result-object p1

    return-object p1
.end method

.method public V()Ljava/lang/String;
    .registers 2

    const-string v0, "Decouple.PPSApiServiceManager"

    return-object v0
.end method

.method public Z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/c;->V:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Z(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ipc.g.a (com.huawei.openalliance.ad.ipc.g$a)
.class Lcom/huawei/openalliance/ad/ipc/g$a;
.super Lcom/huawei/openalliance/ad/ipc/c$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/huawei/openalliance/ad/ipc/c$a<",
        "Lcom/huawei/openalliance/ad/ipc/f;",
        ">;"
    }
.end annotation


# instance fields
.field private Code:Ljava/lang/String;

.field private I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "TT;>;"
        }
    .end annotation
.end field

.field private V:Ljava/lang/String;

.field private Z:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/c$a;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->Code:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->V:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->Z:Ljava/lang/Class;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/ipc/g$a;)Ljava/lang/Class;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->Z:Ljava/lang/Class;

    return-object p0
.end method

.method private Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 8

    if-eqz p3, :cond_21

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getMsg()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 v3, 0x1

    aput-object v0, v2, v3

    const/4 v0, 0x2

    aput-object v1, v2, v0

    const-string v0, "Decouple.PPSApiServiceManager"

    const-string v1, "call %s code: %s msg: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    if-eqz p1, :cond_2b

    new-instance v0, Lcom/huawei/openalliance/ad/ipc/g$a$2;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ipc/g$a$2;-><init>(Lcom/huawei/openalliance/ad/ipc/g$a;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :cond_2b
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/ipc/g$a;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ipc/g$a;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/ipc/g$a;)Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    return-object p0
.end method

.method private V(Ljava/lang/String;)V
    .registers 4

    const-string v0, "Decouple.PPSApiServiceManager"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;-><init>()V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setCode(I)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setMsg(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->Code:Ljava/lang/String;

    invoke-direct {p0, p1, v1, v0}, Lcom/huawei/openalliance/ad/ipc/g$a;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic Code(Landroid/os/IInterface;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ipc/f;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ipc/g$a;->Code(Lcom/huawei/openalliance/ad/ipc/f;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/ipc/f;)V
    .registers 5

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "sdk_version"

    const-string v2, "13.4.66.300"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "content"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->V:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/g$a;->Code:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/ipc/g$a$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ipc/g$a$1;-><init>(Lcom/huawei/openalliance/ad/ipc/g$a;)V

    invoke-interface {p1, v1, v0, v2}, Lcom/huawei/openalliance/ad/ipc/f;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/e;)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_21} :catch_35
    .catchall {:try_start_0 .. :try_end_21} :catchall_22

    return-void

    :catchall_22
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "remote call "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_31
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ipc/g$a;->V(Ljava/lang/String;)V

    goto :goto_38

    :catch_35
    const-string p1, "remote call RemoteException"

    goto :goto_31

    :goto_38
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    const-string p1, "onServiceCallFailed"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ipc/g$a;->V(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ipc.g.a.AnonymousClass1 (com.huawei.openalliance.ad.ipc.g$a$1)
.class Lcom/huawei/openalliance/ad/ipc/g$a$1;
.super Lcom/huawei/openalliance/ad/ipc/e$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic V:Lcom/huawei/openalliance/ad/ipc/g$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/g$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/g$a$1;->V:Lcom/huawei/openalliance/ad/ipc/g$a;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ipc/e$a;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/String;ILjava/lang/String;)V
    .registers 9

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    const-string v1, "Decouple.PPSApiServiceManager"

    if-eqz v0, :cond_21

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const/4 v4, 0x1

    aput-object v0, v3, v4

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const-string v0, "call: %s code: %s result: %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    new-instance v0, Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setCode(I)V

    const/16 v2, 0xc8

    const/4 v3, -0x1

    if-ne p2, v2, :cond_40

    :try_start_2e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ipc/g$a$1;->V:Lcom/huawei/openalliance/ad/ipc/g$a;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ipc/g$a;->Code(Lcom/huawei/openalliance/ad/ipc/g$a;)Ljava/lang/Class;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/huawei/openalliance/ad/ipc/i;->Code(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setData(Ljava/lang/Object;)V

    goto :goto_63

    :catchall_3c
    move-exception p2

    goto :goto_44

    :catch_3e
    move-exception p2

    goto :goto_60

    :cond_40
    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setMsg(Ljava/lang/String;)V
    :try_end_43
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2e .. :try_end_43} :catch_3e
    .catchall {:try_start_2e .. :try_end_43} :catchall_3c

    goto :goto_63

    :goto_44
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p3

    const-string v2, "onCallResult "

    invoke-virtual {v2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :goto_52
    invoke-static {v1, p3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setCode(I)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->setMsg(Ljava/lang/String;)V

    goto :goto_63

    :goto_60
    const-string p3, "onCallResult IllegalArgumentException"

    goto :goto_52

    :goto_63
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ipc/g$a$1;->V:Lcom/huawei/openalliance/ad/ipc/g$a;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ipc/g$a;->V(Lcom/huawei/openalliance/ad/ipc/g$a;)Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    move-result-object p3

    invoke-static {p2, p3, p1, v0}, Lcom/huawei/openalliance/ad/ipc/g$a;->Code(Lcom/huawei/openalliance/ad/ipc/g$a;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ipc.g.a.AnonymousClass2 (com.huawei.openalliance.ad.ipc.g$a$2)
.class Lcom/huawei/openalliance/ad/ipc/g$a$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic I:Lcom/huawei/openalliance/ad/ipc/CallResult;

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Lcom/huawei/openalliance/ad/ipc/g$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/g$a;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ipc/g$a$2;->Z:Lcom/huawei/openalliance/ad/ipc/g$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ipc/g$a$2;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ipc/g$a$2;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ipc/g$a$2;->I:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ipc/g$a$2;->Code:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ipc/g$a$2;->V:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ipc/g$a$2;->I:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;->onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    return-void
.end method
