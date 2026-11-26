###### Class com.huawei.openalliance.ad.ppskit.ld (com.huawei.openalliance.ad.ppskit.ld)
.class public Lcom/huawei/openalliance/ad/ppskit/ld;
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

.field private static final f:Ljava/lang/String; = "PPSApiServiceManager"

.field private static g:Lcom/huawei/openalliance/ad/ppskit/ld;

.field private static final h:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ld;->h:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/la;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ld;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ld;->h:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ld;->g:Lcom/huawei/openalliance/ad/ppskit/ld;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ld;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ld;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/ld;->g:Lcom/huawei/openalliance/ad/ppskit/ld;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ld;->g:Lcom/huawei/openalliance/ad/ppskit/ld;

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

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ld;->b(Landroid/os/IBinder;)Lcom/huawei/android/hms/ppskit/e;

    move-result-object p1

    return-object p1
.end method

.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "PPSApiServiceManager"

    return-object v0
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

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public e()V
    .registers 1

    return-void
.end method

.method public f()V
    .registers 1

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

.method public k()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ld;->a()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onRequestingAd"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ld$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ld$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/ld$1;)V

    const-wide/16 v1, 0xbb8

    invoke-virtual {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la$a;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ld.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ld$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/ld$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.ppskit.ld.a (com.huawei.openalliance.ad.ppskit.ld$a)
.class Lcom/huawei/openalliance/ad/ppskit/ld$a;
.super Lcom/huawei/openalliance/ad/ppskit/la$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ppskit/la$a<",
        "Lcom/huawei/android/hms/ppskit/e;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/la$a;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ld$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/ld$a;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Landroid/os/IInterface;)V
    .registers 2

    check-cast p1, Lcom/huawei/android/hms/ppskit/e;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ld$a;->a(Lcom/huawei/android/hms/ppskit/e;)V

    return-void
.end method

.method public a(Lcom/huawei/android/hms/ppskit/e;)V
    .registers 3

    :try_start_0
    invoke-interface {p1}, Lcom/huawei/android/hms/ppskit/e;->a()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    const-string p1, "PPSApiServiceManager"

    const-string v0, "OnRequestingAdTask RemoteException"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
