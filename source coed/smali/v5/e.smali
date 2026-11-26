###### Class v5.e (v5.e)
.class public final Lv5/e;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:I

.field public final b:Lv5/f;

.field public final c:Ld7/x;

.field public final d:Ld7/x;

.field public final e:Ld7/w;

.field public f:Ll5/j;

.field public g:J

.field public h:J

.field public i:I

.field public j:Z

.field public k:Z

.field public l:Z


# direct methods
.method public constructor <init>(I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv5/e;->a:I

    new-instance p1, Lv5/f;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lv5/f;-><init>(ZLjava/lang/String;)V

    iput-object p1, p0, Lv5/e;->b:Lv5/f;

    new-instance p1, Ld7/x;

    const/16 v0, 0x800

    invoke-direct {p1, v0}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lv5/e;->c:Ld7/x;

    const/4 p1, -0x1

    iput p1, p0, Lv5/e;->i:I

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lv5/e;->h:J

    new-instance p1, Ld7/x;

    const/16 v0, 0xa

    invoke-direct {p1, v0}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lv5/e;->d:Ld7/x;

    new-instance v0, Ld7/w;

    iget-object p1, p1, Ld7/x;->a:[B

    array-length v1, p1

    invoke-direct {v0, p1, v1}, Ld7/w;-><init>([BI)V

    iput-object v0, p0, Lv5/e;->e:Ld7/w;

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;)I
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lv5/e;->d:Ld7/x;

    iget-object v3, v2, Ld7/x;->a:[B

    const/16 v4, 0xa

    invoke-interface {p1, v0, v3, v4}, Ll5/i;->f(I[BI)V

    invoke-virtual {v2, v0}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->s()I

    move-result v3

    const v4, 0x494433

    if-eq v3, v4, :cond_29

    invoke-interface {p1}, Ll5/i;->d()V

    invoke-interface {p1, v1}, Ll5/i;->k(I)V

    iget-wide v2, p0, Lv5/e;->h:J

    const-wide/16 v4, -0x1

    cmp-long p1, v2, v4

    if-nez p1, :cond_28

    int-to-long v2, v1

    iput-wide v2, p0, Lv5/e;->h:J

    :cond_28
    return v1

    :cond_29
    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Ld7/x;->B(I)V

    invoke-virtual {v2}, Ld7/x;->p()I

    move-result v2

    add-int/lit8 v3, v2, 0xa

    add-int/2addr v1, v3

    invoke-interface {p1, v2}, Ll5/i;->k(I)V

    goto :goto_2
.end method

.method public final b(JJ)V
    .registers 5

    const/4 p1, 0x0

    iput-boolean p1, p0, Lv5/e;->k:Z

    iget-object p1, p0, Lv5/e;->b:Lv5/f;

    invoke-virtual {p1}, Lv5/f;->b()V

    iput-wide p3, p0, Lv5/e;->g:J

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 5

    iput-object p1, p0, Lv5/e;->f:Ll5/j;

    new-instance v0, Lv5/d0$c;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lv5/d0$c;-><init>(II)V

    iget-object v1, p0, Lv5/e;->b:Lv5/f;

    invoke-virtual {v1, p1, v0}, Lv5/f;->d(Ll5/j;Lv5/d0$c;)V

    invoke-interface {p1}, Ll5/j;->e()V

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lv5/e;->a(Ll5/i;)I

    move-result v0

    const/4 v1, 0x0

    move v3, v0

    const/4 v2, 0x0

    const/4 v4, 0x0

    :cond_8
    iget-object v5, p0, Lv5/e;->d:Ld7/x;

    iget-object v6, v5, Ld7/x;->a:[B

    move-object v7, p1

    check-cast v7, Ll5/e;

    const/4 v8, 0x2

    invoke-virtual {v7, v6, v1, v8, v1}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v5, v1}, Ld7/x;->A(I)V

    invoke-virtual {v5}, Ld7/x;->v()I

    move-result v6

    const v8, 0xfff6

    and-int/2addr v6, v8

    const v8, 0xfff0

    if-ne v6, v8, :cond_53

    const/4 v6, 0x1

    add-int/2addr v2, v6

    const/4 v8, 0x4

    if-lt v2, v8, :cond_2d

    const/16 v9, 0xbc

    if-le v4, v9, :cond_2d

    return v6

    :cond_2d
    iget-object v5, v5, Ld7/x;->a:[B

    invoke-virtual {v7, v5, v1, v8, v1}, Ll5/e;->b([BIIZ)Z

    const/16 v5, 0xe

    iget-object v6, p0, Lv5/e;->e:Ld7/w;

    invoke-virtual {v6, v5}, Ld7/w;->j(I)V

    const/16 v5, 0xd

    invoke-virtual {v6, v5}, Ld7/w;->f(I)I

    move-result v5

    const/4 v6, 0x6

    if-gt v5, v6, :cond_4c

    add-int/lit8 v3, v3, 0x1

    iput v1, v7, Ll5/e;->f:I

    invoke-virtual {v7, v3, v1}, Ll5/e;->o(IZ)Z

    :goto_49
    const/4 v2, 0x0

    const/4 v4, 0x0

    goto :goto_5b

    :cond_4c
    add-int/lit8 v6, v5, -0x6

    invoke-virtual {v7, v6, v1}, Ll5/e;->o(IZ)Z

    add-int/2addr v4, v5

    goto :goto_5b

    :cond_53
    add-int/lit8 v3, v3, 0x1

    iput v1, v7, Ll5/e;->f:I

    invoke-virtual {v7, v3, v1}, Ll5/e;->o(IZ)Z

    goto :goto_49

    :goto_5b
    sub-int v5, v3, v0

    const/16 v6, 0x2000

    if-lt v5, v6, :cond_8

    return v1
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv5/e;->f:Ll5/j;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v4

    iget v2, v0, Lv5/e;->a:I

    const/4 v10, 0x1

    and-int/2addr v2, v10

    const/4 v11, 0x0

    if-eqz v2, :cond_1c

    const-wide/16 v2, -0x1

    cmp-long v6, v4, v2

    if-eqz v6, :cond_1c

    const/4 v2, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    const/4 v12, 0x4

    const/4 v13, -0x1

    if-eqz v2, :cond_a5

    iget-object v3, v0, Lv5/e;->e:Ld7/w;

    iget-object v6, v0, Lv5/e;->d:Ld7/x;

    iget-boolean v7, v0, Lv5/e;->j:Z

    if-eqz v7, :cond_2b

    goto/16 :goto_a5

    :cond_2b
    iput v13, v0, Lv5/e;->i:I

    invoke-interface {v1}, Ll5/i;->d()V

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v7

    const-wide/16 v14, 0x0

    cmp-long v9, v7, v14

    if-nez v9, :cond_3d

    invoke-virtual/range {p0 .. p1}, Lv5/e;->a(Ll5/i;)I

    :cond_3d
    const/4 v7, 0x0

    :goto_3e
    :try_start_3e
    iget-object v8, v6, Ld7/x;->a:[B

    const/4 v9, 0x2

    invoke-interface {v1, v8, v11, v9, v10}, Ll5/i;->b([BIIZ)Z

    move-result v8

    if-eqz v8, :cond_96

    invoke-virtual {v6, v11}, Ld7/x;->A(I)V

    invoke-virtual {v6}, Ld7/x;->v()I

    move-result v8

    const v9, 0xfff6

    and-int/2addr v8, v9

    const v9, 0xfff0

    if-ne v8, v9, :cond_59

    const/4 v8, 0x1

    goto :goto_5a

    :cond_59
    const/4 v8, 0x0

    :goto_5a
    if-nez v8, :cond_5e

    const/4 v7, 0x0

    goto :goto_96

    :cond_5e
    iget-object v8, v6, Ld7/x;->a:[B

    invoke-interface {v1, v8, v11, v12, v10}, Ll5/i;->b([BIIZ)Z

    move-result v8

    if-nez v8, :cond_67

    goto :goto_96

    :cond_67
    const/16 v8, 0xe

    invoke-virtual {v3, v8}, Ld7/w;->j(I)V

    const/16 v8, 0xd

    invoke-virtual {v3, v8}, Ld7/w;->f(I)I

    move-result v8

    const/4 v9, 0x6

    if-le v8, v9, :cond_8c

    int-to-long v11, v8

    add-long/2addr v14, v11

    add-int/lit8 v7, v7, 0x1

    const/16 v9, 0x3e8

    if-ne v7, v9, :cond_7e

    goto :goto_96

    :cond_7e
    add-int/lit8 v8, v8, -0x6

    invoke-interface {v1, v8, v10}, Ll5/i;->o(IZ)Z

    move-result v8

    if-nez v8, :cond_87

    goto :goto_96

    :cond_87
    const/4 v11, 0x0

    const/4 v12, 0x4

    goto :goto_3e

    :catch_8a
    nop

    goto :goto_96

    :cond_8c
    iput-boolean v10, v0, Lv5/e;->j:Z

    const-string v3, "Malformed ADTS stream"

    const/4 v6, 0x0

    invoke-static {v6, v3}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v3

    throw v3
    :try_end_96
    .catch Ljava/io/EOFException; {:try_start_3e .. :try_end_96} :catch_8a

    :cond_96
    :goto_96
    invoke-interface {v1}, Ll5/i;->d()V

    if-lez v7, :cond_a1

    int-to-long v6, v7

    div-long/2addr v14, v6

    long-to-int v3, v14

    iput v3, v0, Lv5/e;->i:I

    goto :goto_a3

    :cond_a1
    iput v13, v0, Lv5/e;->i:I

    :goto_a3
    iput-boolean v10, v0, Lv5/e;->j:Z

    :cond_a5
    :goto_a5
    iget-object v11, v0, Lv5/e;->c:Ld7/x;

    iget-object v3, v11, Ld7/x;->a:[B

    const/16 v6, 0x800

    const/4 v7, 0x0

    invoke-interface {v1, v3, v7, v6}, Lc7/g;->read([BII)I

    move-result v1

    if-ne v1, v13, :cond_b4

    const/4 v12, 0x1

    goto :goto_b5

    :cond_b4
    const/4 v12, 0x0

    :goto_b5
    iget-boolean v3, v0, Lv5/e;->l:Z

    iget-object v14, v0, Lv5/e;->b:Lv5/f;

    if-eqz v3, :cond_bc

    goto :goto_d4

    :cond_bc
    if-eqz v2, :cond_c4

    iget v2, v0, Lv5/e;->i:I

    if-lez v2, :cond_c4

    const/4 v7, 0x1

    goto :goto_c5

    :cond_c4
    const/4 v7, 0x0

    :goto_c5
    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v7, :cond_d8

    iget-wide v8, v14, Lv5/f;->q:J

    cmp-long v6, v8, v2

    if-nez v6, :cond_d8

    if-nez v12, :cond_d8

    :goto_d4
    move-object/from16 p1, v14

    const/4 v15, -0x1

    goto :goto_10b

    :cond_d8
    if-eqz v7, :cond_fc

    iget-wide v6, v14, Lv5/f;->q:J

    cmp-long v8, v6, v2

    if-eqz v8, :cond_fc

    iget-object v2, v0, Lv5/e;->f:Ll5/j;

    iget v9, v0, Lv5/e;->i:I

    mul-int/lit8 v3, v9, 0x8

    move-object/from16 p1, v14

    const/4 v15, -0x1

    int-to-long v13, v3

    const-wide/32 v16, 0xf4240

    mul-long v13, v13, v16

    div-long/2addr v13, v6

    long-to-int v8, v13

    new-instance v3, Ll5/d;

    iget-wide v6, v0, Lv5/e;->h:J

    invoke-direct/range {v3 .. v9}, Ll5/d;-><init>(JJII)V

    invoke-interface {v2, v3}, Ll5/j;->a(Ll5/u;)V

    goto :goto_109

    :cond_fc
    move-object/from16 p1, v14

    const/4 v15, -0x1

    iget-object v4, v0, Lv5/e;->f:Ll5/j;

    new-instance v5, Ll5/u$b;

    invoke-direct {v5, v2, v3}, Ll5/u$b;-><init>(J)V

    invoke-interface {v4, v5}, Ll5/j;->a(Ll5/u;)V

    :goto_109
    iput-boolean v10, v0, Lv5/e;->l:Z

    :goto_10b
    if-eqz v12, :cond_10e

    return v15

    :cond_10e
    const/4 v7, 0x0

    invoke-virtual {v11, v7}, Ld7/x;->A(I)V

    invoke-virtual {v11, v1}, Ld7/x;->z(I)V

    iget-boolean v1, v0, Lv5/e;->k:Z

    if-nez v1, :cond_124

    iget-wide v1, v0, Lv5/e;->g:J

    move-object/from16 v4, p1

    const/4 v3, 0x4

    invoke-virtual {v4, v3, v1, v2}, Lv5/f;->f(IJ)V

    iput-boolean v10, v0, Lv5/e;->k:Z

    goto :goto_126

    :cond_124
    move-object/from16 v4, p1

    :goto_126
    invoke-virtual {v4, v11}, Lv5/f;->c(Ld7/x;)V

    return v7
.end method

.method public final release()V
    .registers 1

    return-void
.end method
