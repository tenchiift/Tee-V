###### Class a5.h (a5.h)
.class public final La5/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public b:I

.field public c:I

.field public d:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x10000

    iput v0, p0, La5/h;->a:I

    const/4 v0, 0x0

    iput v0, p0, La5/h;->c:I

    const/16 v0, 0x64

    new-array v0, v0, [La5/a;

    iput-object v0, p0, La5/h;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La5/h;->d:Ljava/lang/Object;

    array-length p1, p1

    iput p1, p0, La5/h;->a:I

    return-void
.end method


# virtual methods
.method public declared-synchronized a()I
    .registers 3

    monitor-enter p0

    :try_start_1
    iget v0, p0, La5/h;->b:I

    iget v1, p0, La5/h;->a:I
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_9

    mul-int v0, v0, v1

    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method

.method public b()Z
    .registers 3

    iget-object v0, p0, La5/h;->d:Ljava/lang/Object;

    check-cast v0, [B

    iget v1, p0, La5/h;->b:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    iget v1, p0, La5/h;->c:I

    shr-int/2addr v0, v1

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    invoke-virtual {p0, v1}, La5/h;->e(I)V

    return v0
.end method

.method public c(I)I
    .registers 8

    iget v0, p0, La5/h;->b:I

    iget v1, p0, La5/h;->c:I

    rsub-int/lit8 v1, v1, 0x8

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v2, p0, La5/h;->d:Ljava/lang/Object;

    check-cast v2, [B

    add-int/lit8 v3, v0, 0x1

    aget-byte v0, v2, v0

    const/16 v4, 0xff

    and-int/2addr v0, v4

    iget v5, p0, La5/h;->c:I

    shr-int/2addr v0, v5

    rsub-int/lit8 v5, v1, 0x8

    shr-int v5, v4, v5

    and-int/2addr v0, v5

    :goto_1d
    if-ge v1, p1, :cond_2a

    add-int/lit8 v5, v3, 0x1

    aget-byte v3, v2, v3

    and-int/2addr v3, v4

    shl-int/2addr v3, v1

    or-int/2addr v0, v3

    add-int/lit8 v1, v1, 0x8

    move v3, v5

    goto :goto_1d

    :cond_2a
    rsub-int/lit8 v1, p1, 0x20

    const/4 v2, -0x1

    ushr-int v1, v2, v1

    and-int/2addr v0, v1

    invoke-virtual {p0, p1}, La5/h;->e(I)V

    return v0
.end method

.method public declared-synchronized d(La5/a;)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-object v0, p1, La5/a;->a:[B

    const/4 v1, 0x1

    if-eqz v0, :cond_10

    array-length v0, v0

    iget v2, p0, La5/h;->a:I

    if-ne v0, v2, :cond_c

    goto :goto_10

    :cond_c
    const/4 v0, 0x0

    goto :goto_11

    :catchall_e
    move-exception p1

    goto :goto_3e

    :cond_10
    :goto_10
    const/4 v0, 0x1

    :goto_11
    invoke-static {v0}, La1/h;->d(Z)V

    iget v0, p0, La5/h;->b:I

    sub-int/2addr v0, v1

    iput v0, p0, La5/h;->b:I

    iget v0, p0, La5/h;->c:I

    iget-object v1, p0, La5/h;->d:Ljava/lang/Object;

    check-cast v1, [La5/a;

    array-length v2, v1

    if-ne v0, v2, :cond_2d

    array-length v0, v1

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La5/a;

    iput-object v0, p0, La5/h;->d:Ljava/lang/Object;

    :cond_2d
    iget-object v0, p0, La5/h;->d:Ljava/lang/Object;

    check-cast v0, [La5/a;

    iget v1, p0, La5/h;->c:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, La5/h;->c:I

    aput-object p1, v0, v1

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_3c
    .catchall {:try_start_1 .. :try_end_3c} :catchall_e

    monitor-exit p0

    return-void

    :goto_3e
    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_e

    throw p1
.end method

.method public e(I)V
    .registers 5

    div-int/lit8 v0, p1, 0x8

    iget v1, p0, La5/h;->b:I

    add-int/2addr v1, v0

    iput v1, p0, La5/h;->b:I

    iget v2, p0, La5/h;->c:I

    mul-int/lit8 v0, v0, 0x8

    sub-int/2addr p1, v0

    add-int/2addr p1, v2

    iput p1, p0, La5/h;->c:I

    const/4 v0, 0x7

    const/4 v2, 0x1

    if-le p1, v0, :cond_1a

    add-int/2addr v1, v2

    iput v1, p0, La5/h;->b:I

    add-int/lit8 p1, p1, -0x8

    iput p1, p0, La5/h;->c:I

    :cond_1a
    iget p1, p0, La5/h;->b:I

    if-ltz p1, :cond_29

    iget v0, p0, La5/h;->a:I

    if-lt p1, v0, :cond_2a

    if-ne p1, v0, :cond_29

    iget p1, p0, La5/h;->c:I

    if-nez p1, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v2, 0x0

    :cond_2a
    :goto_2a
    invoke-static {v2}, Ld7/a;->d(Z)V

    return-void
.end method

.method public declared-synchronized f(I)V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget v0, p0, La5/h;->a:I

    sget v1, Lb5/r;->a:I

    add-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x1

    div-int/2addr p1, v0

    iget v0, p0, La5/h;->b:I

    sub-int/2addr p1, v0

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v0, p0, La5/h;->c:I
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_23

    if-lt p1, v0, :cond_17

    monitor-exit p0

    return-void

    :cond_17
    :try_start_17
    iget-object v1, p0, La5/h;->d:Ljava/lang/Object;

    check-cast v1, [La5/a;

    const/4 v2, 0x0

    invoke-static {v1, p1, v0, v2}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    iput p1, p0, La5/h;->c:I
    :try_end_21
    .catchall {:try_start_17 .. :try_end_21} :catchall_23

    monitor-exit p0

    return-void

    :catchall_23
    move-exception p1

    :try_start_24
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw p1
.end method
