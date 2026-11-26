###### Class com.huawei.openalliance.ad.inter.d (com.huawei.openalliance.ad.inter.d)
.class public Lcom/huawei/openalliance/ad/inter/d;
.super Ljava/lang/Object;


# static fields
.field private static I:Lcom/huawei/openalliance/ad/inter/d;

.field private static final Z:[B


# instance fields
.field private B:Landroid/content/Context;

.field private C:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/inter/d$b;",
            ">;>;"
        }
    .end annotation
.end field

.field private S:Lcom/huawei/openalliance/ad/inter/d$a;

.field private V:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/inter/d;->Z:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/d;->V:Z

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/d;->C:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/d;->B:Landroid/content/Context;

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/inter/d;->Z:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/inter/d;->I:Lcom/huawei/openalliance/ad/inter/d;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/inter/d;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/inter/d;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/inter/d;->I:Lcom/huawei/openalliance/ad/inter/d;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/inter/d;->I:Lcom/huawei/openalliance/ad/inter/d;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/d;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/d;->Z()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/inter/d;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/d;->V:Z

    return p1
.end method

.method private Z()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/d;->C:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/d;->C:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_e

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/d$b;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/inter/d$b;->Code()V

    goto :goto_e

    :cond_2a
    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/d$b;)V
    .registers 4

    if-eqz p1, :cond_c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/d;->C:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/d;->V:Z

    return-void
.end method

.method public I()V
    .registers 4

    const-string v0, "ExSplashStartReceiver"

    :try_start_2
    const-string v1, "unregister receiver"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/d;->S:Lcom/huawei/openalliance/ad/inter/d$a;

    if-eqz v1, :cond_1d

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/d;->B:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/d;->S:Lcom/huawei/openalliance/ad/inter/d$a;
    :try_end_13
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_13} :catch_1a
    .catchall {:try_start_2 .. :try_end_13} :catchall_14

    return-void

    :catchall_14
    const-string v1, "unregisterReceiver exception"

    :goto_16
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d

    :catch_1a
    const-string v1, "unregisterReceiver IllegalStateException"

    goto :goto_16

    :cond_1d
    :goto_1d
    return-void
.end method

.method public V()V
    .registers 8

    const-string v0, "com.huawei.permission.app.DOWNLOAD"

    const-string v1, "com.huawei.hms.ads.EXSPLASH_BEGIN"

    const-string v2, "ExSplashStartReceiver"

    :try_start_6
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/d;->I()V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/inter/d;->B:Landroid/content/Context;

    invoke-static {v3}, Lcom/huawei/hms/ads/cl;->B(Landroid/content/Context;)Z

    move-result v3

    if-nez v3, :cond_17

    const-string v0, "not inner device, no need to register"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/d;->B:Landroid/content/Context;

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v3, v0, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    move-result-object v4

    if-eqz v4, :cond_42

    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_42

    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    const-string v1, "isExSplashStart"

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/inter/d;->V:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/d;->B:Landroid/content/Context;

    invoke-virtual {v1, v4}, Landroid/content/Context;->removeStickyBroadcast(Landroid/content/Intent;)V

    :cond_42
    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/d;->S:Lcom/huawei/openalliance/ad/inter/d$a;

    if-nez v1, :cond_4d

    new-instance v1, Lcom/huawei/openalliance/ad/inter/d$a;

    invoke-direct {v1, p0, v5}, Lcom/huawei/openalliance/ad/inter/d$a;-><init>(Lcom/huawei/openalliance/ad/inter/d;Lcom/huawei/openalliance/ad/inter/d$1;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/d;->S:Lcom/huawei/openalliance/ad/inter/d$a;

    :cond_4d
    const-string v1, "register receiver"

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/d;->B:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/d;->S:Lcom/huawei/openalliance/ad/inter/d$a;

    invoke-virtual {v1, v4, v3, v0, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;
    :try_end_59
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_59} :catch_60
    .catchall {:try_start_6 .. :try_end_59} :catchall_5a

    return-void

    :catchall_5a
    const-string v0, "registerReceiver Exception"

    :goto_5c
    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_63

    :catch_60
    const-string v0, "registerReceiver IllegalStateException"

    goto :goto_5c

    :goto_63
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/d$b;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/d;->C:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_b

    goto :goto_2f

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/d;->C:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/inter/d$b;

    if-eqz v2, :cond_27

    if-ne v2, p1, :cond_11

    :cond_27
    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/d;->C:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_2c
    .catchall {:try_start_0 .. :try_end_2c} :catchall_2d

    goto :goto_11

    :catchall_2d
    move-exception p1

    goto :goto_30

    :cond_2f
    :goto_2f
    return-void

    :goto_30
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "ExSplashStartReceiver"

    const-string v1, "removeStartListener err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.d.AnonymousClass1 (com.huawei.openalliance.ad.inter.d$1)
.class synthetic Lcom/huawei/openalliance/ad/inter/d$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.inter.d.a (com.huawei.openalliance.ad.inter.d$a)
.class Lcom/huawei/openalliance/ad/inter/d$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/d;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/inter/d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/d$a;->Code:Lcom/huawei/openalliance/ad/inter/d;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/inter/d;Lcom/huawei/openalliance/ad/inter/d$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/d$a;-><init>(Lcom/huawei/openalliance/ad/inter/d;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const-string v0, "onReceive"

    const-string v1, "ExSplashStartReceiver"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_a

    goto :goto_27

    :cond_a
    const/4 v0, 0x1

    :try_start_b
    const-string v2, "com.huawei.hms.ads.EXSPLASH_BEGIN"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/d$a;->Code:Lcom/huawei/openalliance/ad/inter/d;

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/inter/d;->Code(Lcom/huawei/openalliance/ad/inter/d;Z)Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/d$a;->Code:Lcom/huawei/openalliance/ad/inter/d;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/inter/d;->Code(Lcom/huawei/openalliance/ad/inter/d;)V

    invoke-virtual {p1, p2}, Landroid/content/Context;->removeStickyBroadcast(Landroid/content/Intent;)V
    :try_end_24
    .catchall {:try_start_b .. :try_end_24} :catchall_25

    return-void

    :catchall_25
    move-exception p1

    goto :goto_28

    :cond_27
    :goto_27
    return-void

    :goto_28
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "ExSplashBeginReceiver err: %s"

    invoke-static {v1, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.inter.d.b (com.huawei.openalliance.ad.inter.d$b)
.class public interface abstract Lcom/huawei/openalliance/ad/inter/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract Code()V
.end method
