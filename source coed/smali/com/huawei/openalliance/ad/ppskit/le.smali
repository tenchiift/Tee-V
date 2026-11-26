###### Class com.huawei.openalliance.ad.ppskit.le (com.huawei.openalliance.ad.ppskit.le)
.class public Lcom/huawei/openalliance/ad/ppskit/le;
.super Lcom/huawei/openalliance/ad/ppskit/la;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ppskit/la<",
        "Lcom/huawei/android/hms/ppskit/e;",
        ">;"
    }
.end annotation


# static fields
.field private static final d:Ljava/lang/String; = "com.huawei.android.hms.ppskit.PPS_API_SERVICE"

.field private static final e:Ljava/lang/String; = "com.huawei.android.hms.ppskit.PpsCoreService"

.field private static final f:Ljava/lang/String; = "AdsCore.PPSApiServiceManager"

.field private static final g:Ljava/lang/String; = "AidlConnectMonitorMethod"

.field private static h:Lcom/huawei/openalliance/ad/ppskit/le;

.field private static final i:[B


# instance fields
.field private j:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/le;->i:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/la;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/le;->i:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/le;->h:Lcom/huawei/openalliance/ad/ppskit/le;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/le;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/le;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/le;->h:Lcom/huawei/openalliance/ad/ppskit/le;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/le;->h:Lcom/huawei/openalliance/ad/ppskit/le;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public synthetic a(Landroid/os/IBinder;)Landroid/os/IInterface;
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/os/IBinder;)Lcom/huawei/android/hms/ppskit/e;

    move-result-object p1

    return-object p1
.end method

.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "AdsCore.PPSApiServiceManager"

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lf<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/le;->a()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "call remote method: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/le$a;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/le$a;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    const-wide/16 p1, 0xbb8

    invoke-virtual {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la$a;J)V

    return-void
.end method

.method public b(Landroid/os/IBinder;)Lcom/huawei/android/hms/ppskit/e;
    .registers 4

    sget v0, Lcom/huawei/android/hms/ppskit/e$a;->a:I

    if-nez p1, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    const-string v0, "com.huawei.android.hms.ppskit.IPPSServiceApi"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_15

    instance-of v1, v0, Lcom/huawei/android/hms/ppskit/e;

    if-eqz v1, :cond_15

    check-cast v0, Lcom/huawei/android/hms/ppskit/e;

    return-object v0

    :cond_15
    new-instance v0, Lcom/huawei/android/hms/ppskit/e$a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p1, v0, Lcom/huawei/android/hms/ppskit/e$a$a;->a:Landroid/os/IBinder;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.android.hms.ppskit.PPS_API_SERVICE"

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/la;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public e()V
    .registers 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/le;->j:J

    return-void
.end method

.method public f()V
    .registers 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/le;->j:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "AidlConnectMonitorMethod"

    invoke-virtual {p0, v2, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method

.method public h()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.android.hms.ppskit.PpsCoreService"

    return-object v0
.end method

.method public i()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.le.a (com.huawei.openalliance.ad.ppskit.le$a)
.class Lcom/huawei/openalliance/ad/ppskit/le$a;
.super Lcom/huawei/openalliance/ad/ppskit/la$a;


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
        "Lcom/huawei/openalliance/ad/ppskit/la$a<",
        "Lcom/huawei/android/hms/ppskit/e;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Lcom/huawei/openalliance/ad/ppskit/lf;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ppskit/lf<",
            "TT;>;"
        }
    .end annotation
.end field

.field private d:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lf<",
            "TT;>;",
            "Ljava/lang/Class<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/la$a;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->c:Lcom/huawei/openalliance/ad/ppskit/lf;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->d:Ljava/lang/Class;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/le$a;)Ljava/lang/Class;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->d:Ljava/lang/Class;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/le$a;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/le$a;->a(Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 4

    if-eqz p1, :cond_5

    invoke-interface {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lf;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V

    :cond_5
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/le$a;)Lcom/huawei/openalliance/ad/ppskit/lf;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->c:Lcom/huawei/openalliance/ad/ppskit/lf;

    return-object p0
.end method

.method private b(Ljava/lang/String;)V
    .registers 4

    const-string v0, "AdsCore.PPSApiServiceManager"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/lb;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/lb;-><init>()V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(I)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->c:Lcom/huawei/openalliance/ad/ppskit/lf;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->a:Ljava/lang/String;

    invoke-direct {p0, p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/le$a;->a(Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Landroid/os/IInterface;)V
    .registers 2

    check-cast p1, Lcom/huawei/android/hms/ppskit/e;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/le$a;->a(Lcom/huawei/android/hms/ppskit/e;)V

    return-void
.end method

.method public a(Lcom/huawei/android/hms/ppskit/e;)V
    .registers 5

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "sdk_version"

    const-string v2, "3.4.66.300"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "content"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/le$a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/le$a$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/le$a$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/le$a;)V

    invoke-interface {p1, v1, v0, v2}, Lcom/huawei/android/hms/ppskit/e;->d0(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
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
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/le$a;->b(Ljava/lang/String;)V

    goto :goto_38

    :catch_35
    const-string p1, "remote call RemoteException"

    goto :goto_31

    :goto_38
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    const-string p1, "onServiceCallFailed"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/le$a;->b(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.le.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.le$a$1)
.class Lcom/huawei/openalliance/ad/ppskit/le$a$1;
.super Lcom/huawei/android/hms/ppskit/d$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/le$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/le$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/le$a$1;->b:Lcom/huawei/openalliance/ad/ppskit/le$a;

    invoke-direct {p0}, Lcom/huawei/android/hms/ppskit/d$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;ILjava/lang/String;)V
    .registers 9

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const-string v1, "AdsCore.PPSApiServiceManager"

    if-eqz v0, :cond_21

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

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

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_21
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/lb;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/lb;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(I)V

    const/16 v2, 0xc8

    const/4 v3, -0x1

    if-ne p2, v2, :cond_40

    :try_start_2e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/le$a$1;->b:Lcom/huawei/openalliance/ad/ppskit/le$a;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/le$a;->a(Lcom/huawei/openalliance/ad/ppskit/le$a;)Ljava/lang/Class;

    move-result-object p2

    invoke-static {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lg;->a(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(Ljava/lang/Object;)V

    goto :goto_63

    :catchall_3c
    move-exception p2

    goto :goto_44

    :catch_3e
    move-exception p2

    goto :goto_60

    :cond_40
    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(Ljava/lang/String;)V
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
    invoke-static {v1, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(I)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a(Ljava/lang/String;)V

    goto :goto_63

    :goto_60
    const-string p3, "onCallResult IllegalArgumentException"

    goto :goto_52

    :goto_63
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/le$a$1;->b:Lcom/huawei/openalliance/ad/ppskit/le$a;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/le$a;->b(Lcom/huawei/openalliance/ad/ppskit/le$a;)Lcom/huawei/openalliance/ad/ppskit/lf;

    move-result-object p3

    invoke-static {p2, p3, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/le$a;->a(Lcom/huawei/openalliance/ad/ppskit/le$a;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V

    return-void
.end method
