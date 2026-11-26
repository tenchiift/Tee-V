###### Class com.huawei.openalliance.ad.download.app.b (com.huawei.openalliance.ad.download.app.b)
.class public Lcom/huawei/openalliance/ad/download/app/b;
.super Ljava/lang/Object;


# static fields
.field private static final B:Ljava/lang/String; = "reserveappstatus"

.field private static final C:Ljava/lang/String; = "com.huawei.hms.pps.action.APP_RESERVE_STATUS_CHANGED"

.field private static final Code:Ljava/lang/String; = "AgReserveDownloadManager"

.field private static final D:Ljava/lang/String; = "com.huawei.appmarket.RECV_THIRD_COMMON_MSG"

.field private static final F:I = 0x2

.field private static final I:Ljava/lang/String; = "com.huawei.appgallery.reserveappstatus"

.field private static L:Lcom/huawei/openalliance/ad/download/app/b; = null

.field private static final S:Ljava/lang/String; = "callerpackage"

.field private static final V:[B

.field private static final Z:Ljava/lang/String; = "reserveapp"


# instance fields
.field private a:Lcom/huawei/openalliance/ad/download/app/b$a;

.field private b:Lcom/huawei/openalliance/ad/download/app/b$c;

.field private c:Lcom/huawei/openalliance/ad/download/f;

.field private d:Landroid/content/Context;

.field private e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/WeakHashMap<",
            "Lcom/huawei/openalliance/ad/download/g;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/download/app/b;->V:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    const-string v0, "AgReserveDownloadManager"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/download/app/b;->e:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/b;->d:Landroid/content/Context;

    :try_start_12
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/app/b;->Code()V
    :try_end_15
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_15} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_15} :catch_16

    return-void

    :catch_16
    const-string p1, "registerReceiver Exception"

    :goto_18
    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1f

    :catch_1c
    const-string p1, "registerReceiver IllegalStateException"

    goto :goto_18

    :goto_1f
    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/download/app/b;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/b;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/download/app/b;->L:Lcom/huawei/openalliance/ad/download/app/b;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/b;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/download/app/b;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/download/app/b;->L:Lcom/huawei/openalliance/ad/download/app/b;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/download/app/b;->L:Lcom/huawei/openalliance/ad/download/app/b;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private declared-synchronized Code(Ljava/lang/String;)Ljava/util/WeakHashMap;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/WeakHashMap<",
            "Lcom/huawei/openalliance/ad/download/g;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/b;->e:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/WeakHashMap;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-object p1

    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method private Code()V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/b$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/download/app/b$a;-><init>(Lcom/huawei/openalliance/ad/download/app/b;Lcom/huawei/openalliance/ad/download/app/b$1;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/b;->a:Lcom/huawei/openalliance/ad/download/app/b$a;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "com.huawei.appgallery.reserveappstatus"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/download/app/b;->d:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/download/app/b;->a:Lcom/huawei/openalliance/ad/download/app/b$a;

    const-string v4, "com.huawei.appmarket.RECV_THIRD_COMMON_MSG"

    invoke-virtual {v2, v3, v0, v4, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/b$c;

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/download/app/b$c;-><init>(Lcom/huawei/openalliance/ad/download/app/b;Lcom/huawei/openalliance/ad/download/app/b$1;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/app/b;->b:Lcom/huawei/openalliance/ad/download/app/b$c;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "com.huawei.hms.pps.action.APP_RESERVE_STATUS_CHANGED"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/download/app/b;->d:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/download/app/b;->b:Lcom/huawei/openalliance/ad/download/app/b$c;

    const-string v4, "com.huawei.permission.app.DOWNLOAD"

    invoke-virtual {v2, v3, v0, v4, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    return-void
.end method

.method private Code(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    const-string v0, "AgReserveDownloadManager"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    new-instance v3, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-direct {v3, p2}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v4, "com.huawei.hms.pps.action.APP_RESERVE_STATUS_CHANGED"

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4c

    if-nez p1, :cond_18

    goto :goto_4c

    :cond_18
    const-string p2, "callerpackage"

    invoke-virtual {v3, p2}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_39

    const-string v3, "caller does not match, caller %s, currentPackage %s."

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p2, v4, v2

    aput-object p1, v4, v1

    invoke-static {v0, v3, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :catch_35
    move-exception p1

    goto :goto_56

    :catch_37
    move-exception p1

    goto :goto_68

    :cond_39
    const-string p1, "reserveappstatus"

    const/4 p2, -0x1

    invoke-virtual {v3, p1, p2}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-nez p1, :cond_48

    const-string p1, "silent reserve failed no need to notify"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_48
    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Landroid/content/Intent;)V

    return-void

    :cond_4c
    :goto_4c
    const-string p1, "reserve onReceive inValid para %s."

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p2, v3, v2

    invoke-static {v0, p1, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_55
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_55} :catch_37
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_55} :catch_35

    return-void

    :goto_56
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "silent reserve onReceive Exception: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_79

    :goto_68
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "silent reserve onReceive IllegalStateException: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_79
    return-void
.end method

.method private Code(Landroid/content/Intent;)V
    .registers 7

    const-string v0, "reserveapp"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "reserveappstatus"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "AgReserveDownloadManager"

    const-string v4, "reserve status: %s"

    invoke-static {v1, v4, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v3, 0x2

    if-ne p1, v3, :cond_22

    const/4 p1, 0x1

    :cond_22
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2e

    const-string p1, "pkg is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2e
    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Ljava/lang/String;I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/download/app/b;Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/download/app/b;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Landroid/content/Intent;)V

    return-void
.end method

.method private Code(Ljava/lang/String;I)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Ljava/lang/String;)Ljava/util/WeakHashMap;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result v1

    if-lez v1, :cond_26

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/download/g;

    if-eqz v1, :cond_14

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/download/f;->Code(Ljava/lang/String;I)V

    goto :goto_14

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/b;->c:Lcom/huawei/openalliance/ad/download/f;

    if-eqz v0, :cond_2d

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/download/f;->Code(Ljava/lang/String;I)V

    :cond_2d
    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/b;->d:Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/download/app/b$b;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/download/app/b$b;-><init>(Lcom/huawei/openalliance/ad/download/app/b$1;)V

    const-class v2, Ljava/lang/String;

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/download/app/c;->Z(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/download/f;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/b;->c:Lcom/huawei/openalliance/ad/download/f;

    return-void
.end method

.method public declared-synchronized Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/download/g;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/b;->e:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/WeakHashMap;

    if-nez v0, :cond_18

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/app/b;->e:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_1e

    :cond_18
    :goto_18
    const/4 p1, 0x0

    invoke-virtual {v0, p2, p1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_16

    monitor-exit p0

    return-void

    :goto_1e
    :try_start_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_16

    throw p1
.end method

.method public declared-synchronized V(Ljava/lang/String;Lcom/huawei/openalliance/ad/download/g;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/b;->e:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/WeakHashMap;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result v1

    if-lez v1, :cond_22

    invoke-virtual {v0, p2}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->size()I

    move-result p2

    if-gtz p2, :cond_22

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/b;->e:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1f
    .catchall {:try_start_1 .. :try_end_1f} :catchall_20

    goto :goto_22

    :catchall_20
    move-exception p1

    goto :goto_24

    :cond_22
    :goto_22
    monitor-exit p0

    return-void

    :goto_24
    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_20

    throw p1
.end method

###### Class com.huawei.openalliance.ad.download.app.b.AnonymousClass1 (com.huawei.openalliance.ad.download.app.b$1)
.class synthetic Lcom/huawei/openalliance/ad/download/app/b$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.download.app.b.a (com.huawei.openalliance.ad.download.app.b$a)
.class Lcom/huawei/openalliance/ad/download/app/b$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/b;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/download/app/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/b$a;->Code:Lcom/huawei/openalliance/ad/download/app/b;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/download/app/b;Lcom/huawei/openalliance/ad/download/app/b$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/b$a;-><init>(Lcom/huawei/openalliance/ad/download/app/b;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const-string p1, "reserve broadcast."

    const-string v0, "AgReserveDownloadManager"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const/4 v1, 0x1

    :try_start_9
    new-instance v2, Lcom/huawei/openalliance/ad/utils/SafeIntent;

    invoke-direct {v2, p2}, Lcom/huawei/openalliance/ad/utils/SafeIntent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/utils/SafeIntent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v3, "com.huawei.appgallery.reserveappstatus"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_28

    const-string v2, "inValid para %s."

    new-array v3, v1, [Ljava/lang/Object;

    aput-object p2, v3, p1

    invoke-static {v0, v2, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :catch_24
    move-exception p2

    goto :goto_2e

    :catch_26
    move-exception p2

    goto :goto_40

    :cond_28
    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/b$a;->Code:Lcom/huawei/openalliance/ad/download/app/b;

    invoke-static {p2, v2}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Lcom/huawei/openalliance/ad/download/app/b;Landroid/content/Intent;)V
    :try_end_2d
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_2d} :catch_26
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_2d} :catch_24

    return-void

    :goto_2e
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, p1

    const-string p1, "reserve onReceive Exception: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_51

    :goto_40
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p2, v1, p1

    const-string p1, "reserve onReceive IllegalStateException: %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_51
    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.b.C0139b (com.huawei.openalliance.ad.download.app.b$b)
.class Lcom/huawei/openalliance/ad/download/app/b$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/download/app/b$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/app/b$b;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "AgReserveDownloadManager"

    const-string v0, "reserve app %s."

    invoke-static {p1, v0, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.b.c (com.huawei.openalliance.ad.download.app.b$c)
.class Lcom/huawei/openalliance/ad/download/app/b$c;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/b;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/download/app/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/b$c;->Code:Lcom/huawei/openalliance/ad/download/app/b;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/download/app/b;Lcom/huawei/openalliance/ad/download/app/b$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/download/app/b$c;-><init>(Lcom/huawei/openalliance/ad/download/app/b;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    const-string v0, "AgReserveDownloadManager"

    const-string v1, "silent reserve broadcast."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/b$c;->Code:Lcom/huawei/openalliance/ad/download/app/b;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Lcom/huawei/openalliance/ad/download/app/b;Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
