###### Class com.huawei.openalliance.ad.ppskit.ri (com.huawei.openalliance.ad.ppskit.ri)
.class public Lcom/huawei/openalliance/ad/ppskit/ri;
.super Lcom/huawei/openalliance/ad/ppskit/la;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ppskit/la<",
        "Lcom/huawei/android/hms/ppskit/b;",
        ">;"
    }
.end annotation


# static fields
.field private static final d:Ljava/lang/String; = "com.huawei.android.hms.CHANNEL_SERVICE"

.field private static final e:Ljava/lang/String; = "com.huawei.android.hms.ppskit.PpsChannelInfoService"

.field private static final f:Ljava/lang/String; = "ChannelInfoService"

.field private static g:Lcom/huawei/openalliance/ad/ppskit/ri;

.field private static final h:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/ri;->h:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/la;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ri;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/ri;->h:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ri;->g:Lcom/huawei/openalliance/ad/ppskit/ri;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ri;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ri;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/ri;->g:Lcom/huawei/openalliance/ad/ppskit/ri;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/ri;->g:Lcom/huawei/openalliance/ad/ppskit/ri;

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

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ri;->b(Landroid/os/IBinder;)Lcom/huawei/android/hms/ppskit/b;

    move-result-object p1

    return-object p1
.end method

.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "ChannelInfoService"

    return-object v0
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_17

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ri$a;

    invoke-direct {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ri$a;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    const-wide/16 p1, 0xbb8

    invoke-virtual {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/la;->a(Lcom/huawei/openalliance/ad/ppskit/la$a;J)V

    :cond_17
    :goto_17
    return-void
.end method

.method public b(Landroid/os/IBinder;)Lcom/huawei/android/hms/ppskit/b;
    .registers 4

    sget v0, Lcom/huawei/android/hms/ppskit/b$a;->a:I

    if-nez p1, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    const-string v0, "com.huawei.android.hms.ppskit.IPPSChannelInfoService"

    invoke-interface {p1, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_15

    instance-of v1, v0, Lcom/huawei/android/hms/ppskit/b;

    if-eqz v1, :cond_15

    check-cast v0, Lcom/huawei/android/hms/ppskit/b;

    return-object v0

    :cond_15
    new-instance v0, Lcom/huawei/android/hms/ppskit/b$a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p1, v0, Lcom/huawei/android/hms/ppskit/b$a$a;->a:Landroid/os/IBinder;

    return-object v0
.end method

.method public b()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.android.hms.CHANNEL_SERVICE"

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

.method public g()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.android.hms.ppskit.PpsChannelInfoService"

    return-object v0
.end method

.method public i()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    const-string v0, "42"

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ri.a (com.huawei.openalliance.ad.ppskit.ri$a)
.class Lcom/huawei/openalliance/ad/ppskit/ri$a;
.super Lcom/huawei/openalliance/ad/ppskit/la$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ppskit/la$a<",
        "Lcom/huawei/android/hms/ppskit/b;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/la$a;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ri$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ri$a;->b:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/ri$a;->c:I

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Landroid/os/IInterface;)V
    .registers 2

    check-cast p1, Lcom/huawei/android/hms/ppskit/b;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ri$a;->a(Lcom/huawei/android/hms/ppskit/b;)V

    return-void
.end method

.method public a(Lcom/huawei/android/hms/ppskit/b;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ri$a;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ri$a;->b:Ljava/lang/String;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/ri$a;->c:I

    invoke-interface {p1, v0, v1, v2}, Lcom/huawei/android/hms/ppskit/b;->a(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    const-string p1, "ChannelInfoService"

    const-string v0, "setInstallSource RemoteException"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
