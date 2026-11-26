###### Class qe.s (qe.s)
.class public final Lqe/s;
.super Lqe/m;


# instance fields
.field public final a:Lqe/a;

.field public b:Lqe/m;

.field public c:Lve/e;

.field public d:Lxe/b;

.field public e:Lwe/c;

.field public final f:I

.field public g:Z

.field public h:Z

.field public i:Z

.field public j:I

.field public k:Z

.field public l:Ljava/io/IOException;

.field public final m:[B

.field public final n:[B


# direct methods
.method public constructor <init>(Lqe/m;Lqe/r;Lqe/a;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v8, p3

    invoke-direct {v0}, Ljava/io/OutputStream;-><init>()V

    const/4 v2, 0x1

    iput-boolean v2, v0, Lqe/s;->g:Z

    iput-boolean v2, v0, Lqe/s;->h:Z

    iput-boolean v2, v0, Lqe/s;->i:Z

    const/4 v3, 0x0

    iput v3, v0, Lqe/s;->j:I

    iput-boolean v3, v0, Lqe/s;->k:Z

    const/4 v9, 0x0

    iput-object v9, v0, Lqe/s;->l:Ljava/io/IOException;

    const/4 v4, 0x6

    new-array v4, v4, [B

    iput-object v4, v0, Lqe/s;->m:[B

    new-array v4, v2, [B

    iput-object v4, v0, Lqe/s;->n:[B

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v8, v0, Lqe/s;->a:Lqe/a;

    move-object/from16 v4, p1

    iput-object v4, v0, Lqe/s;->b:Lqe/m;

    new-instance v11, Lxe/b;

    invoke-direct {v11, v8}, Lxe/b;-><init>(Lqe/a;)V

    iput-object v11, v0, Lqe/s;->d:Lxe/b;

    iget v15, v1, Lqe/r;->a:I

    const/high16 v4, 0x10000

    if-le v4, v15, :cond_3b

    sub-int v3, v4, v15

    move v7, v3

    goto :goto_3c

    :cond_3b
    const/4 v7, 0x0

    :goto_3c
    iget v13, v1, Lqe/r;->b:I

    iget v14, v1, Lqe/r;->c:I

    iget v3, v1, Lqe/r;->d:I

    iget v6, v1, Lqe/r;->e:I

    move-object v10, v9

    iget v9, v1, Lqe/r;->f:I

    move-object v12, v10

    iget v10, v1, Lqe/r;->g:I

    if-eq v3, v2, :cond_61

    const/4 v2, 0x2

    if-ne v3, v2, :cond_5b

    new-instance v2, Lwe/e;

    move-object v3, v11

    move v4, v13

    move v5, v14

    move-object v11, v8

    move v8, v6

    move v6, v15

    invoke-direct/range {v2 .. v11}, Lwe/e;-><init>(Lxe/b;IIIIIIILqe/a;)V

    goto :goto_96

    :cond_5b
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    :cond_61
    move v3, v15

    new-instance v15, Lwe/d;

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v2, 0x4

    const/16 v5, 0x110

    if-eq v9, v2, :cond_87

    const/16 v2, 0x14

    if-ne v9, v2, :cond_81

    new-instance v2, Lve/a;

    move-object/from16 v8, p3

    move v7, v10

    invoke-direct/range {v2 .. v8}, Lve/a;-><init>(IIIIILqe/a;)V

    :goto_79
    move-object v10, v12

    move-object v12, v2

    move-object v2, v10

    move/from16 v16, v6

    move-object v10, v15

    move v15, v3

    goto :goto_90

    :cond_81
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v1

    :cond_87
    move v7, v10

    new-instance v2, Lve/b;

    move-object/from16 v8, p3

    invoke-direct/range {v2 .. v8}, Lve/b;-><init>(IIIIILqe/a;)V

    goto :goto_79

    :goto_90
    invoke-direct/range {v10 .. v16}, Lwe/c;-><init>(Lxe/b;Lve/e;IIII)V

    iput-object v2, v10, Lwe/d;->B:Lve/f;

    move-object v2, v10

    :goto_96
    iput-object v2, v0, Lqe/s;->e:Lwe/c;

    iget-object v2, v2, Lwe/c;->n:Lve/e;

    iput-object v2, v0, Lqe/s;->c:Lve/e;

    iget v2, v1, Lqe/r;->c:I

    mul-int/lit8 v2, v2, 0x2d

    iget v1, v1, Lqe/r;->b:I

    add-int/2addr v2, v1

    iput v2, v0, Lqe/s;->f:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-boolean v0, p0, Lqe/s;->k:Z

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lqe/s;->d()V

    :try_start_7
    iget-object v0, p0, Lqe/s;->b:Lqe/m;

    invoke-virtual {v0}, Lqe/m;->a()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception v0

    iput-object v0, p0, Lqe/s;->l:Ljava/io/IOException;

    throw v0

    :cond_11
    return-void
.end method

.method public final b()V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/s;->d:Lxe/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    const/4 v3, 0x5

    if-ge v2, v3, :cond_16

    :try_start_a
    invoke-virtual {v0}, Lxe/b;->w()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_d} :catch_10

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :catch_10
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0}, Ljava/lang/Error;-><init>()V

    throw v0

    :cond_16
    iget v0, v0, Lxe/b;->f:I

    iget-object v2, p0, Lqe/s;->e:Lwe/c;

    iget v4, v2, Lwe/c;->A:I

    add-int/lit8 v5, v0, 0x2

    const/4 v6, 0x3

    iget-object v7, p0, Lqe/s;->m:[B

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-ge v5, v4, :cond_7b

    iget-boolean v2, p0, Lqe/s;->i:Z

    if-eqz v2, :cond_33

    iget-boolean v5, p0, Lqe/s;->g:Z

    if-eqz v5, :cond_30

    const/16 v5, 0xe0

    goto :goto_3c

    :cond_30
    const/16 v5, 0xc0

    goto :goto_3c

    :cond_33
    iget-boolean v5, p0, Lqe/s;->h:Z

    if-eqz v5, :cond_3a

    const/16 v5, 0xa0

    goto :goto_3c

    :cond_3a
    const/16 v5, 0x80

    :goto_3c
    add-int/lit8 v10, v4, -0x1

    ushr-int/lit8 v11, v10, 0x10

    or-int/2addr v5, v11

    int-to-byte v5, v5

    aput-byte v5, v7, v1

    ushr-int/lit8 v5, v10, 0x8

    int-to-byte v5, v5

    aput-byte v5, v7, v9

    int-to-byte v5, v10

    aput-byte v5, v7, v8

    sub-int/2addr v0, v9

    ushr-int/lit8 v5, v0, 0x8

    int-to-byte v5, v5

    aput-byte v5, v7, v6

    const/4 v5, 0x4

    int-to-byte v0, v0

    aput-byte v0, v7, v5

    if-eqz v2, :cond_64

    iget v0, p0, Lqe/s;->f:I

    int-to-byte v0, v0

    aput-byte v0, v7, v3

    iget-object v0, p0, Lqe/s;->b:Lqe/m;

    const/4 v2, 0x6

    invoke-virtual {v0, v7, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_69

    :cond_64
    iget-object v0, p0, Lqe/s;->b:Lqe/m;

    invoke-virtual {v0, v7, v1, v3}, Ljava/io/OutputStream;->write([BII)V

    :goto_69
    iget-object v0, p0, Lqe/s;->d:Lxe/b;

    iget-object v2, p0, Lqe/s;->b:Lqe/m;

    iget-object v3, v0, Lxe/b;->e:[B

    iget v0, v0, Lxe/b;->f:I

    invoke-virtual {v2, v3, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    iput-boolean v1, p0, Lqe/s;->i:Z

    iput-boolean v1, p0, Lqe/s;->h:Z

    iput-boolean v1, p0, Lqe/s;->g:Z

    goto :goto_b7

    :cond_7b
    invoke-virtual {v2}, Lwe/c;->a()V

    iget-object v0, p0, Lqe/s;->e:Lwe/c;

    iget v4, v0, Lwe/c;->A:I

    move v0, v4

    :goto_83
    if-lez v0, :cond_b5

    const/high16 v2, 0x10000

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-boolean v3, p0, Lqe/s;->g:Z

    if-eqz v3, :cond_91

    const/4 v3, 0x1

    goto :goto_92

    :cond_91
    const/4 v3, 0x2

    :goto_92
    int-to-byte v3, v3

    aput-byte v3, v7, v1

    add-int/lit8 v3, v2, -0x1

    ushr-int/lit8 v5, v3, 0x8

    int-to-byte v5, v5

    aput-byte v5, v7, v9

    int-to-byte v3, v3

    aput-byte v3, v7, v8

    iget-object v3, p0, Lqe/s;->b:Lqe/m;

    invoke-virtual {v3, v7, v1, v6}, Ljava/io/OutputStream;->write([BII)V

    iget-object v3, p0, Lqe/s;->c:Lve/e;

    iget-object v5, p0, Lqe/s;->b:Lqe/m;

    iget-object v10, v3, Lve/e;->e:[B

    iget v3, v3, Lve/e;->g:I

    add-int/2addr v3, v9

    sub-int/2addr v3, v0

    invoke-virtual {v5, v10, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    sub-int/2addr v0, v2

    iput-boolean v1, p0, Lqe/s;->g:Z

    goto :goto_83

    :cond_b5
    iput-boolean v9, p0, Lqe/s;->h:Z

    :goto_b7
    iget v0, p0, Lqe/s;->j:I

    sub-int/2addr v0, v4

    iput v0, p0, Lqe/s;->j:I

    iget-object v0, p0, Lqe/s;->e:Lwe/c;

    iput v1, v0, Lwe/c;->A:I

    iget-object v0, p0, Lqe/s;->d:Lxe/b;

    const-wide/16 v2, 0x0

    iput-wide v2, v0, Lxe/b;->a:J

    const/4 v2, -0x1

    iput v2, v0, Lxe/b;->b:I

    iput-byte v1, v0, Lxe/b;->d:B

    const-wide/16 v2, 0x1

    iput-wide v2, v0, Lxe/b;->c:J

    iput v1, v0, Lxe/b;->f:I

    return-void
.end method

.method public final close()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/s;->b:Lqe/m;

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lqe/s;->k:Z

    if-nez v0, :cond_b

    :try_start_8
    invoke-virtual {p0}, Lqe/s;->d()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_b} :catch_b

    :catch_b
    :cond_b
    :try_start_b
    iget-object v0, p0, Lqe/s;->b:Lqe/m;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_10} :catch_11

    goto :goto_18

    :catch_11
    move-exception v0

    iget-object v1, p0, Lqe/s;->l:Ljava/io/IOException;

    if-nez v1, :cond_18

    iput-object v0, p0, Lqe/s;->l:Ljava/io/IOException;

    :cond_18
    :goto_18
    const/4 v0, 0x0

    iput-object v0, p0, Lqe/s;->b:Lqe/m;

    :cond_1b
    iget-object v0, p0, Lqe/s;->l:Ljava/io/IOException;

    if-nez v0, :cond_20

    return-void

    :cond_20
    throw v0
.end method

.method public final d()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/s;->l:Ljava/io/IOException;

    if-nez v0, :cond_43

    iget-object v0, p0, Lqe/s;->c:Lve/e;

    iget v1, v0, Lve/e;->j:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iput v1, v0, Lve/e;->h:I

    iput-boolean v2, v0, Lve/e;->i:Z

    invoke-virtual {v0}, Lve/e;->g()V

    :goto_11
    :try_start_11
    iget v0, p0, Lqe/s;->j:I

    if-lez v0, :cond_20

    iget-object v0, p0, Lqe/s;->e:Lwe/c;

    invoke-virtual {v0}, Lwe/c;->b()Z

    invoke-virtual {p0}, Lqe/s;->b()V

    goto :goto_11

    :catch_1e
    move-exception v0

    goto :goto_40

    :cond_20
    iget-object v0, p0, Lqe/s;->b:Lqe/m;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write(I)V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_26} :catch_1e

    iput-boolean v2, p0, Lqe/s;->k:Z

    iget-object v0, p0, Lqe/s;->e:Lwe/c;

    iget-object v0, v0, Lwe/c;->n:Lve/e;

    iget-object v1, p0, Lqe/s;->a:Lqe/a;

    invoke-virtual {v0, v1}, Lve/e;->h(Lqe/a;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lqe/s;->e:Lwe/c;

    iput-object v0, p0, Lqe/s;->c:Lve/e;

    iget-object v2, p0, Lqe/s;->d:Lxe/b;

    iget-object v2, v2, Lxe/b;->e:[B

    invoke-virtual {v1, v2}, Lqe/a;->c([B)V

    iput-object v0, p0, Lqe/s;->d:Lxe/b;

    return-void

    :goto_40
    iput-object v0, p0, Lqe/s;->l:Ljava/io/IOException;

    throw v0

    :cond_43
    throw v0
.end method

.method public final flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lqe/s;->l:Ljava/io/IOException;

    if-nez v0, :cond_33

    iget-boolean v0, p0, Lqe/s;->k:Z

    if-nez v0, :cond_2b

    :try_start_8
    iget-object v0, p0, Lqe/s;->c:Lve/e;

    iget v1, v0, Lve/e;->j:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lve/e;->h:I

    invoke-virtual {v0}, Lve/e;->g()V

    :goto_13
    iget v0, p0, Lqe/s;->j:I

    if-lez v0, :cond_22

    iget-object v0, p0, Lqe/s;->e:Lwe/c;

    invoke-virtual {v0}, Lwe/c;->b()Z

    invoke-virtual {p0}, Lqe/s;->b()V

    goto :goto_13

    :catch_20
    move-exception v0

    goto :goto_28

    :cond_22
    iget-object v0, p0, Lqe/s;->b:Lqe/m;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_27} :catch_20

    return-void

    :goto_28
    iput-object v0, p0, Lqe/s;->l:Ljava/io/IOException;

    throw v0

    :cond_2b
    new-instance v0, Lqe/b0;

    const-string v1, "Stream finished or closed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_33
    throw v0
.end method

.method public final write(I)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-byte p1, p1

    iget-object v0, p0, Lqe/s;->n:[B

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    const/4 p1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Lqe/s;->write([BII)V

    return-void
.end method

.method public final write([BII)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-ltz p2, :cond_3c

    if-ltz p3, :cond_3c

    add-int v0, p2, p3

    if-ltz v0, :cond_3c

    array-length v1, p1

    if-gt v0, v1, :cond_3c

    iget-object v0, p0, Lqe/s;->l:Ljava/io/IOException;

    if-nez v0, :cond_3b

    iget-boolean v0, p0, Lqe/s;->k:Z

    if-nez v0, :cond_33

    :cond_13
    :goto_13
    if-lez p3, :cond_32

    :try_start_15
    iget-object v0, p0, Lqe/s;->c:Lve/e;

    invoke-virtual {v0, p2, p1, p3}, Lve/e;->a(I[BI)I

    move-result v0

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    iget v1, p0, Lqe/s;->j:I

    add-int/2addr v1, v0

    iput v1, p0, Lqe/s;->j:I

    iget-object v0, p0, Lqe/s;->e:Lwe/c;

    invoke-virtual {v0}, Lwe/c;->b()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {p0}, Lqe/s;->b()V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_2d} :catch_2e

    goto :goto_13

    :catch_2e
    move-exception p1

    iput-object p1, p0, Lqe/s;->l:Ljava/io/IOException;

    throw p1

    :cond_32
    return-void

    :cond_33
    new-instance p1, Lqe/b0;

    const-string p2, "Stream finished or closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3b
    throw v0

    :cond_3c
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method
