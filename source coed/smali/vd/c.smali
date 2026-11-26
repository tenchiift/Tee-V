###### Class vd.c (vd.c)
.class public Lvd/c;
.super Lvd/j0;


# static fields
.field private static final Companion:Lvd/c$a;

.field private static final IDLE_TIMEOUT_MILLIS:J

.field private static final IDLE_TIMEOUT_NANOS:J

.field private static final STATE_CANCELED:I = 0x3

.field private static final STATE_IDLE:I = 0x0

.field private static final STATE_IN_QUEUE:I = 0x1

.field private static final STATE_TIMED_OUT:I = 0x2

.field private static final TIMEOUT_WRITE_SIZE:I = 0x10000

.field private static final condition:Ljava/util/concurrent/locks/Condition;

.field private static head:Lvd/c;

.field private static final lock:Ljava/util/concurrent/locks/ReentrantLock;


# instance fields
.field private next:Lvd/c;

.field private state:I

.field private timeoutAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lvd/c$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lvd/c;->Companion:Lvd/c$a;

    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lvd/c;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->newCondition()Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    sput-object v0, Lvd/c;->condition:Ljava/util/concurrent/locks/Condition;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x3c

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lvd/c;->IDLE_TIMEOUT_MILLIS:J

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v0

    sput-wide v0, Lvd/c;->IDLE_TIMEOUT_NANOS:J

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lvd/j0;-><init>()V

    return-void
.end method

.method public static final synthetic access$getCompanion$p()Lvd/c$a;
    .registers 1

    sget-object v0, Lvd/c;->Companion:Lvd/c$a;

    return-object v0
.end method

.method public static final synthetic access$getCondition$cp()Ljava/util/concurrent/locks/Condition;
    .registers 1

    sget-object v0, Lvd/c;->condition:Ljava/util/concurrent/locks/Condition;

    return-object v0
.end method

.method public static final synthetic access$getHead$cp()Lvd/c;
    .registers 1

    sget-object v0, Lvd/c;->head:Lvd/c;

    return-object v0
.end method

.method public static final synthetic access$getIDLE_TIMEOUT_MILLIS$cp()J
    .registers 2

    sget-wide v0, Lvd/c;->IDLE_TIMEOUT_MILLIS:J

    return-wide v0
.end method

.method public static final synthetic access$getIDLE_TIMEOUT_NANOS$cp()J
    .registers 2

    sget-wide v0, Lvd/c;->IDLE_TIMEOUT_NANOS:J

    return-wide v0
.end method

.method public static final synthetic access$getLock$cp()Ljava/util/concurrent/locks/ReentrantLock;
    .registers 1

    sget-object v0, Lvd/c;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    return-object v0
.end method

.method public static final synthetic access$getNext$p(Lvd/c;)Lvd/c;
    .registers 1

    iget-object p0, p0, Lvd/c;->next:Lvd/c;

    return-object p0
.end method

.method public static final synthetic access$remainingNanos(Lvd/c;J)J
    .registers 3

    invoke-direct {p0, p1, p2}, Lvd/c;->remainingNanos(J)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final synthetic access$setHead$cp(Lvd/c;)V
    .registers 1

    sput-object p0, Lvd/c;->head:Lvd/c;

    return-void
.end method

.method public static final synthetic access$setNext$p(Lvd/c;Lvd/c;)V
    .registers 2

    iput-object p1, p0, Lvd/c;->next:Lvd/c;

    return-void
.end method

.method public static final synthetic access$setState$p(Lvd/c;I)V
    .registers 2

    iput p1, p0, Lvd/c;->state:I

    return-void
.end method

.method public static final synthetic access$setTimeoutAt$p(Lvd/c;J)V
    .registers 3

    iput-wide p1, p0, Lvd/c;->timeoutAt:J

    return-void
.end method

.method private final remainingNanos(J)J
    .registers 5

    iget-wide v0, p0, Lvd/c;->timeoutAt:J

    sub-long/2addr v0, p1

    return-wide v0
.end method


# virtual methods
.method public final access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;
    .registers 2

    invoke-virtual {p0, p1}, Lvd/c;->newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    return-object p1
.end method

