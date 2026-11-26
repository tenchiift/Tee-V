###### Class z2.l (z2.l)
.class public final Lz2/l;
.super Lz2/r;


# instance fields
.field public final a:Lvd/z;

.field public final b:Lvd/l;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/io/Closeable;

.field public e:Z

.field public f:Lvd/c0;


# direct methods
.method public constructor <init>(Lvd/z;Lvd/l;Ljava/lang/String;Ljava/io/Closeable;)V
    .registers 5

    invoke-direct {p0}, Lz2/r;-><init>()V

    iput-object p1, p0, Lz2/l;->a:Lvd/z;

    iput-object p2, p0, Lz2/l;->b:Lvd/l;

    iput-object p3, p0, Lz2/l;->c:Ljava/lang/String;

    iput-object p4, p0, Lz2/l;->d:Ljava/io/Closeable;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()Lvd/z;
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lz2/l;->e:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lz2/l;->a:Lvd/z;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v0

    :catchall_9
    move-exception v0

    goto :goto_13

    :cond_b
    :try_start_b
    const-string v0, "closed"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_9

    throw v0
.end method

.method public final b()Lvd/z;
    .registers 2

    invoke-virtual {p0}, Lz2/l;->a()Lvd/z;

    move-result-object v0

    return-object v0
.end method

.method public final declared-synchronized close()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lz2/l;->e:Z

    iget-object v0, p0, Lz2/l;->f:Lvd/c0;

    if-eqz v0, :cond_e

    invoke-static {v0}, Lm3/j;->a(Ljava/io/Closeable;)V

    goto :goto_e

    :catchall_c
    move-exception v0

    goto :goto_17

    :cond_e
    :goto_e
    iget-object v0, p0, Lz2/l;->d:Ljava/io/Closeable;

    if-eqz v0, :cond_15

    invoke-static {v0}, Lm3/j;->a(Ljava/io/Closeable;)V
    :try_end_15
    .catchall {:try_start_2 .. :try_end_15} :catchall_c

    :cond_15
    monitor-exit p0

    return-void

    :goto_17
    :try_start_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_c

    throw v0
.end method

.method public final d()Lz2/r$a;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final declared-synchronized h()Lvd/g;
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lz2/l;->e:Z

    if-nez v0, :cond_1e

    iget-object v0, p0, Lz2/l;->f:Lvd/c0;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_1c

    if-eqz v0, :cond_b

    monitor-exit p0

    return-object v0

    :cond_b
    :try_start_b
    iget-object v0, p0, Lz2/l;->b:Lvd/l;

    iget-object v1, p0, Lz2/l;->a:Lvd/z;

    invoke-virtual {v0, v1}, Lvd/l;->k(Lvd/z;)Lvd/i0;

    move-result-object v0

    new-instance v1, Lvd/c0;

    invoke-direct {v1, v0}, Lvd/c0;-><init>(Lvd/i0;)V

    iput-object v1, p0, Lz2/l;->f:Lvd/c0;
    :try_end_1a
    .catchall {:try_start_b .. :try_end_1a} :catchall_1c

    monitor-exit p0

    return-object v1

    :catchall_1c
    move-exception v0

    goto :goto_26

    :cond_1e
    :try_start_1e
    const-string v0, "closed"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_1e .. :try_end_27} :catchall_1c

    throw v0
.end method
