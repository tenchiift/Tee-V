###### Class e5.b0 (e5.b0)
.class public final Le5/b0;
.super Ljava/lang/Object;

# interfaces
.implements Le5/g;


# instance fields
.field public b:I

.field public c:F

.field public d:F

.field public e:Le5/g$a;

.field public f:Le5/g$a;

.field public g:Le5/g$a;

.field public h:Le5/g$a;

.field public i:Z

.field public j:Le5/a0;

.field public k:Ljava/nio/ByteBuffer;

.field public l:Ljava/nio/ShortBuffer;

.field public m:Ljava/nio/ByteBuffer;

.field public n:J

.field public o:J

.field public p:Z


# virtual methods
.method public final a()Ljava/nio/ByteBuffer;
    .registers 9

    iget-object v0, p0, Le5/b0;->j:Le5/a0;

    if-eqz v0, :cond_65

    iget v1, v0, Le5/a0;->b:I

    iget v2, v0, Le5/a0;->m:I

    mul-int v2, v2, v1

    mul-int/lit8 v2, v2, 0x2

    if-lez v2, :cond_65

    iget-object v3, p0, Le5/b0;->k:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/Buffer;->capacity()I

    move-result v3

    if-ge v3, v2, :cond_2b

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, p0, Le5/b0;->k:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v3

    iput-object v3, p0, Le5/b0;->l:Ljava/nio/ShortBuffer;

    goto :goto_35

    :cond_2b
    iget-object v3, p0, Le5/b0;->k:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object v3, p0, Le5/b0;->l:Ljava/nio/ShortBuffer;

    invoke-virtual {v3}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    :goto_35
    iget-object v3, p0, Le5/b0;->l:Ljava/nio/ShortBuffer;

    invoke-virtual {v3}, Ljava/nio/Buffer;->remaining()I

    move-result v4

    div-int/2addr v4, v1

    iget v5, v0, Le5/a0;->m:I

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget-object v5, v0, Le5/a0;->l:[S

    mul-int v6, v4, v1

    const/4 v7, 0x0

    invoke-virtual {v3, v5, v7, v6}, Ljava/nio/ShortBuffer;->put([SII)Ljava/nio/ShortBuffer;

    iget v3, v0, Le5/a0;->m:I

    sub-int/2addr v3, v4

    iput v3, v0, Le5/a0;->m:I

    iget-object v0, v0, Le5/a0;->l:[S

    mul-int v3, v3, v1

    invoke-static {v0, v6, v0, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-wide v0, p0, Le5/b0;->o:J

    int-to-long v3, v2

    add-long/2addr v0, v3

    iput-wide v0, p0, Le5/b0;->o:J

    iget-object v0, p0, Le5/b0;->k:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    iget-object v0, p0, Le5/b0;->k:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Le5/b0;->m:Ljava/nio/ByteBuffer;

    :cond_65
    iget-object v0, p0, Le5/b0;->m:Ljava/nio/ByteBuffer;

    sget-object v1, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v1, p0, Le5/b0;->m:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public final b(Ljava/nio/ByteBuffer;)V
    .registers 10

    invoke-virtual {p1}, Ljava/nio/Buffer;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Le5/b0;->j:Le5/a0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1

    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    iget-wide v3, p0, Le5/b0;->n:J

    int-to-long v5, v2

    add-long/2addr v3, v5

    iput-wide v3, p0, Le5/b0;->n:J

    invoke-virtual {v1}, Ljava/nio/Buffer;->remaining()I

    move-result v3

    iget v4, v0, Le5/a0;->b:I

    div-int/2addr v3, v4

    mul-int v5, v3, v4

    mul-int/lit8 v5, v5, 0x2

    iget-object v6, v0, Le5/a0;->j:[S

    iget v7, v0, Le5/a0;->k:I

    invoke-virtual {v0, v6, v7, v3}, Le5/a0;->c([SII)[S

    move-result-object v6

    iput-object v6, v0, Le5/a0;->j:[S

    iget v7, v0, Le5/a0;->k:I

    mul-int v7, v7, v4

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v1, v6, v7, v5}, Ljava/nio/ShortBuffer;->get([SII)Ljava/nio/ShortBuffer;

    iget v1, v0, Le5/a0;->k:I

    add-int/2addr v1, v3

    iput v1, v0, Le5/a0;->k:I

    invoke-virtual {v0}, Le5/a0;->f()V

    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

.method public final c(Le5/g$a;)Le5/g$a;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Le5/g$b;
        }
    .end annotation

    iget v0, p1, Le5/g$a;->c:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1b

    iget v0, p0, Le5/b0;->b:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_c

    iget v0, p1, Le5/g$a;->a:I

    :cond_c
    iput-object p1, p0, Le5/b0;->e:Le5/g$a;

    new-instance v2, Le5/g$a;

    iget p1, p1, Le5/g$a;->b:I

    invoke-direct {v2, v0, p1, v1}, Le5/g$a;-><init>(III)V

    iput-object v2, p0, Le5/b0;->f:Le5/g$a;

    const/4 p1, 0x1

    iput-boolean p1, p0, Le5/b0;->i:Z

    return-object v2

    :cond_1b
    new-instance v0, Le5/g$b;

    invoke-direct {v0, p1}, Le5/g$b;-><init>(Le5/g$a;)V

    throw v0
.end method

.method public final d()V
    .registers 9

    iget-object v0, p0, Le5/b0;->j:Le5/a0;

    if-eqz v0, :cond_51

    iget v1, v0, Le5/a0;->k:I

    iget v2, v0, Le5/a0;->c:F

    iget v3, v0, Le5/a0;->d:F

    div-float/2addr v2, v3

    iget v4, v0, Le5/a0;->e:F

    mul-float v4, v4, v3

    iget v3, v0, Le5/a0;->m:I

    int-to-float v5, v1

    div-float/2addr v5, v2

    iget v2, v0, Le5/a0;->o:I

    int-to-float v2, v2

    add-float/2addr v5, v2

    div-float/2addr v5, v4

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v5, v2

    float-to-int v2, v5

    add-int/2addr v3, v2

    iget-object v2, v0, Le5/a0;->j:[S

    iget v4, v0, Le5/a0;->h:I

    mul-int/lit8 v4, v4, 0x2

    add-int v5, v4, v1

    invoke-virtual {v0, v2, v1, v5}, Le5/a0;->c([SII)[S

    move-result-object v2

    iput-object v2, v0, Le5/a0;->j:[S

    const/4 v2, 0x0

    const/4 v5, 0x0

    :goto_2d
    iget v6, v0, Le5/a0;->b:I

    mul-int v7, v4, v6

    if-ge v5, v7, :cond_3d

    iget-object v7, v0, Le5/a0;->j:[S

    mul-int v6, v6, v1

    add-int/2addr v6, v5

    aput-short v2, v7, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_2d

    :cond_3d
    iget v1, v0, Le5/a0;->k:I

    add-int/2addr v4, v1

    iput v4, v0, Le5/a0;->k:I

    invoke-virtual {v0}, Le5/a0;->f()V

    iget v1, v0, Le5/a0;->m:I

    if-le v1, v3, :cond_4b

    iput v3, v0, Le5/a0;->m:I

    :cond_4b
    iput v2, v0, Le5/a0;->k:I

    iput v2, v0, Le5/a0;->r:I

    iput v2, v0, Le5/a0;->o:I

    :cond_51
    const/4 v0, 0x1

    iput-boolean v0, p0, Le5/b0;->p:Z

    return-void
.end method

.method public final flush()V
    .registers 11

    invoke-virtual {p0}, Le5/b0;->isActive()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Le5/b0;->e:Le5/g$a;

    iput-object v0, p0, Le5/b0;->g:Le5/g$a;

    iget-object v2, p0, Le5/b0;->f:Le5/g$a;

    iput-object v2, p0, Le5/b0;->h:Le5/g$a;

    iget-boolean v3, p0, Le5/b0;->i:Z

    if-eqz v3, :cond_25

    new-instance v4, Le5/a0;

    iget v5, v0, Le5/g$a;->a:I

    iget v6, v0, Le5/g$a;->b:I

    iget v7, p0, Le5/b0;->c:F

    iget v8, p0, Le5/b0;->d:F

    iget v9, v2, Le5/g$a;->a:I

    invoke-direct/range {v4 .. v9}, Le5/a0;-><init>(IIFFI)V

    iput-object v4, p0, Le5/b0;->j:Le5/a0;

    goto :goto_3d

    :cond_25
    iget-object v0, p0, Le5/b0;->j:Le5/a0;

    if-eqz v0, :cond_3d

    iput v1, v0, Le5/a0;->k:I

    iput v1, v0, Le5/a0;->m:I

    iput v1, v0, Le5/a0;->o:I

    iput v1, v0, Le5/a0;->p:I

    iput v1, v0, Le5/a0;->q:I

    iput v1, v0, Le5/a0;->r:I

    iput v1, v0, Le5/a0;->s:I

    iput v1, v0, Le5/a0;->t:I

    iput v1, v0, Le5/a0;->u:I

    iput v1, v0, Le5/a0;->v:I

    :cond_3d
    :goto_3d
    sget-object v0, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Le5/b0;->m:Ljava/nio/ByteBuffer;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Le5/b0;->n:J

    iput-wide v2, p0, Le5/b0;->o:J

    iput-boolean v1, p0, Le5/b0;->p:Z

    return-void
.end method

.method public final isActive()Z
    .registers 4

    iget-object v0, p0, Le5/b0;->f:Le5/g$a;

    iget v0, v0, Le5/g$a;->a:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2e

    iget v0, p0, Le5/b0;->c:F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v2, 0x38d1b717    # 1.0E-4f

    cmpl-float v0, v0, v2

    if-gez v0, :cond_2c

    iget v0, p0, Le5/b0;->d:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-gez v0, :cond_2c

    iget-object v0, p0, Le5/b0;->f:Le5/g$a;

    iget v0, v0, Le5/g$a;->a:I

    iget-object v1, p0, Le5/b0;->e:Le5/g$a;

    iget v1, v1, Le5/g$a;->a:I

    if-eq v0, v1, :cond_2e

    :cond_2c
    const/4 v0, 0x1

    return v0

    :cond_2e
    const/4 v0, 0x0

    return v0
.end method

.method public final isEnded()Z
    .registers 3

    iget-boolean v0, p0, Le5/b0;->p:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Le5/b0;->j:Le5/a0;

    if-eqz v0, :cond_12

    iget v1, v0, Le5/a0;->m:I

    iget v0, v0, Le5/a0;->b:I

    mul-int v1, v1, v0

    mul-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_14

    :cond_12
    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method public final reset()V
    .registers 4

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Le5/b0;->c:F

    iput v0, p0, Le5/b0;->d:F

    sget-object v0, Le5/g$a;->e:Le5/g$a;

    iput-object v0, p0, Le5/b0;->e:Le5/g$a;

    iput-object v0, p0, Le5/b0;->f:Le5/g$a;

    iput-object v0, p0, Le5/b0;->g:Le5/g$a;

    iput-object v0, p0, Le5/b0;->h:Le5/g$a;

    sget-object v0, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v0, p0, Le5/b0;->k:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object v1

    iput-object v1, p0, Le5/b0;->l:Ljava/nio/ShortBuffer;

    iput-object v0, p0, Le5/b0;->m:Ljava/nio/ByteBuffer;

    const/4 v0, -0x1

    iput v0, p0, Le5/b0;->b:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Le5/b0;->i:Z

    const/4 v1, 0x0

    iput-object v1, p0, Le5/b0;->j:Le5/a0;

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Le5/b0;->n:J

    iput-wide v1, p0, Le5/b0;->o:J

    iput-boolean v0, p0, Le5/b0;->p:Z

    return-void
.end method
