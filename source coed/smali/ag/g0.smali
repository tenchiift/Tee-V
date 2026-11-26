###### Class ag.g0 (ag.g0)
.class public final Lag/g0;
.super Ljava/lang/Object;


# static fields
.field public static a:J

.field public static b:J

.field public static final c:Lcc/n;

.field public static final d:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lag/d0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lag/d0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lag/g0;->c:Lcc/n;

    new-instance v0, Lag/e0;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lag/e0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lag/g0;->d:Lcc/n;

    return-void
.end method

.method public static a(Ljava/lang/Throwable;)Z
    .registers 3

    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    const/4 v1, 0x1

    if-nez v0, :cond_35

    instance-of v0, p0, Ljava/net/SocketException;

    if-nez v0, :cond_35

    instance-of v0, p0, Ljava/net/UnknownHostException;

    if-nez v0, :cond_35

    instance-of v0, p0, Ljava/net/MalformedURLException;

    if-nez v0, :cond_35

    instance-of v0, p0, Ljavax/net/ssl/SSLException;

    if-nez v0, :cond_35

    instance-of v0, p0, Ljava/io/FileNotFoundException;

    if-nez v0, :cond_35

    instance-of v0, p0, Ljava/lang/OutOfMemoryError;

    if-eqz v0, :cond_1e

    return v1

    :cond_1e
    if-eqz p0, :cond_29

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    goto :goto_2a

    :cond_29
    const/4 p0, 0x0

    :goto_2a
    const-string v0, "android.os.DeadSystemException"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    return v1

    :cond_33
    const/4 p0, 0x0

    return p0

    :cond_35
    return v1
.end method

.method public static b(Ljava/lang/Exception;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0}, Lag/g0;->a(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_38

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Lag/g0;->a(Ljava/lang/Throwable;)Z

    move-result v0

    if-nez v0, :cond_38

    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz p1, :cond_1b

    const-string v0, "param"

    invoke-static {v0, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    goto :goto_1d

    :cond_1b
    sget-object p1, Ldc/v;->a:Ldc/v;

    :goto_1d
    sget-boolean v0, Lxh/b;->c:Z

    if-nez v0, :cond_22

    goto :goto_38

    :cond_22
    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lxh/c;

    invoke-interface {v1, p0, p1}, Lxh/c;->d(Ljava/lang/Throwable;Ljava/util/Map;)V

    goto :goto_28

    :cond_38
    :goto_38
    return-void
.end method

.method public static c(JLpc/a;)V
    .registers 6

    sget-object v0, Lag/g0;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    new-instance v1, Lag/f0;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v2}, Lag/f0;-><init>(Lpc/a;I)V

    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, p0, p1, p2}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method

.method public static d(Lpc/a;)V
    .registers 3

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1, p0}, Lag/g0;->c(JLpc/a;)V

    return-void
.end method

###### Class ag.g0.a (ag.g0$a)
.class public final Lag/g0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lag/g0$a;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 5

    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Lag/g0$a;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    const-string v2, "exec-"

    invoke-static {v1, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method