.method public cancel()V
    .registers 4

    invoke-super {p0}, Lvd/j0;->cancel()V

    sget-object v0, Lvd/c;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_8
    iget v1, p0, Lvd/c;->state:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_18

    sget-object v1, Lvd/c;->Companion:Lvd/c$a;

    invoke-static {v1, p0}, Lvd/c$a;->b(Lvd/c$a;Lvd/c;)V

    const/4 v1, 0x3

    iput v1, p0, Lvd/c;->state:I

    goto :goto_18

    :catchall_16
    move-exception v1

    goto :goto_1e

    :cond_18
    :goto_18
    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_16

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :goto_1e
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public final enter()V
    .registers 7

    invoke-virtual {p0}, Lvd/j0;->timeoutNanos()J

    move-result-wide v0

    invoke-virtual {p0}, Lvd/j0;->hasDeadline()Z

    move-result v2

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-nez v5, :cond_11

    if-nez v2, :cond_11

    return-void

    :cond_11
    sget-object v3, Lvd/c;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_16
    iget v4, p0, Lvd/c;->state:I

    if-nez v4, :cond_2a

    const/4 v4, 0x1

    iput v4, p0, Lvd/c;->state:I

    sget-object v4, Lvd/c;->Companion:Lvd/c$a;

    invoke-static {v4, p0, v0, v1, v2}, Lvd/c$a;->a(Lvd/c$a;Lvd/c;JZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_24
    .catchall {:try_start_16 .. :try_end_24} :catchall_28

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_28
    move-exception v0

    goto :goto_32

    :cond_2a
    :try_start_2a
    const-string v0, "Unbalanced enter/exit"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_28

    :goto_32
    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method

.method public final exit()Z
    .registers 6

    sget-object v0, Lvd/c;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_5
    iget v1, p0, Lvd/c;->state:I

    const/4 v2, 0x0

    iput v2, p0, Lvd/c;->state:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_18

    sget-object v1, Lvd/c;->Companion:Lvd/c$a;

    invoke-static {v1, p0}, Lvd/c$a;->b(Lvd/c$a;Lvd/c;)V
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_16

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    :catchall_16
    move-exception v1

    goto :goto_20

    :cond_18
    const/4 v4, 0x2

    if-ne v1, v4, :cond_1c

    const/4 v2, 0x1

    :cond_1c
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return v2

    :goto_20
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
.end method

.method public newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;
    .registers 4

    new-instance v0, Ljava/io/InterruptedIOException;

    const-string v1, "timeout"

    invoke-direct {v0, v1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_c

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    :cond_c
    return-object v0
.end method

.method public final sink(Lvd/g0;)Lvd/g0;
    .registers 3

    new-instance v0, Lvd/c$c;

    invoke-direct {v0, p0, p1}, Lvd/c$c;-><init>(Lvd/c;Lvd/g0;)V

    return-object v0
.end method

.method public final source(Lvd/i0;)Lvd/i0;
    .registers 3

    new-instance v0, Lvd/c$d;

    invoke-direct {v0, p0, p1}, Lvd/c$d;-><init>(Lvd/c;Lvd/i0;)V

    return-object v0
.end method

.method public timedOut()V
    .registers 1

    return-void
.end method

.method public final withTimeout(Lpc/a;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lpc/a<",
            "+TT;>;)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lvd/c;->enter()V

    :try_start_3
    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_7} :catch_16
    .catchall {:try_start_3 .. :try_end_7} :catchall_14

    invoke-virtual {p0}, Lvd/c;->exit()Z

    move-result v0

    if-nez v0, :cond_e

    return-object p1

    :cond_e
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    :catchall_14
    move-exception p1

    goto :goto_23

    :catch_16
    move-exception p1

    :try_start_17
    invoke-virtual {p0}, Lvd/c;->exit()Z

    move-result v0

    if-nez v0, :cond_1e

    goto :goto_22

    :cond_1e
    invoke-virtual {p0, p1}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    :goto_22
    throw p1
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_14

    :goto_23
    invoke-virtual {p0}, Lvd/c;->exit()Z

    throw p1
.end method

###### Class vd.c.a (vd.c$a)
.class public final Lvd/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static final a(Lvd/c$a;Lvd/c;JZ)V
    .registers 9

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object p0

    if-nez p0, :cond_1f

    new-instance p0, Lvd/c;

    invoke-direct {p0}, Lvd/c;-><init>()V

    invoke-static {p0}, Lvd/c;->access$setHead$cp(Lvd/c;)V

    new-instance p0, Lvd/c$b;

    const-string v0, "Okio Watchdog"

    invoke-direct {p0, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    :cond_1f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, p2, v2

    if-eqz p0, :cond_39

    if-eqz p4, :cond_39

    invoke-virtual {p1}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-static {p2, p3, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    add-long/2addr p2, v0

    invoke-static {p1, p2, p3}, Lvd/c;->access$setTimeoutAt$p(Lvd/c;J)V

    goto :goto_49

    :cond_39
    if-eqz p0, :cond_40

    add-long/2addr p2, v0

    invoke-static {p1, p2, p3}, Lvd/c;->access$setTimeoutAt$p(Lvd/c;J)V

    goto :goto_49

    :cond_40
    if-eqz p4, :cond_81

    invoke-virtual {p1}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide p2

    invoke-static {p1, p2, p3}, Lvd/c;->access$setTimeoutAt$p(Lvd/c;J)V

    :goto_49
    invoke-static {p1, v0, v1}, Lvd/c;->access$remainingNanos(Lvd/c;J)J

    move-result-wide p2

    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object p0

    :goto_51
    invoke-static {p0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object p4

    if-eqz p4, :cond_69

    invoke-static {p0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object p4

    invoke-static {p4, v0, v1}, Lvd/c;->access$remainingNanos(Lvd/c;J)J

    move-result-wide v2

    cmp-long p4, p2, v2

    if-gez p4, :cond_64

    goto :goto_69

    :cond_64
    invoke-static {p0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object p0

    goto :goto_51

    :cond_69
    :goto_69
    invoke-static {p0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object p2

    invoke-static {p1, p2}, Lvd/c;->access$setNext$p(Lvd/c;Lvd/c;)V

    invoke-static {p0, p1}, Lvd/c;->access$setNext$p(Lvd/c;Lvd/c;)V

    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object p1

    if-ne p0, p1, :cond_80

    invoke-static {}, Lvd/c;->access$getCondition$cp()Ljava/util/concurrent/locks/Condition;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/concurrent/locks/Condition;->signal()V

    :cond_80
    return-void

    :cond_81
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0
.end method

.method public static final b(Lvd/c$a;Lvd/c;)V
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object p0

    :goto_7
    if-eqz p0, :cond_20

    invoke-static {p0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object v0

    if-ne v0, p1, :cond_1b

    invoke-static {p1}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object v0

    invoke-static {p0, v0}, Lvd/c;->access$setNext$p(Lvd/c;Lvd/c;)V

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lvd/c;->access$setNext$p(Lvd/c;Lvd/c;)V

    return-void

    :cond_1b
    invoke-static {p0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object p0

    goto :goto_7

    :cond_20
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "node was not found in the queue"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static c()Lvd/c;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object v0

    invoke-static {v0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_39

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    invoke-static {}, Lvd/c;->access$getCondition$cp()Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    invoke-static {}, Lvd/c;->access$getIDLE_TIMEOUT_MILLIS$cp()J

    move-result-wide v4

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v4, v5, v6}, Ljava/util/concurrent/locks/Condition;->await(JLjava/util/concurrent/TimeUnit;)Z

    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object v0

    invoke-static {v0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object v0

    if-nez v0, :cond_38

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long/2addr v4, v2

    invoke-static {}, Lvd/c;->access$getIDLE_TIMEOUT_NANOS$cp()J

    move-result-wide v2

    cmp-long v0, v4, v2

    if-ltz v0, :cond_38

    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object v0

    return-object v0

    :cond_38
    return-object v1

    :cond_39
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lvd/c;->access$remainingNanos(Lvd/c;J)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_51

    invoke-static {}, Lvd/c;->access$getCondition$cp()Ljava/util/concurrent/locks/Condition;

    move-result-object v0

    sget-object v4, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v2, v3, v4}, Ljava/util/concurrent/locks/Condition;->await(JLjava/util/concurrent/TimeUnit;)Z

    return-object v1

    :cond_51
    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object v2

    invoke-static {v0}, Lvd/c;->access$getNext$p(Lvd/c;)Lvd/c;

    move-result-object v3

    invoke-static {v2, v3}, Lvd/c;->access$setNext$p(Lvd/c;Lvd/c;)V

    invoke-static {v0, v1}, Lvd/c;->access$setNext$p(Lvd/c;Lvd/c;)V

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lvd/c;->access$setState$p(Lvd/c;I)V

    return-object v0
.end method

###### Class vd.c.b (vd.c$b)
.class public final Lvd/c$b;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# virtual methods
.method public final run()V
    .registers 4

    :catch_0
    :cond_0
    :goto_0
    :try_start_0
    invoke-static {}, Lvd/c;->access$getCompanion$p()Lvd/c$a;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lvd/c;->access$getLock$cp()Ljava/util/concurrent/locks/ReentrantLock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V
    :try_end_e
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_e} :catch_0

    :try_start_e
    invoke-static {}, Lvd/c;->access$getCompanion$p()Lvd/c$a;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lvd/c$a;->c()Lvd/c;

    move-result-object v1

    invoke-static {}, Lvd/c;->access$getHead$cp()Lvd/c;

    move-result-object v2

    if-ne v1, v2, :cond_2c

    invoke-static {}, Lvd/c;->access$getCompanion$p()Lvd/c$a;

    const/4 v1, 0x0

    invoke-static {v1}, Lvd/c;->access$setHead$cp(Lvd/c;)V
    :try_end_26
    .catchall {:try_start_e .. :try_end_26} :catchall_2a

    :try_start_26
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V
    :try_end_29
    .catch Ljava/lang/InterruptedException; {:try_start_26 .. :try_end_29} :catch_0

    return-void

    :catchall_2a
    move-exception v1

    goto :goto_37

    :cond_2c
    :try_start_2c
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_2e
    .catchall {:try_start_2c .. :try_end_2e} :catchall_2a

    :try_start_2e
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lvd/c;->timedOut()V

    goto :goto_0

    :goto_37
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v1
    :try_end_3b
    .catch Ljava/lang/InterruptedException; {:try_start_2e .. :try_end_3b} :catch_0
.end method

###### Class vd.c.C0378c (vd.c$c)
.class public final Lvd/c$c;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/g0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lvd/c;

.field public final synthetic b:Lvd/g0;


# direct methods
.method public constructor <init>(Lvd/c;Lvd/g0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/c$c;->a:Lvd/c;

    iput-object p2, p0, Lvd/c$c;->b:Lvd/g0;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 4

    iget-object v0, p0, Lvd/c$c;->b:Lvd/g0;

    iget-object v1, p0, Lvd/c$c;->a:Lvd/c;

    invoke-virtual {v1}, Lvd/c;->enter()V

    :try_start_7
    invoke-interface {v0}, Lvd/g0;->close()V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_1b
    .catchall {:try_start_7 .. :try_end_c} :catchall_19

    invoke-virtual {v1}, Lvd/c;->exit()Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    :cond_13
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    :catchall_19
    move-exception v0

    goto :goto_28

    :catch_1b
    move-exception v0

    :try_start_1c
    invoke-virtual {v1}, Lvd/c;->exit()Z

    move-result v2

    if-nez v2, :cond_23

    goto :goto_27

    :cond_23
    invoke-virtual {v1, v0}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    :goto_27
    throw v0
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_19

    :goto_28
    invoke-virtual {v1}, Lvd/c;->exit()Z

    throw v0
.end method

.method public final flush()V
    .registers 4

    iget-object v0, p0, Lvd/c$c;->b:Lvd/g0;

    iget-object v1, p0, Lvd/c$c;->a:Lvd/c;

    invoke-virtual {v1}, Lvd/c;->enter()V

    :try_start_7
    invoke-interface {v0}, Lvd/g0;->flush()V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_1b
    .catchall {:try_start_7 .. :try_end_c} :catchall_19

    invoke-virtual {v1}, Lvd/c;->exit()Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    :cond_13
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    :catchall_19
    move-exception v0

    goto :goto_28

    :catch_1b
    move-exception v0

    :try_start_1c
    invoke-virtual {v1}, Lvd/c;->exit()Z

    move-result v2

    if-nez v2, :cond_23

    goto :goto_27

    :cond_23
    invoke-virtual {v1, v0}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    :goto_27
    throw v0
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_19

    :goto_28
    invoke-virtual {v1}, Lvd/c;->exit()Z

    throw v0
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/c$c;->a:Lvd/c;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AsyncTimeout.sink("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvd/c$c;->b:Lvd/g0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final write(Lvd/e;J)V
    .registers 10

    iget-wide v0, p1, Lvd/e;->b:J

    const-wide/16 v2, 0x0

    move-wide v4, p2

    invoke-static/range {v0 .. v5}, Lvd/b;->b(JJJ)V

    :goto_8
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_56

    iget-object v2, p1, Lvd/e;->a:Lvd/d0;

    :goto_10
    const-wide/32 v3, 0x10000

    cmp-long v5, v0, v3

    if-gez v5, :cond_27

    iget v3, v2, Lvd/d0;->c:I

    iget v4, v2, Lvd/d0;->b:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v0, v3

    cmp-long v3, v0, p2

    if-ltz v3, :cond_24

    move-wide v0, p2

    goto :goto_27

    :cond_24
    iget-object v2, v2, Lvd/d0;->f:Lvd/d0;

    goto :goto_10

    :cond_27
    :goto_27
    iget-object v2, p0, Lvd/c$c;->b:Lvd/g0;

    iget-object v3, p0, Lvd/c$c;->a:Lvd/c;

    invoke-virtual {v3}, Lvd/c;->enter()V

    :try_start_2e
    invoke-interface {v2, p1, v0, v1}, Lvd/g0;->write(Lvd/e;J)V

    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_33} :catch_44
    .catchall {:try_start_2e .. :try_end_33} :catchall_41

    invoke-virtual {v3}, Lvd/c;->exit()Z

    move-result v2

    if-nez v2, :cond_3b

    sub-long/2addr p2, v0

    goto :goto_8

    :cond_3b
    const/4 p1, 0x0

    invoke-virtual {v3, p1}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    :catchall_41
    move-exception v0

    move-object p1, v0

    goto :goto_52

    :catch_44
    move-exception v0

    move-object p1, v0

    :try_start_46
    invoke-virtual {v3}, Lvd/c;->exit()Z

    move-result p2

    if-nez p2, :cond_4d

    goto :goto_51

    :cond_4d
    invoke-virtual {v3, p1}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    :goto_51
    throw p1
    :try_end_52
    .catchall {:try_start_46 .. :try_end_52} :catchall_41

    :goto_52
    invoke-virtual {v3}, Lvd/c;->exit()Z

    throw p1

    :cond_56
    return-void
.end method

###### Class vd.c.d (vd.c$d)
.class public final Lvd/c$d;
.super Ljava/lang/Object;

# interfaces
.implements Lvd/i0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lvd/c;

.field public final synthetic b:Lvd/i0;


# direct methods
.method public constructor <init>(Lvd/c;Lvd/i0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/c$d;->a:Lvd/c;

    iput-object p2, p0, Lvd/c$d;->b:Lvd/i0;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 4

    iget-object v0, p0, Lvd/c$d;->b:Lvd/i0;

    iget-object v1, p0, Lvd/c$d;->a:Lvd/c;

    invoke-virtual {v1}, Lvd/c;->enter()V

    :try_start_7
    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_1b
    .catchall {:try_start_7 .. :try_end_c} :catchall_19

    invoke-virtual {v1}, Lvd/c;->exit()Z

    move-result v0

    if-nez v0, :cond_13

    return-void

    :cond_13
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    throw v0

    :catchall_19
    move-exception v0

    goto :goto_28

    :catch_1b
    move-exception v0

    :try_start_1c
    invoke-virtual {v1}, Lvd/c;->exit()Z

    move-result v2

    if-nez v2, :cond_23

    goto :goto_27

    :cond_23
    invoke-virtual {v1, v0}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    :goto_27
    throw v0
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_19

    :goto_28
    invoke-virtual {v1}, Lvd/c;->exit()Z

    throw v0
.end method

.method public final read(Lvd/e;J)J
    .registers 6

    iget-object v0, p0, Lvd/c$d;->b:Lvd/i0;

    iget-object v1, p0, Lvd/c$d;->a:Lvd/c;

    invoke-virtual {v1}, Lvd/c;->enter()V

    :try_start_7
    invoke-interface {v0, p1, p2, p3}, Lvd/i0;->read(Lvd/e;J)J

    move-result-wide p1
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_b} :catch_1a
    .catchall {:try_start_7 .. :try_end_b} :catchall_18

    invoke-virtual {v1}, Lvd/c;->exit()Z

    move-result p3

    if-nez p3, :cond_12

    return-wide p1

    :cond_12
    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    throw p1

    :catchall_18
    move-exception p1

    goto :goto_27

    :catch_1a
    move-exception p1

    :try_start_1b
    invoke-virtual {v1}, Lvd/c;->exit()Z

    move-result p2

    if-nez p2, :cond_22

    goto :goto_26

    :cond_22
    invoke-virtual {v1, p1}, Lvd/c;->access$newTimeoutException(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object p1

    :goto_26
    throw p1
    :try_end_27
    .catchall {:try_start_1b .. :try_end_27} :catchall_18

    :goto_27
    invoke-virtual {v1}, Lvd/c;->exit()Z

    throw p1
.end method

.method public final timeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/c$d;->a:Lvd/c;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AsyncTimeout.source("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lvd/c$d;->b:Lvd/i0;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
