###### Class com.google.android.gms.internal.cast.k5 (com.google.android.gms.internal.cast.k5)
.class public abstract Lcom/google/android/gms/internal/cast/k5;
.super Lcom/google/android/gms/internal/cast/m5;

# interfaces
.implements Lt9/a;


# static fields
.field public static final d:Z

.field public static final e:Ljava/util/logging/Logger;

.field public static final f:Lcom/google/android/gms/internal/cast/x4;

.field public static final g:Ljava/lang/Object;


# instance fields
.field public volatile a:Ljava/lang/Object;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field

.field public volatile b:Lcom/google/android/gms/internal/cast/a5;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field

.field public volatile c:Lcom/google/android/gms/internal/cast/j5;
    .annotation runtime Ljavax/annotation/CheckForNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 13

    const-string v1, "b"

    const-string v2, "a"

    const-class v3, Lcom/google/android/gms/internal/cast/j5;

    :try_start_6
    const-string v0, "guava.concurrent.generate_cancellation_cause"

    const-string v4, "false"

    invoke-static {v0, v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_12
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_12} :catch_13

    goto :goto_14

    :catch_13
    const/4 v0, 0x0

    :goto_14
    sput-boolean v0, Lcom/google/android/gms/internal/cast/k5;->d:Z

    const-class v4, Lcom/google/android/gms/internal/cast/k5;

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/google/android/gms/internal/cast/k5;->e:Ljava/util/logging/Logger;

    const/4 v5, 0x0

    :try_start_23
    new-instance v0, Lcom/google/android/gms/internal/cast/i5;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V
    :try_end_28
    .catchall {:try_start_23 .. :try_end_28} :catchall_2b

    move-object v6, v5

    move-object v12, v6

    goto :goto_5b

    :catchall_2b
    move-exception v0

    move-object v6, v0

    :try_start_2d
    new-instance v7, Lcom/google/android/gms/internal/cast/b5;

    const-class v0, Ljava/lang/Thread;

    invoke-static {v3, v0, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v8

    invoke-static {v3, v3, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v9

    const-string v0, "c"

    invoke-static {v4, v3, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v10

    const-class v0, Lcom/google/android/gms/internal/cast/a5;

    invoke-static {v4, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v11

    const-class v0, Ljava/lang/Object;

    invoke-static {v4, v0, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v12

    invoke-direct/range {v7 .. v12}, Lcom/google/android/gms/internal/cast/b5;-><init>(Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;)V
    :try_end_4e
    .catchall {:try_start_2d .. :try_end_4e} :catchall_52

    move-object v12, v6

    move-object v0, v7

    :goto_50
    move-object v6, v5

    goto :goto_5b

    :catchall_52
    move-exception v0

    move-object v5, v0

    new-instance v0, Lcom/google/android/gms/internal/cast/d5;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object v12, v6

    goto :goto_50

    :goto_5b
    sput-object v0, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    if-eqz v6, :cond_77

    sget-object v1, Lcom/google/android/gms/internal/cast/k5;->e:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v10, "<clinit>"

    const-string v11, "UnsafeAtomicHelper is broken!"

    const-string v9, "com.google.common.util.concurrent.AbstractFuture"

    move-object v7, v1

    move-object v8, v2

    invoke-virtual/range {v7 .. v12}, Ljava/util/logging/Logger;->logp(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string v4, "<clinit>"

    const-string v5, "SafeAtomicHelper is broken!"

    const-string v3, "com.google.common.util.concurrent.AbstractFuture"

    invoke-virtual/range {v1 .. v6}, Ljava/util/logging/Logger;->logp(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_77
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/gms/internal/cast/k5;->g:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Lcom/google/android/gms/internal/cast/k5;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_1
    :try_start_1
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/k5;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_5} :catch_1b
    .catchall {:try_start_1 .. :try_end_5} :catchall_f

    if-eqz v0, :cond_e

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_e
    return-object p0

    :catchall_f
    move-exception p0

    if-nez v0, :cond_13

    goto :goto_1a

    :cond_13
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :goto_1a
    throw p0

    :catch_1b
    const/4 v0, 0x1

    goto :goto_1
.end method

.method public static d(Lcom/google/android/gms/internal/cast/k5;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/cast/k5<",
            "*>;)V"
        }
    .end annotation

    :cond_0
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->c:Lcom/google/android/gms/internal/cast/j5;

    sget-object v1, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    sget-object v2, Lcom/google/android/gms/internal/cast/j5;->c:Lcom/google/android/gms/internal/cast/j5;

    invoke-virtual {v1, p0, v0, v2}, Lcom/google/android/gms/internal/cast/x4;->e(Lcom/google/android/gms/internal/cast/k5;Lcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_c
    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/j5;->a:Ljava/lang/Thread;

    if-eqz v2, :cond_18

    iput-object v1, v0, Lcom/google/android/gms/internal/cast/j5;->a:Ljava/lang/Thread;

    invoke-static {v2}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_18
    iget-object v0, v0, Lcom/google/android/gms/internal/cast/j5;->b:Lcom/google/android/gms/internal/cast/j5;

    goto :goto_c

    :cond_1b
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->b:Lcom/google/android/gms/internal/cast/a5;

    sget-object v2, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    sget-object v3, Lcom/google/android/gms/internal/cast/a5;->d:Lcom/google/android/gms/internal/cast/a5;

    invoke-virtual {v2, p0, v0, v3}, Lcom/google/android/gms/internal/cast/x4;->c(Lcom/google/android/gms/internal/cast/k5;Lcom/google/android/gms/internal/cast/a5;Lcom/google/android/gms/internal/cast/a5;)Z

    move-result v2

    if-eqz v2, :cond_1b

    move-object p0, v1

    :goto_28
    if-eqz v0, :cond_31

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/a5;->c:Lcom/google/android/gms/internal/cast/a5;

    iput-object p0, v0, Lcom/google/android/gms/internal/cast/a5;->c:Lcom/google/android/gms/internal/cast/a5;

    move-object p0, v0

    move-object v0, v2

    goto :goto_28

    :cond_31
    :goto_31
    if-eqz p0, :cond_4b

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/a5;->c:Lcom/google/android/gms/internal/cast/a5;

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/a5;->a:Ljava/lang/Runnable;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lcom/google/android/gms/internal/cast/c5;

    if-nez v3, :cond_48

    iget-object p0, p0, Lcom/google/android/gms/internal/cast/a5;->b:Ljava/util/concurrent/Executor;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, p0}, Lcom/google/android/gms/internal/cast/k5;->e(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    move-object p0, v0

    goto :goto_31

    :cond_48
    check-cast v2, Lcom/google/android/gms/internal/cast/c5;

    throw v1

    :cond_4b
    return-void
.end method

.method public static e(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 8

    :try_start_0
    invoke-interface {p1, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    move-object v5, v0

    sget-object v1, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x39

    add-int/2addr v0, v2

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    move-object v0, v3

    const-string v3, "executeListener"

    const-string v2, "RuntimeException while executing runnable "

    const-string v4, " with executor "

    invoke-static {v0, v2, p0, v4, p1}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v0, Lcom/google/android/gms/internal/cast/k5;->e:Ljava/util/logging/Logger;

    const-string v2, "com.google.common.util.concurrent.AbstractFuture"

    invoke-virtual/range {v0 .. v5}, Ljava/util/logging/Logger;->logp(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static final g(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    instance-of v0, p0, Lcom/google/android/gms/internal/cast/y4;

    if-nez v0, :cond_15

    instance-of v0, p0, Lcom/google/android/gms/internal/cast/z4;

    if-nez v0, :cond_e

    sget-object v0, Lcom/google/android/gms/internal/cast/k5;->g:Ljava/lang/Object;

    if-ne p0, v0, :cond_d

    const/4 p0, 0x0

    :cond_d
    return-object p0

    :cond_e
    new-instance p0, Ljava/util/concurrent/ExecutionException;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    :cond_15
    check-cast p0, Lcom/google/android/gms/internal/cast/y4;

    iget-object p0, p0, Lcom/google/android/gms/internal/cast/y4;->a:Ljava/lang/Throwable;

    new-instance v0, Ljava/util/concurrent/CancellationException;

    const-string v1, "Task was cancelled."

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v0
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 6

    if-eqz p2, :cond_28

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/k5;->isDone()Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->b:Lcom/google/android/gms/internal/cast/a5;

    sget-object v1, Lcom/google/android/gms/internal/cast/a5;->d:Lcom/google/android/gms/internal/cast/a5;

    if-eq v0, v1, :cond_24

    new-instance v1, Lcom/google/android/gms/internal/cast/a5;

    invoke-direct {v1, p1, p2}, Lcom/google/android/gms/internal/cast/a5;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_13
    iput-object v0, v1, Lcom/google/android/gms/internal/cast/a5;->c:Lcom/google/android/gms/internal/cast/a5;

    sget-object v2, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    invoke-virtual {v2, p0, v0, v1}, Lcom/google/android/gms/internal/cast/x4;->c(Lcom/google/android/gms/internal/cast/k5;Lcom/google/android/gms/internal/cast/a5;Lcom/google/android/gms/internal/cast/a5;)Z

    move-result v0

    if-eqz v0, :cond_1e

    return-void

    :cond_1e
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->b:Lcom/google/android/gms/internal/cast/a5;

    sget-object v2, Lcom/google/android/gms/internal/cast/a5;->d:Lcom/google/android/gms/internal/cast/a5;

    if-ne v0, v2, :cond_13

    :cond_24
    invoke-static {p1, p2}, Lcom/google/android/gms/internal/cast/k5;->e(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :cond_28
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "Executor was null."

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Ljava/lang/StringBuilder;)V
    .registers 5

    const-string v0, "]"

    :try_start_2
    invoke-static {p0}, Lcom/google/android/gms/internal/cast/k5;->b(Lcom/google/android/gms/internal/cast/k5;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "SUCCESS, result=["

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v1, :cond_17

    const-string v1, "null"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3a

    :catch_13
    move-exception v0

    goto :goto_3e

    :catch_15
    move-exception v1

    goto :goto_56

    :cond_17
    if-ne v1, p0, :cond_1f

    const-string v1, "this future"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3a

    :cond_1f
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "@"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3a
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_3d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_3d} :catch_15
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_3d} :catch_50
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_3d} :catch_13

    return-void

    :goto_3e
    const-string v1, "UNKNOWN, cause=["

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " thrown from get()]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :catch_50
    const-string v0, "CANCELLED"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :goto_56
    const-string v2, "FAILURE, cause=["

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public final cancel(Z)Z
    .registers 8

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_8

    const/4 v3, 0x1

    goto :goto_9

    :cond_8
    const/4 v3, 0x0

    :goto_9
    instance-of v4, v0, Lcom/google/android/gms/internal/cast/c5;

    or-int/2addr v3, v4

    if-eqz v3, :cond_43

    sget-boolean v3, Lcom/google/android/gms/internal/cast/k5;->d:Z

    if-eqz v3, :cond_1f

    new-instance v3, Lcom/google/android/gms/internal/cast/y4;

    new-instance v4, Ljava/util/concurrent/CancellationException;

    const-string v5, "Future.cancel() was called."

    invoke-direct {v4, v5}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4, p1}, Lcom/google/android/gms/internal/cast/y4;-><init>(Ljava/lang/Throwable;Z)V

    goto :goto_2b

    :cond_1f
    if-eqz p1, :cond_25

    sget-object p1, Lcom/google/android/gms/internal/cast/y4;->b:Lcom/google/android/gms/internal/cast/y4;

    :goto_23
    move-object v3, p1

    goto :goto_28

    :cond_25
    sget-object p1, Lcom/google/android/gms/internal/cast/y4;->c:Lcom/google/android/gms/internal/cast/y4;

    goto :goto_23

    :goto_28
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_2b
    :goto_2b
    sget-object p1, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    invoke-virtual {p1, p0, v0, v3}, Lcom/google/android/gms/internal/cast/x4;->d(Lcom/google/android/gms/internal/cast/k5;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3d

    invoke-static {p0}, Lcom/google/android/gms/internal/cast/k5;->d(Lcom/google/android/gms/internal/cast/k5;)V

    instance-of p1, v0, Lcom/google/android/gms/internal/cast/c5;

    if-nez p1, :cond_3b

    return v1

    :cond_3b
    const/4 p1, 0x0

    throw p1

    :cond_3d
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    instance-of p1, v0, Lcom/google/android/gms/internal/cast/c5;

    if-nez p1, :cond_2b

    :cond_43
    return v2
.end method

.method public final f(Lcom/google/android/gms/internal/cast/j5;)V
    .registers 6

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/google/android/gms/internal/cast/j5;->a:Ljava/lang/Thread;

    :goto_3
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/k5;->c:Lcom/google/android/gms/internal/cast/j5;

    sget-object v1, Lcom/google/android/gms/internal/cast/j5;->c:Lcom/google/android/gms/internal/cast/j5;

    if-eq p1, v1, :cond_28

    move-object v1, v0

    :goto_a
    if-eqz p1, :cond_28

    iget-object v2, p1, Lcom/google/android/gms/internal/cast/j5;->b:Lcom/google/android/gms/internal/cast/j5;

    iget-object v3, p1, Lcom/google/android/gms/internal/cast/j5;->a:Ljava/lang/Thread;

    if-eqz v3, :cond_14

    move-object v1, p1

    goto :goto_26

    :cond_14
    if-eqz v1, :cond_1d

    iput-object v2, v1, Lcom/google/android/gms/internal/cast/j5;->b:Lcom/google/android/gms/internal/cast/j5;

    iget-object p1, v1, Lcom/google/android/gms/internal/cast/j5;->a:Ljava/lang/Thread;

    if-nez p1, :cond_26

    goto :goto_3

    :cond_1d
    sget-object v3, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    invoke-virtual {v3, p0, p1, v2}, Lcom/google/android/gms/internal/cast/x4;->e(Lcom/google/android/gms/internal/cast/k5;Lcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)Z

    move-result p1

    if-nez p1, :cond_26

    goto :goto_3

    :cond_26
    :goto_26
    move-object p1, v2

    goto :goto_a

    :cond_28
    return-void
.end method

.method public final get()Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    sget-object v0, Lcom/google/android/gms/internal/cast/j5;->c:Lcom/google/android/gms/internal/cast/j5;

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v1

    if-nez v1, :cond_62

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_10

    const/4 v4, 0x1

    goto :goto_11

    :cond_10
    const/4 v4, 0x0

    :goto_11
    instance-of v5, v1, Lcom/google/android/gms/internal/cast/c5;

    xor-int/2addr v5, v3

    and-int/2addr v4, v5

    if-eqz v4, :cond_1c

    invoke-static {v1}, Lcom/google/android/gms/internal/cast/k5;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_1c
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/k5;->c:Lcom/google/android/gms/internal/cast/j5;

    if-eq v1, v0, :cond_58

    new-instance v4, Lcom/google/android/gms/internal/cast/j5;

    invoke-direct {v4}, Lcom/google/android/gms/internal/cast/j5;-><init>()V

    :cond_25
    sget-object v5, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    invoke-virtual {v5, v4, v1}, Lcom/google/android/gms/internal/cast/x4;->a(Lcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)V

    invoke-virtual {v5, p0, v1, v4}, Lcom/google/android/gms/internal/cast/x4;->e(Lcom/google/android/gms/internal/cast/k5;Lcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)Z

    move-result v1

    if-eqz v1, :cond_54

    :cond_30
    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->park(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    if-eqz v0, :cond_3f

    const/4 v1, 0x1

    goto :goto_40

    :cond_3f
    const/4 v1, 0x0

    :goto_40
    instance-of v5, v0, Lcom/google/android/gms/internal/cast/c5;

    xor-int/2addr v5, v3

    and-int/2addr v1, v5

    if-eqz v1, :cond_30

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/k5;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_4b
    invoke-virtual {p0, v4}, Lcom/google/android/gms/internal/cast/k5;->f(Lcom/google/android/gms/internal/cast/j5;)V

    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0

    :cond_54
    iget-object v1, p0, Lcom/google/android/gms/internal/cast/k5;->c:Lcom/google/android/gms/internal/cast/j5;

    if-ne v1, v0, :cond_25

    :cond_58
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/k5;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_62
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0
.end method

.method public final get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TV;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/TimeoutException;,
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    sget-object v4, Lcom/google/android/gms/internal/cast/j5;->c:Lcom/google/android/gms/internal/cast/j5;

    invoke-virtual {v3, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v5

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v7

    if-nez v7, :cond_1c7

    iget-object v7, v0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    const/4 v9, 0x1

    if-eqz v7, :cond_19

    const/4 v10, 0x1

    goto :goto_1a

    :cond_19
    const/4 v10, 0x0

    :goto_1a
    instance-of v11, v7, Lcom/google/android/gms/internal/cast/c5;

    xor-int/2addr v11, v9

    and-int/2addr v10, v11

    if-eqz v10, :cond_25

    invoke-static {v7}, Lcom/google/android/gms/internal/cast/k5;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_25
    const-wide/16 v10, 0x0

    cmp-long v7, v5, v10

    if-lez v7, :cond_31

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    add-long/2addr v12, v5

    goto :goto_32

    :cond_31
    move-wide v12, v10

    :goto_32
    const-wide/16 v14, 0x3e8

    cmp-long v7, v5, v14

    if-ltz v7, :cond_a3

    iget-object v7, v0, Lcom/google/android/gms/internal/cast/k5;->c:Lcom/google/android/gms/internal/cast/j5;

    if-eq v7, v4, :cond_99

    new-instance v8, Lcom/google/android/gms/internal/cast/j5;

    invoke-direct {v8}, Lcom/google/android/gms/internal/cast/j5;-><init>()V

    const/16 v16, 0x1

    :goto_43
    sget-object v9, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    invoke-virtual {v9, v8, v7}, Lcom/google/android/gms/internal/cast/x4;->a(Lcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)V

    invoke-virtual {v9, v0, v7, v8}, Lcom/google/android/gms/internal/cast/x4;->e(Lcom/google/android/gms/internal/cast/k5;Lcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)Z

    move-result v7

    if-eqz v7, :cond_8f

    move-wide/from16 v17, v10

    :goto_50
    const-wide v10, 0x1dcd64ffffffffffL    # 3.98785104510193E-165

    invoke-static {v5, v6, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    invoke-static {v0, v4, v5}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(Ljava/lang/Object;J)V

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    if-nez v4, :cond_86

    iget-object v4, v0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    if-eqz v4, :cond_68

    const/4 v5, 0x1

    goto :goto_69

    :cond_68
    const/4 v5, 0x0

    :goto_69
    instance-of v6, v4, Lcom/google/android/gms/internal/cast/c5;

    xor-int/lit8 v6, v6, 0x1

    and-int/2addr v5, v6

    if-eqz v5, :cond_75

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/k5;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_75
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v4, v12, v4

    cmp-long v6, v4, v14

    if-gez v6, :cond_84

    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/cast/k5;->f(Lcom/google/android/gms/internal/cast/j5;)V

    :goto_82
    move-wide v5, v4

    goto :goto_a7

    :cond_84
    move-wide v5, v4

    goto :goto_50

    :cond_86
    invoke-virtual {v0, v8}, Lcom/google/android/gms/internal/cast/k5;->f(Lcom/google/android/gms/internal/cast/j5;)V

    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1

    :cond_8f
    move-wide/from16 v17, v10

    iget-object v7, v0, Lcom/google/android/gms/internal/cast/k5;->c:Lcom/google/android/gms/internal/cast/j5;

    if-ne v7, v4, :cond_96

    goto :goto_99

    :cond_96
    move-wide/from16 v10, v17

    goto :goto_43

    :cond_99
    :goto_99
    iget-object v1, v0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lcom/google/android/gms/internal/cast/k5;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_a3
    move-wide/from16 v17, v10

    const/16 v16, 0x1

    :goto_a7
    cmp-long v4, v5, v17

    if-lez v4, :cond_d1

    iget-object v4, v0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    if-eqz v4, :cond_b1

    const/4 v5, 0x1

    goto :goto_b2

    :cond_b1
    const/4 v5, 0x0

    :goto_b2
    instance-of v6, v4, Lcom/google/android/gms/internal/cast/c5;

    xor-int/lit8 v6, v6, 0x1

    and-int/2addr v5, v6

    if-eqz v5, :cond_be

    invoke-static {v4}, Lcom/google/android/gms/internal/cast/k5;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_be
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    if-nez v4, :cond_cb

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v4, v12, v4

    goto :goto_82

    :cond_cb
    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1

    :cond_d1
    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/k5;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    new-instance v10, Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1c

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v9, "Waited "

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-long v8, v5, v14

    cmp-long v10, v8, v17

    if-gez v10, :cond_191

    const-string v8, " (plus "

    invoke-virtual {v2, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    neg-long v5, v5

    sget-object v8, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v5, v6, v8}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v10

    sub-long/2addr v5, v10

    cmp-long v3, v8, v17

    if-eqz v3, :cond_12d

    cmp-long v10, v5, v14

    if-lez v10, :cond_12b

    goto :goto_12d

    :cond_12b
    const/16 v16, 0x0

    :cond_12d
    :goto_12d
    if-lez v3, :cond_167

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x15

    add-int/2addr v3, v10

    invoke-direct {v11, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v16, :cond_15f

    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_15f
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_167
    if-eqz v16, :cond_187

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x21

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " nanoseconds "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_187
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "delay)"

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_191
    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/k5;->isDone()Z

    move-result v1

    if-eqz v1, :cond_1a7

    new-instance v1, Ljava/util/concurrent/TimeoutException;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, " but future completed as timeout expired"

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1a7
    new-instance v1, Ljava/util/concurrent/TimeoutException;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v3

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, " for "

    invoke-static {v5, v2, v3, v4}, Landroidx/appcompat/app/q;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1c7
    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1
.end method

.method public final isCancelled()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    instance-of v0, v0, Lcom/google/android/gms/internal/cast/y4;

    return v0
.end method

.method public final isDone()Z
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    const/4 v2, 0x1

    goto :goto_8

    :cond_7
    const/4 v2, 0x0

    :goto_8
    instance-of v0, v0, Lcom/google/android/gms/internal/cast/c5;

    xor-int/2addr v0, v1

    and-int/2addr v0, v2

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "com.google.common.util.concurrent."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2c

    :cond_21
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2c
    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    instance-of v1, v1, Lcom/google/android/gms/internal/cast/y4;

    const-string v2, "]"

    if-eqz v1, :cond_50

    const-string v1, "CANCELLED"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_e8

    :cond_50
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/k5;->isDone()Z

    move-result v1

    if-eqz v1, :cond_5b

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cast/k5;->c(Ljava/lang/StringBuilder;)V

    goto/16 :goto_e8

    :cond_5b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const-string v3, "PENDING"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    instance-of v3, v3, Lcom/google/android/gms/internal/cast/c5;

    const-string v4, "Exception thrown from implementation: "

    const/4 v5, 0x0

    if-eqz v3, :cond_87

    const-string v3, ", setFuture=["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :try_start_72
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    :try_end_75
    .catch Ljava/lang/RuntimeException; {:try_start_72 .. :try_end_75} :catch_78
    .catch Ljava/lang/StackOverflowError; {:try_start_72 .. :try_end_75} :catch_76

    goto :goto_83

    :catch_76
    move-exception v3

    goto :goto_79

    :catch_78
    move-exception v3

    :goto_79
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :goto_83
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_d8

    :cond_87
    :try_start_87
    instance-of v3, p0, Ljava/util/concurrent/ScheduledFuture;

    if-eqz v3, :cond_b1

    move-object v3, p0

    check-cast v3, Ljava/util/concurrent/ScheduledFuture;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v3, v6}, Ljava/util/concurrent/Delayed;->getDelay(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v6

    new-instance v3, Ljava/lang/StringBuilder;

    const/16 v8, 0x29

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v8, "remaining delay=["

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v6, " ms]"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_b2

    :catch_ad
    move-exception v3

    goto :goto_bf

    :catch_af
    move-exception v3

    goto :goto_bf

    :cond_b1
    move-object v3, v5

    :goto_b2
    sget v6, Lcom/google/android/gms/internal/cast/k0;->a:I

    if-eqz v3, :cond_cb

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_ba
    .catch Ljava/lang/RuntimeException; {:try_start_87 .. :try_end_ba} :catch_af
    .catch Ljava/lang/StackOverflowError; {:try_start_87 .. :try_end_ba} :catch_ad

    if-eqz v4, :cond_bd

    goto :goto_cb

    :cond_bd
    move-object v5, v3

    goto :goto_cb

    :goto_bf
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_cb
    :goto_cb
    if-eqz v5, :cond_d8

    const-string v3, ", info=["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d8
    :goto_d8
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/k5;->isDone()Z

    move-result v3

    if-eqz v3, :cond_e8

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/internal/cast/k5;->c(Ljava/lang/StringBuilder;)V

    :cond_e8
    :goto_e8
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
