###### Class vd.j0 (vd.j0)
.class public Lvd/j0;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lvd/j0$b;

.field public static final NONE:Lvd/j0;


# instance fields
.field private volatile cancelMark:Ljava/lang/Object;

.field private deadlineNanoTime:J

.field private hasDeadline:Z

.field private timeoutNanos:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lvd/j0$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lvd/j0;->Companion:Lvd/j0$b;

    new-instance v0, Lvd/j0$a;

    invoke-direct {v0}, Lvd/j0;-><init>()V

    sput-object v0, Lvd/j0;->NONE:Lvd/j0;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public awaitSignal(Ljava/util/concurrent/locks/Condition;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0}, Lvd/j0;->hasDeadline()Z

    move-result v0

    invoke-virtual {p0}, Lvd/j0;->timeoutNanos()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    if-nez v0, :cond_14

    cmp-long v5, v1, v3

    if-nez v5, :cond_14

    invoke-interface {p1}, Ljava/util/concurrent/locks/Condition;->await()V

    return-void

    :cond_14
    if-eqz v0, :cond_28

    cmp-long v5, v1, v3

    if-eqz v5, :cond_28

    invoke-virtual {p0}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v5

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    goto :goto_34

    :cond_28
    if-eqz v0, :cond_34

    invoke-virtual {p0}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5
    :try_end_32
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_32} :catch_56

    sub-long/2addr v0, v5

    move-wide v1, v0

    :cond_34
    :goto_34
    const-string v0, "timeout"

    cmp-long v5, v1, v3

    if-lez v5, :cond_50

    :try_start_3a
    iget-object v5, p0, Lvd/j0;->cancelMark:Ljava/lang/Object;

    invoke-interface {p1, v1, v2}, Ljava/util/concurrent/locks/Condition;->awaitNanos(J)J

    move-result-wide v1

    cmp-long p1, v1, v3

    if-lez p1, :cond_45

    goto :goto_49

    :cond_45
    iget-object p1, p0, Lvd/j0;->cancelMark:Ljava/lang/Object;

    if-eq p1, v5, :cond_4a

    :goto_49
    return-void

    :cond_4a
    new-instance p1, Ljava/io/InterruptedIOException;

    invoke-direct {p1, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_50
    new-instance p1, Ljava/io/InterruptedIOException;

    invoke-direct {p1, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_56
    .catch Ljava/lang/InterruptedException; {:try_start_3a .. :try_end_56} :catch_56

    :catch_56
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    new-instance p1, Ljava/io/InterruptedIOException;

    const-string v0, "interrupted"

    invoke-direct {p1, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public cancel()V
    .registers 2

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lvd/j0;->cancelMark:Ljava/lang/Object;

    return-void
.end method

.method public clearDeadline()Lvd/j0;
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lvd/j0;->hasDeadline:Z

    return-object p0
.end method

.method public clearTimeout()Lvd/j0;
    .registers 3

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lvd/j0;->timeoutNanos:J

    return-object p0
.end method

.method public final deadline(JLjava/util/concurrent/TimeUnit;)Lvd/j0;
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_14

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide p1

    add-long/2addr p1, v0

    invoke-virtual {p0, p1, p2}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    move-result-object p1

    return-object p1

    :cond_14
    const-string p3, "duration <= 0: "

    invoke-static {p1, p2, p3}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public deadlineNanoTime()J
    .registers 3

    iget-boolean v0, p0, Lvd/j0;->hasDeadline:Z

    if-eqz v0, :cond_7

    iget-wide v0, p0, Lvd/j0;->deadlineNanoTime:J

    return-wide v0

    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No deadline"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public deadlineNanoTime(J)Lvd/j0;
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvd/j0;->hasDeadline:Z

    iput-wide p1, p0, Lvd/j0;->deadlineNanoTime:J

    return-object p0
.end method

.method public hasDeadline()Z
    .registers 2

    iget-boolean v0, p0, Lvd/j0;->hasDeadline:Z

    return v0
.end method

.method public final intersectWith(Lvd/j0;Lpc/a;)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lvd/j0;",
            "Lpc/a<",
            "+TT;>;)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lvd/j0;->timeoutNanos()J

    move-result-wide v0

    sget-object v2, Lvd/j0;->Companion:Lvd/j0$b;

    invoke-virtual {p1}, Lvd/j0;->timeoutNanos()J

    move-result-wide v3

    invoke-virtual {p0}, Lvd/j0;->timeoutNanos()J

    move-result-wide v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v7, 0x0

    cmp-long v2, v3, v7

    if-nez v2, :cond_18

    goto :goto_22

    :cond_18
    cmp-long v2, v5, v7

    if-nez v2, :cond_1d

    goto :goto_23

    :cond_1d
    cmp-long v2, v3, v5

    if-gez v2, :cond_22

    goto :goto_23

    :cond_22
    :goto_22
    move-wide v3, v5

    :goto_23
    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v3, v4, v2}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {p0}, Lvd/j0;->hasDeadline()Z

    move-result v3

    if-eqz v3, :cond_68

    invoke-virtual {p0}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v3

    invoke-virtual {p1}, Lvd/j0;->hasDeadline()Z

    move-result v5

    if-eqz v5, :cond_47

    invoke-virtual {p0}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v5

    invoke-virtual {p1}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    invoke-virtual {p0, v5, v6}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    :cond_47
    :try_start_47
    invoke-interface {p2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p2
    :try_end_4b
    .catchall {:try_start_47 .. :try_end_4b} :catchall_58

    invoke-virtual {p0, v0, v1, v2}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {p1}, Lvd/j0;->hasDeadline()Z

    move-result p1

    if-eqz p1, :cond_57

    invoke-virtual {p0, v3, v4}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    :cond_57
    return-object p2

    :catchall_58
    move-exception p2

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {p1}, Lvd/j0;->hasDeadline()Z

    move-result p1

    if-eqz p1, :cond_67

    invoke-virtual {p0, v3, v4}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    :cond_67
    throw p2

    :cond_68
    invoke-virtual {p1}, Lvd/j0;->hasDeadline()Z

    move-result v3

    if-eqz v3, :cond_75

    invoke-virtual {p1}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v3

    invoke-virtual {p0, v3, v4}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    :cond_75
    :try_start_75
    invoke-interface {p2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p2
    :try_end_79
    .catchall {:try_start_75 .. :try_end_79} :catchall_86

    invoke-virtual {p0, v0, v1, v2}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {p1}, Lvd/j0;->hasDeadline()Z

    move-result p1

    if-eqz p1, :cond_85

    invoke-virtual {p0}, Lvd/j0;->clearDeadline()Lvd/j0;

    :cond_85
    return-object p2

    :catchall_86
    move-exception p2

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p0, v0, v1, v2}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    invoke-virtual {p1}, Lvd/j0;->hasDeadline()Z

    move-result p1

    if-eqz p1, :cond_95

    invoke-virtual {p0}, Lvd/j0;->clearDeadline()Lvd/j0;

    :cond_95
    throw p2
.end method

.method public throwIfReached()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_25

    iget-boolean v0, p0, Lvd/j0;->hasDeadline:Z

    if-eqz v0, :cond_24

    iget-wide v0, p0, Lvd/j0;->deadlineNanoTime:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1c

    goto :goto_24

    :cond_1c
    new-instance v0, Ljava/io/InterruptedIOException;

    const-string v1, "deadline reached"

    invoke-direct {v0, v1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_24
    :goto_24
    return-void

    :cond_25
    new-instance v0, Ljava/io/InterruptedIOException;

    const-string v1, "interrupted"

    invoke-direct {v0, v1}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;
    .registers 7

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_d

    invoke-virtual {p3, p1, p2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide p1

    iput-wide p1, p0, Lvd/j0;->timeoutNanos:J

    return-object p0

    :cond_d
    const-string p3, "timeout < 0: "

    invoke-static {p1, p2, p3}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public timeoutNanos()J
    .registers 3

    iget-wide v0, p0, Lvd/j0;->timeoutNanos:J

    return-wide v0
.end method

.method public waitUntilNotified(Ljava/lang/Object;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0}, Lvd/j0;->hasDeadline()Z

    move-result v0

    invoke-virtual {p0}, Lvd/j0;->timeoutNanos()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    if-nez v0, :cond_14

    cmp-long v5, v1, v3

    if-nez v5, :cond_14

    invoke-virtual {p1}, Ljava/lang/Object;->wait()V

    return-void

    :cond_14
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    if-eqz v0, :cond_28

    cmp-long v7, v1, v3

    if-eqz v7, :cond_28

    invoke-virtual {p0}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    goto :goto_30

    :cond_28
    if-eqz v0, :cond_30

    invoke-virtual {p0}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v0
    :try_end_2e
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_2e} :catch_63

    sub-long/2addr v0, v5

    move-wide v1, v0

    :cond_30
    :goto_30
    const-string v0, "timeout"

    cmp-long v7, v1, v3

    if-lez v7, :cond_5d

    :try_start_36
    iget-object v3, p0, Lvd/j0;->cancelMark:Ljava/lang/Object;

    const-wide/32 v7, 0xf4240

    div-long v9, v1, v7
    :try_end_3d
    .catch Ljava/lang/InterruptedException; {:try_start_36 .. :try_end_3d} :catch_63

    invoke-static {v9, v10}, Ljava/lang/Long;->signum(J)I

    mul-long v7, v7, v9

    sub-long v7, v1, v7

    long-to-int v4, v7

    :try_start_45
    invoke-virtual {p1, v9, v10, v4}, Ljava/lang/Object;->wait(JI)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    cmp-long p1, v7, v1

    if-gez p1, :cond_52

    goto :goto_56

    :cond_52
    iget-object p1, p0, Lvd/j0;->cancelMark:Ljava/lang/Object;

    if-eq p1, v3, :cond_57

    :goto_56
    return-void

    :cond_57
    new-instance p1, Ljava/io/InterruptedIOException;

    invoke-direct {p1, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5d
    new-instance p1, Ljava/io/InterruptedIOException;

    invoke-direct {p1, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_63
    .catch Ljava/lang/InterruptedException; {:try_start_45 .. :try_end_63} :catch_63

    :catch_63
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    new-instance p1, Ljava/io/InterruptedIOException;

    const-string v0, "interrupted"

    invoke-direct {p1, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class vd.j0.a (vd.j0$a)
.class public final Lvd/j0$a;
.super Lvd/j0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final deadlineNanoTime(J)Lvd/j0;
    .registers 3

    return-object p0
.end method

.method public final throwIfReached()V
    .registers 1

    return-void
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;
    .registers 4

    return-object p0
.end method

###### Class vd.j0.b (vd.j0$b)
.class public final Lvd/j0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation
