###### Class com.huawei.openalliance.ad.ppskit.mn (com.huawei.openalliance.ad.ppskit.mn)
.class public Lcom/huawei/openalliance/ad/ppskit/mn;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "CreativeHttpServer"


# instance fields
.field private final b:Lcom/huawei/openalliance/ad/ppskit/ml;

.field private final c:Lcom/huawei/openalliance/ad/ppskit/nd;

.field private final d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private e:I

.field private f:Ljava/net/ServerSocket;

.field private g:Lcom/huawei/openalliance/ad/ppskit/mn$b;

.field private h:Z

.field private i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

.field private j:Z


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ml;Lcom/huawei/openalliance/ad/ppskit/nd;Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->d:Ljava/util/Map;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->j:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->b:Lcom/huawei/openalliance/ad/ppskit/ml;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->c:Lcom/huawei/openalliance/ad/ppskit/nd;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/mn;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/mn;->c()V

    return-void
.end method

.method private c()V
    .registers 7

    const-string v0, "CreativeHttpServer"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->f:Ljava/net/ServerSocket;

    if-nez v1, :cond_7

    goto :goto_40

    :cond_7
    :goto_7
    :try_start_7
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_40

    const-string v1, "register listener running..."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->f:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v1

    const-string v2, "accept a new socket: %s, data consume exceed max limit or stream error: %s "

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->j:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v5, 0x1

    aput-object v3, v4, v5

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->j:Z

    if-eqz v2, :cond_35

    goto :goto_40

    :cond_35
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/mn$2;

    invoke-direct {v2, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/mn$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/mn;Ljava/net/Socket;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->l(Ljava/lang/Runnable;)V
    :try_end_3d
    .catchall {:try_start_7 .. :try_end_3d} :catchall_3e

    goto :goto_7

    :catchall_3e
    move-exception v1

    goto :goto_41

    :cond_40
    :goto_40
    return-void

    :goto_41
    const-string v2, "register socket listener error! exception: "

    invoke-static {v2, v0, v1}, La9/b;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->e:I

    return v0
.end method

.method public a(Landroid/content/Context;)V
    .registers 6

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->h:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const v0, 0x7f130401

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    new-instance v1, Ljava/net/ServerSocket;

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-direct {v1, v2, v3, v0}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->f:Ljava/net/ServerSocket;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mn$b;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/mn$b;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->g:Lcom/huawei/openalliance/ad/ppskit/mn$b;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->f:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->e:I

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mt;->a(Ljava/lang/String;I)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/mn$1;

    const-string v0, "mediaCache"

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/mn$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/mn;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->g:Lcom/huawei/openalliance/ad/ppskit/mn$b;

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->h:Z

    return-void
.end method

.method public a(Ljava/net/Socket;)V
    .registers 7

    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mr;->a(Ljava/io/InputStream;)Lcom/huawei/openalliance/ad/ppskit/mr;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/my;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->c:Lcom/huawei/openalliance/ad/ppskit/nd;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->b:Lcom/huawei/openalliance/ad/ppskit/ml;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->d:Ljava/util/Map;

    invoke-direct {v1, v0, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/my;-><init>(Lcom/huawei/openalliance/ad/ppskit/mr;Lcom/huawei/openalliance/ad/ppskit/nd;Lcom/huawei/openalliance/ad/ppskit/ml;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->i:Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView$b;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/mn$a;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/mn$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/mn;)V

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Lcom/huawei/openalliance/ad/ppskit/ms;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/my;->a(Ljava/net/Socket;)V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_24

    return-void

    :catchall_24
    move-exception p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_2f

    const/4 v0, 0x3

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    :cond_2f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "CreativeHttpServer"

    const-string v1, "process socket failed, %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->j:Z

    return-void
.end method

.method public b()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn;->h:Z

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.mn.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.mn$1)
.class Lcom/huawei/openalliance/ad/ppskit/mn$1;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/mn;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mn;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mn$1;->a:Lcom/huawei/openalliance/ad/ppskit/mn;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn$1;->a:Lcom/huawei/openalliance/ad/ppskit/mn;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mn;->a(Lcom/huawei/openalliance/ad/ppskit/mn;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mn.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.mn$2)
.class Lcom/huawei/openalliance/ad/ppskit/mn$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/net/Socket;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/mn;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mn;Ljava/net/Socket;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mn$2;->b:Lcom/huawei/openalliance/ad/ppskit/mn;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mn$2;->a:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn$2;->b:Lcom/huawei/openalliance/ad/ppskit/mn;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mn$2;->a:Ljava/net/Socket;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mn;->a(Ljava/net/Socket;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mn.a (com.huawei.openalliance.ad.ppskit.mn$a)
.class Lcom/huawei/openalliance/ad/ppskit/mn$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ms;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/mn;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/mn;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn$a;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mn$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/mn;

    if-eqz v0, :cond_e

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mn;->a(Z)V

    :cond_e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.mn.b (com.huawei.openalliance.ad.ppskit.mn$b)
.class public Lcom/huawei/openalliance/ad/ppskit/mn$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "CreativeHttpServer"

    const-string v0, "register socket listener error: %s"

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
