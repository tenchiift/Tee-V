###### Class v5.p (v5.p)
.class public final Lv5/p;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ld7/x;

.field public final c:Ld7/w;

.field public d:Ll5/w;

.field public e:Ljava/lang/String;

.field public f:Lcom/google/android/exoplayer2/Format;

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:J

.field public l:Z

.field public m:I

.field public n:I

.field public o:I

.field public p:Z

.field public q:J

.field public r:I

.field public s:J

.field public t:I

.field public u:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/p;->a:Ljava/lang/String;

    new-instance p1, Ld7/x;

    const/16 v0, 0x400

    invoke-direct {p1, v0}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lv5/p;->b:Ld7/x;

    new-instance v0, Ld7/w;

    iget-object p1, p1, Ld7/x;->a:[B

    array-length v1, p1

    invoke-direct {v0, p1, v1}, Ld7/w;-><init>([BI)V

    iput-object v0, p0, Lv5/p;->c:Ld7/w;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/p;->k:J

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lv5/p;->g:I

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Lv5/p;->k:J

    iput-boolean v0, p0, Lv5/p;->l:Z

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lv5/p;->d:Ll5/w;

    invoke-static {v1}, Ld7/a;->e(Ljava/lang/Object;)V

    :cond_7
    :goto_7
    invoke-virtual/range {p1 .. p1}, Ld7/x;->a()I

    move-result v1

    if-lez v1, :cond_260

    iget v1, v0, Lv5/p;->g:I

    const/16 v2, 0x56

    const/4 v3, 0x1

    if-eqz v1, :cond_254

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eq v1, v3, :cond_23b

    iget-object v2, v0, Lv5/p;->b:Ld7/x;

    const/16 v6, 0x8

    const/4 v7, 0x3

    iget-object v8, v0, Lv5/p;->c:Ld7/w;

    if-eq v1, v4, :cond_218

    if-ne v1, v7, :cond_212

    invoke-virtual/range {p1 .. p1}, Ld7/x;->a()I

    move-result v1

    iget v9, v0, Lv5/p;->i:I

    iget v10, v0, Lv5/p;->h:I

    sub-int/2addr v9, v10

    invoke-static {v1, v9}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v9, v8, Ld7/w;->a:[B

    iget v10, v0, Lv5/p;->h:I

    move-object/from16 v11, p1

    invoke-virtual {v11, v10, v9, v1}, Ld7/x;->c(I[BI)V

    iget v9, v0, Lv5/p;->h:I

    add-int/2addr v9, v1

    iput v9, v0, Lv5/p;->h:I

    iget v1, v0, Lv5/p;->i:I

    if-ne v9, v1, :cond_7

    invoke-virtual {v8, v5}, Ld7/w;->j(I)V

    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v1

    const/4 v9, 0x0

    if-nez v1, :cond_192

    iput-boolean v3, v0, Lv5/p;->l:Z

    invoke-virtual {v8, v3}, Ld7/w;->f(I)I

    move-result v1

    if-ne v1, v3, :cond_59

    invoke-virtual {v8, v3}, Ld7/w;->f(I)I

    move-result v10

    goto :goto_5a

    :cond_59
    const/4 v10, 0x0

    :goto_5a
    iput v10, v0, Lv5/p;->m:I

    if-nez v10, :cond_18d

    if-ne v1, v3, :cond_6a

    invoke-virtual {v8, v4}, Ld7/w;->f(I)I

    move-result v10

    add-int/2addr v10, v3

    mul-int/lit8 v10, v10, 0x8

    invoke-virtual {v8, v10}, Ld7/w;->f(I)I

    :cond_6a
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v10

    if-eqz v10, :cond_188

    const/4 v10, 0x6

    invoke-virtual {v8, v10}, Ld7/w;->f(I)I

    move-result v12

    iput v12, v0, Lv5/p;->n:I

    const/4 v12, 0x4

    invoke-virtual {v8, v12}, Ld7/w;->f(I)I

    move-result v13

    invoke-virtual {v8, v7}, Ld7/w;->f(I)I

    move-result v14

    if-nez v13, :cond_183

    if-nez v14, :cond_183

    if-nez v1, :cond_f3

    iget v13, v8, Ld7/w;->b:I

    mul-int/lit8 v13, v13, 0x8

    iget v14, v8, Ld7/w;->c:I

    add-int/2addr v13, v14

    invoke-virtual {v8}, Ld7/w;->b()I

    move-result v14

    invoke-static {v8, v3}, Le5/a;->d(Ld7/w;Z)Le5/a$a;

    move-result-object v15

    iget-object v5, v15, Le5/a$a;->c:Ljava/lang/String;

    iput-object v5, v0, Lv5/p;->u:Ljava/lang/String;

    iget v5, v15, Le5/a$a;->a:I

    iput v5, v0, Lv5/p;->r:I

    iget v5, v15, Le5/a$a;->b:I

    iput v5, v0, Lv5/p;->t:I

    invoke-virtual {v8}, Ld7/w;->b()I

    move-result v5

    sub-int/2addr v14, v5

    invoke-virtual {v8, v13}, Ld7/w;->j(I)V

    add-int/lit8 v5, v14, 0x7

    div-int/2addr v5, v6

    new-array v5, v5, [B

    invoke-virtual {v8, v14, v5}, Ld7/w;->g(I[B)V

    new-instance v13, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v13}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iget-object v14, v0, Lv5/p;->e:Ljava/lang/String;

    iput-object v14, v13, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v14, "audio/mp4a-latm"

    iput-object v14, v13, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget-object v14, v0, Lv5/p;->u:Ljava/lang/String;

    iput-object v14, v13, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iget v14, v0, Lv5/p;->t:I

    iput v14, v13, Lcom/google/android/exoplayer2/Format$b;->x:I

    iget v14, v0, Lv5/p;->r:I

    iput v14, v13, Lcom/google/android/exoplayer2/Format$b;->y:I

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    iput-object v5, v13, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    iget-object v5, v0, Lv5/p;->a:Ljava/lang/String;

    iput-object v5, v13, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v5, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v5, v13}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget-object v13, v0, Lv5/p;->f:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v5, v13}, Lcom/google/android/exoplayer2/Format;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_11d

    iput-object v5, v0, Lv5/p;->f:Lcom/google/android/exoplayer2/Format;

    iget v13, v5, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v13, v13

    const-wide/32 v16, 0x3d090000

    div-long v13, v16, v13

    iput-wide v13, v0, Lv5/p;->s:J

    iget-object v13, v0, Lv5/p;->d:Ll5/w;

    invoke-interface {v13, v5}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    goto :goto_11d

    :cond_f3
    invoke-virtual {v8, v4}, Ld7/w;->f(I)I

    move-result v5

    add-int/2addr v5, v3

    mul-int/lit8 v5, v5, 0x8

    invoke-virtual {v8, v5}, Ld7/w;->f(I)I

    move-result v5

    int-to-long v13, v5

    long-to-int v5, v13

    invoke-virtual {v8}, Ld7/w;->b()I

    move-result v13

    invoke-static {v8, v3}, Le5/a;->d(Ld7/w;Z)Le5/a$a;

    move-result-object v14

    iget-object v15, v14, Le5/a$a;->c:Ljava/lang/String;

    iput-object v15, v0, Lv5/p;->u:Ljava/lang/String;

    iget v15, v14, Le5/a$a;->a:I

    iput v15, v0, Lv5/p;->r:I

    iget v14, v14, Le5/a$a;->b:I

    iput v14, v0, Lv5/p;->t:I

    invoke-virtual {v8}, Ld7/w;->b()I

    move-result v14

    sub-int/2addr v13, v14

    sub-int/2addr v5, v13

    invoke-virtual {v8, v5}, Ld7/w;->l(I)V

    :cond_11d
    :goto_11d
    invoke-virtual {v8, v7}, Ld7/w;->f(I)I

    move-result v5

    iput v5, v0, Lv5/p;->o:I

    if-eqz v5, :cond_148

    if-eq v5, v3, :cond_142

    if-eq v5, v7, :cond_13e

    if-eq v5, v12, :cond_13e

    const/4 v7, 0x5

    if-eq v5, v7, :cond_13e

    if-eq v5, v10, :cond_13a

    const/4 v7, 0x7

    if-ne v5, v7, :cond_134

    goto :goto_13a

    :cond_134
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_13a
    :goto_13a
    invoke-virtual {v8, v3}, Ld7/w;->l(I)V

    goto :goto_14b

    :cond_13e
    invoke-virtual {v8, v10}, Ld7/w;->l(I)V

    goto :goto_14b

    :cond_142
    const/16 v5, 0x9

    invoke-virtual {v8, v5}, Ld7/w;->l(I)V

    goto :goto_14b

    :cond_148
    invoke-virtual {v8, v6}, Ld7/w;->l(I)V

    :goto_14b
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v5

    iput-boolean v5, v0, Lv5/p;->p:Z

    const-wide/16 v12, 0x0

    iput-wide v12, v0, Lv5/p;->q:J

    if-eqz v5, :cond_179

    if-ne v1, v3, :cond_168

    invoke-virtual {v8, v4}, Ld7/w;->f(I)I

    move-result v1

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x8

    invoke-virtual {v8, v1}, Ld7/w;->f(I)I

    move-result v1

    int-to-long v3, v1

    iput-wide v3, v0, Lv5/p;->q:J

    goto :goto_179

    :cond_168
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v1

    iget-wide v3, v0, Lv5/p;->q:J

    shl-long/2addr v3, v6

    invoke-virtual {v8, v6}, Ld7/w;->f(I)I

    move-result v5

    int-to-long v12, v5

    add-long/2addr v3, v12

    iput-wide v3, v0, Lv5/p;->q:J

    if-nez v1, :cond_168

    :cond_179
    :goto_179
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v1

    if-eqz v1, :cond_197

    invoke-virtual {v8, v6}, Ld7/w;->l(I)V

    goto :goto_197

    :cond_183
    invoke-static {v9, v9}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_188
    invoke-static {v9, v9}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_18d
    invoke-static {v9, v9}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_192
    iget-boolean v1, v0, Lv5/p;->l:Z

    if-nez v1, :cond_197

    goto :goto_1fb

    :cond_197
    :goto_197
    iget v1, v0, Lv5/p;->m:I

    if-nez v1, :cond_20d

    iget v1, v0, Lv5/p;->n:I

    if-nez v1, :cond_208

    iget v1, v0, Lv5/p;->o:I

    if-nez v1, :cond_203

    const/4 v1, 0x0

    :goto_1a4
    invoke-virtual {v8, v6}, Ld7/w;->f(I)I

    move-result v3

    add-int/2addr v1, v3

    const/16 v4, 0xff

    if-eq v3, v4, :cond_200

    iget v3, v8, Ld7/w;->b:I

    mul-int/lit8 v3, v3, 0x8

    iget v4, v8, Ld7/w;->c:I

    add-int/2addr v3, v4

    and-int/lit8 v4, v3, 0x7

    if-nez v4, :cond_1be

    shr-int/lit8 v3, v3, 0x3

    invoke-virtual {v2, v3}, Ld7/x;->A(I)V

    goto :goto_1c9

    :cond_1be
    iget-object v3, v2, Ld7/x;->a:[B

    mul-int/lit8 v4, v1, 0x8

    invoke-virtual {v8, v4, v3}, Ld7/w;->g(I[B)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ld7/x;->A(I)V

    :goto_1c9
    iget-object v3, v0, Lv5/p;->d:Ll5/w;

    invoke-interface {v3, v1, v2}, Ll5/w;->a(ILd7/x;)V

    iget-wide v2, v0, Lv5/p;->k:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1f1

    iget-object v4, v0, Lv5/p;->d:Ll5/w;

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v19, 0x1

    move/from16 v20, v1

    move-wide/from16 v17, v2

    move-object/from16 v16, v4

    invoke-interface/range {v16 .. v22}, Ll5/w;->d(JIIILl5/w$a;)V

    iget-wide v1, v0, Lv5/p;->k:J

    iget-wide v3, v0, Lv5/p;->s:J

    add-long/2addr v1, v3

    iput-wide v1, v0, Lv5/p;->k:J

    :cond_1f1
    iget-boolean v1, v0, Lv5/p;->p:Z

    if-eqz v1, :cond_1fb

    iget-wide v1, v0, Lv5/p;->q:J

    long-to-int v2, v1

    invoke-virtual {v8, v2}, Ld7/w;->l(I)V

    :cond_1fb
    :goto_1fb
    const/4 v3, 0x0

    iput v3, v0, Lv5/p;->g:I

    goto/16 :goto_7

    :cond_200
    move/from16 v20, v1

    goto :goto_1a4

    :cond_203
    invoke-static {v9, v9}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_208
    invoke-static {v9, v9}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_20d
    invoke-static {v9, v9}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_212
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_218
    move-object/from16 v11, p1

    iget v1, v0, Lv5/p;->j:I

    and-int/lit16 v1, v1, -0xe1

    shl-int/2addr v1, v6

    invoke-virtual {v11}, Ld7/x;->q()I

    move-result v3

    or-int/2addr v1, v3

    iput v1, v0, Lv5/p;->i:I

    iget-object v3, v2, Ld7/x;->a:[B

    array-length v3, v3

    if-le v1, v3, :cond_234

    invoke-virtual {v2, v1}, Ld7/x;->x(I)V

    iget-object v1, v2, Ld7/x;->a:[B

    array-length v2, v1

    invoke-virtual {v8, v2, v1}, Ld7/w;->i(I[B)V

    :cond_234
    const/4 v3, 0x0

    iput v3, v0, Lv5/p;->h:I

    iput v7, v0, Lv5/p;->g:I

    goto/16 :goto_7

    :cond_23b
    move-object/from16 v11, p1

    invoke-virtual {v11}, Ld7/x;->q()I

    move-result v1

    and-int/lit16 v3, v1, 0xe0

    const/16 v5, 0xe0

    if-ne v3, v5, :cond_24d

    iput v1, v0, Lv5/p;->j:I

    iput v4, v0, Lv5/p;->g:I

    goto/16 :goto_7

    :cond_24d
    if-eq v1, v2, :cond_7

    const/4 v3, 0x0

    iput v3, v0, Lv5/p;->g:I

    goto/16 :goto_7

    :cond_254
    move-object/from16 v11, p1

    invoke-virtual {v11}, Ld7/x;->q()I

    move-result v1

    if-ne v1, v2, :cond_7

    iput v3, v0, Lv5/p;->g:I

    goto/16 :goto_7

    :cond_260
    return-void
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 5

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v0, p2, Lv5/d0$c;->d:I

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lv5/p;->d:Ll5/w;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object p1, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object p1, p0, Lv5/p;->e:Ljava/lang/String;

    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f(IJ)V
    .registers 6

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p2, v0

    if-eqz p1, :cond_b

    iput-wide p2, p0, Lv5/p;->k:J

    :cond_b
    return-void
.end method
