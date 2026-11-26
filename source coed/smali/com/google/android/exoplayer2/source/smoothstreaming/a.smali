###### Class com.google.android.exoplayer2.source.smoothstreaming.a (com.google.android.exoplayer2.source.smoothstreaming.a)
.class public final Lcom/google/android/exoplayer2/source/smoothstreaming/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/source/smoothstreaming/b;


# instance fields
.field public final a:Lc7/y;

.field public final b:I

.field public final c:[Li6/f;

.field public final d:Lc7/i;

.field public e:Lcom/google/android/exoplayer2/trackselection/b;

.field public f:Lq6/a;

.field public g:I

.field public h:Lg6/b;


# direct methods
.method public constructor <init>(Lc7/y;Lq6/a;ILcom/google/android/exoplayer2/trackselection/b;Lc7/i;)V
    .registers 28

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    move-object/from16 v4, p1

    iput-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->a:Lc7/y;

    iput-object v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->f:Lq6/a;

    iput v2, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->b:I

    iput-object v3, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    move-object/from16 v4, p5

    iput-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->d:Lc7/i;

    iget-object v4, v1, Lq6/a;->f:[Lq6/a$b;

    aget-object v2, v4, v2

    invoke-interface {v3}, Lb7/f;->length()I

    move-result v4

    new-array v4, v4, [Li6/f;

    iput-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->c:[Li6/f;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_27
    iget-object v6, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->c:[Li6/f;

    array-length v6, v6

    if-ge v5, v6, :cond_7f

    invoke-interface {v3, v5}, Lb7/f;->e(I)I

    move-result v8

    iget-object v6, v2, Lq6/a$b;->j:[Lcom/google/android/exoplayer2/Format;

    aget-object v6, v6, v8

    iget-object v7, v6, Lcom/google/android/exoplayer2/Format;->o:Lcom/google/android/exoplayer2/drm/DrmInitData;

    if-eqz v7, :cond_42

    iget-object v7, v1, Lq6/a;->e:Lq6/a$a;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v7, Lq6/a$a;->c:[Ls5/k;

    :goto_3f
    move-object/from16 v18, v7

    goto :goto_44

    :cond_42
    const/4 v7, 0x0

    goto :goto_3f

    :goto_44
    iget v9, v2, Lq6/a$b;->a:I

    const/4 v7, 0x2

    if-ne v9, v7, :cond_4d

    const/4 v7, 0x4

    const/16 v19, 0x4

    goto :goto_4f

    :cond_4d
    const/16 v19, 0x0

    :goto_4f
    new-instance v13, Ls5/j;

    iget-wide v10, v2, Lq6/a$b;->c:J

    iget-wide v14, v1, Lq6/a;->g:J

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object v7, v13

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    const/16 v17, 0x0

    move-object/from16 v16, v6

    invoke-direct/range {v7 .. v21}, Ls5/j;-><init>(IIJJJLcom/google/android/exoplayer2/Format;I[Ls5/k;I[J[J)V

    new-instance v10, Ls5/d;

    sget-object v14, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v15, 0x0

    const/4 v11, 0x3

    const/4 v12, 0x0

    move-object v13, v7

    invoke-direct/range {v10 .. v15}, Ls5/d;-><init>(ILd7/g0;Ls5/j;Ljava/util/List;Lcom/google/android/exoplayer2/source/dash/d$c;)V

    iget-object v7, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->c:[Li6/f;

    new-instance v8, Li6/d;

    iget v9, v2, Lq6/a$b;->a:I

    invoke-direct {v8, v10, v9, v6}, Li6/d;-><init>(Ll5/h;ILcom/google/android/exoplayer2/Format;)V

    aput-object v8, v7, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_27

    :cond_7f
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

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->h:Lg6/b;

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->a:Lc7/y;

    invoke-interface {v0}, Lc7/y;->a()V

    return-void

    :cond_a
    throw v0
.end method

.method public final b(Lcom/google/android/exoplayer2/trackselection/b;)V
    .registers 2

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    return-void
.end method

.method public final c(JLi6/e;Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Li6/e;",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;)Z"
        }
    .end annotation

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->h:Lg6/b;

    const/4 p2, 0x0

    if-eqz p1, :cond_6

    return p2

    :cond_6
    iget-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return p2
.end method

.method public final e(Lq6/a;)V
    .registers 11

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->f:Lq6/a;

    iget-object v0, v0, Lq6/a;->f:[Lq6/a$b;

    iget v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->b:I

    aget-object v0, v0, v1

    iget v2, v0, Lq6/a$b;->k:I

    iget-object v3, v0, Lq6/a$b;->o:[J

    iget-object v4, p1, Lq6/a;->f:[Lq6/a$b;

    aget-object v1, v4, v1

    if-eqz v2, :cond_3a

    iget v4, v1, Lq6/a$b;->k:I

    if-nez v4, :cond_17

    goto :goto_3a

    :cond_17
    add-int/lit8 v4, v2, -0x1

    aget-wide v5, v3, v4

    invoke-virtual {v0, v4}, Lq6/a$b;->b(I)J

    move-result-wide v7

    add-long/2addr v7, v5

    const/4 v0, 0x0

    iget-object v1, v1, Lq6/a$b;->o:[J

    aget-wide v0, v1, v0

    cmp-long v4, v7, v0

    if-gtz v4, :cond_2f

    iget v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->g:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->g:I

    goto :goto_3f

    :cond_2f
    iget v2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->g:I

    const/4 v4, 0x1

    invoke-static {v3, v0, v1, v4}, Ld7/j0;->f([JJZ)I

    move-result v0

    add-int/2addr v0, v2

    iput v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->g:I

    goto :goto_3f

    :cond_3a
    :goto_3a
    iget v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->g:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->g:I

    :goto_3f
    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->f:Lq6/a;

    return-void
.end method

.method public final f(JLc5/m1;)J
    .registers 15

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->f:Lq6/a;

    iget-object v0, v0, Lq6/a;->f:[Lq6/a$b;

    iget v1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->b:I

    aget-object v0, v0, v1

    iget-object v1, v0, Lq6/a$b;->o:[J

    const/4 v2, 0x1

    invoke-static {v1, p1, p2, v2}, Ld7/j0;->f([JJZ)I

    move-result v1

    iget-object v3, v0, Lq6/a$b;->o:[J

    aget-wide v7, v3, v1

    cmp-long v4, v7, p1

    if-gez v4, :cond_23

    iget v0, v0, Lq6/a$b;->k:I

    sub-int/2addr v0, v2

    if-ge v1, v0, :cond_23

    add-int/2addr v1, v2

    aget-wide v0, v3, v1

    move-wide v9, v0

    :goto_20
    move-wide v5, p1

    move-object v4, p3

    goto :goto_25

    :cond_23
    move-wide v9, v7

    goto :goto_20

    :goto_25
    invoke-virtual/range {v4 .. v10}, Lc5/m1;->a(JJJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final g(Li6/e;ZLc7/w$c;Lc7/w;)Z
    .registers 6

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-static {v0}, Lcom/google/android/exoplayer2/trackselection/d;->a(Lcom/google/android/exoplayer2/trackselection/b;)Lc7/w$a;

    move-result-object v0

    check-cast p4, Lc7/s;

    invoke-virtual {p4, v0, p3}, Lc7/s;->a(Lc7/w$a;Lc7/w$c;)Lc7/w$b;

    move-result-object p3

    if-eqz p2, :cond_27

    if-eqz p3, :cond_27

    iget p2, p3, Lc7/w$b;->a:I

    const/4 p4, 0x2

    if-ne p2, p4, :cond_27

    iget-object p2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    iget-object p1, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-interface {p2, p1}, Lb7/f;->m(Lcom/google/android/exoplayer2/Format;)I

    move-result p1

    iget-wide p3, p3, Lc7/w$b;->b:J

    invoke-interface {p2, p1, p3, p4}, Lcom/google/android/exoplayer2/trackselection/b;->c(IJ)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 p1, 0x1

    return p1

    :cond_27
    const/4 p1, 0x0

    return p1
.end method

.method public final h(Li6/e;)V
    .registers 2

    return-void
.end method

.method public final i(JJLjava/util/List;Li6/g;)V
    .registers 47
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;",
            "Li6/g;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-wide/from16 v1, p3

    move-object/from16 v3, p6

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->h:Lg6/b;

    if-eqz v4, :cond_b

    return-void

    :cond_b
    iget-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->f:Lq6/a;

    iget-object v5, v4, Lq6/a;->f:[Lq6/a$b;

    iget v6, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->b:I

    aget-object v5, v5, v6

    iget v7, v5, Lq6/a$b;->k:I

    iget-object v8, v5, Lq6/a$b;->o:[J

    const/4 v9, 0x1

    if-nez v7, :cond_20

    iget-boolean v1, v4, Lq6/a;->d:Z

    xor-int/2addr v1, v9

    iput-boolean v1, v3, Li6/g;->b:Z

    return-void

    :cond_20
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-static {v8, v1, v2, v9}, Ld7/j0;->f([JJZ)I

    move-result v4

    move-object/from16 v15, p5

    goto :goto_4d

    :cond_2d
    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v9

    move-object/from16 v15, p5

    invoke-interface {v15, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Li6/m;

    invoke-virtual {v4}, Li6/m;->c()J

    move-result-wide v10

    iget v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->g:I

    int-to-long v12, v4

    sub-long/2addr v10, v12

    long-to-int v4, v10

    if-gez v4, :cond_4d

    new-instance v1, Lg6/b;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    iput-object v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->h:Lg6/b;

    return-void

    :cond_4d
    :goto_4d
    iget v7, v5, Lq6/a$b;->k:I

    if-lt v4, v7, :cond_59

    iget-object v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->f:Lq6/a;

    iget-boolean v1, v1, Lq6/a;->d:Z

    xor-int/2addr v1, v9

    iput-boolean v1, v3, Li6/g;->b:Z

    return-void

    :cond_59
    sub-long v11, v1, p1

    iget-object v7, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->f:Lq6/a;

    iget-boolean v10, v7, Lq6/a;->d:Z

    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v10, :cond_69

    move-wide/from16 v13, v17

    goto :goto_7c

    :cond_69
    iget-object v7, v7, Lq6/a;->f:[Lq6/a$b;

    aget-object v6, v7, v6

    iget v7, v6, Lq6/a$b;->k:I

    sub-int/2addr v7, v9

    iget-object v10, v6, Lq6/a$b;->o:[J

    aget-wide v13, v10, v7

    invoke-virtual {v6, v7}, Lq6/a$b;->b(I)J

    move-result-wide v6

    add-long/2addr v6, v13

    sub-long v6, v6, p1

    move-wide v13, v6

    :goto_7c
    iget-object v6, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v6}, Lb7/f;->length()I

    move-result v6

    new-array v7, v6, [Li6/n;

    const/16 v19, 0x0

    const/4 v10, 0x0

    :goto_87
    if-ge v10, v6, :cond_99

    iget-object v9, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v9, v10}, Lb7/f;->e(I)I

    new-instance v9, Lcom/google/android/exoplayer2/source/smoothstreaming/a$b;

    invoke-direct {v9, v5, v4}, Lcom/google/android/exoplayer2/source/smoothstreaming/a$b;-><init>(Lq6/a$b;I)V

    aput-object v9, v7, v10

    add-int/lit8 v10, v10, 0x1

    const/4 v9, 0x1

    goto :goto_87

    :cond_99
    iget-object v10, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    move-object/from16 v16, v7

    invoke-interface/range {v10 .. v16}, Lcom/google/android/exoplayer2/trackselection/b;->j(JJLjava/util/List;[Li6/n;)V

    aget-wide v26, v8, v4

    invoke-virtual {v5, v4}, Lq6/a$b;->b(I)J

    move-result-wide v6

    add-long v28, v6, v26

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_b1

    move-wide/from16 v30, v1

    goto :goto_b3

    :cond_b1
    move-wide/from16 v30, v17

    :goto_b3
    iget v1, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->g:I

    add-int/2addr v1, v4

    iget-object v2, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v2}, Lcom/google/android/exoplayer2/trackselection/b;->a()I

    move-result v2

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->c:[Li6/f;

    aget-object v39, v6, v2

    iget-object v6, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v6, v2}, Lb7/f;->e(I)I

    move-result v2

    iget-object v6, v5, Lq6/a$b;->n:Ljava/util/List;

    iget-object v7, v5, Lq6/a$b;->j:[Lcom/google/android/exoplayer2/Format;

    if-eqz v7, :cond_ce

    const/4 v8, 0x1

    goto :goto_cf

    :cond_ce
    const/4 v8, 0x0

    :goto_cf
    invoke-static {v8}, Ld7/a;->d(Z)V

    if-eqz v6, :cond_d6

    const/4 v8, 0x1

    goto :goto_d7

    :cond_d6
    const/4 v8, 0x0

    :goto_d7
    invoke-static {v8}, Ld7/a;->d(Z)V

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v8

    if-ge v4, v8, :cond_e2

    const/4 v9, 0x1

    goto :goto_e3

    :cond_e2
    const/4 v9, 0x0

    :goto_e3
    invoke-static {v9}, Ld7/a;->d(Z)V

    aget-object v2, v7, v2

    iget v2, v2, Lcom/google/android/exoplayer2/Format;->h:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v6, v5, Lq6/a$b;->m:Ljava/lang/String;

    const-string v7, "{bitrate}"

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "{Bitrate}"

    invoke-virtual {v6, v7, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "{start time}"

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "{start_time}"

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, v5, Lq6/a$b;->l:Ljava/lang/String;

    invoke-static {v4, v2}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v4}, Lcom/google/android/exoplayer2/trackselection/b;->o()Lcom/google/android/exoplayer2/Format;

    move-result-object v23

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v4}, Lcom/google/android/exoplayer2/trackselection/b;->p()I

    move-result v24

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v4}, Lcom/google/android/exoplayer2/trackselection/b;->g()Ljava/lang/Object;

    move-result-object v25

    new-instance v4, Lc7/l;

    invoke-direct {v4, v2}, Lc7/l;-><init>(Landroid/net/Uri;)V

    new-instance v20, Li6/j;

    int-to-long v1, v1

    const/16 v36, 0x1

    iget-object v5, v0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->d:Lc7/i;

    const-wide v32, -0x7fffffffffffffffL    # -4.9E-324

    move-wide/from16 v37, v26

    move-wide/from16 v34, v1

    move-object/from16 v22, v4

    move-object/from16 v21, v5

    invoke-direct/range {v20 .. v39}, Li6/j;-><init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJIJLi6/f;)V

    move-object/from16 v1, v20

    iput-object v1, v3, Li6/g;->a:Li6/e;

    return-void
.end method

.method public final j(JLjava/util/List;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/List<",
            "+",
            "Li6/m;",
            ">;)I"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->h:Lg6/b;

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v0}, Lb7/f;->length()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_e

    goto :goto_15

    :cond_e
    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->e:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v0, p1, p2, p3}, Lcom/google/android/exoplayer2/trackselection/b;->l(JLjava/util/List;)I

    move-result p1

    return p1

    :cond_15
    :goto_15
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public final release()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a;->c:[Li6/f;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    check-cast v3, Li6/d;

    iget-object v3, v3, Li6/d;->a:Ll5/h;

    invoke-interface {v3}, Ll5/h;->release()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_12
    return-void
.end method

###### Class com.google.android.exoplayer2.source.smoothstreaming.a.C0088a (com.google.android.exoplayer2.source.smoothstreaming.a$a)
.class public final Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/source/smoothstreaming/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lc7/i$a;


# direct methods
.method public constructor <init>(Lc7/i$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;->a:Lc7/i$a;

    return-void
.end method


# virtual methods
.method public final a(Lc7/y;Lq6/a;ILcom/google/android/exoplayer2/trackselection/b;Lc7/c0;)Lcom/google/android/exoplayer2/source/smoothstreaming/a;
    .registers 13

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a$a;->a:Lc7/i$a;

    invoke-interface {v0}, Lc7/i$a;->a()Lc7/i;

    move-result-object v6

    if-eqz p5, :cond_b

    invoke-interface {v6, p5}, Lc7/i;->h(Lc7/c0;)V

    :cond_b
    new-instance v1, Lcom/google/android/exoplayer2/source/smoothstreaming/a;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/google/android/exoplayer2/source/smoothstreaming/a;-><init>(Lc7/y;Lq6/a;ILcom/google/android/exoplayer2/trackselection/b;Lc7/i;)V

    return-object v1
.end method

###### Class com.google.android.exoplayer2.source.smoothstreaming.a.b (com.google.android.exoplayer2.source.smoothstreaming.a$b)
.class public final Lcom/google/android/exoplayer2/source/smoothstreaming/a$b;
.super Li6/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final e:Lq6/a$b;


# direct methods
.method public constructor <init>(Lq6/a$b;I)V
    .registers 7

    int-to-long v0, p2

    iget p2, p1, Lq6/a$b;->k:I

    add-int/lit8 p2, p2, -0x1

    int-to-long v2, p2

    invoke-direct {p0, v0, v1, v2, v3}, Li6/b;-><init>(JJ)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a$b;->e:Lq6/a$b;

    return-void
.end method


# virtual methods
.method public final a()J
    .registers 4

    invoke-virtual {p0}, Li6/b;->c()V

    iget-wide v0, p0, Li6/b;->d:J

    long-to-int v1, v0

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a$b;->e:Lq6/a$b;

    iget-object v0, v0, Lq6/a$b;->o:[J

    aget-wide v1, v0, v1

    return-wide v1
.end method

.method public final b()J
    .registers 5

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/source/smoothstreaming/a$b;->a()J

    move-result-wide v0

    iget-wide v2, p0, Li6/b;->d:J

    long-to-int v3, v2

    iget-object v2, p0, Lcom/google/android/exoplayer2/source/smoothstreaming/a$b;->e:Lq6/a$b;

    invoke-virtual {v2, v3}, Lq6/a$b;->b(I)J

    move-result-wide v2

    add-long/2addr v2, v0

    return-wide v2
.end method
