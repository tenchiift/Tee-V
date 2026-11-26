###### Class v2.a (v2.a)
.class public abstract Lv2/a;
.super Ljava/lang/Object;

# interfaces
.implements Lt9/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lt9/a<",
        "TV;>;"
    }
.end annotation


# static fields
.field public static final d:Z

.field public static final e:Ljava/util/logging/Logger;

.field public static final f:Lv2/a$a;

.field public static final g:Ljava/lang/Object;


# instance fields
.field public volatile a:Ljava/lang/Object;

.field public volatile b:Lv2/a$d;

.field public volatile c:Lv2/a$h;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    const-string v0, "b"

    const-string v1, "a"

    const-class v2, Lv2/a$h;

    const-string v3, "guava.concurrent.generate_cancellation_cause"

    const-string v4, "false"

    invoke-static {v3, v4}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v3

    sput-boolean v3, Lv2/a;->d:Z

    const-class v3, Lv2/a;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v4

    sput-object v4, Lv2/a;->e:Ljava/util/logging/Logger;

    :try_start_20
    new-instance v5, Lv2/a$e;

    const-class v4, Ljava/lang/Thread;

    invoke-static {v2, v4, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v6

    invoke-static {v2, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v7

    const-string v4, "c"

    invoke-static {v3, v2, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v8

    const-class v2, Lv2/a$d;

    invoke-static {v3, v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v9

    const-class v0, Ljava/lang/Object;

    invoke-static {v3, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v10

    invoke-direct/range {v5 .. v10}, Lv2/a$e;-><init>(Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;)V
    :try_end_41
    .catchall {:try_start_20 .. :try_end_41} :catchall_43

    const/4 v0, 0x0

    goto :goto_49

    :catchall_43
    move-exception v0

    new-instance v5, Lv2/a$g;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    :goto_49
    sput-object v5, Lv2/a;->f:Lv2/a$a;

    if-eqz v0, :cond_56

    sget-object v1, Lv2/a;->e:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v3, "SafeAtomicHelper is broken!"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_56
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv2/a;->g:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static c(Lv2/a;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    move-object v1, v0

    :cond_2
    :goto_2
    iget-object v2, p0, Lv2/a;->c:Lv2/a$h;

    sget-object v3, Lv2/a;->f:Lv2/a$a;

    sget-object v4, Lv2/a$h;->c:Lv2/a$h;

    invoke-virtual {v3, p0, v2, v4}, Lv2/a$a;->c(Lv2/a;Lv2/a$h;Lv2/a$h;)Z

    move-result v3

    if-eqz v3, :cond_2

    :goto_e
    if-eqz v2, :cond_1c

    iget-object v3, v2, Lv2/a$h;->a:Ljava/lang/Thread;

    if-eqz v3, :cond_19

    iput-object v0, v2, Lv2/a$h;->a:Ljava/lang/Thread;

    invoke-static {v3}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_19
    iget-object v2, v2, Lv2/a$h;->b:Lv2/a$h;

    goto :goto_e

    :cond_1c
    iget-object v2, p0, Lv2/a;->b:Lv2/a$d;

    sget-object v3, Lv2/a;->f:Lv2/a$a;

    sget-object v4, Lv2/a$d;->d:Lv2/a$d;

    invoke-virtual {v3, p0, v2, v4}, Lv2/a$a;->a(Lv2/a;Lv2/a$d;Lv2/a$d;)Z

    move-result v3

    if-eqz v3, :cond_1c

    :goto_28
    move-object p0, v1

    move-object v1, v2

    if-eqz v1, :cond_31

    iget-object v2, v1, Lv2/a$d;->c:Lv2/a$d;

    iput-object p0, v1, Lv2/a$d;->c:Lv2/a$d;

    goto :goto_28

    :cond_31
    :goto_31
    if-eqz p0, :cond_59

    iget-object v1, p0, Lv2/a$d;->c:Lv2/a$d;

    iget-object v2, p0, Lv2/a$d;->a:Ljava/lang/Runnable;

    instance-of v3, v2, Lv2/a$f;

    if-eqz v3, :cond_52

    check-cast v2, Lv2/a$f;

    iget-object p0, v2, Lv2/a$f;->a:Lv2/c;

    iget-object v3, p0, Lv2/a;->a:Ljava/lang/Object;

    if-ne v3, v2, :cond_57

    iget-object v3, v2, Lv2/a$f;->b:Lt9/a;

    invoke-static {v3}, Lv2/a;->f(Lt9/a;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {v4, p0, v2, v3}, Lv2/a$a;->b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_57

    goto :goto_2

    :cond_52
    iget-object p0, p0, Lv2/a$d;->b:Ljava/util/concurrent/Executor;

    invoke-static {v2, p0}, Lv2/a;->d(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_57
    move-object p0, v1

    goto :goto_31

    :cond_59
    return-void
.end method

.method public static d(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 6

    :try_start_0
    invoke-interface {p1, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    sget-object v1, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "RuntimeException while executing runnable "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " with executor "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lv2/a;->e:Ljava/util/logging/Logger;

    invoke-virtual {p1, v1, p0, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static e(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    instance-of v0, p0, Lv2/a$b;

    if-nez v0, :cond_18

    instance-of v0, p0, Lv2/a$c;

    if-nez v0, :cond_e

    sget-object v0, Lv2/a;->g:Ljava/lang/Object;

    if-ne p0, v0, :cond_d

    const/4 p0, 0x0

    :cond_d
    return-object p0

    :cond_e
    new-instance v0, Ljava/util/concurrent/ExecutionException;

    check-cast p0, Lv2/a$c;

    iget-object p0, p0, Lv2/a$c;->a:Ljava/lang/Throwable;

    invoke-direct {v0, p0}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_18
    check-cast p0, Lv2/a$b;

    iget-object p0, p0, Lv2/a$b;->b:Ljava/lang/Throwable;

    new-instance v0, Ljava/util/concurrent/CancellationException;

    const-string v1, "Task was cancelled."

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v0
.end method

.method public static f(Lt9/a;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lt9/a<",
            "*>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p0, Lv2/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    check-cast p0, Lv2/a;

    iget-object p0, p0, Lv2/a;->a:Ljava/lang/Object;

    instance-of v0, p0, Lv2/a$b;

    if-eqz v0, :cond_22

    move-object v0, p0

    check-cast v0, Lv2/a$b;

    iget-boolean v2, v0, Lv2/a$b;->a:Z

    if-eqz v2, :cond_22

    iget-object p0, v0, Lv2/a$b;->b:Ljava/lang/Throwable;

    if-eqz p0, :cond_20

    new-instance p0, Lv2/a$b;

    iget-object v0, v0, Lv2/a$b;->b:Ljava/lang/Throwable;

    invoke-direct {p0, v0, v1}, Lv2/a$b;-><init>(Ljava/lang/Throwable;Z)V

    return-object p0

    :cond_20
    sget-object p0, Lv2/a$b;->d:Lv2/a$b;

    :cond_22
    return-object p0

    :cond_23
    invoke-interface {p0}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v0

    sget-boolean v2, Lv2/a;->d:Z

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    and-int/2addr v2, v0

    if-eqz v2, :cond_31

    sget-object p0, Lv2/a$b;->d:Lv2/a$b;

    return-object p0

    :cond_31
    const/4 v2, 0x0

    :goto_32
    :try_start_32
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v3
    :try_end_36
    .catch Ljava/lang/InterruptedException; {:try_start_32 .. :try_end_36} :catch_87
    .catchall {:try_start_32 .. :try_end_36} :catchall_4b

    if-eqz v2, :cond_3f

    :try_start_38
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    :cond_3f
    if-nez v3, :cond_4a

    sget-object p0, Lv2/a;->g:Ljava/lang/Object;

    return-object p0

    :catchall_44
    move-exception p0

    goto :goto_56

    :catch_46
    move-exception v2

    goto :goto_5c

    :catch_48
    move-exception p0

    goto :goto_7d

    :cond_4a
    return-object v3

    :catchall_4b
    move-exception v3

    if-eqz v2, :cond_55

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    :cond_55
    throw v3
    :try_end_56
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_38 .. :try_end_56} :catch_48
    .catch Ljava/util/concurrent/CancellationException; {:try_start_38 .. :try_end_56} :catch_46
    .catchall {:try_start_38 .. :try_end_56} :catchall_44

    :goto_56
    new-instance v0, Lv2/a$c;

    invoke-direct {v0, p0}, Lv2/a$c;-><init>(Ljava/lang/Throwable;)V

    return-object v0

    :goto_5c
    if-nez v0, :cond_77

    new-instance v0, Lv2/a$c;

    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "get() threw CancellationException, despite reporting isCancelled() == false: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {v0, v1}, Lv2/a$c;-><init>(Ljava/lang/Throwable;)V

    return-object v0

    :cond_77
    new-instance p0, Lv2/a$b;

    invoke-direct {p0, v2, v1}, Lv2/a$b;-><init>(Ljava/lang/Throwable;Z)V

    return-object p0

    :goto_7d
    new-instance v0, Lv2/a$c;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-direct {v0, p0}, Lv2/a$c;-><init>(Ljava/lang/Throwable;)V

    return-object v0

    :catch_87
    const/4 v2, 0x1

    goto :goto_32
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 7

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lv2/a;->b:Lv2/a$d;

    sget-object v1, Lv2/a$d;->d:Lv2/a$d;

    if-eq v0, v1, :cond_1d

    new-instance v2, Lv2/a$d;

    invoke-direct {v2, p1, p2}, Lv2/a$d;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_e
    iput-object v0, v2, Lv2/a$d;->c:Lv2/a$d;

    sget-object v3, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {v3, p0, v0, v2}, Lv2/a$a;->a(Lv2/a;Lv2/a$d;Lv2/a$d;)Z

    move-result v0

    if-eqz v0, :cond_19

    return-void

    :cond_19
    iget-object v0, p0, Lv2/a;->b:Lv2/a$d;

    if-ne v0, v1, :cond_e

    :cond_1d
    invoke-static {p1, p2}, Lv2/a;->d(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public final b(Ljava/lang/StringBuilder;)V
    .registers 5

    const-string v0, "]"

    const/4 v1, 0x0

    :goto_3
    :try_start_3
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_7} :catch_5c
    .catchall {:try_start_3 .. :try_end_7} :catchall_29

    if-eqz v1, :cond_10

    :try_start_9
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_10
    const-string v1, "SUCCESS, result=["

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-ne v2, p0, :cond_1a

    const-string v1, "this future"

    goto :goto_1e

    :cond_1a
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_1e
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    :catch_25
    move-exception v0

    goto :goto_34

    :catch_27
    move-exception v1

    goto :goto_4c

    :catchall_29
    move-exception v2

    if-eqz v1, :cond_33

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_33
    throw v2
    :try_end_34
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_9 .. :try_end_34} :catch_27
    .catch Ljava/util/concurrent/CancellationException; {:try_start_9 .. :try_end_34} :catch_46
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_34} :catch_25

    :goto_34
    const-string v1, "UNKNOWN, cause=["

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " thrown from get()]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5b

    :catch_46
    const-string v0, "CANCELLED"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5b

    :goto_4c
    const-string v2, "FAILURE, cause=["

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_5b
    return-void

    :catch_5c
    const/4 v1, 0x1

    goto :goto_3
.end method

.method public final cancel(Z)Z
    .registers 9

    iget-object v0, p0, Lv2/a;->a:Ljava/lang/Object;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_8

    const/4 v3, 0x1

    goto :goto_9

    :cond_8
    const/4 v3, 0x0

    :goto_9
    instance-of v4, v0, Lv2/a$f;

    or-int/2addr v3, v4

    if-eqz v3, :cond_5b

    sget-boolean v3, Lv2/a;->d:Z

    if-eqz v3, :cond_1f

    new-instance v3, Lv2/a$b;

    new-instance v4, Ljava/util/concurrent/CancellationException;

    const-string v5, "Future.cancel() was called."

    invoke-direct {v4, v5}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4, p1}, Lv2/a$b;-><init>(Ljava/lang/Throwable;Z)V

    goto :goto_26

    :cond_1f
    if-eqz p1, :cond_24

    sget-object v3, Lv2/a$b;->c:Lv2/a$b;

    goto :goto_26

    :cond_24
    sget-object v3, Lv2/a$b;->d:Lv2/a$b;

    :goto_26
    const/4 v5, 0x0

    move-object v4, p0

    :cond_28
    :goto_28
    sget-object v6, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {v6, v4, v0, v3}, Lv2/a$a;->b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_54

    invoke-static {v4}, Lv2/a;->c(Lv2/a;)V

    instance-of v4, v0, Lv2/a$f;

    if-eqz v4, :cond_53

    check-cast v0, Lv2/a$f;

    iget-object v0, v0, Lv2/a$f;->b:Lt9/a;

    instance-of v4, v0, Lv2/a;

    if-eqz v4, :cond_50

    move-object v4, v0

    check-cast v4, Lv2/a;

    iget-object v0, v4, Lv2/a;->a:Ljava/lang/Object;

    if-nez v0, :cond_48

    const/4 v5, 0x1

    goto :goto_49

    :cond_48
    const/4 v5, 0x0

    :goto_49
    instance-of v6, v0, Lv2/a$f;

    or-int/2addr v5, v6

    if-eqz v5, :cond_53

    const/4 v5, 0x1

    goto :goto_28

    :cond_50
    invoke-interface {v0, p1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_53
    return v1

    :cond_54
    iget-object v0, v4, Lv2/a;->a:Ljava/lang/Object;

    instance-of v6, v0, Lv2/a$f;

    if-nez v6, :cond_28

    return v5

    :cond_5b
    return v2
.end method

.method public final g()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lv2/a;->a:Ljava/lang/Object;

    instance-of v1, v0, Lv2/a$f;

    if-eqz v1, :cond_21

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setFuture=["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast v0, Lv2/a$f;

    iget-object v0, v0, Lv2/a$f;->b:Lt9/a;

    if-ne v0, p0, :cond_16

    const-string v0, "this future"

    goto :goto_1a

    :cond_16
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_1a
    const-string v2, "]"

    invoke-static {v1, v0, v2}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_21
    instance-of v0, p0, Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_42

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "remaining delay=["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v1, p0

    check-cast v1, Ljava/util/concurrent/ScheduledFuture;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v1, v2}, Ljava/util/concurrent/Delayed;->getDelay(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_42
    const/4 v0, 0x0

    return-object v0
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

    sget-object v0, Lv2/a$h;->c:Lv2/a$h;

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v1

    if-nez v1, :cond_5f

    iget-object v1, p0, Lv2/a;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_10

    const/4 v4, 0x1

    goto :goto_11

    :cond_10
    const/4 v4, 0x0

    :goto_11
    instance-of v5, v1, Lv2/a$f;

    xor-int/2addr v5, v3

    and-int/2addr v4, v5

    if-eqz v4, :cond_1c

    invoke-static {v1}, Lv2/a;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_1c
    iget-object v1, p0, Lv2/a;->c:Lv2/a$h;

    if-eq v1, v0, :cond_58

    new-instance v4, Lv2/a$h;

    invoke-direct {v4}, Lv2/a$h;-><init>()V

    :cond_25
    sget-object v5, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {v5, v4, v1}, Lv2/a$a;->d(Lv2/a$h;Lv2/a$h;)V

    invoke-virtual {v5, p0, v1, v4}, Lv2/a$a;->c(Lv2/a;Lv2/a$h;Lv2/a$h;)Z

    move-result v1

    if-eqz v1, :cond_54

    :cond_30
    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->park(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p0, Lv2/a;->a:Ljava/lang/Object;

    if-eqz v0, :cond_3f

    const/4 v1, 0x1

    goto :goto_40

    :cond_3f
    const/4 v1, 0x0

    :goto_40
    instance-of v5, v0, Lv2/a$f;

    xor-int/2addr v5, v3

    and-int/2addr v1, v5

    if-eqz v1, :cond_30

    invoke-static {v0}, Lv2/a;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_4b
    invoke-virtual {p0, v4}, Lv2/a;->h(Lv2/a$h;)V

    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0

    :cond_54
    iget-object v1, p0, Lv2/a;->c:Lv2/a$h;

    if-ne v1, v0, :cond_25

    :cond_58
    iget-object v0, p0, Lv2/a;->a:Ljava/lang/Object;

    invoke-static {v0}, Lv2/a;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_5f
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0
.end method

.method public final get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 22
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

    sget-object v4, Lv2/a$h;->c:Lv2/a$h;

    invoke-virtual {v3, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v5

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v7

    if-nez v7, :cond_163

    iget-object v7, v0, Lv2/a;->a:Ljava/lang/Object;

    const/4 v9, 0x1

    if-eqz v7, :cond_19

    const/4 v10, 0x1

    goto :goto_1a

    :cond_19
    const/4 v10, 0x0

    :goto_1a
    instance-of v11, v7, Lv2/a$f;

    xor-int/2addr v11, v9

    and-int/2addr v10, v11

    if-eqz v10, :cond_25

    invoke-static {v7}, Lv2/a;->e(Ljava/lang/Object;)Ljava/lang/Object;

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

    if-ltz v7, :cond_8f

    iget-object v7, v0, Lv2/a;->c:Lv2/a$h;

    if-eq v7, v4, :cond_88

    new-instance v8, Lv2/a$h;

    invoke-direct {v8}, Lv2/a$h;-><init>()V

    const/16 v17, 0x1

    :cond_43
    sget-object v9, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {v9, v8, v7}, Lv2/a$a;->d(Lv2/a$h;Lv2/a$h;)V

    invoke-virtual {v9, v0, v7, v8}, Lv2/a$a;->c(Lv2/a;Lv2/a$h;Lv2/a$h;)Z

    move-result v7

    if-eqz v7, :cond_84

    :goto_4e
    invoke-static {v0, v5, v6}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(Ljava/lang/Object;J)V

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    if-nez v4, :cond_7b

    iget-object v4, v0, Lv2/a;->a:Ljava/lang/Object;

    if-eqz v4, :cond_5d

    const/4 v5, 0x1

    goto :goto_5e

    :cond_5d
    const/4 v5, 0x0

    :goto_5e
    instance-of v6, v4, Lv2/a$f;

    xor-int/lit8 v6, v6, 0x1

    and-int/2addr v5, v6

    if-eqz v5, :cond_6a

    invoke-static {v4}, Lv2/a;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_6a
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v4, v12, v4

    cmp-long v6, v4, v14

    if-gez v6, :cond_79

    invoke-virtual {v0, v8}, Lv2/a;->h(Lv2/a$h;)V

    :goto_77
    move-wide v5, v4

    goto :goto_91

    :cond_79
    move-wide v5, v4

    goto :goto_4e

    :cond_7b
    invoke-virtual {v0, v8}, Lv2/a;->h(Lv2/a$h;)V

    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1

    :cond_84
    iget-object v7, v0, Lv2/a;->c:Lv2/a$h;

    if-ne v7, v4, :cond_43

    :cond_88
    iget-object v1, v0, Lv2/a;->a:Ljava/lang/Object;

    invoke-static {v1}, Lv2/a;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_8f
    const/16 v17, 0x1

    :goto_91
    cmp-long v4, v5, v10

    if-lez v4, :cond_bb

    iget-object v4, v0, Lv2/a;->a:Ljava/lang/Object;

    if-eqz v4, :cond_9b

    const/4 v5, 0x1

    goto :goto_9c

    :cond_9b
    const/4 v5, 0x0

    :goto_9c
    instance-of v6, v4, Lv2/a$f;

    xor-int/lit8 v6, v6, 0x1

    and-int/2addr v5, v6

    if-eqz v5, :cond_a8

    invoke-static {v4}, Lv2/a;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :cond_a8
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    if-nez v4, :cond_b5

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v4, v12, v4

    goto :goto_77

    :cond_b5
    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1

    :cond_bb
    invoke-virtual {v0}, Lv2/a;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v9, "Waited "

    const-string v12, " "

    invoke-static {v9, v1, v2, v12}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-long v8, v5, v14

    cmp-long v2, v8, v10

    if-gez v2, :cond_145

    const-string v2, " (plus "

    invoke-static {v1, v2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    neg-long v5, v5

    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v5, v6, v2}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v2

    sub-long/2addr v5, v2

    cmp-long v2, v8, v10

    if-eqz v2, :cond_104

    cmp-long v3, v5, v14

    if-lez v3, :cond_101

    goto :goto_104

    :cond_101
    const/16 v16, 0x0

    goto :goto_106

    :cond_104
    :goto_104
    const/16 v16, 0x1

    :goto_106
    if-lez v2, :cond_129

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v16, :cond_125

    const-string v2, ","

    invoke-static {v1, v2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_125
    invoke-static {v1, v12}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_129
    if-eqz v16, :cond_13f

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " nanoseconds "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_13f
    const-string v2, "delay)"

    invoke-static {v1, v2}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_145
    invoke-virtual {v0}, Lv2/a;->isDone()Z

    move-result v2

    if-eqz v2, :cond_157

    new-instance v2, Ljava/util/concurrent/TimeoutException;

    const-string v3, " but future completed as timeout expired"

    invoke-static {v1, v3}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_157
    new-instance v2, Ljava/util/concurrent/TimeoutException;

    const-string v3, " for "

    invoke-static {v1, v3, v4}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_163
    new-instance v1, Ljava/lang/InterruptedException;

    invoke-direct {v1}, Ljava/lang/InterruptedException;-><init>()V

    throw v1
.end method

.method public final h(Lv2/a$h;)V
    .registers 6

    const/4 v0, 0x0

    iput-object v0, p1, Lv2/a$h;->a:Ljava/lang/Thread;

    :goto_3
    iget-object p1, p0, Lv2/a;->c:Lv2/a$h;

    sget-object v1, Lv2/a$h;->c:Lv2/a$h;

    if-ne p1, v1, :cond_a

    goto :goto_29

    :cond_a
    move-object v1, v0

    :goto_b
    if-eqz p1, :cond_29

    iget-object v2, p1, Lv2/a$h;->b:Lv2/a$h;

    iget-object v3, p1, Lv2/a$h;->a:Ljava/lang/Thread;

    if-eqz v3, :cond_15

    move-object v1, p1

    goto :goto_27

    :cond_15
    if-eqz v1, :cond_1e

    iput-object v2, v1, Lv2/a$h;->b:Lv2/a$h;

    iget-object p1, v1, Lv2/a$h;->a:Ljava/lang/Thread;

    if-nez p1, :cond_27

    goto :goto_3

    :cond_1e
    sget-object v3, Lv2/a;->f:Lv2/a$a;

    invoke-virtual {v3, p0, p1, v2}, Lv2/a$a;->c(Lv2/a;Lv2/a$h;Lv2/a$h;)Z

    move-result p1

    if-nez p1, :cond_27

    goto :goto_3

    :cond_27
    :goto_27
    move-object p1, v2

    goto :goto_b

    :cond_29
    :goto_29
    return-void
.end method

.method public final isCancelled()Z
    .registers 2

    iget-object v0, p0, Lv2/a;->a:Ljava/lang/Object;

    instance-of v0, v0, Lv2/a$b;

    return v0
.end method

.method public final isDone()Z
    .registers 4

    iget-object v0, p0, Lv2/a;->a:Ljava/lang/Object;

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    const/4 v2, 0x1

    goto :goto_8

    :cond_7
    const/4 v2, 0x0

    :goto_8
    instance-of v0, v0, Lv2/a$f;

    xor-int/2addr v0, v1

    and-int/2addr v0, v2

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lv2/a;->a:Ljava/lang/Object;

    instance-of v1, v1, Lv2/a$b;

    const-string v2, "]"

    if-eqz v1, :cond_1f

    const-string v1, "CANCELLED"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_64

    :cond_1f
    invoke-virtual {p0}, Lv2/a;->isDone()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-virtual {p0, v0}, Lv2/a;->b(Ljava/lang/StringBuilder;)V

    goto :goto_64

    :cond_29
    :try_start_29
    invoke-virtual {p0}, Lv2/a;->g()Ljava/lang/String;

    move-result-object v1
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_2d} :catch_2e

    goto :goto_41

    :catch_2e
    move-exception v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Exception thrown from implementation: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_41
    if-eqz v1, :cond_55

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_55

    const-string v3, "PENDING, info=["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_64

    :cond_55
    invoke-virtual {p0}, Lv2/a;->isDone()Z

    move-result v1

    if-eqz v1, :cond_5f

    invoke-virtual {p0, v0}, Lv2/a;->b(Ljava/lang/StringBuilder;)V

    goto :goto_64

    :cond_5f
    const-string v1, "PENDING"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_64
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class v2.a.AbstractC0375a (v2.a$a)
.class public abstract Lv2/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lv2/a;Lv2/a$d;Lv2/a$d;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Lv2/a$d;",
            "Lv2/a$d;",
            ")Z"
        }
    .end annotation
.end method

.method public abstract b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation
.end method

.method public abstract c(Lv2/a;Lv2/a$h;Lv2/a$h;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Lv2/a$h;",
            "Lv2/a$h;",
            ")Z"
        }
    .end annotation
.end method

.method public abstract d(Lv2/a$h;Lv2/a$h;)V
.end method

.method public abstract e(Lv2/a$h;Ljava/lang/Thread;)V
.end method

###### Class v2.a.b (v2.a$b)
.class public final Lv2/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# static fields
.field public static final c:Lv2/a$b;

.field public static final d:Lv2/a$b;


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/Throwable;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    sget-boolean v0, Lv2/a;->d:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    sput-object v1, Lv2/a$b;->d:Lv2/a$b;

    sput-object v1, Lv2/a$b;->c:Lv2/a$b;

    return-void

    :cond_a
    new-instance v0, Lv2/a$b;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lv2/a$b;-><init>(Ljava/lang/Throwable;Z)V

    sput-object v0, Lv2/a$b;->d:Lv2/a$b;

    new-instance v0, Lv2/a$b;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lv2/a$b;-><init>(Ljava/lang/Throwable;Z)V

    sput-object v0, Lv2/a$b;->c:Lv2/a$b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p2, p0, Lv2/a$b;->a:Z

    iput-object p1, p0, Lv2/a$b;->b:Ljava/lang/Throwable;

    return-void
.end method

###### Class v2.a.c (v2.a$c)
.class public final Lv2/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field public static final b:Lv2/a$c;


# instance fields
.field public final a:Ljava/lang/Throwable;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lv2/a$c;

    new-instance v1, Lv2/a$c$a;

    const-string v2, "Failure occurred while trying to finish a future."

    invoke-direct {v1, v2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lv2/a$c;-><init>(Ljava/lang/Throwable;)V

    sput-object v0, Lv2/a$c;->b:Lv2/a$c;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-boolean v0, Lv2/a;->d:Z

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lv2/a$c;->a:Ljava/lang/Throwable;

    return-void
.end method

###### Class v2.a.c.C0376a (v2.a$c$a)
.class public final Lv2/a$c$a;
.super Ljava/lang/Throwable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final declared-synchronized fillInStackTrace()Ljava/lang/Throwable;
    .registers 1

    monitor-enter p0

    monitor-exit p0

    return-object p0
.end method

###### Class v2.a.d (v2.a$d)
.class public final Lv2/a$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# static fields
.field public static final d:Lv2/a$d;


# instance fields
.field public final a:Ljava/lang/Runnable;

.field public final b:Ljava/util/concurrent/Executor;

.field public c:Lv2/a$d;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lv2/a$d;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lv2/a$d;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    sput-object v0, Lv2/a$d;->d:Lv2/a$d;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv2/a$d;->a:Ljava/lang/Runnable;

    iput-object p2, p0, Lv2/a$d;->b:Ljava/util/concurrent/Executor;

    return-void
.end method

###### Class v2.a.e (v2.a$e)
.class public final Lv2/a$e;
.super Lv2/a$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a$h;",
            "Ljava/lang/Thread;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a$h;",
            "Lv2/a$h;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a;",
            "Lv2/a$h;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a;",
            "Lv2/a$d;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a$h;",
            "Ljava/lang/Thread;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a$h;",
            "Lv2/a$h;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a;",
            "Lv2/a$h;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a;",
            "Lv2/a$d;",
            ">;",
            "Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater<",
            "Lv2/a;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv2/a$e;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iput-object p2, p0, Lv2/a$e;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iput-object p3, p0, Lv2/a$e;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iput-object p4, p0, Lv2/a$e;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iput-object p5, p0, Lv2/a$e;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method


# virtual methods
.method public final a(Lv2/a;Lv2/a$d;Lv2/a$d;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Lv2/a$d;",
            "Lv2/a$d;",
            ")Z"
        }
    .end annotation

    :cond_0
    iget-object v0, p0, Lv2/a$e;->d:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p2, :cond_0

    const/4 p1, 0x0

    return p1
.end method

.method public final b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    :cond_0
    iget-object v0, p0, Lv2/a$e;->e:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p2, :cond_0

    const/4 p1, 0x0

    return p1
.end method

.method public final c(Lv2/a;Lv2/a$h;Lv2/a$h;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Lv2/a$h;",
            "Lv2/a$h;",
            ")Z"
        }
    .end annotation

    :cond_0
    iget-object v0, p0, Lv2/a$e;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p2, :cond_0

    const/4 p1, 0x0

    return p1
.end method

.method public final d(Lv2/a$h;Lv2/a$h;)V
    .registers 4

    iget-object v0, p0, Lv2/a$e;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public final e(Lv2/a$h;Ljava/lang/Thread;)V
    .registers 4

    iget-object v0, p0, Lv2/a$e;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

###### Class v2.a.f (v2.a$f)
.class public final Lv2/a$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field public final a:Lv2/c;

.field public final b:Lt9/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt9/a<",
            "+TV;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lv2/c;Lt9/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv2/a$f;->a:Lv2/c;

    iput-object p2, p0, Lv2/a$f;->b:Lt9/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lv2/a$f;->a:Lv2/c;

    iget-object v0, v0, Lv2/a;->a:Ljava/lang/Object;

    if-eq v0, p0, :cond_7

    goto :goto_1c

    :cond_7
    iget-object v0, p0, Lv2/a$f;->b:Lt9/a;

    invoke-static {v0}, Lv2/a;->f(Lt9/a;)Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv2/a;->f:Lv2/a$a;

    iget-object v2, p0, Lv2/a$f;->a:Lv2/c;

    invoke-virtual {v1, v2, p0, v0}, Lv2/a$a;->b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lv2/a$f;->a:Lv2/c;

    invoke-static {v0}, Lv2/a;->c(Lv2/a;)V

    :cond_1c
    :goto_1c
    return-void
.end method

###### Class v2.a.g (v2.a$g)
.class public final Lv2/a$g;
.super Lv2/a$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation


# virtual methods
.method public final a(Lv2/a;Lv2/a$d;Lv2/a$d;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Lv2/a$d;",
            "Lv2/a$d;",
            ")Z"
        }
    .end annotation

    monitor-enter p1

    :try_start_1
    iget-object v0, p1, Lv2/a;->b:Lv2/a$d;

    if-ne v0, p2, :cond_c

    iput-object p3, p1, Lv2/a;->b:Lv2/a$d;

    const/4 p2, 0x1

    monitor-exit p1

    return p2

    :catchall_a
    move-exception p2

    goto :goto_f

    :cond_c
    const/4 p2, 0x0

    monitor-exit p1

    return p2

    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p2
.end method

.method public final b(Lv2/a;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    monitor-enter p1

    :try_start_1
    iget-object v0, p1, Lv2/a;->a:Ljava/lang/Object;

    if-ne v0, p2, :cond_c

    iput-object p3, p1, Lv2/a;->a:Ljava/lang/Object;

    const/4 p2, 0x1

    monitor-exit p1

    return p2

    :catchall_a
    move-exception p2

    goto :goto_f

    :cond_c
    const/4 p2, 0x0

    monitor-exit p1

    return p2

    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p2
.end method

.method public final c(Lv2/a;Lv2/a$h;Lv2/a$h;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv2/a<",
            "*>;",
            "Lv2/a$h;",
            "Lv2/a$h;",
            ")Z"
        }
    .end annotation

    monitor-enter p1

    :try_start_1
    iget-object v0, p1, Lv2/a;->c:Lv2/a$h;

    if-ne v0, p2, :cond_c

    iput-object p3, p1, Lv2/a;->c:Lv2/a$h;

    const/4 p2, 0x1

    monitor-exit p1

    return p2

    :catchall_a
    move-exception p2

    goto :goto_f

    :cond_c
    const/4 p2, 0x0

    monitor-exit p1

    return p2

    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p2
.end method

.method public final d(Lv2/a$h;Lv2/a$h;)V
    .registers 3

    iput-object p2, p1, Lv2/a$h;->b:Lv2/a$h;

    return-void
.end method

.method public final e(Lv2/a$h;Ljava/lang/Thread;)V
    .registers 3

    iput-object p2, p1, Lv2/a$h;->a:Ljava/lang/Thread;

    return-void
.end method

###### Class v2.a.h (v2.a$h)
.class public final Lv2/a$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "h"
.end annotation


# static fields
.field public static final c:Lv2/a$h;


# instance fields
.field public volatile a:Ljava/lang/Thread;

.field public volatile b:Lv2/a$h;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lv2/a$h;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lv2/a$h;->c:Lv2/a$h;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lv2/a;->f:Lv2/a$a;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lv2/a$a;->e(Lv2/a$h;Ljava/lang/Thread;)V

    return-void
.end method
