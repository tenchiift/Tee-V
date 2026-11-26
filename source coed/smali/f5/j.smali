###### Class f5.j (f5.j)
.class public abstract Lf5/j;
.super Ljava/lang/Object;

# interfaces
.implements Lf5/d;


# instance fields
.field private availableInputBufferCount:I

.field private final availableInputBuffers:[Lf5/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TI;"
        }
    .end annotation
.end field

.field private availableOutputBufferCount:I

.field private final availableOutputBuffers:[Lf5/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TO;"
        }
    .end annotation
.end field

.field private final decodeThread:Ljava/lang/Thread;

.field private dequeuedInputBuffer:Lf5/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TI;"
        }
    .end annotation
.end field

.field private exception:Lf5/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private flushed:Z

.field private final lock:Ljava/lang/Object;

.field private final queuedInputBuffers:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "TI;>;"
        }
    .end annotation
.end field

.field private final queuedOutputBuffers:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "TO;>;"
        }
    .end annotation
.end field

.field private released:Z

.field private skippedOutputBufferCount:I


# direct methods
.method public constructor <init>([Lf5/g;[Lf5/i;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TI;[TO;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lf5/j;->queuedInputBuffers:Ljava/util/ArrayDeque;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lf5/j;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    iput-object p1, p0, Lf5/j;->availableInputBuffers:[Lf5/g;

    array-length p1, p1

    iput p1, p0, Lf5/j;->availableInputBufferCount:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_1f
    iget v1, p0, Lf5/j;->availableInputBufferCount:I

    if-ge v0, v1, :cond_2e

    iget-object v1, p0, Lf5/j;->availableInputBuffers:[Lf5/g;

    invoke-virtual {p0}, Lf5/j;->createInputBuffer()Lf5/g;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    :cond_2e
    iput-object p2, p0, Lf5/j;->availableOutputBuffers:[Lf5/i;

    array-length p2, p2

    iput p2, p0, Lf5/j;->availableOutputBufferCount:I

    :goto_33
    iget p2, p0, Lf5/j;->availableOutputBufferCount:I

    if-ge p1, p2, :cond_42

    iget-object p2, p0, Lf5/j;->availableOutputBuffers:[Lf5/i;

    invoke-virtual {p0}, Lf5/j;->createOutputBuffer()Lf5/i;

    move-result-object v0

    aput-object v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_33

    :cond_42
    new-instance p1, Lf5/j$a;

    invoke-direct {p1, p0}, Lf5/j$a;-><init>(Lf5/j;)V

    iput-object p1, p0, Lf5/j;->decodeThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static synthetic access$000(Lf5/j;)V
    .registers 1

    invoke-direct {p0}, Lf5/j;->run()V

    return-void
.end method

.method private canDecodeBuffer()Z
    .registers 2

    iget-object v0, p0, Lf5/j;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    iget v0, p0, Lf5/j;->availableOutputBufferCount:I

    if-lez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method private decode()Z
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v0

    :goto_3
    :try_start_3
    iget-boolean v1, p0, Lf5/j;->released:Z

    if-nez v1, :cond_16

    invoke-direct {p0}, Lf5/j;->canDecodeBuffer()Z

    move-result v1

    if-nez v1, :cond_16

    iget-object v1, p0, Lf5/j;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    goto :goto_3

    :catchall_13
    move-exception v1

    goto/16 :goto_94

    :cond_16
    iget-boolean v1, p0, Lf5/j;->released:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    monitor-exit v0

    return v2

    :cond_1d
    iget-object v1, p0, Lf5/j;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf5/g;

    iget-object v3, p0, Lf5/j;->availableOutputBuffers:[Lf5/i;

    iget v4, p0, Lf5/j;->availableOutputBufferCount:I

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    iput v4, p0, Lf5/j;->availableOutputBufferCount:I

    aget-object v3, v3, v4

    iget-boolean v4, p0, Lf5/j;->flushed:Z

    iput-boolean v2, p0, Lf5/j;->flushed:Z

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_13

    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Lf5/a;->g(I)Z

    move-result v6

    const/high16 v7, -0x80000000

    if-eqz v6, :cond_41

    invoke-virtual {v3, v0}, Lf5/a;->c(I)V

    goto :goto_66

    :cond_41
    invoke-virtual {v1, v7}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-virtual {v3, v7}, Lf5/a;->c(I)V

    :cond_4a
    :try_start_4a
    invoke-virtual {p0, v1, v3, v4}, Lf5/j;->decode(Lf5/g;Lf5/i;Z)Lf5/f;

    move-result-object v0
    :try_end_4e
    .catch Ljava/lang/RuntimeException; {:try_start_4a .. :try_end_4e} :catch_55
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4a .. :try_end_4e} :catch_4f

    goto :goto_5a

    :catch_4f
    move-exception v0

    invoke-virtual {p0, v0}, Lf5/j;->createUnexpectedDecodeException(Ljava/lang/Throwable;)Lf5/f;

    move-result-object v0

    goto :goto_5a

    :catch_55
    move-exception v0

    invoke-virtual {p0, v0}, Lf5/j;->createUnexpectedDecodeException(Ljava/lang/Throwable;)Lf5/f;

    move-result-object v0

    :goto_5a
    if-eqz v0, :cond_66

    iget-object v4, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v4

    :try_start_5f
    iput-object v0, p0, Lf5/j;->exception:Lf5/f;

    monitor-exit v4

    return v2

    :catchall_63
    move-exception v0

    monitor-exit v4
    :try_end_65
    .catchall {:try_start_5f .. :try_end_65} :catchall_63

    throw v0

    :cond_66
    :goto_66
    iget-object v4, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v4

    :try_start_69
    iget-boolean v0, p0, Lf5/j;->flushed:Z

    if-eqz v0, :cond_73

    invoke-virtual {v3}, Lf5/i;->h()V

    goto :goto_8d

    :catchall_71
    move-exception v0

    goto :goto_92

    :cond_73
    invoke-virtual {v3, v7}, Lf5/a;->g(I)Z

    move-result v0

    if-eqz v0, :cond_82

    iget v0, p0, Lf5/j;->skippedOutputBufferCount:I

    add-int/2addr v0, v5

    iput v0, p0, Lf5/j;->skippedOutputBufferCount:I

    invoke-virtual {v3}, Lf5/i;->h()V

    goto :goto_8d

    :cond_82
    iget v0, p0, Lf5/j;->skippedOutputBufferCount:I

    iput v0, v3, Lf5/i;->c:I

    iput v2, p0, Lf5/j;->skippedOutputBufferCount:I

    iget-object v0, p0, Lf5/j;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v0, v3}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    :goto_8d
    invoke-direct {p0, v1}, Lf5/j;->releaseInputBufferInternal(Lf5/g;)V

    monitor-exit v4

    return v5

    :goto_92
    monitor-exit v4
    :try_end_93
    .catchall {:try_start_69 .. :try_end_93} :catchall_71

    throw v0

    :goto_94
    :try_start_94
    monitor-exit v0
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_13

    throw v1
.end method

.method private maybeNotifyDecodeLoop()V
    .registers 2

    invoke-direct {p0}, Lf5/j;->canDecodeBuffer()Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    :cond_b
    return-void
.end method

.method private maybeThrowException()V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    iget-object v0, p0, Lf5/j;->exception:Lf5/f;

    if-nez v0, :cond_5

    return-void

    :cond_5
    throw v0
.end method

.method private releaseInputBufferInternal(Lf5/g;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;)V"
        }
    .end annotation

    invoke-virtual {p1}, Lf5/g;->f()V

    iget-object v0, p0, Lf5/j;->availableInputBuffers:[Lf5/g;

    iget v1, p0, Lf5/j;->availableInputBufferCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lf5/j;->availableInputBufferCount:I

    aput-object p1, v0, v1

    return-void
.end method

.method private releaseOutputBufferInternal(Lf5/i;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TO;)V"
        }
    .end annotation

    invoke-virtual {p1}, Lf5/a;->f()V

    iget-object v0, p0, Lf5/j;->availableOutputBuffers:[Lf5/i;

    iget v1, p0, Lf5/j;->availableOutputBufferCount:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lf5/j;->availableOutputBufferCount:I

    aput-object p1, v0, v1

    return-void
.end method

.method private run()V
    .registers 3

    :goto_0
    :try_start_0
    invoke-direct {p0}, Lf5/j;->decode()Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_4} :catch_8

    if-eqz v0, :cond_7

    goto :goto_0

    :cond_7
    return-void

    :catch_8
    move-exception v0

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method public abstract createInputBuffer()Lf5/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TI;"
        }
    .end annotation
.end method

.method public abstract createOutputBuffer()Lf5/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TO;"
        }
    .end annotation
.end method

.method public abstract createUnexpectedDecodeException(Ljava/lang/Throwable;)Lf5/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")TE;"
        }
    .end annotation
.end method

.method public abstract decode(Lf5/g;Lf5/i;Z)Lf5/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;TO;Z)TE;"
        }
    .end annotation
.end method

.method public final dequeueInputBuffer()Lf5/g;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TI;^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    iget-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lf5/j;->maybeThrowException()V

    iget-object v1, p0, Lf5/j;->dequeuedInputBuffer:Lf5/g;

    const/4 v2, 0x1

    if-nez v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    invoke-static {v1}, Ld7/a;->d(Z)V

    iget v1, p0, Lf5/j;->availableInputBufferCount:I

    if-nez v1, :cond_17

    const/4 v1, 0x0

    goto :goto_1e

    :cond_17
    iget-object v3, p0, Lf5/j;->availableInputBuffers:[Lf5/g;

    sub-int/2addr v1, v2

    iput v1, p0, Lf5/j;->availableInputBufferCount:I

    aget-object v1, v3, v1

    :goto_1e
    iput-object v1, p0, Lf5/j;->dequeuedInputBuffer:Lf5/g;

    monitor-exit v0

    return-object v1

    :catchall_22
    move-exception v1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw v1
.end method

.method public bridge synthetic dequeueInputBuffer()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    invoke-virtual {p0}, Lf5/j;->dequeueInputBuffer()Lf5/g;

    move-result-object v0

    return-object v0
.end method

.method public final dequeueOutputBuffer()Lf5/i;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TO;^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    iget-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lf5/j;->maybeThrowException()V

    iget-object v1, p0, Lf5/j;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x0

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    goto :goto_1d

    :cond_13
    iget-object v1, p0, Lf5/j;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf5/i;

    monitor-exit v0

    return-object v1

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_11

    throw v1
.end method

.method public bridge synthetic dequeueOutputBuffer()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    invoke-virtual {p0}, Lf5/j;->dequeueOutputBuffer()Lf5/i;

    move-result-object v0

    return-object v0
.end method

.method public final flush()V
    .registers 3

    iget-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lf5/j;->flushed:Z

    const/4 v1, 0x0

    iput v1, p0, Lf5/j;->skippedOutputBufferCount:I

    iget-object v1, p0, Lf5/j;->dequeuedInputBuffer:Lf5/g;

    if-eqz v1, :cond_16

    invoke-direct {p0, v1}, Lf5/j;->releaseInputBufferInternal(Lf5/g;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lf5/j;->dequeuedInputBuffer:Lf5/g;

    goto :goto_16

    :catchall_14
    move-exception v1

    goto :goto_40

    :cond_16
    :goto_16
    iget-object v1, p0, Lf5/j;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2a

    iget-object v1, p0, Lf5/j;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf5/g;

    invoke-direct {p0, v1}, Lf5/j;->releaseInputBufferInternal(Lf5/g;)V

    goto :goto_16

    :cond_2a
    :goto_2a
    iget-object v1, p0, Lf5/j;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3e

    iget-object v1, p0, Lf5/j;->queuedOutputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf5/i;

    invoke-virtual {v1}, Lf5/i;->h()V

    goto :goto_2a

    :cond_3e
    monitor-exit v0

    return-void

    :goto_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_4 .. :try_end_41} :catchall_14

    throw v1
.end method

.method public final queueInputBuffer(Lf5/g;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TI;)V^TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    iget-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lf5/j;->maybeThrowException()V

    iget-object v1, p0, Lf5/j;->dequeuedInputBuffer:Lf5/g;

    if-ne p1, v1, :cond_c

    const/4 v1, 0x1

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    invoke-static {v1}, Ld7/a;->b(Z)V

    iget-object v1, p0, Lf5/j;->queuedInputBuffers:Ljava/util/ArrayDeque;

    invoke-virtual {v1, p1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    invoke-direct {p0}, Lf5/j;->maybeNotifyDecodeLoop()V

    const/4 p1, 0x0

    iput-object p1, p0, Lf5/j;->dequeuedInputBuffer:Lf5/g;

    monitor-exit v0

    return-void

    :catchall_1d
    move-exception p1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1d

    throw p1
.end method

.method public bridge synthetic queueInputBuffer(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lf5/f;
        }
    .end annotation

    check-cast p1, Lf5/g;

    invoke-virtual {p0, p1}, Lf5/j;->queueInputBuffer(Lf5/g;)V

    return-void
.end method

.method public release()V
    .registers 3

    iget-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_4
    iput-boolean v1, p0, Lf5/j;->released:Z

    iget-object v1, p0, Lf5/j;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_1a

    :try_start_c
    iget-object v0, p0, Lf5/j;->decodeThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V
    :try_end_11
    .catch Ljava/lang/InterruptedException; {:try_start_c .. :try_end_11} :catch_12

    return-void

    :catch_12
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void

    :catchall_1a
    move-exception v1

    :try_start_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw v1
.end method

.method public releaseOutputBuffer(Lf5/i;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TO;)V"
        }
    .end annotation

    iget-object v0, p0, Lf5/j;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-direct {p0, p1}, Lf5/j;->releaseOutputBufferInternal(Lf5/i;)V

    invoke-direct {p0}, Lf5/j;->maybeNotifyDecodeLoop()V

    monitor-exit v0

    return-void

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final setInitialInputBufferSize(I)V
    .registers 6

    iget v0, p0, Lf5/j;->availableInputBufferCount:I

    iget-object v1, p0, Lf5/j;->availableInputBuffers:[Lf5/g;

    array-length v1, v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Lf5/j;->availableInputBuffers:[Lf5/g;

    array-length v1, v0

    :goto_11
    if-ge v2, v1, :cond_1b

    aget-object v3, v0, v2

    invoke-virtual {v3, p1}, Lf5/g;->i(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_1b
    return-void
.end method

###### Class f5.j.a (f5.j$a)
.class public final Lf5/j$a;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lf5/j;


# direct methods
.method public constructor <init>(Lf5/j;)V
    .registers 2

    iput-object p1, p0, Lf5/j$a;->a:Lf5/j;

    const-string p1, "ExoPlayer:SimpleDecoder"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lf5/j$a;->a:Lf5/j;

    invoke-static {v0}, Lf5/j;->access$000(Lf5/j;)V

    return-void
.end method
