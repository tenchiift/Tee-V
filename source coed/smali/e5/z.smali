###### Class e5.z (e5.z)
.class public final Le5/z;
.super Le5/q;


# instance fields
.field public final i:J

.field public final j:J

.field public final k:S

.field public l:I

.field public m:Z

.field public n:[B

.field public o:[B

.field public p:I

.field public q:I

.field public r:I

.field public s:Z

.field public t:J


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Le5/q;-><init>()V

    const-wide/32 v0, 0x249f0

    iput-wide v0, p0, Le5/z;->i:J

    const-wide/16 v0, 0x4e20

    iput-wide v0, p0, Le5/z;->j:J

    const/16 v0, 0x400

    iput-short v0, p0, Le5/z;->k:S

    sget-object v0, Ld7/j0;->f:[B

    iput-object v0, p0, Le5/z;->n:[B

    iput-object v0, p0, Le5/z;->o:[B

    return-void
.end method


# virtual methods
.method public final b(Ljava/nio/ByteBuffer;)V
    .registers 11

    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_11c

    iget-object v0, p0, Le5/q;->g:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_11c

    iget v0, p0, Le5/z;->p:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eqz v0, :cond_c0

    const/4 v3, 0x0

    if-eq v0, v1, :cond_4d

    if-ne v0, v2, :cond_47

    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-virtual {p0, p1}, Le5/z;->j(Ljava/nio/ByteBuffer;)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-wide v4, p0, Le5/z;->t:J

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    iget v6, p0, Le5/z;->l:I

    div-int/2addr v2, v6

    int-to-long v6, v2

    add-long/2addr v4, v6

    iput-wide v4, p0, Le5/z;->t:J

    iget-object v2, p0, Le5/z;->o:[B

    iget v4, p0, Le5/z;->r:I

    invoke-virtual {p0, p1, v2, v4}, Le5/z;->l(Ljava/nio/ByteBuffer;[BI)V

    if-ge v1, v0, :cond_0

    iget-object v1, p0, Le5/z;->o:[B

    iget v2, p0, Le5/z;->r:I

    invoke-virtual {p0, v2, v1}, Le5/z;->k(I[B)V

    iput v3, p0, Le5/z;->p:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    goto :goto_0

    :cond_47
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_4d
    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-virtual {p0, p1}, Le5/z;->j(Ljava/nio/ByteBuffer;)I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v4

    sub-int v4, v1, v4

    iget-object v5, p0, Le5/z;->n:[B

    array-length v6, v5

    iget v7, p0, Le5/z;->q:I

    sub-int/2addr v6, v7

    if-ge v1, v0, :cond_6d

    if-ge v4, v6, :cond_6d

    invoke-virtual {p0, v7, v5}, Le5/z;->k(I[B)V

    iput v3, p0, Le5/z;->q:I

    iput v3, p0, Le5/z;->p:I

    goto :goto_0

    :cond_6d
    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object v4, p0, Le5/z;->n:[B

    iget v5, p0, Le5/z;->q:I

    invoke-virtual {p1, v4, v5, v1}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    iget v4, p0, Le5/z;->q:I

    add-int/2addr v4, v1

    iput v4, p0, Le5/z;->q:I

    iget-object v1, p0, Le5/z;->n:[B

    array-length v5, v1

    if-ne v4, v5, :cond_bb

    iget-boolean v5, p0, Le5/z;->s:Z

    if-eqz v5, :cond_a4

    iget v4, p0, Le5/z;->r:I

    invoke-virtual {p0, v4, v1}, Le5/z;->k(I[B)V

    iget-wide v4, p0, Le5/z;->t:J

    iget v1, p0, Le5/z;->q:I

    iget v6, p0, Le5/z;->r:I

    mul-int/lit8 v6, v6, 0x2

    sub-int/2addr v1, v6

    iget v6, p0, Le5/z;->l:I

    div-int/2addr v1, v6

    int-to-long v6, v1

    add-long/2addr v4, v6

    iput-wide v4, p0, Le5/z;->t:J

    goto :goto_b0

    :cond_a4
    iget-wide v5, p0, Le5/z;->t:J

    iget v1, p0, Le5/z;->r:I

    sub-int/2addr v4, v1

    iget v1, p0, Le5/z;->l:I

    div-int/2addr v4, v1

    int-to-long v7, v4

    add-long/2addr v5, v7

    iput-wide v5, p0, Le5/z;->t:J

    :goto_b0
    iget-object v1, p0, Le5/z;->n:[B

    iget v4, p0, Le5/z;->q:I

    invoke-virtual {p0, p1, v1, v4}, Le5/z;->l(Ljava/nio/ByteBuffer;[BI)V

    iput v3, p0, Le5/z;->q:I

    iput v2, p0, Le5/z;->p:I

    :cond_bb
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    goto/16 :goto_0

    :cond_c0
    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v0

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v3

    iget-object v4, p0, Le5/z;->n:[B

    array-length v4, v4

    add-int/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v3

    sub-int/2addr v3, v2

    :goto_d8
    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v2

    if-lt v3, v2, :cond_f4

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iget-short v4, p0, Le5/z;->k:S

    if-le v2, v4, :cond_f1

    iget v2, p0, Le5/z;->l:I

    div-int/2addr v3, v2

    mul-int v3, v3, v2

    add-int/2addr v3, v2

    goto :goto_f8

    :cond_f1
    add-int/lit8 v3, v3, -0x2

    goto :goto_d8

    :cond_f4
    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v3

    :goto_f8
    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v2

    if-ne v3, v2, :cond_101

    iput v1, p0, Le5/z;->p:I

    goto :goto_117

    :cond_101
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    invoke-virtual {p0, v2}, Le5/q;->i(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    if-lez v2, :cond_117

    iput-boolean v1, p0, Le5/z;->s:Z

    :cond_117
    :goto_117
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    goto/16 :goto_0

    :cond_11c
    return-void
.end method

.method public final e(Le5/g$a;)Le5/g$a;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/g$b;
        }
    .end annotation

    iget v0, p1, Le5/g$a;->c:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    iget-boolean v0, p0, Le5/z;->m:Z

    if-eqz v0, :cond_a

    return-object p1

    :cond_a
    sget-object p1, Le5/g$a;->e:Le5/g$a;

    return-object p1

    :cond_d
    new-instance v0, Le5/g$b;

    invoke-direct {v0, p1}, Le5/g$b;-><init>(Le5/g$a;)V

    throw v0
.end method

.method public final f()V
    .registers 9

    iget-boolean v0, p0, Le5/z;->m:Z

    if-eqz v0, :cond_35

    iget-object v0, p0, Le5/q;->b:Le5/g$a;

    iget v1, v0, Le5/g$a;->d:I

    iput v1, p0, Le5/z;->l:I

    iget v0, v0, Le5/g$a;->a:I

    int-to-long v2, v0

    iget-wide v4, p0, Le5/z;->i:J

    mul-long v4, v4, v2

    const-wide/32 v2, 0xf4240

    div-long/2addr v4, v2

    long-to-int v5, v4

    mul-int v5, v5, v1

    iget-object v4, p0, Le5/z;->n:[B

    array-length v4, v4

    if-eq v4, v5, :cond_21

    new-array v4, v5, [B

    iput-object v4, p0, Le5/z;->n:[B

    :cond_21
    iget-wide v4, p0, Le5/z;->j:J

    int-to-long v6, v0

    mul-long v4, v4, v6

    div-long/2addr v4, v2

    long-to-int v0, v4

    mul-int v0, v0, v1

    iput v0, p0, Le5/z;->r:I

    iget-object v1, p0, Le5/z;->o:[B

    array-length v1, v1

    if-eq v1, v0, :cond_35

    new-array v0, v0, [B

    iput-object v0, p0, Le5/z;->o:[B

    :cond_35
    const/4 v0, 0x0

    iput v0, p0, Le5/z;->p:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Le5/z;->t:J

    iput v0, p0, Le5/z;->q:I

    iput-boolean v0, p0, Le5/z;->s:Z

    return-void
.end method

.method public final g()V
    .registers 5

    iget v0, p0, Le5/z;->q:I

    if-lez v0, :cond_9

    iget-object v1, p0, Le5/z;->n:[B

    invoke-virtual {p0, v0, v1}, Le5/z;->k(I[B)V

    :cond_9
    iget-boolean v0, p0, Le5/z;->s:Z

    if-nez v0, :cond_18

    iget-wide v0, p0, Le5/z;->t:J

    iget v2, p0, Le5/z;->r:I

    iget v3, p0, Le5/z;->l:I

    div-int/2addr v2, v3

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Le5/z;->t:J

    :cond_18
    return-void
.end method

.method public final h()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Le5/z;->m:Z

    iput v0, p0, Le5/z;->r:I

    sget-object v0, Ld7/j0;->f:[B

    iput-object v0, p0, Le5/z;->n:[B

    iput-object v0, p0, Le5/z;->o:[B

    return-void
.end method

.method public final isActive()Z
    .registers 2

    iget-boolean v0, p0, Le5/z;->m:Z

    return v0
.end method

.method public final j(Ljava/nio/ByteBuffer;)I
    .registers 5

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v0

    :goto_4
    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v1

    if-ge v0, v1, :cond_1f

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget-short v2, p0, Le5/z;->k:S

    if-le v1, v2, :cond_1c

    iget p1, p0, Le5/z;->l:I

    div-int/2addr v0, p1

    mul-int v0, v0, p1

    return v0

    :cond_1c
    add-int/lit8 v0, v0, 0x2

    goto :goto_4

    :cond_1f
    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result p1

    return p1
.end method

.method public final k(I[B)V
    .registers 5

    invoke-virtual {p0, p1}, Le5/q;->i(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1, p1}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    if-lez p1, :cond_11

    const/4 p1, 0x1

    iput-boolean p1, p0, Le5/z;->s:Z

    :cond_11
    return-void
.end method

.method public final l(Ljava/nio/ByteBuffer;[BI)V
    .registers 8

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v0

    iget v1, p0, Le5/z;->r:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget v1, p0, Le5/z;->r:I

    sub-int/2addr v1, v0

    sub-int/2addr p3, v1

    iget-object v2, p0, Le5/z;->o:[B

    const/4 v3, 0x0

    invoke-static {p2, p3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result p2

    sub-int/2addr p2, v0

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object p2, p0, Le5/z;->o:[B

    invoke-virtual {p1, p2, v1, v0}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    return-void
.end method
