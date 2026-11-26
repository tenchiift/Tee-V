###### Class c7.m (c7.m)
.class public final Lc7/m;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:I

.field public final c:[B

.field public final d:[Lc7/a;

.field public e:I

.field public f:I

.field public g:I

.field public h:[Lc7/a;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc7/m;->a:Z

    const/high16 v1, 0x10000

    iput v1, p0, Lc7/m;->b:I

    const/4 v1, 0x0

    iput v1, p0, Lc7/m;->g:I

    const/16 v1, 0x64

    new-array v1, v1, [Lc7/a;

    iput-object v1, p0, Lc7/m;->h:[Lc7/a;

    const/4 v1, 0x0

    iput-object v1, p0, Lc7/m;->c:[B

    new-array v0, v0, [Lc7/a;

    iput-object v0, p0, Lc7/m;->d:[Lc7/a;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a([Lc7/a;)V
    .registers 8

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lc7/m;->g:I

    array-length v1, p1

    add-int/2addr v1, v0

    iget-object v2, p0, Lc7/m;->h:[Lc7/a;

    array-length v3, v2

    if-lt v1, v3, :cond_1e

    array-length v1, v2

    mul-int/lit8 v1, v1, 0x2

    array-length v3, p1

    add-int/2addr v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lc7/a;

    iput-object v0, p0, Lc7/m;->h:[Lc7/a;

    goto :goto_1e

    :catchall_1c
    move-exception p1

    goto :goto_3c

    :cond_1e
    :goto_1e
    array-length v0, p1

    const/4 v1, 0x0

    :goto_20
    if-ge v1, v0, :cond_31

    aget-object v2, p1, v1

    iget-object v3, p0, Lc7/m;->h:[Lc7/a;

    iget v4, p0, Lc7/m;->g:I

    add-int/lit8 v5, v4, 0x1

    iput v5, p0, Lc7/m;->g:I

    aput-object v2, v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    :cond_31
    iget v0, p0, Lc7/m;->f:I

    array-length p1, p1

    sub-int/2addr v0, p1

    iput v0, p0, Lc7/m;->f:I

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_1c

    monitor-exit p0

    return-void

    :goto_3c
    :try_start_3c
    monitor-exit p0
    :try_end_3d
    .catchall {:try_start_3c .. :try_end_3d} :catchall_1c

    throw p1
.end method

.method public final declared-synchronized b(I)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lc7/m;->e:I

    if-ge p1, v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    iput p1, p0, Lc7/m;->e:I

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lc7/m;->c()V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    goto :goto_12

    :catchall_10
    move-exception p1

    goto :goto_14

    :cond_12
    :goto_12
    monitor-exit p0

    return-void

    :goto_14
    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_10

    throw p1
.end method

.method public final declared-synchronized c()V
    .registers 8

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lc7/m;->e:I

    iget v1, p0, Lc7/m;->b:I

    invoke-static {v0, v1}, Ld7/j0;->g(II)I

    move-result v0

    iget v1, p0, Lc7/m;->f:I

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Lc7/m;->g:I
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_4c

    if-lt v0, v2, :cond_17

    monitor-exit p0

    return-void

    :cond_17
    :try_start_17
    iget-object v3, p0, Lc7/m;->c:[B

    if-eqz v3, :cond_58

    add-int/lit8 v2, v2, -0x1

    :goto_1d
    if-gt v1, v2, :cond_4e

    iget-object v3, p0, Lc7/m;->h:[Lc7/a;

    aget-object v3, v3, v1

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v3, Lc7/a;->a:[B

    iget-object v5, p0, Lc7/m;->c:[B

    if-ne v4, v5, :cond_2f

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_2f
    iget-object v4, p0, Lc7/m;->h:[Lc7/a;

    aget-object v4, v4, v2

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v4, Lc7/a;->a:[B

    iget-object v6, p0, Lc7/m;->c:[B

    if-eq v5, v6, :cond_3f

    add-int/lit8 v2, v2, -0x1

    goto :goto_1d

    :cond_3f
    iget-object v5, p0, Lc7/m;->h:[Lc7/a;

    add-int/lit8 v6, v1, 0x1

    aput-object v4, v5, v1

    add-int/lit8 v1, v2, -0x1

    aput-object v3, v5, v2

    move v2, v1

    move v1, v6

    goto :goto_1d

    :catchall_4c
    move-exception v0

    goto :goto_64

    :cond_4e
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p0, Lc7/m;->g:I
    :try_end_54
    .catchall {:try_start_17 .. :try_end_54} :catchall_4c

    if-lt v0, v1, :cond_58

    monitor-exit p0

    return-void

    :cond_58
    :try_start_58
    iget-object v1, p0, Lc7/m;->h:[Lc7/a;

    iget v2, p0, Lc7/m;->g:I

    const/4 v3, 0x0

    invoke-static {v1, v0, v2, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    iput v0, p0, Lc7/m;->g:I
    :try_end_62
    .catchall {:try_start_58 .. :try_end_62} :catchall_4c

    monitor-exit p0

    return-void

    :goto_64
    :try_start_64
    monitor-exit p0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_4c

    throw v0
.end method
