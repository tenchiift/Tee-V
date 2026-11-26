###### Class o5.b (o5.b)
.class public final Lo5/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:Ld7/x;

.field public final b:Ld7/x;

.field public final c:Ld7/x;

.field public final d:Ld7/x;

.field public final e:Lo5/c;

.field public f:Ll5/j;

.field public g:I

.field public h:Z

.field public i:J

.field public j:I

.field public k:I

.field public l:I

.field public m:J

.field public n:Z

.field public o:Lo5/a;

.field public p:Lo5/e;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lo5/b;->a:Ld7/x;

    new-instance v0, Ld7/x;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lo5/b;->b:Ld7/x;

    new-instance v0, Ld7/x;

    const/16 v1, 0xb

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lo5/b;->c:Ld7/x;

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Lo5/b;->d:Ld7/x;

    new-instance v0, Lo5/c;

    new-instance v1, Ll5/g;

    invoke-direct {v1}, Ll5/g;-><init>()V

    invoke-direct {v0, v1}, Lo5/d;-><init>(Ll5/w;)V

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, v0, Lo5/c;->b:J

    const/4 v1, 0x0

    new-array v2, v1, [J

    iput-object v2, v0, Lo5/c;->c:[J

    new-array v1, v1, [J

    iput-object v1, v0, Lo5/c;->d:[J

    iput-object v0, p0, Lo5/b;->e:Lo5/c;

    const/4 v0, 0x1

    iput v0, p0, Lo5/b;->g:I

    return-void
.end method


# virtual methods
.method public final a(Ll5/i;)Ld7/x;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Lo5/b;->l:I

    iget-object v1, p0, Lo5/b;->d:Ld7/x;

    iget-object v2, v1, Ld7/x;->a:[B

    array-length v3, v2

    const/4 v4, 0x0

    if-le v0, v3, :cond_17

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    new-array v0, v0, [B

    invoke-virtual {v1, v4, v0}, Ld7/x;->y(I[B)V

    goto :goto_1a

    :cond_17
    invoke-virtual {v1, v4}, Ld7/x;->A(I)V

    :goto_1a
    iget v0, p0, Lo5/b;->l:I

    invoke-virtual {v1, v0}, Ld7/x;->z(I)V

    iget-object v0, v1, Ld7/x;->a:[B

    iget v2, p0, Lo5/b;->l:I

    invoke-interface {p1, v0, v4, v2}, Ll5/i;->readFully([BII)V

    return-object v1
.end method

.method public final b(JJ)V
    .registers 7

    const-wide/16 p3, 0x0

    const/4 v0, 0x0

    cmp-long v1, p1, p3

    if-nez v1, :cond_d

    const/4 p1, 0x1

    iput p1, p0, Lo5/b;->g:I

    iput-boolean v0, p0, Lo5/b;->h:Z

    goto :goto_10

    :cond_d
    const/4 p1, 0x3

    iput p1, p0, Lo5/b;->g:I

    :goto_10
    iput v0, p0, Lo5/b;->j:I

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 2

    iput-object p1, p0, Lo5/b;->f:Ll5/j;

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lo5/b;->a:Ld7/x;

    iget-object v1, v0, Ld7/x;->a:[B

    check-cast p1, Ll5/e;

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-virtual {p1, v1, v2, v3, v2}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0, v2}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->s()I

    move-result v1

    const v3, 0x464c56

    if-eq v1, v3, :cond_18

    goto :goto_4c

    :cond_18
    iget-object v1, v0, Ld7/x;->a:[B

    const/4 v3, 0x2

    invoke-virtual {p1, v1, v2, v3, v2}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0, v2}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v1

    and-int/lit16 v1, v1, 0xfa

    if-eqz v1, :cond_2a

    goto :goto_4c

    :cond_2a
    iget-object v1, v0, Ld7/x;->a:[B

    const/4 v3, 0x4

    invoke-virtual {p1, v1, v2, v3, v2}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0, v2}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v1

    iput v2, p1, Ll5/e;->f:I

    invoke-virtual {p1, v1, v2}, Ll5/e;->o(IZ)Z

    iget-object v1, v0, Ld7/x;->a:[B

    invoke-virtual {p1, v1, v2, v3, v2}, Ll5/e;->b([BIIZ)Z

    invoke-virtual {v0, v2}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result p1

    if-nez p1, :cond_4c

    const/4 p1, 0x1

    return p1

    :cond_4c
    :goto_4c
    return v2
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lo5/b;->f:Ll5/j;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    :cond_9
    :goto_9
    iget v2, v0, Lo5/b;->g:I

    const/16 v3, 0x9

    const/16 v4, 0x8

    const/4 v5, 0x2

    const/4 v6, 0x4

    const/4 v7, 0x1

    if-eq v2, v7, :cond_3d4

    const/4 v9, 0x3

    if-eq v2, v5, :cond_3c8

    if-eq v2, v9, :cond_38b

    if-ne v2, v6, :cond_385

    iget-boolean v2, v0, Lo5/b;->h:Z

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v13, v0, Lo5/b;->e:Lo5/c;

    if-eqz v2, :cond_2e

    iget-wide v14, v0, Lo5/b;->i:J

    iget-wide v11, v0, Lo5/b;->m:J

    add-long/2addr v14, v11

    :goto_2b
    move-wide/from16 v17, v14

    goto :goto_3a

    :cond_2e
    iget-wide v11, v13, Lo5/c;->b:J

    cmp-long v2, v11, v9

    if-nez v2, :cond_37

    const-wide/16 v17, 0x0

    goto :goto_3a

    :cond_37
    iget-wide v14, v0, Lo5/b;->m:J

    goto :goto_2b

    :goto_3a
    iget v2, v0, Lo5/b;->k:I

    if-ne v2, v4, :cond_15b

    iget-object v4, v0, Lo5/b;->o:Lo5/a;

    if-eqz v4, :cond_15b

    iget-boolean v2, v0, Lo5/b;->n:Z

    if-nez v2, :cond_52

    iget-object v2, v0, Lo5/b;->f:Ll5/j;

    new-instance v3, Ll5/u$b;

    invoke-direct {v3, v9, v10}, Ll5/u$b;-><init>(J)V

    invoke-interface {v2, v3}, Ll5/j;->a(Ll5/u;)V

    iput-boolean v7, v0, Lo5/b;->n:Z

    :cond_52
    iget-object v2, v0, Lo5/b;->o:Lo5/a;

    invoke-virtual/range {p0 .. p1}, Lo5/b;->a(Ll5/i;)Ld7/x;

    move-result-object v3

    iget-object v4, v2, Lo5/d;->a:Ll5/w;

    iget-boolean v11, v2, Lo5/a;->b:Z

    const/4 v12, 0x1

    if-nez v11, :cond_d0

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v11

    shr-int/lit8 v14, v11, 0x4

    and-int/lit8 v14, v14, 0xf

    iput v14, v2, Lo5/a;->d:I

    const/4 v15, 0x2

    if-ne v14, v15, :cond_8c

    shr-int/lit8 v11, v11, 0x2

    and-int/lit8 v11, v11, 0x3

    sget-object v14, Lo5/a;->e:[I

    aget v11, v14, v11

    new-instance v14, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v14}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v15, "audio/mpeg"

    iput-object v15, v14, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v12, v14, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v11, v14, Lcom/google/android/exoplayer2/Format$b;->y:I

    new-instance v11, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v11, v14}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v4, v11}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iput-boolean v12, v2, Lo5/a;->c:Z

    goto :goto_cd

    :cond_8c
    const/4 v11, 0x7

    if-eq v14, v11, :cond_af

    const/16 v15, 0x8

    if-ne v14, v15, :cond_94

    goto :goto_af

    :cond_94
    const/16 v4, 0xa

    if-ne v14, v4, :cond_99

    goto :goto_cd

    :cond_99
    new-instance v1, Lo5/d$a;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Audio format not supported: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v2, Lo5/a;->d:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lo5/d$a;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_af
    :goto_af
    if-ne v14, v11, :cond_b4

    const-string v11, "audio/g711-alaw"

    goto :goto_b6

    :cond_b4
    const-string v11, "audio/g711-mlaw"

    :goto_b6
    new-instance v14, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v14}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v11, v14, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v12, v14, Lcom/google/android/exoplayer2/Format$b;->x:I

    const/16 v11, 0x1f40

    iput v11, v14, Lcom/google/android/exoplayer2/Format$b;->y:I

    new-instance v11, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v11, v14}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v4, v11}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iput-boolean v12, v2, Lo5/a;->c:Z

    :goto_cd
    iput-boolean v12, v2, Lo5/a;->b:Z

    goto :goto_d3

    :cond_d0
    invoke-virtual {v3, v12}, Ld7/x;->B(I)V

    :goto_d3
    iget-object v4, v2, Lo5/d;->a:Ll5/w;

    iget v11, v2, Lo5/a;->d:I

    const/4 v12, 0x2

    const/4 v14, 0x1

    if-ne v11, v12, :cond_f2

    invoke-virtual {v3}, Ld7/x;->a()I

    move-result v11

    invoke-interface {v4, v11, v3}, Ll5/w;->a(ILd7/x;)V

    iget-object v2, v2, Lo5/d;->a:Ll5/w;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v19, 0x1

    move-object/from16 v16, v2

    move/from16 v20, v11

    invoke-interface/range {v16 .. v22}, Ll5/w;->d(JIIILl5/w$a;)V

    goto :goto_154

    :cond_f2
    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v11

    const/4 v12, 0x0

    if-nez v11, :cond_136

    iget-boolean v15, v2, Lo5/a;->c:Z

    if-nez v15, :cond_136

    invoke-virtual {v3}, Ld7/x;->a()I

    move-result v11

    new-array v15, v11, [B

    invoke-virtual {v3, v12, v15, v11}, Ld7/x;->c(I[BI)V

    new-instance v3, Ld7/w;

    invoke-direct {v3, v15, v11}, Ld7/w;-><init>([BI)V

    invoke-static {v3, v12}, Le5/a;->d(Ld7/w;Z)Le5/a$a;

    move-result-object v3

    new-instance v11, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v11}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v12, "audio/mp4a-latm"

    iput-object v12, v11, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget-object v12, v3, Le5/a$a;->c:Ljava/lang/String;

    iput-object v12, v11, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iget v12, v3, Le5/a$a;->b:I

    iput v12, v11, Lcom/google/android/exoplayer2/Format$b;->x:I

    iget v3, v3, Le5/a$a;->a:I

    iput v3, v11, Lcom/google/android/exoplayer2/Format$b;->y:I

    invoke-static {v15}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v11, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v11}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v4, v3}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iput-boolean v14, v2, Lo5/a;->c:Z

    :cond_134
    const/4 v14, 0x0

    goto :goto_154

    :cond_136
    iget v12, v2, Lo5/a;->d:I

    const/16 v15, 0xa

    if-ne v12, v15, :cond_13e

    if-ne v11, v14, :cond_134

    :cond_13e
    invoke-virtual {v3}, Ld7/x;->a()I

    move-result v11

    invoke-interface {v4, v11, v3}, Ll5/w;->a(ILd7/x;)V

    iget-object v2, v2, Lo5/d;->a:Ll5/w;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v19, 0x1

    move-object/from16 v16, v2

    move/from16 v20, v11

    invoke-interface/range {v16 .. v22}, Ll5/w;->d(JIIILl5/w$a;)V

    :goto_154
    move-wide/from16 v19, v9

    const/16 p2, 0x0

    :goto_158
    const/4 v2, 0x1

    goto/16 :goto_367

    :cond_15b
    if-ne v2, v3, :cond_282

    iget-object v3, v0, Lo5/b;->p:Lo5/e;

    if-eqz v3, :cond_282

    iget-boolean v2, v0, Lo5/b;->n:Z

    if-nez v2, :cond_171

    iget-object v2, v0, Lo5/b;->f:Ll5/j;

    new-instance v3, Ll5/u$b;

    invoke-direct {v3, v9, v10}, Ll5/u$b;-><init>(J)V

    invoke-interface {v2, v3}, Ll5/j;->a(Ll5/u;)V

    iput-boolean v7, v0, Lo5/b;->n:Z

    :cond_171
    iget-object v2, v0, Lo5/b;->p:Lo5/e;

    invoke-virtual/range {p0 .. p1}, Lo5/b;->a(Ll5/i;)Ld7/x;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v4

    shr-int/lit8 v11, v4, 0x4

    and-int/lit8 v11, v11, 0xf

    and-int/lit8 v4, v4, 0xf

    const/4 v12, 0x7

    if-ne v4, v12, :cond_276

    iput v11, v2, Lo5/e;->g:I

    const/4 v4, 0x5

    if-eq v11, v4, :cond_18e

    const/4 v4, 0x1

    goto :goto_18f

    :cond_18e
    const/4 v4, 0x0

    :goto_18f
    if-eqz v4, :cond_26f

    iget-object v4, v2, Lo5/e;->b:Ld7/x;

    iget-object v11, v2, Lo5/d;->a:Ll5/w;

    iget-object v12, v2, Lo5/e;->c:Ld7/x;

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v14

    iget-object v15, v3, Ld7/x;->a:[B

    move-wide/from16 v19, v9

    iget v9, v3, Ld7/x;->b:I

    add-int/lit8 v10, v9, 0x1

    iput v10, v3, Ld7/x;->b:I

    const/16 p2, 0x0

    aget-byte v8, v15, v9

    and-int/lit16 v8, v8, 0xff

    shl-int/lit8 v8, v8, 0x18

    shr-int/lit8 v8, v8, 0x8

    add-int/lit8 v5, v9, 0x2

    iput v5, v3, Ld7/x;->b:I

    aget-byte v10, v15, v10

    and-int/lit16 v10, v10, 0xff

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v8, v10

    add-int/lit8 v9, v9, 0x3

    iput v9, v3, Ld7/x;->b:I

    aget-byte v5, v15, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v5, v8

    int-to-long v8, v5

    const-wide/16 v21, 0x3e8

    mul-long v8, v8, v21

    add-long v22, v8, v17

    const/4 v5, 0x0

    const/4 v8, 0x1

    if-nez v14, :cond_214

    iget-boolean v9, v2, Lo5/e;->e:Z

    if-nez v9, :cond_214

    new-instance v4, Ld7/x;

    invoke-virtual {v3}, Ld7/x;->a()I

    move-result v9

    new-array v9, v9, [B

    invoke-direct {v4, v9}, Ld7/x;-><init>([B)V

    invoke-virtual {v3}, Ld7/x;->a()I

    move-result v10

    invoke-virtual {v3, v5, v9, v10}, Ld7/x;->c(I[BI)V

    invoke-static {v4}, Le7/a;->a(Ld7/x;)Le7/a;

    move-result-object v3

    iget v4, v3, Le7/a;->b:I

    iput v4, v2, Lo5/e;->d:I

    new-instance v4, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v4}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    const-string v9, "video/avc"

    iput-object v9, v4, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget-object v9, v3, Le7/a;->f:Ljava/lang/String;

    iput-object v9, v4, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iget v9, v3, Le7/a;->c:I

    iput v9, v4, Lcom/google/android/exoplayer2/Format$b;->p:I

    iget v9, v3, Le7/a;->d:I

    iput v9, v4, Lcom/google/android/exoplayer2/Format$b;->q:I

    iget v9, v3, Le7/a;->e:F

    iput v9, v4, Lcom/google/android/exoplayer2/Format$b;->t:F

    iget-object v3, v3, Le7/a;->a:Ljava/util/ArrayList;

    iput-object v3, v4, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v4}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v11, v3}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iput-boolean v8, v2, Lo5/e;->e:Z

    goto :goto_26a

    :cond_214
    if-ne v14, v8, :cond_26a

    iget-boolean v9, v2, Lo5/e;->e:Z

    if-eqz v9, :cond_26a

    iget v9, v2, Lo5/e;->g:I

    if-ne v9, v8, :cond_221

    const/16 v24, 0x1

    goto :goto_223

    :cond_221
    const/16 v24, 0x0

    :goto_223
    iget-boolean v9, v2, Lo5/e;->f:Z

    if-nez v9, :cond_22a

    if-nez v24, :cond_22a

    goto :goto_26a

    :cond_22a
    iget-object v9, v12, Ld7/x;->a:[B

    aput-byte v5, v9, v5

    aput-byte v5, v9, v8

    const/4 v10, 0x2

    aput-byte v5, v9, v10

    iget v9, v2, Lo5/e;->d:I

    const/4 v10, 0x4

    rsub-int/lit8 v9, v9, 0x4

    const/16 v25, 0x0

    :goto_23a
    invoke-virtual {v3}, Ld7/x;->a()I

    move-result v14

    if-lez v14, :cond_25c

    iget-object v14, v12, Ld7/x;->a:[B

    iget v15, v2, Lo5/e;->d:I

    invoke-virtual {v3, v9, v14, v15}, Ld7/x;->c(I[BI)V

    invoke-virtual {v12, v5}, Ld7/x;->A(I)V

    invoke-virtual {v12}, Ld7/x;->t()I

    move-result v14

    invoke-virtual {v4, v5}, Ld7/x;->A(I)V

    invoke-interface {v11, v10, v4}, Ll5/w;->a(ILd7/x;)V

    add-int/lit8 v25, v25, 0x4

    invoke-interface {v11, v14, v3}, Ll5/w;->a(ILd7/x;)V

    add-int v25, v25, v14

    goto :goto_23a

    :cond_25c
    iget-object v3, v2, Lo5/d;->a:Ll5/w;

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v21, v3

    invoke-interface/range {v21 .. v27}, Ll5/w;->d(JIIILl5/w$a;)V

    iput-boolean v8, v2, Lo5/e;->f:Z

    const/4 v5, 0x1

    :cond_26a
    :goto_26a
    if-eqz v5, :cond_273

    const/4 v14, 0x1

    goto/16 :goto_158

    :cond_26f
    move-wide/from16 v19, v9

    const/16 p2, 0x0

    :cond_273
    const/4 v14, 0x0

    goto/16 :goto_158

    :cond_276
    new-instance v1, Lo5/d$a;

    const-string v2, "Video format not supported: "

    invoke-static {v4, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lo5/d$a;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_282
    move-wide/from16 v19, v9

    const/16 p2, 0x0

    const/16 v3, 0x12

    if-ne v2, v3, :cond_360

    iget-boolean v2, v0, Lo5/b;->n:Z

    if-nez v2, :cond_360

    invoke-virtual/range {p0 .. p1}, Lo5/b;->a(Ll5/i;)Ld7/x;

    move-result-object v2

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ld7/x;->q()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_2a1

    goto/16 :goto_347

    :cond_2a1
    invoke-static {v2}, Lo5/c;->c(Ld7/x;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "onMetaData"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2af

    goto/16 :goto_347

    :cond_2af
    invoke-virtual {v2}, Ld7/x;->q()I

    move-result v3

    const/16 v4, 0x8

    if-eq v3, v4, :cond_2b9

    goto/16 :goto_347

    :cond_2b9
    invoke-static {v2}, Lo5/c;->b(Ld7/x;)Ljava/util/HashMap;

    move-result-object v2

    const-string v3, "duration"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Ljava/lang/Double;

    const-wide v8, 0x412e848000000000L    # 1000000.0

    if-eqz v4, :cond_2dd

    check-cast v3, Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    const-wide/16 v10, 0x0

    cmpl-double v5, v3, v10

    if-lez v5, :cond_2dd

    mul-double v3, v3, v8

    double-to-long v3, v3

    iput-wide v3, v13, Lo5/c;->b:J

    :cond_2dd
    const-string v3, "keyframes"

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Ljava/util/Map;

    if-eqz v3, :cond_347

    check-cast v2, Ljava/util/Map;

    const-string v3, "filepositions"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "times"

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v3, Ljava/util/List;

    if-eqz v4, :cond_347

    instance-of v4, v2, Ljava/util/List;

    if-eqz v4, :cond_347

    check-cast v3, Ljava/util/List;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    new-array v5, v4, [J

    iput-object v5, v13, Lo5/c;->c:[J

    new-array v5, v4, [J

    iput-object v5, v13, Lo5/c;->d:[J

    const/4 v5, 0x0

    const/4 v10, 0x0

    :goto_30f
    if-ge v10, v4, :cond_347

    invoke-interface {v3, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    instance-of v14, v12, Ljava/lang/Double;

    if-eqz v14, :cond_33f

    instance-of v14, v11, Ljava/lang/Double;

    if-eqz v14, :cond_33f

    iget-object v14, v13, Lo5/c;->c:[J

    check-cast v12, Ljava/lang/Double;

    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v17

    move-wide/from16 v21, v8

    mul-double v8, v17, v21

    double-to-long v8, v8

    aput-wide v8, v14, v10

    iget-object v8, v13, Lo5/c;->d:[J

    check-cast v11, Ljava/lang/Double;

    invoke-virtual {v11}, Ljava/lang/Double;->longValue()J

    move-result-wide v11

    aput-wide v11, v8, v10

    add-int/lit8 v10, v10, 0x1

    move-wide/from16 v8, v21

    goto :goto_30f

    :cond_33f
    new-array v2, v5, [J

    iput-object v2, v13, Lo5/c;->c:[J

    new-array v2, v5, [J

    iput-object v2, v13, Lo5/c;->d:[J

    :cond_347
    :goto_347
    iget-wide v2, v13, Lo5/c;->b:J

    cmp-long v4, v2, v19

    if-eqz v4, :cond_35d

    iget-object v4, v0, Lo5/b;->f:Ll5/j;

    new-instance v5, Ll5/s;

    iget-object v8, v13, Lo5/c;->d:[J

    iget-object v9, v13, Lo5/c;->c:[J

    invoke-direct {v5, v2, v3, v8, v9}, Ll5/s;-><init>(J[J[J)V

    invoke-interface {v4, v5}, Ll5/j;->a(Ll5/u;)V

    iput-boolean v7, v0, Lo5/b;->n:Z

    :cond_35d
    const/4 v2, 0x1

    :goto_35e
    const/4 v14, 0x0

    goto :goto_367

    :cond_360
    iget v2, v0, Lo5/b;->l:I

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    const/4 v2, 0x0

    goto :goto_35e

    :goto_367
    iget-boolean v3, v0, Lo5/b;->h:Z

    if-nez v3, :cond_37d

    if-eqz v14, :cond_37d

    iput-boolean v7, v0, Lo5/b;->h:Z

    iget-wide v3, v13, Lo5/c;->b:J

    cmp-long v5, v3, v19

    if-nez v5, :cond_379

    iget-wide v3, v0, Lo5/b;->m:J

    neg-long v11, v3

    goto :goto_37b

    :cond_379
    const-wide/16 v11, 0x0

    :goto_37b
    iput-wide v11, v0, Lo5/b;->i:J

    :cond_37d
    iput v6, v0, Lo5/b;->j:I

    const/4 v3, 0x2

    iput v3, v0, Lo5/b;->g:I

    if-eqz v2, :cond_9

    return p2

    :cond_385
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_38b
    const/16 p2, 0x0

    iget-object v2, v0, Lo5/b;->c:Ld7/x;

    iget-object v3, v2, Ld7/x;->a:[B

    const/16 v4, 0xb

    const/4 v5, 0x0

    invoke-interface {v1, v3, v5, v4, v7}, Ll5/i;->e([BIIZ)Z

    move-result v3

    if-nez v3, :cond_39b

    goto :goto_3df

    :cond_39b
    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->q()I

    move-result v3

    iput v3, v0, Lo5/b;->k:I

    invoke-virtual {v2}, Ld7/x;->s()I

    move-result v3

    iput v3, v0, Lo5/b;->l:I

    invoke-virtual {v2}, Ld7/x;->s()I

    move-result v3

    int-to-long v3, v3

    iput-wide v3, v0, Lo5/b;->m:J

    invoke-virtual {v2}, Ld7/x;->q()I

    move-result v3

    shl-int/lit8 v3, v3, 0x18

    int-to-long v3, v3

    iget-wide v7, v0, Lo5/b;->m:J

    or-long/2addr v3, v7

    const-wide/16 v7, 0x3e8

    mul-long v3, v3, v7

    iput-wide v3, v0, Lo5/b;->m:J

    invoke-virtual {v2, v9}, Ld7/x;->B(I)V

    iput v6, v0, Lo5/b;->g:I

    goto/16 :goto_9

    :cond_3c8
    iget v2, v0, Lo5/b;->j:I

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    const/4 v5, 0x0

    iput v5, v0, Lo5/b;->j:I

    iput v9, v0, Lo5/b;->g:I

    goto/16 :goto_9

    :cond_3d4
    const/4 v5, 0x0

    iget-object v2, v0, Lo5/b;->b:Ld7/x;

    iget-object v8, v2, Ld7/x;->a:[B

    invoke-interface {v1, v8, v5, v3, v7}, Ll5/i;->e([BIIZ)Z

    move-result v8

    if-nez v8, :cond_3e1

    :goto_3df
    const/4 v1, -0x1

    return v1

    :cond_3e1
    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    invoke-virtual {v2, v6}, Ld7/x;->B(I)V

    invoke-virtual {v2}, Ld7/x;->q()I

    move-result v6

    and-int/lit8 v8, v6, 0x4

    if-eqz v8, :cond_3f1

    const/4 v8, 0x1

    goto :goto_3f2

    :cond_3f1
    const/4 v8, 0x0

    :goto_3f2
    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_3f7

    const/4 v5, 0x1

    :cond_3f7
    if-eqz v8, :cond_40a

    iget-object v6, v0, Lo5/b;->o:Lo5/a;

    if-nez v6, :cond_40a

    new-instance v6, Lo5/a;

    iget-object v8, v0, Lo5/b;->f:Ll5/j;

    invoke-interface {v8, v4, v7}, Ll5/j;->b(II)Ll5/w;

    move-result-object v4

    invoke-direct {v6, v4}, Lo5/d;-><init>(Ll5/w;)V

    iput-object v6, v0, Lo5/b;->o:Lo5/a;

    :cond_40a
    if-eqz v5, :cond_41e

    iget-object v4, v0, Lo5/b;->p:Lo5/e;

    if-nez v4, :cond_41e

    new-instance v4, Lo5/e;

    iget-object v5, v0, Lo5/b;->f:Ll5/j;

    const/4 v6, 0x2

    invoke-interface {v5, v3, v6}, Ll5/j;->b(II)Ll5/w;

    move-result-object v3

    invoke-direct {v4, v3}, Lo5/e;-><init>(Ll5/w;)V

    iput-object v4, v0, Lo5/b;->p:Lo5/e;

    :cond_41e
    iget-object v3, v0, Lo5/b;->f:Ll5/j;

    invoke-interface {v3}, Ll5/j;->e()V

    invoke-virtual {v2}, Ld7/x;->d()I

    move-result v2

    add-int/lit8 v2, v2, -0x5

    iput v2, v0, Lo5/b;->j:I

    const/4 v3, 0x2

    iput v3, v0, Lo5/b;->g:I

    goto/16 :goto_9
.end method

.method public final release()V
    .registers 1

    return-void
.end method
