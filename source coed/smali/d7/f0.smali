###### Class d7.f0 (d7.f0)
.class public final Ld7/f0;
.super Ljava/lang/Object;


# instance fields
.field public a:[J

.field public b:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TV;"
        }
    .end annotation
.end field

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    new-array v1, v0, [J

    iput-object v1, p0, Ld7/f0;->a:[J

    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Ld7/f0;->b:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a(Ljava/lang/Object;J)V
    .registers 8

    monitor-enter p0

    :try_start_1
    iget v0, p0, Ld7/f0;->d:I

    if-lez v0, :cond_19

    iget v1, p0, Ld7/f0;->c:I

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, -0x1

    iget-object v0, p0, Ld7/f0;->b:[Ljava/lang/Object;

    array-length v0, v0

    rem-int/2addr v1, v0

    iget-object v0, p0, Ld7/f0;->a:[J

    aget-wide v1, v0, v1

    cmp-long v0, p2, v1

    if-gtz v0, :cond_19

    invoke-virtual {p0}, Ld7/f0;->b()V

    :cond_19
    invoke-virtual {p0}, Ld7/f0;->c()V

    iget v0, p0, Ld7/f0;->c:I

    iget v1, p0, Ld7/f0;->d:I

    add-int/2addr v0, v1

    iget-object v2, p0, Ld7/f0;->b:[Ljava/lang/Object;

    array-length v3, v2

    rem-int/2addr v0, v3

    iget-object v3, p0, Ld7/f0;->a:[J

    aput-wide p2, v3, v0

    aput-object p1, v2, v0

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ld7/f0;->d:I
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_31

    monitor-exit p0

    return-void

    :catchall_31
    move-exception p1

    :try_start_32
    monitor-exit p0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    throw p1
.end method

.method public final declared-synchronized b()V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput v0, p0, Ld7/f0;->c:I

    iput v0, p0, Ld7/f0;->d:I

    iget-object v0, p0, Ld7/f0;->b:[Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_c
    .catchall {:try_start_2 .. :try_end_c} :catchall_e

    monitor-exit p0

    return-void

    :catchall_e
    move-exception v0

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw v0
.end method

.method public final c()V
    .registers 7

    iget-object v0, p0, Ld7/f0;->b:[Ljava/lang/Object;

    array-length v0, v0

    iget v1, p0, Ld7/f0;->d:I

    if-ge v1, v0, :cond_8

    return-void

    :cond_8
    mul-int/lit8 v1, v0, 0x2

    new-array v2, v1, [J

    new-array v1, v1, [Ljava/lang/Object;

    iget v3, p0, Ld7/f0;->c:I

    sub-int/2addr v0, v3

    iget-object v4, p0, Ld7/f0;->a:[J

    const/4 v5, 0x0

    invoke-static {v4, v3, v2, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Ld7/f0;->b:[Ljava/lang/Object;

    iget v4, p0, Ld7/f0;->c:I

    invoke-static {v3, v4, v1, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, p0, Ld7/f0;->c:I

    if-lez v3, :cond_2e

    iget-object v4, p0, Ld7/f0;->a:[J

    invoke-static {v4, v5, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p0, Ld7/f0;->b:[Ljava/lang/Object;

    iget v4, p0, Ld7/f0;->c:I

    invoke-static {v3, v5, v1, v0, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_2e
    iput-object v2, p0, Ld7/f0;->a:[J

    iput-object v1, p0, Ld7/f0;->b:[Ljava/lang/Object;

    iput v5, p0, Ld7/f0;->c:I

    return-void
.end method

.method public final d(JZ)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZ)TV;"
        }
    .end annotation

    const/4 v0, 0x0

    const-wide v1, 0x7fffffffffffffffL

    :goto_6
    iget v3, p0, Ld7/f0;->d:I

    if-lez v3, :cond_26

    iget-object v3, p0, Ld7/f0;->a:[J

    iget v4, p0, Ld7/f0;->c:I

    aget-wide v4, v3, v4

    sub-long v4, p1, v4

    const-wide/16 v6, 0x0

    cmp-long v3, v4, v6

    if-gez v3, :cond_20

    if-nez p3, :cond_26

    neg-long v6, v4

    cmp-long v3, v6, v1

    if-ltz v3, :cond_20

    goto :goto_26

    :cond_20
    invoke-virtual {p0}, Ld7/f0;->f()Ljava/lang/Object;

    move-result-object v0

    move-wide v1, v4

    goto :goto_6

    :cond_26
    :goto_26
    return-object v0
.end method

.method public final declared-synchronized e(J)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TV;"
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {p0, p1, p2, v0}, Ld7/f0;->d(JZ)Ljava/lang/Object;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-object p1

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public final f()Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    iget v0, p0, Ld7/f0;->d:I

    const/4 v1, 0x1

    if-lez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ld7/a;->d(Z)V

    iget-object v0, p0, Ld7/f0;->b:[Ljava/lang/Object;

    iget v2, p0, Ld7/f0;->c:I

    aget-object v3, v0, v2

    const/4 v4, 0x0

    aput-object v4, v0, v2

    add-int/2addr v2, v1

    array-length v0, v0

    rem-int/2addr v2, v0

    iput v2, p0, Ld7/f0;->c:I

    iget v0, p0, Ld7/f0;->d:I

    sub-int/2addr v0, v1

    iput v0, p0, Ld7/f0;->d:I

    return-object v3
.end method
