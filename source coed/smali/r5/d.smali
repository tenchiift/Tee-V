###### Class r5.d (r5.d)
.class public final Lr5/d;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:I

.field public final b:J

.field public final c:Ld7/x;

.field public final d:Le5/x$a;

.field public final e:Ll5/q;

.field public final f:Ll5/r;

.field public final g:Ll5/g;

.field public h:Ll5/j;

.field public i:Ll5/w;

.field public j:Ll5/w;

.field public k:I

.field public l:Lcom/google/android/exoplayer2/metadata/Metadata;

.field public m:J

.field public n:J

.field public o:J

.field public p:I

.field public q:Lr5/e;

.field public r:Z

.field public s:Z

.field public t:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(I)V
    .registers 4

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {p0, p1, v0, v1}, Lr5/d;-><init>(IJ)V

    return-void
.end method

.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lr5/d;->a:I

    iput-wide p2, p0, Lr5/d;->b:J

    new-instance p1, Ld7/x;

    const/16 p2, 0xa

    invoke-direct {p1, p2}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lr5/d;->c:Ld7/x;

    new-instance p1, Le5/x$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr5/d;->d:Le5/x$a;

    new-instance p1, Ll5/q;

    invoke-direct {p1}, Ll5/q;-><init>()V

    iput-object p1, p0, Lr5/d;->e:Ll5/q;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lr5/d;->m:J

    new-instance p1, Ll5/r;

    invoke-direct {p1}, Ll5/r;-><init>()V

    iput-object p1, p0, Lr5/d;->f:Ll5/r;

    new-instance p1, Ll5/g;

    invoke-direct {p1}, Ll5/g;-><init>()V

    iput-object p1, p0, Lr5/d;->g:Ll5/g;

    iput-object p1, p0, Lr5/d;->j:Ll5/w;

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;)Lr5/a;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lr5/d;->c:Ld7/x;

    iget-object v1, v0, Ld7/x;->a:[B

    const/4 v2, 0x4

    const/4 v3, 0x0

    invoke-interface {p1, v3, v1, v2}, Ll5/i;->f(I[BI)V

    invoke-virtual {v0, v3}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v0

    iget-object v1, p0, Lr5/d;->d:Le5/x$a;

    invoke-virtual {v1, v0}, Le5/x$a;->a(I)Z

    new-instance v2, Lr5/a;

    invoke-interface {p1}, Ll5/i;->getLength()J

    move-result-wide v3

    invoke-interface {p1}, Ll5/i;->getPosition()J

    move-result-wide v5

    iget v7, v1, Le5/x$a;->f:I

    iget v8, v1, Le5/x$a;->c:I

    invoke-direct/range {v2 .. v8}, Ll5/d;-><init>(JJII)V

    return-object v2
.end method

.method public final b(JJ)V
    .registers 7

    const/4 p1, 0x0

    iput p1, p0, Lr5/d;->k:I

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lr5/d;->m:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lr5/d;->n:J

    iput p1, p0, Lr5/d;->p:I

    iput-wide p3, p0, Lr5/d;->t:J

    iget-object p1, p0, Lr5/d;->q:Lr5/e;

    instance-of p2, p1, Lr5/b;

    if-eqz p2, :cond_27

    check-cast p1, Lr5/b;

    invoke-virtual {p1, p3, p4}, Lr5/b;->b(J)Z

    move-result p1

    if-nez p1, :cond_27

    const/4 p1, 0x1

    iput-boolean p1, p0, Lr5/d;->s:Z

    iget-object p1, p0, Lr5/d;->g:Ll5/g;

    iput-object p1, p0, Lr5/d;->j:Ll5/w;

    :cond_27
    return-void
.end method

.method public final c(Ll5/i;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lr5/d;->q:Lr5/e;

    const/4 v1, 0x1

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Lr5/e;->h()J

    move-result-wide v2

    const-wide/16 v4, -0x1

    cmp-long v0, v2, v4

    if-eqz v0, :cond_1b

    invoke-interface {p1}, Ll5/i;->i()J

    move-result-wide v4

    const-wide/16 v6, 0x4

    sub-long/2addr v2, v6

    cmp-long v0, v4, v2

    if-lez v0, :cond_1b

    goto :goto_27

    :cond_1b
    :try_start_1b
    iget-object v0, p0, Lr5/d;->c:Ld7/x;

    iget-object v0, v0, Ld7/x;->a:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-interface {p1, v0, v2, v3, v1}, Ll5/i;->b([BIIZ)Z

    move-result p1
    :try_end_25
    .catch Ljava/io/EOFException; {:try_start_1b .. :try_end_25} :catch_27

    xor-int/2addr p1, v1

    return p1

    :catch_27
    :goto_27
    return v1
.end method

.method public final d(Ll5/i;Z)Z
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz p2, :cond_a

    const v2, 0x8000

    goto :goto_c

    :cond_a
    const/high16 v2, 0x20000

    :goto_c
    invoke-interface {v1}, Ll5/i;->d()V

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    cmp-long v9, v3, v5

    if-nez v9, :cond_78

    iget-object v3, v0, Lr5/d;->f:Ll5/r;

    iget-object v3, v3, Ll5/r;->a:Ld7/x;

    move-object v4, v7

    const/4 v5, 0x0

    :goto_21
    :try_start_21
    iget-object v6, v3, Ld7/x;->a:[B

    const/16 v9, 0xa

    invoke-interface {v1, v8, v6, v9}, Ll5/i;->f(I[BI)V
    :try_end_28
    .catch Ljava/io/EOFException; {:try_start_21 .. :try_end_28} :catch_5a

    invoke-virtual {v3, v8}, Ld7/x;->A(I)V

    invoke-virtual {v3}, Ld7/x;->s()I

    move-result v6

    const v10, 0x494433

    if-eq v6, v10, :cond_35

    goto :goto_5b

    :cond_35
    const/4 v6, 0x3

    invoke-virtual {v3, v6}, Ld7/x;->B(I)V

    invoke-virtual {v3}, Ld7/x;->p()I

    move-result v6

    add-int/lit8 v10, v6, 0xa

    if-nez v4, :cond_55

    new-array v4, v10, [B

    iget-object v11, v3, Ld7/x;->a:[B

    invoke-static {v11, v8, v4, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-interface {v1, v9, v4, v6}, Ll5/i;->f(I[BI)V

    new-instance v6, Lc6/a;

    invoke-direct {v6, v7}, Lc6/a;-><init>(Lc6/a$a;)V

    invoke-virtual {v6, v10, v4}, Lc6/a;->s(I[B)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object v4

    goto :goto_58

    :cond_55
    invoke-interface {v1, v6}, Ll5/i;->k(I)V

    :goto_58
    add-int/2addr v5, v10

    goto :goto_21

    :catch_5a
    nop

    :goto_5b
    invoke-interface {v1}, Ll5/i;->d()V

    invoke-interface {v1, v5}, Ll5/i;->k(I)V

    iput-object v4, v0, Lr5/d;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    if-eqz v4, :cond_6a

    iget-object v3, v0, Lr5/d;->e:Ll5/q;

    invoke-virtual {v3, v4}, Ll5/q;->b(Lcom/google/android/exoplayer2/metadata/Metadata;)V

    :cond_6a
    invoke-interface {v1}, Ll5/i;->i()J

    move-result-wide v3

    long-to-int v4, v3

    if-nez p2, :cond_74

    invoke-interface {v1, v4}, Ll5/i;->n(I)V

    :cond_74
    const/4 v3, 0x0

    :goto_75
    const/4 v5, 0x0

    const/4 v6, 0x0

    goto :goto_7b

    :cond_78
    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_75

    :goto_7b
    invoke-virtual/range {p0 .. p1}, Lr5/d;->c(Ll5/i;)Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_8b

    if-lez v5, :cond_85

    goto :goto_d9

    :cond_85
    new-instance v1, Ljava/io/EOFException;

    invoke-direct {v1}, Ljava/io/EOFException;-><init>()V

    throw v1

    :cond_8b
    iget-object v9, v0, Lr5/d;->c:Ld7/x;

    invoke-virtual {v9, v8}, Ld7/x;->A(I)V

    invoke-virtual {v9}, Ld7/x;->d()I

    move-result v9

    if-eqz v3, :cond_a4

    int-to-long v11, v3

    const v13, -0x1f400

    and-int/2addr v13, v9

    int-to-long v13, v13

    const-wide/32 v15, -0x1f400

    and-long/2addr v11, v15

    cmp-long v15, v13, v11

    if-nez v15, :cond_ab

    :cond_a4
    invoke-static {v9}, Le5/x;->a(I)I

    move-result v11

    const/4 v12, -0x1

    if-ne v11, v12, :cond_cb

    :cond_ab
    add-int/lit8 v3, v6, 0x1

    if-ne v6, v2, :cond_b9

    if-eqz p2, :cond_b2

    return v8

    :cond_b2
    const-string v1, "Searched too many bytes."

    invoke-static {v7, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_b9
    if-eqz p2, :cond_c4

    invoke-interface {v1}, Ll5/i;->d()V

    add-int v5, v4, v3

    invoke-interface {v1, v5}, Ll5/i;->k(I)V

    goto :goto_c7

    :cond_c4
    invoke-interface {v1, v10}, Ll5/i;->n(I)V

    :goto_c7
    move v6, v3

    const/4 v3, 0x0

    const/4 v5, 0x0

    goto :goto_7b

    :cond_cb
    add-int/lit8 v5, v5, 0x1

    if-ne v5, v10, :cond_d6

    iget-object v3, v0, Lr5/d;->d:Le5/x$a;

    invoke-virtual {v3, v9}, Le5/x$a;->a(I)Z

    move v3, v9

    goto :goto_e6

    :cond_d6
    const/4 v9, 0x4

    if-ne v5, v9, :cond_e6

    :goto_d9
    if-eqz p2, :cond_e0

    add-int/2addr v4, v6

    invoke-interface {v1, v4}, Ll5/i;->n(I)V

    goto :goto_e3

    :cond_e0
    invoke-interface {v1}, Ll5/i;->d()V

    :goto_e3
    iput v3, v0, Lr5/d;->k:I

    return v10

    :cond_e6
    :goto_e6
    add-int/lit8 v11, v11, -0x4

    invoke-interface {v1, v11}, Ll5/i;->k(I)V

    goto :goto_7b
.end method

.method public final e(Ll5/j;)V
    .registers 4

    iput-object p1, p0, Lr5/d;->h:Ll5/j;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lr5/d;->i:Ll5/w;

    iput-object p1, p0, Lr5/d;->j:Ll5/w;

    iget-object p1, p0, Lr5/d;->h:Ll5/j;

    invoke-interface {p1}, Ll5/j;->e()V

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lr5/d;->d(Ll5/i;Z)Z

    move-result p1

    return p1
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 45
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lr5/d;->i:Ll5/w;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    sget v2, Ld7/j0;->a:I

    iget v2, v0, Lr5/d;->k:I

    iget-object v6, v0, Lr5/d;->d:Le5/x$a;

    const/4 v7, 0x0

    if-nez v2, :cond_1f

    :try_start_12
    invoke-virtual {v0, v1, v7}, Lr5/d;->d(Ll5/i;Z)Z
    :try_end_15
    .catch Ljava/io/EOFException; {:try_start_12 .. :try_end_15} :catch_16

    goto :goto_1f

    :catch_16
    nop

    move-object v10, v6

    const/4 v6, -0x1

    const/4 v7, -0x1

    const-wide/32 v16, 0xf4240

    goto/16 :goto_41e

    :cond_1f
    :goto_1f
    iget-object v2, v0, Lr5/d;->q:Lr5/e;

    const/4 v10, 0x1

    iget-object v12, v0, Lr5/d;->c:Ld7/x;

    if-nez v2, :cond_328

    new-instance v2, Ld7/x;

    iget v15, v6, Le5/x$a;->c:I

    invoke-direct {v2, v15}, Ld7/x;-><init>(I)V

    iget-object v15, v2, Ld7/x;->a:[B

    const-wide/32 v16, 0xf4240

    iget v3, v6, Le5/x$a;->c:I

    invoke-interface {v1, v7, v15, v3}, Ll5/i;->f(I[BI)V

    iget v3, v6, Le5/x$a;->a:I

    and-int/2addr v3, v10

    const/16 v4, 0x15

    const/16 v15, 0x24

    if-eqz v3, :cond_47

    iget v3, v6, Le5/x$a;->e:I

    if-eq v3, v10, :cond_4e

    const/16 v4, 0x24

    goto :goto_4e

    :cond_47
    iget v3, v6, Le5/x$a;->e:I

    if-eq v3, v10, :cond_4c

    goto :goto_4e

    :cond_4c
    const/16 v4, 0xd

    :cond_4e
    :goto_4e
    iget v3, v2, Ld7/x;->c:I

    const/16 p2, 0x0

    add-int/lit8 v11, v4, 0x4

    const-wide/16 v18, 0x0

    const v13, 0x58696e67

    const v14, 0x56425249

    const v8, 0x496e666f

    if-lt v3, v11, :cond_6d

    invoke-virtual {v2, v4}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->d()I

    move-result v3

    if-eq v3, v13, :cond_81

    if-ne v3, v8, :cond_6d

    goto :goto_81

    :cond_6d
    iget v3, v2, Ld7/x;->c:I

    const/16 v9, 0x28

    if-lt v3, v9, :cond_80

    invoke-virtual {v2, v15}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->d()I

    move-result v3

    if-ne v3, v14, :cond_80

    const v3, 0x56425249

    goto :goto_81

    :cond_80
    const/4 v3, 0x0

    :cond_81
    :goto_81
    iget-object v9, v0, Lr5/d;->e:Ll5/q;

    const-string v11, ", "

    const-wide/16 v22, -0x1

    if-eq v3, v13, :cond_8b

    if-ne v3, v8, :cond_95

    :cond_8b
    move-object/from16 v28, v2

    move-object v10, v6

    move-object/from16 v25, v9

    move-object v5, v11

    move-object/from16 v29, v12

    goto/16 :goto_172

    :cond_95
    if-ne v3, v14, :cond_167

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v3

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v13

    const/16 v8, 0xa

    invoke-virtual {v2, v8}, Ld7/x;->B(I)V

    invoke-virtual {v2}, Ld7/x;->d()I

    move-result v8

    if-gtz v8, :cond_b3

    move-object/from16 v34, p2

    move-object v10, v6

    move-object/from16 v25, v9

    move-object/from16 v29, v12

    goto/16 :goto_15c

    :cond_b3
    iget v7, v6, Le5/x$a;->d:I

    move-object/from16 v32, v11

    int-to-long v10, v8

    const/16 v8, 0x7d00

    if-lt v7, v8, :cond_c1

    const/16 v8, 0x480

    :goto_be
    move-object/from16 v33, v6

    goto :goto_c4

    :cond_c1
    const/16 v8, 0x240

    goto :goto_be

    :goto_c4
    int-to-long v5, v8

    mul-long v27, v5, v16

    int-to-long v5, v7

    move-wide/from16 v29, v5

    move-wide/from16 v25, v10

    invoke-static/range {v25 .. v30}, Ld7/j0;->K(JJJ)J

    move-result-wide v37

    invoke-virtual {v2}, Ld7/x;->v()I

    move-result v5

    invoke-virtual {v2}, Ld7/x;->v()I

    move-result v6

    invoke-virtual {v2}, Ld7/x;->v()I

    move-result v7

    const/4 v8, 0x2

    invoke-virtual {v2, v8}, Ld7/x;->B(I)V

    move-object/from16 v10, v33

    iget v11, v10, Le5/x$a;->c:I

    move-object/from16 v25, v9

    int-to-long v8, v11

    add-long/2addr v8, v13

    new-array v11, v5, [J

    new-array v15, v5, [J

    move-object/from16 v28, v2

    const/4 v2, 0x0

    :goto_ef
    if-ge v2, v5, :cond_133

    move-object/from16 v35, v11

    move-object/from16 v29, v12

    int-to-long v11, v2

    mul-long v11, v11, v37

    move-wide/from16 v33, v11

    int-to-long v11, v5

    div-long v11, v33, v11

    aput-wide v11, v35, v2

    invoke-static {v13, v14, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    aput-wide v11, v15, v2

    const/4 v11, 0x1

    if-eq v7, v11, :cond_123

    const/4 v11, 0x2

    if-eq v7, v11, :cond_11e

    const/4 v12, 0x3

    if-eq v7, v12, :cond_119

    const/4 v12, 0x4

    if-eq v7, v12, :cond_114

    move-object/from16 v34, p2

    goto :goto_15c

    :cond_114
    invoke-virtual/range {v28 .. v28}, Ld7/x;->t()I

    move-result v12

    goto :goto_128

    :cond_119
    invoke-virtual/range {v28 .. v28}, Ld7/x;->s()I

    move-result v12

    goto :goto_128

    :cond_11e
    invoke-virtual/range {v28 .. v28}, Ld7/x;->v()I

    move-result v12

    goto :goto_128

    :cond_123
    const/4 v11, 0x2

    invoke-virtual/range {v28 .. v28}, Ld7/x;->q()I

    move-result v12

    :goto_128
    mul-int v12, v12, v6

    int-to-long v11, v12

    add-long/2addr v13, v11

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v12, v29

    move-object/from16 v11, v35

    goto :goto_ef

    :cond_133
    move-object/from16 v35, v11

    move-object/from16 v29, v12

    cmp-long v2, v3, v22

    if-eqz v2, :cond_153

    cmp-long v2, v3, v13

    if-eqz v2, :cond_153

    const-string v2, "VBRI data size mismatch: "

    move-object/from16 v5, v32

    invoke-static {v2, v3, v4, v5}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "VbriSeeker"

    invoke-static {v3, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_153
    new-instance v34, Lr5/f;

    move-wide/from16 v39, v13

    move-object/from16 v36, v15

    invoke-direct/range {v34 .. v40}, Lr5/f;-><init>([J[JJJ)V

    :goto_15c
    iget v2, v10, Le5/x$a;->c:I

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    :goto_161
    move-object/from16 v2, v25

    move-object/from16 v4, v29

    goto/16 :goto_236

    :cond_167
    move-object v10, v6

    move-object/from16 v25, v9

    move-object/from16 v29, v12

    invoke-interface {v1}, Ll5/i;->d()V

    move-object/from16 v34, p2

    goto :goto_161

    :goto_172
    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v6

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v34

    iget v2, v10, Le5/x$a;->g:I

    iget v9, v10, Le5/x$a;->d:I

    invoke-virtual/range {v28 .. v28}, Ld7/x;->d()I

    move-result v11

    and-int/lit8 v12, v11, 0x1

    const/4 v13, 0x1

    if-ne v12, v13, :cond_1ed

    invoke-virtual/range {v28 .. v28}, Ld7/x;->t()I

    move-result v12

    if-nez v12, :cond_18e

    goto :goto_1ed

    :cond_18e
    int-to-long v12, v12

    int-to-long v14, v2

    mul-long v38, v14, v16

    int-to-long v14, v9

    move-wide/from16 v36, v12

    move-wide/from16 v40, v14

    invoke-static/range {v36 .. v41}, Ld7/j0;->K(JJJ)J

    move-result-wide v37

    const/4 v2, 0x6

    and-int/lit8 v9, v11, 0x6

    if-eq v9, v2, :cond_1b0

    new-instance v33, Lr5/g;

    iget v2, v10, Le5/x$a;->c:I

    const-wide/16 v39, -0x1

    const/16 v41, 0x0

    move/from16 v36, v2

    invoke-direct/range {v33 .. v41}, Lr5/g;-><init>(JIJJ[J)V

    :goto_1ad
    move-object/from16 v34, v33

    goto :goto_1ef

    :cond_1b0
    invoke-virtual/range {v28 .. v28}, Ld7/x;->r()J

    move-result-wide v39

    const/16 v2, 0x64

    new-array v9, v2, [J

    const/4 v11, 0x0

    :goto_1b9
    if-ge v11, v2, :cond_1c5

    invoke-virtual/range {v28 .. v28}, Ld7/x;->q()I

    move-result v12

    int-to-long v12, v12

    aput-wide v12, v9, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_1b9

    :cond_1c5
    cmp-long v2, v6, v22

    if-eqz v2, :cond_1e1

    add-long v11, v34, v39

    cmp-long v2, v6, v11

    if-eqz v2, :cond_1e1

    const-string v2, "XING data size mismatch: "

    invoke-static {v2, v6, v7, v5}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "XingSeeker"

    invoke-static {v5, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1e1
    new-instance v33, Lr5/g;

    iget v2, v10, Le5/x$a;->c:I

    move/from16 v36, v2

    move-object/from16 v41, v9

    invoke-direct/range {v33 .. v41}, Lr5/g;-><init>(JIJJ[J)V

    goto :goto_1ad

    :cond_1ed
    :goto_1ed
    move-object/from16 v34, p2

    :goto_1ef
    move-object/from16 v2, v25

    if-eqz v34, :cond_1fc

    iget v5, v2, Ll5/q;->a:I

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1ff

    iget v5, v2, Ll5/q;->b:I

    if-eq v5, v6, :cond_1ff

    :cond_1fc
    move-object/from16 v4, v29

    goto :goto_223

    :cond_1ff
    invoke-interface {v1}, Ll5/i;->d()V

    add-int/lit16 v4, v4, 0x8d

    invoke-interface {v1, v4}, Ll5/i;->k(I)V

    move-object/from16 v4, v29

    iget-object v5, v4, Ld7/x;->a:[B

    const/4 v6, 0x0

    const/4 v12, 0x3

    invoke-interface {v1, v6, v5, v12}, Ll5/i;->f(I[BI)V

    invoke-virtual {v4, v6}, Ld7/x;->A(I)V

    invoke-virtual {v4}, Ld7/x;->s()I

    move-result v5

    shr-int/lit8 v6, v5, 0xc

    and-int/lit16 v5, v5, 0xfff

    if-gtz v6, :cond_21f

    if-lez v5, :cond_223

    :cond_21f
    iput v6, v2, Ll5/q;->a:I

    iput v5, v2, Ll5/q;->b:I

    :cond_223
    :goto_223
    iget v5, v10, Le5/x$a;->c:I

    invoke-interface {v1, v5}, Ll5/i;->n(I)V

    if-eqz v34, :cond_236

    invoke-virtual/range {v34 .. v34}, Lr5/g;->c()Z

    move-result v5

    if-nez v5, :cond_236

    if-ne v3, v8, :cond_236

    invoke-virtual/range {p0 .. p1}, Lr5/d;->a(Ll5/i;)Lr5/a;

    move-result-object v34

    :cond_236
    :goto_236
    iget-object v3, v0, Lr5/d;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v5

    if-eqz v3, :cond_2bc

    iget-object v7, v3, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v8, v7

    const/4 v9, 0x0

    :goto_242
    if-ge v9, v8, :cond_2bc

    aget-object v11, v7, v9

    instance-of v12, v11, Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;

    if-eqz v12, :cond_2b9

    check-cast v11, Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;

    iget-object v7, v11, Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;->e:[I

    if-eqz v3, :cond_276

    iget-object v3, v3, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length v8, v3

    const/4 v9, 0x0

    :goto_254
    if-ge v9, v8, :cond_276

    aget-object v12, v3, v9

    instance-of v13, v12, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    if-eqz v13, :cond_273

    check-cast v12, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    iget-object v13, v12, Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;->a:Ljava/lang/String;

    const-string v14, "TLEN"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_273

    iget-object v3, v12, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;->c:Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v8, v9}, Lc5/f;->b(J)J

    move-result-wide v8

    goto :goto_27b

    :cond_273
    add-int/lit8 v9, v9, 0x1

    goto :goto_254

    :cond_276
    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    :goto_27b
    array-length v3, v7

    add-int/lit8 v12, v3, 0x1

    new-array v13, v12, [J

    new-array v12, v12, [J

    const/16 v24, 0x0

    aput-wide v5, v13, v24

    aput-wide v18, v12, v24

    move-wide/from16 v22, v18

    const/4 v14, 0x1

    :goto_28b
    if-gt v14, v3, :cond_2b3

    iget v15, v11, Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;->c:I

    add-int/lit8 v25, v14, -0x1

    aget v26, v7, v25

    add-int v15, v15, v26

    move-wide/from16 v26, v5

    int-to-long v5, v15

    add-long v5, v26, v5

    iget v15, v11, Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;->d:I

    move/from16 v26, v3

    iget-object v3, v11, Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;->f:[I

    aget v3, v3, v25

    add-int/2addr v15, v3

    move-wide/from16 v27, v5

    int-to-long v5, v15

    add-long v22, v22, v5

    aput-wide v27, v13, v14

    aput-wide v22, v12, v14

    add-int/lit8 v14, v14, 0x1

    move/from16 v3, v26

    move-wide/from16 v5, v27

    goto :goto_28b

    :cond_2b3
    new-instance v3, Lr5/c;

    invoke-direct {v3, v8, v9, v13, v12}, Lr5/c;-><init>(J[J[J)V

    goto :goto_2be

    :cond_2b9
    add-int/lit8 v9, v9, 0x1

    goto :goto_242

    :cond_2bc
    move-object/from16 v3, p2

    :goto_2be
    iget-boolean v5, v0, Lr5/d;->r:Z

    if-eqz v5, :cond_2cd

    new-instance v3, Lr5/e$a;

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v3, v5, v6}, Ll5/u$b;-><init>(J)V

    goto :goto_2ef

    :cond_2cd
    if-eqz v3, :cond_2d2

    move-object/from16 v34, v3

    goto :goto_2d7

    :cond_2d2
    if-eqz v34, :cond_2d5

    goto :goto_2d7

    :cond_2d5
    move-object/from16 v34, p2

    :goto_2d7
    if-eqz v34, :cond_2eb

    invoke-interface/range {v34 .. v34}, Ll5/u;->c()Z

    move-result v3

    if-nez v3, :cond_2e8

    iget v3, v0, Lr5/d;->a:I

    const/16 v31, 0x1

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_2e8

    goto :goto_2eb

    :cond_2e8
    move-object/from16 v3, v34

    goto :goto_2ef

    :cond_2eb
    :goto_2eb
    invoke-virtual/range {p0 .. p1}, Lr5/d;->a(Ll5/i;)Lr5/a;

    move-result-object v3

    :goto_2ef
    iput-object v3, v0, Lr5/d;->q:Lr5/e;

    iget-object v5, v0, Lr5/d;->h:Ll5/j;

    invoke-interface {v5, v3}, Ll5/j;->a(Ll5/u;)V

    iget-object v3, v0, Lr5/d;->j:Ll5/w;

    new-instance v5, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v5}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iget-object v6, v10, Le5/x$a;->b:Ljava/lang/String;

    iput-object v6, v5, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    const/16 v6, 0x1000

    iput v6, v5, Lcom/google/android/exoplayer2/Format$b;->l:I

    iget v6, v10, Le5/x$a;->e:I

    iput v6, v5, Lcom/google/android/exoplayer2/Format$b;->x:I

    iget v6, v10, Le5/x$a;->d:I

    iput v6, v5, Lcom/google/android/exoplayer2/Format$b;->y:I

    iget v6, v2, Ll5/q;->a:I

    iput v6, v5, Lcom/google/android/exoplayer2/Format$b;->A:I

    iget v2, v2, Ll5/q;->b:I

    iput v2, v5, Lcom/google/android/exoplayer2/Format$b;->B:I

    iget-object v2, v0, Lr5/d;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    iput-object v2, v5, Lcom/google/android/exoplayer2/Format$b;->i:Lcom/google/android/exoplayer2/metadata/Metadata;

    new-instance v2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v2, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v3, v2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v2

    iput-wide v2, v0, Lr5/d;->o:J

    goto :goto_346

    :cond_328
    move-object v10, v6

    move-object v4, v12

    const/16 p2, 0x0

    const-wide/32 v16, 0xf4240

    const-wide/16 v18, 0x0

    iget-wide v2, v0, Lr5/d;->o:J

    cmp-long v5, v2, v18

    if-eqz v5, :cond_346

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v2

    iget-wide v5, v0, Lr5/d;->o:J

    cmp-long v7, v2, v5

    if-gez v7, :cond_346

    sub-long/2addr v5, v2

    long-to-int v2, v5

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    :cond_346
    :goto_346
    iget v2, v0, Lr5/d;->p:I

    if-nez v2, :cond_3dc

    invoke-interface {v1}, Ll5/i;->d()V

    invoke-virtual/range {p0 .. p1}, Lr5/d;->c(Ll5/i;)Z

    move-result v2

    if-eqz v2, :cond_355

    goto/16 :goto_3f2

    :cond_355
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Ld7/x;->A(I)V

    invoke-virtual {v4}, Ld7/x;->d()I

    move-result v2

    iget v3, v0, Lr5/d;->k:I

    int-to-long v3, v3

    const v5, -0x1f400

    and-int/2addr v5, v2

    int-to-long v5, v5

    const-wide/32 v7, -0x1f400

    and-long/2addr v3, v7

    cmp-long v7, v5, v3

    if-nez v7, :cond_374

    invoke-static {v2}, Le5/x;->a(I)I

    move-result v3

    const/4 v6, -0x1

    if-ne v3, v6, :cond_377

    :cond_374
    const/4 v6, 0x0

    const/4 v13, 0x1

    goto :goto_3df

    :cond_377
    invoke-virtual {v10, v2}, Le5/x$a;->a(I)Z

    iget-wide v2, v0, Lr5/d;->m:J

    const-wide v20, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v2, v20

    if-nez v4, :cond_3a5

    iget-object v2, v0, Lr5/d;->q:Lr5/e;

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v3

    invoke-interface {v2, v3, v4}, Lr5/e;->a(J)J

    move-result-wide v2

    iput-wide v2, v0, Lr5/d;->m:J

    iget-wide v2, v0, Lr5/d;->b:J

    cmp-long v4, v2, v20

    if-eqz v4, :cond_3a5

    iget-object v4, v0, Lr5/d;->q:Lr5/e;

    move-wide/from16 v5, v18

    invoke-interface {v4, v5, v6}, Lr5/e;->a(J)J

    move-result-wide v4

    iget-wide v6, v0, Lr5/d;->m:J

    sub-long/2addr v2, v4

    add-long/2addr v2, v6

    iput-wide v2, v0, Lr5/d;->m:J

    :cond_3a5
    iget v2, v10, Le5/x$a;->c:I

    iput v2, v0, Lr5/d;->p:I

    iget-object v2, v0, Lr5/d;->q:Lr5/e;

    instance-of v3, v2, Lr5/b;

    if-eqz v3, :cond_3dc

    check-cast v2, Lr5/b;

    iget-wide v3, v0, Lr5/d;->n:J

    iget v5, v10, Le5/x$a;->g:I

    int-to-long v5, v5

    add-long/2addr v3, v5

    iget-wide v5, v0, Lr5/d;->m:J

    mul-long v3, v3, v16

    iget v7, v10, Le5/x$a;->d:I

    int-to-long v7, v7

    div-long/2addr v3, v7

    add-long/2addr v3, v5

    invoke-interface {v1}, Ll5/i;->getPosition()J

    invoke-virtual {v2, v3, v4}, Lr5/b;->b(J)Z

    move-result v3

    if-eqz v3, :cond_3de

    iget-boolean v3, v0, Lr5/d;->s:Z

    if-eqz v3, :cond_3dc

    iget-wide v3, v0, Lr5/d;->t:J

    invoke-virtual {v2, v3, v4}, Lr5/b;->b(J)Z

    move-result v2

    if-eqz v2, :cond_3dc

    const/4 v6, 0x0

    iput-boolean v6, v0, Lr5/d;->s:Z

    iget-object v2, v0, Lr5/d;->i:Ll5/w;

    iput-object v2, v0, Lr5/d;->j:Ll5/w;

    :cond_3dc
    const/4 v13, 0x1

    goto :goto_3e7

    :cond_3de
    throw p2

    :goto_3df
    invoke-interface {v1, v13}, Ll5/i;->n(I)V

    iput v6, v0, Lr5/d;->k:I

    :goto_3e4
    const/4 v6, -0x1

    const/4 v7, 0x0

    goto :goto_41e

    :goto_3e7
    iget-object v2, v0, Lr5/d;->j:Ll5/w;

    iget v3, v0, Lr5/d;->p:I

    invoke-interface {v2, v1, v3, v13}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v1

    const/4 v6, -0x1

    if-ne v1, v6, :cond_3f5

    :goto_3f2
    const/4 v6, -0x1

    const/4 v7, -0x1

    goto :goto_41e

    :cond_3f5
    iget v2, v0, Lr5/d;->p:I

    sub-int/2addr v2, v1

    iput v2, v0, Lr5/d;->p:I

    if-lez v2, :cond_3fd

    goto :goto_3e4

    :cond_3fd
    iget-object v3, v0, Lr5/d;->j:Ll5/w;

    iget-wide v1, v0, Lr5/d;->n:J

    iget-wide v4, v0, Lr5/d;->m:J

    mul-long v1, v1, v16

    iget v6, v10, Le5/x$a;->d:I

    int-to-long v6, v6

    div-long/2addr v1, v6

    add-long/2addr v4, v1

    iget v7, v10, Le5/x$a;->c:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x1

    invoke-interface/range {v3 .. v9}, Ll5/w;->d(JIIILl5/w$a;)V

    iget-wide v1, v0, Lr5/d;->n:J

    iget v3, v10, Le5/x$a;->g:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, v0, Lr5/d;->n:J

    const/4 v6, 0x0

    iput v6, v0, Lr5/d;->p:I

    goto :goto_3e4

    :goto_41e
    if-ne v7, v6, :cond_445

    iget-object v1, v0, Lr5/d;->q:Lr5/e;

    instance-of v2, v1, Lr5/b;

    if-eqz v2, :cond_445

    iget-wide v2, v0, Lr5/d;->n:J

    iget-wide v4, v0, Lr5/d;->m:J

    mul-long v2, v2, v16

    iget v6, v10, Le5/x$a;->d:I

    int-to-long v8, v6

    div-long/2addr v2, v8

    add-long/2addr v2, v4

    invoke-interface {v1}, Ll5/u;->d()J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-eqz v1, :cond_445

    iget-object v1, v0, Lr5/d;->q:Lr5/e;

    move-object v4, v1

    check-cast v4, Lr5/b;

    iput-wide v2, v4, Lr5/b;->a:J

    iget-object v2, v0, Lr5/d;->h:Ll5/j;

    invoke-interface {v2, v1}, Ll5/j;->a(Ll5/u;)V

    :cond_445
    return v7
.end method

.method public final release()V
    .registers 1

    return-void
.end method
