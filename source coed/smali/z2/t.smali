###### Class z2.t (z2.t)
.class public final Lz2/t;
.super Lz2/r;


# instance fields
.field public final a:Lz2/r$a;

.field public b:Z

.field public c:Lvd/g;

.field public d:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "+",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field public e:Lvd/z;


# direct methods
.method public constructor <init>(Lvd/g;Lpc/a;Lz2/r$a;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lvd/g;",
            "Lpc/a<",
            "+",
            "Ljava/io/File;",
            ">;",
            "Lz2/r$a;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Lz2/r;-><init>()V

    iput-object p3, p0, Lz2/t;->a:Lz2/r$a;

    iput-object p1, p0, Lz2/t;->c:Lvd/g;

    iput-object p2, p0, Lz2/t;->d:Lpc/a;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()Lvd/z;
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lz2/t;->b:Z

    if-nez v0, :cond_5b

    iget-object v0, p0, Lz2/t;->e:Lvd/z;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_50

    if-eqz v0, :cond_b

    monitor-exit p0

    return-object v0

    :cond_b
    :try_start_b
    iget-object v0, p0, Lz2/t;->d:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_53

    sget-object v1, Lvd/z;->b:Ljava/lang/String;

    const-string v1, "tmp"

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lvd/z$a;->a(Ljava/io/File;)Lvd/z;

    move-result-object v0

    sget-object v1, Lvd/l;->a:Lvd/t;

    invoke-virtual {v1, v0}, Lvd/t;->j(Lvd/z;)Lvd/g0;

    move-result-object v1

    new-instance v3, Lvd/b0;

    invoke-direct {v3, v1}, Lvd/b0;-><init>(Lvd/g0;)V
    :try_end_31
    .catchall {:try_start_b .. :try_end_31} :catchall_50

    :try_start_31
    iget-object v1, p0, Lz2/t;->c:Lvd/g;

    invoke-virtual {v3, v1}, Lvd/b0;->O(Lvd/i0;)J
    :try_end_36
    .catchall {:try_start_31 .. :try_end_36} :catchall_3d

    :try_start_36
    invoke-virtual {v3}, Lvd/b0;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3b

    move-object v1, v2

    goto :goto_46

    :catchall_3b
    move-exception v1

    goto :goto_46

    :catchall_3d
    move-exception v1

    :try_start_3e
    invoke-virtual {v3}, Lvd/b0;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_42

    goto :goto_46

    :catchall_42
    move-exception v3

    :try_start_43
    invoke-static {v1, v3}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_46
    if-nez v1, :cond_52

    iput-object v2, p0, Lz2/t;->c:Lvd/g;

    iput-object v0, p0, Lz2/t;->e:Lvd/z;

    iput-object v2, p0, Lz2/t;->d:Lpc/a;
    :try_end_4e
    .catchall {:try_start_43 .. :try_end_4e} :catchall_50

    monitor-exit p0

    return-object v0

    :catchall_50
    move-exception v0

    goto :goto_63

    :cond_52
    :try_start_52
    throw v1

    :cond_53
    const-string v0, "cacheDirectory must be a directory."

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5b
    const-string v0, "closed"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_63
    monitor-exit p0
    :try_end_64
    .catchall {:try_start_52 .. :try_end_64} :catchall_50

    throw v0
.end method

.method public final declared-synchronized b()Lvd/z;
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lz2/t;->b:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lz2/t;->e:Lvd/z;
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

.method public final declared-synchronized close()V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    iput-boolean v0, p0, Lz2/t;->b:Z

    iget-object v0, p0, Lz2/t;->c:Lvd/g;

    if-eqz v0, :cond_e

    invoke-static {v0}, Lm3/j;->a(Ljava/io/Closeable;)V

    goto :goto_e

    :catchall_c
    move-exception v0

    goto :goto_19

    :cond_e
    :goto_e
    iget-object v0, p0, Lz2/t;->e:Lvd/z;

    if-eqz v0, :cond_17

    sget-object v1, Lvd/l;->a:Lvd/t;

    invoke-virtual {v1, v0}, Lvd/t;->d(Lvd/z;)V
    :try_end_17
    .catchall {:try_start_2 .. :try_end_17} :catchall_c

    :cond_17
    monitor-exit p0

    return-void

    :goto_19
    :try_start_19
    monitor-exit p0
    :try_end_1a
    .catchall {:try_start_19 .. :try_end_1a} :catchall_c

    throw v0
.end method

.method public final d()Lz2/r$a;
    .registers 2

    iget-object v0, p0, Lz2/t;->a:Lz2/r$a;

    return-object v0
.end method

.method public final declared-synchronized h()Lvd/g;
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lz2/t;->b:Z

    if-nez v0, :cond_1e

    iget-object v0, p0, Lz2/t;->c:Lvd/g;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_1c

    if-eqz v0, :cond_b

    monitor-exit p0

    return-object v0

    :cond_b
    :try_start_b
    sget-object v0, Lvd/l;->a:Lvd/t;

    iget-object v1, p0, Lz2/t;->e:Lvd/z;

    invoke-virtual {v0, v1}, Lvd/t;->k(Lvd/z;)Lvd/i0;

    move-result-object v0

    new-instance v1, Lvd/c0;

    invoke-direct {v1, v0}, Lvd/c0;-><init>(Lvd/i0;)V

    iput-object v1, p0, Lz2/t;->c:Lvd/g;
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
