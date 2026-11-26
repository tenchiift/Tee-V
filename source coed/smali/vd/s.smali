###### Class vd.s (vd.s)
.class public final Lvd/s;
.super Lvd/j;


# instance fields
.field public final d:Ljava/io/RandomAccessFile;


# direct methods
.method public constructor <init>(Ljava/io/RandomAccessFile;)V
    .registers 2

    invoke-direct {p0}, Lvd/j;-><init>()V

    iput-object p1, p0, Lvd/s;->d:Ljava/io/RandomAccessFile;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()V
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lvd/s;->d:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-void

    :catchall_8
    move-exception v0

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v0
.end method

.method public final declared-synchronized b(J[BII)I
    .registers 7

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lvd/s;->d:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 p1, 0x0

    :goto_7
    if-ge p1, p5, :cond_1c

    iget-object p2, p0, Lvd/s;->d:Ljava/io/RandomAccessFile;

    sub-int v0, p5, p1

    invoke-virtual {p2, p3, p4, v0}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result p2
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_1a

    const/4 v0, -0x1

    if-ne p2, v0, :cond_18

    if-nez p1, :cond_1c

    monitor-exit p0

    return v0

    :cond_18
    add-int/2addr p1, p2

    goto :goto_7

    :catchall_1a
    move-exception p1

    goto :goto_1e

    :cond_1c
    monitor-exit p0

    return p1

    :goto_1e
    :try_start_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1a

    throw p1
.end method

.method public final declared-synchronized d()J
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lvd/s;->d:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-wide v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method
