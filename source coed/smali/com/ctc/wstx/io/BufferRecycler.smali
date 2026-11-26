###### Class com.ctc.wstx.io.BufferRecycler (com.ctc.wstx.io.BufferRecycler)
.class public final Lcom/ctc/wstx/io/BufferRecycler;
.super Ljava/lang/Object;


# instance fields
.field private volatile mFullBBuffer:[B

.field private volatile mFullCBuffer:[C

.field private volatile mMediumCBuffer:[C

.field private volatile mSmallCBuffer:[C


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ctc/wstx/io/BufferRecycler;->mSmallCBuffer:[C

    iput-object v0, p0, Lcom/ctc/wstx/io/BufferRecycler;->mMediumCBuffer:[C

    iput-object v0, p0, Lcom/ctc/wstx/io/BufferRecycler;->mFullCBuffer:[C

    iput-object v0, p0, Lcom/ctc/wstx/io/BufferRecycler;->mFullBBuffer:[B

    return-void
.end method


# virtual methods
.method public declared-synchronized getFullBBuffer(I)[B
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/io/BufferRecycler;->mFullBBuffer:[B

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    array-length v2, v0

    if-lt v2, p1, :cond_f

    iput-object v1, p0, Lcom/ctc/wstx/io/BufferRecycler;->mFullBBuffer:[B
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-object v0

    :catchall_d
    move-exception p1

    goto :goto_11

    :cond_f
    monitor-exit p0

    return-object v1

    :goto_11
    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_d

    throw p1
.end method

.method public declared-synchronized getFullCBuffer(I)[C
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/io/BufferRecycler;->mFullCBuffer:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    array-length v2, v0

    if-lt v2, p1, :cond_f

    iput-object v1, p0, Lcom/ctc/wstx/io/BufferRecycler;->mFullCBuffer:[C
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-object v0

    :catchall_d
    move-exception p1

    goto :goto_11

    :cond_f
    monitor-exit p0

    return-object v1

    :goto_11
    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_d

    throw p1
.end method

.method public declared-synchronized getMediumCBuffer(I)[C
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/io/BufferRecycler;->mMediumCBuffer:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    array-length v2, v0

    if-lt v2, p1, :cond_f

    iput-object v1, p0, Lcom/ctc/wstx/io/BufferRecycler;->mMediumCBuffer:[C
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-object v0

    :catchall_d
    move-exception p1

    goto :goto_11

    :cond_f
    monitor-exit p0

    return-object v1

    :goto_11
    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_d

    throw p1
.end method

.method public declared-synchronized getSmallCBuffer(I)[C
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcom/ctc/wstx/io/BufferRecycler;->mSmallCBuffer:[C

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    array-length v2, v0

    if-lt v2, p1, :cond_f

    iput-object v1, p0, Lcom/ctc/wstx/io/BufferRecycler;->mSmallCBuffer:[C
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_d

    monitor-exit p0

    return-object v0

    :catchall_d
    move-exception p1

    goto :goto_11

    :cond_f
    monitor-exit p0

    return-object v1

    :goto_11
    :try_start_11
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_d

    throw p1
.end method

.method public declared-synchronized returnFullBBuffer([B)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Lcom/ctc/wstx/io/BufferRecycler;->mFullBBuffer:[B
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method public declared-synchronized returnFullCBuffer([C)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Lcom/ctc/wstx/io/BufferRecycler;->mFullCBuffer:[C
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method public declared-synchronized returnMediumCBuffer([C)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Lcom/ctc/wstx/io/BufferRecycler;->mMediumCBuffer:[C
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method public declared-synchronized returnSmallCBuffer([C)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Lcom/ctc/wstx/io/BufferRecycler;->mSmallCBuffer:[C
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method
