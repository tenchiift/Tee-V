###### Class q4.p (q4.p)
.class public final Lq4/p;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/d0;
.implements Lc4/d0$a;
.implements La5/p$a;


# instance fields
.field public A:Lq4/r;

.field public B:Lq4/r;

.field public C:La5/p;

.field public D:Ljava/io/IOException;

.field public E:I

.field public F:J

.field public G:J

.field public final a:Lq4/d;

.field public final b:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lq4/e;",
            ">;"
        }
    .end annotation
.end field

.field public final c:I

.field public final d:Le4/e;

.field public final e:I

.field public final f:Lc4/f;

.field public final g:Landroid/os/Handler;

.field public final h:Lq4/p$a;

.field public i:I

.field public j:Z

.field public k:Z

.field public l:I

.field public m:I

.field public n:Le4/o;

.field public o:[Lcom/google/android/exoplayer/MediaFormat;

.field public p:[Z

.field public q:[Z

.field public r:[Lcom/google/android/exoplayer/MediaFormat;

.field public s:[I

.field public t:[I

.field public u:[Z

.field public v:J

.field public w:J

.field public x:J

.field public y:Z

.field public z:Le4/c;


# direct methods
.method public constructor <init>(Lq4/d;Lc4/f;ILandroid/os/Handler;Lq4/p$a;I)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/p;->a:Lq4/d;

    iput-object p2, p0, Lq4/p;->f:Lc4/f;

    iput p3, p0, Lq4/p;->c:I

    iput-object p4, p0, Lq4/p;->g:Landroid/os/Handler;

    iput-object p5, p0, Lq4/p;->h:Lq4/p$a;

    iput p6, p0, Lq4/p;->e:I

    const-wide/high16 p1, -0x8000000000000000L

    iput-wide p1, p0, Lq4/p;->x:J

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lq4/p;->b:Ljava/util/LinkedList;

    new-instance p1, Le4/e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/p;->d:Le4/e;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lq4/p;->D:Ljava/io/IOException;

    if-eqz v0, :cond_b

    iget v1, p0, Lq4/p;->E:I

    const/4 v2, 0x3

    if-gt v1, v2, :cond_a

    goto :goto_b

    :cond_a
    throw v0

    :cond_b
    :goto_b
    iget-object v0, p0, Lq4/p;->z:Le4/c;

    if-nez v0, :cond_17

    iget-object v0, p0, Lq4/p;->a:Lq4/d;

    iget-object v0, v0, Lq4/d;->t:Ljava/io/IOException;

    if-nez v0, :cond_16

    goto :goto_17

    :cond_16
    throw v0

    :cond_17
    :goto_17
    return-void
.end method

.method public final b(I)Lcom/google/android/exoplayer/MediaFormat;
    .registers 3

    iget-boolean v0, p0, Lq4/p;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Lq4/p;->o:[Lcom/google/android/exoplayer/MediaFormat;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final c(J)V
    .registers 8

    iget-boolean v0, p0, Lq4/p;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Lq4/p;->m:I

    const/4 v1, 0x1

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Lq4/p;->a:Lq4/d;

    iget-boolean v2, v0, Lq4/d;->r:Z

    if-eqz v2, :cond_18

    const-wide/16 p1, 0x0

    :cond_18
    invoke-virtual {p0}, Lq4/p;->f()Z

    move-result v2

    if-eqz v2, :cond_21

    iget-wide v2, p0, Lq4/p;->x:J

    goto :goto_23

    :cond_21
    iget-wide v2, p0, Lq4/p;->v:J

    :goto_23
    iput-wide p1, p0, Lq4/p;->v:J

    iput-wide p1, p0, Lq4/p;->w:J

    cmp-long v4, v2, p1

    if-nez v4, :cond_2c

    return-void

    :cond_2c
    iput-wide p1, p0, Lq4/p;->w:J

    iput-wide p1, p0, Lq4/p;->v:J

    iget-object v2, p0, Lq4/p;->q:[Z

    invoke-static {v2, v1}, Ljava/util/Arrays;->fill([ZZ)V

    iget-boolean v1, v0, Lq4/d;->a:Z

    if-eqz v1, :cond_42

    iget-object v0, v0, Lq4/d;->g:Lbb/a;

    iget-object v0, v0, Lbb/a;->a:Ljava/lang/Object;

    check-cast v0, Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    :cond_42
    invoke-virtual {p0, p1, p2}, Lq4/p;->s(J)V

    return-void
.end method

.method public final d()V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lq4/p;->b:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v3

    if-ge v1, v3, :cond_16

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq4/e;

    invoke-virtual {v2}, Lq4/e;->a()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_16
    invoke-virtual {v2}, Ljava/util/LinkedList;->clear()V

    const/4 v1, 0x0

    iput-object v1, p0, Lq4/p;->A:Lq4/r;

    iput-object v1, p0, Lq4/p;->z:Le4/c;

    iput-object v1, p0, Lq4/p;->D:Ljava/io/IOException;

    iput v0, p0, Lq4/p;->E:I

    iput-object v1, p0, Lq4/p;->B:Lq4/r;

    return-void
.end method

.method public final e()Lq4/e;
    .registers 6

    iget-object v0, p0, Lq4/p;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq4/e;

    :goto_8
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_3a

    invoke-virtual {v1}, Lq4/e;->g()Z

    move-result v2

    if-nez v2, :cond_16

    goto :goto_2a

    :cond_16
    const/4 v2, 0x0

    :goto_17
    iget-object v3, p0, Lq4/p;->u:[Z

    array-length v4, v3

    if-ge v2, v4, :cond_2a

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_27

    invoke-virtual {v1, v2}, Lq4/e;->c(I)Z

    move-result v3

    if-eqz v3, :cond_27

    goto :goto_3a

    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_2a
    :goto_2a
    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq4/e;

    invoke-virtual {v1}, Lq4/e;->a()V

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq4/e;

    goto :goto_8

    :cond_3a
    :goto_3a
    return-object v1
.end method

.method public final f()Z
    .registers 6

    iget-wide v0, p0, Lq4/p;->x:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final g()J
    .registers 6

    iget-boolean v0, p0, Lq4/p;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Lq4/p;->m:I

    const/4 v1, 0x1

    if-lez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-static {v0}, La1/h;->f(Z)V

    invoke-virtual {p0}, Lq4/p;->f()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-wide v0, p0, Lq4/p;->x:J

    return-wide v0

    :cond_19
    iget-boolean v0, p0, Lq4/p;->y:Z

    if-eqz v0, :cond_20

    const-wide/16 v0, -0x3

    return-wide v0

    :cond_20
    iget-object v0, p0, Lq4/p;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq4/e;

    invoke-virtual {v2}, Lq4/e;->b()J

    move-result-wide v2

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v4

    if-le v4, v1, :cond_46

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq4/e;

    invoke-virtual {v0}, Lq4/e;->b()J

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    :cond_46
    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v4, v2, v0

    if-nez v4, :cond_4f

    iget-wide v0, p0, Lq4/p;->v:J

    return-wide v0

    :cond_4f
    return-wide v2
.end method

.method public final getTrackCount()I
    .registers 2

    iget-boolean v0, p0, Lq4/p;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Lq4/p;->l:I

    return v0
.end method

.method public final h(I)J
    .registers 4

    iget-object v0, p0, Lq4/p;->q:[Z

    aget-boolean v1, v0, p1

    if-eqz v1, :cond_c

    const/4 v1, 0x0

    aput-boolean v1, v0, p1

    iget-wide v0, p0, Lq4/p;->w:J

    return-wide v0

    :cond_c
    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0
.end method

.method public final i(La5/p$c;)V
    .registers 4

    iget-object p1, p0, Lq4/p;->z:Le4/c;

    invoke-virtual {p1}, Le4/c;->e()J

    iget-object p1, p0, Lq4/p;->g:Landroid/os/Handler;

    if-eqz p1, :cond_11

    new-instance v0, Lq4/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_11
    iget p1, p0, Lq4/p;->m:I

    if-lez p1, :cond_1b

    iget-wide v0, p0, Lq4/p;->x:J

    invoke-virtual {p0, v0, v1}, Lq4/p;->s(J)V

    return-void

    :cond_1b
    invoke-virtual {p0}, Lq4/p;->d()V

    iget-object p1, p0, Lq4/p;->f:Lc4/f;

    invoke-virtual {p1}, Lc4/f;->b()V

    return-void
.end method

.method public final j(J)Z
    .registers 77

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    iget-object v4, v1, Lq4/p;->a:Lq4/d;

    iget-object v5, v4, Lq4/d;->i:Ljava/util/ArrayList;

    iget-object v6, v4, Lq4/d;->d:Lq4/f;

    iget-boolean v0, v1, Lq4/p;->j:Z

    const/4 v7, 0x1

    if-eqz v0, :cond_10

    return v7

    :cond_10
    iget-boolean v0, v4, Lq4/d;->p:Z

    const/4 v8, 0x0

    if-nez v0, :cond_23

    iput-boolean v7, v4, Lq4/d;->p:Z

    :try_start_17
    iget-object v0, v4, Lq4/d;->e:Lq4/b;

    invoke-virtual {v0, v6, v4}, Lq4/b;->a(Lq4/f;Lq4/q;)V

    invoke-virtual {v4, v8}, Lq4/d;->d(I)V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1f} :catch_20

    goto :goto_23

    :catch_20
    move-exception v0

    iput-object v0, v4, Lq4/d;->t:Ljava/io/IOException;

    :cond_23
    :goto_23
    iget-object v0, v4, Lq4/d;->t:Ljava/io/IOException;

    if-nez v0, :cond_2c7

    iget-object v0, v1, Lq4/p;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_2a0

    :goto_2f
    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lq4/e;

    invoke-virtual {v9}, Lq4/e;->g()Z

    move-result v10

    if-eqz v10, :cond_28a

    invoke-virtual {v9}, Lq4/e;->g()Z

    move-result v0

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, v9, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v10, -0x1

    const/4 v11, 0x0

    :goto_4c
    const-string v12, "audio"

    if-ge v3, v0, :cond_93

    invoke-virtual {v9}, Lq4/e;->g()Z

    move-result v13

    invoke-static {v13}, La1/h;->f(Z)V

    iget-object v13, v9, Lq4/e;->h:[Lcom/google/android/exoplayer/MediaFormat;

    aget-object v13, v13, v3

    iget-object v13, v13, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-static {v13}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "video"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6b

    const/4 v12, 0x3

    goto :goto_86

    :cond_6b
    invoke-static {v13}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_77

    const/4 v12, 0x2

    goto :goto_86

    :cond_77
    invoke-static {v13}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "text"

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_85

    const/4 v12, 0x1

    goto :goto_86

    :cond_85
    const/4 v12, 0x0

    :goto_86
    if-le v12, v11, :cond_8b

    move v10, v3

    move v11, v12

    goto :goto_90

    :cond_8b
    if-ne v12, v11, :cond_90

    if-eq v10, v2, :cond_90

    const/4 v10, -0x1

    :cond_90
    :goto_90
    add-int/lit8 v3, v3, 0x1

    goto :goto_4c

    :cond_93
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-eq v10, v2, :cond_9b

    const/4 v11, 0x1

    goto :goto_9c

    :cond_9b
    const/4 v11, 0x0

    :goto_9c
    iput v0, v1, Lq4/p;->l:I

    if-eqz v11, :cond_a5

    add-int/lit8 v11, v3, -0x1

    add-int/2addr v11, v0

    iput v11, v1, Lq4/p;->l:I

    :cond_a5
    iget v11, v1, Lq4/p;->l:I

    new-array v13, v11, [Lcom/google/android/exoplayer/MediaFormat;

    iput-object v13, v1, Lq4/p;->o:[Lcom/google/android/exoplayer/MediaFormat;

    new-array v13, v11, [Z

    iput-object v13, v1, Lq4/p;->p:[Z

    new-array v13, v11, [Z

    iput-object v13, v1, Lq4/p;->q:[Z

    new-array v13, v11, [Lcom/google/android/exoplayer/MediaFormat;

    iput-object v13, v1, Lq4/p;->r:[Lcom/google/android/exoplayer/MediaFormat;

    new-array v13, v11, [I

    iput-object v13, v1, Lq4/p;->s:[I

    new-array v11, v11, [I

    iput-object v11, v1, Lq4/p;->t:[I

    new-array v11, v0, [Z

    iput-object v11, v1, Lq4/p;->u:[Z

    iget-wide v13, v4, Lq4/d;->s:J

    const/4 v4, 0x0

    const/4 v11, 0x0

    :goto_c7
    if-ge v4, v0, :cond_283

    invoke-virtual {v9}, Lq4/e;->g()Z

    move-result v15

    invoke-static {v15}, La1/h;->f(Z)V

    iget-object v15, v9, Lq4/e;->h:[Lcom/google/android/exoplayer/MediaFormat;

    aget-object v15, v15, v4

    move-wide/from16 v18, v13

    new-instance v13, Lcom/google/android/exoplayer/MediaFormat;

    iget-object v14, v15, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    const/16 v46, 0x0

    iget-object v8, v15, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget v2, v15, Lcom/google/android/exoplayer/MediaFormat;->c:I

    iget v7, v15, Lcom/google/android/exoplayer/MediaFormat;->d:I

    move/from16 p2, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->h:I

    move/from16 v20, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->i:I

    move/from16 v21, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->l:I

    move/from16 v22, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->m:F

    move/from16 v23, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->q:I

    move/from16 v24, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->r:I

    move/from16 v25, v0

    iget-object v0, v15, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    move/from16 v17, v7

    move-object/from16 v16, v8

    iget-wide v7, v15, Lcom/google/android/exoplayer/MediaFormat;->w:J

    move-object/from16 v26, v0

    iget-object v0, v15, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    move-object/from16 v29, v0

    iget-boolean v0, v15, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    move/from16 v30, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->j:I

    move/from16 v31, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->k:I

    move/from16 v32, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->s:I

    move/from16 v33, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->t:I

    move/from16 v34, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->u:I

    move/from16 v35, v0

    iget-object v0, v15, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    move-object/from16 v36, v0

    iget v0, v15, Lcom/google/android/exoplayer/MediaFormat;->n:I

    iget-object v15, v15, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    move/from16 v37, v0

    move-wide/from16 v27, v7

    move-object/from16 v38, v15

    move-object/from16 v15, v16

    move/from16 v16, v2

    invoke-direct/range {v13 .. v38}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    iget-object v0, v13, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-static {v0}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_148

    iget-object v0, v6, Lq4/f;->f:Ljava/lang/String;

    :goto_145
    move-object/from16 v33, v0

    goto :goto_155

    :cond_148
    const-string v2, "application/eia-608"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_153

    iget-object v0, v6, Lq4/f;->g:Ljava/lang/String;

    goto :goto_145

    :cond_153
    const/16 v33, 0x0

    :goto_155
    if-ne v4, v10, :cond_204

    const/4 v0, 0x0

    :goto_158
    if-ge v0, v3, :cond_200

    iget-object v2, v1, Lq4/p;->t:[I

    aput v4, v2, v11

    iget-object v2, v1, Lq4/p;->s:[I

    aput v0, v2, v11

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq4/d$b;

    iget-object v2, v2, Lq4/d$b;->a:[Lq4/s;

    array-length v8, v2

    const/4 v14, 0x1

    if-ne v8, v14, :cond_171

    aget-object v2, v2, v46

    goto :goto_172

    :cond_171
    const/4 v2, 0x0

    :goto_172
    iget-object v8, v1, Lq4/p;->o:[Lcom/google/android/exoplayer/MediaFormat;

    add-int/lit8 v14, v11, 0x1

    if-nez v2, :cond_182

    invoke-virtual {v13}, Lcom/google/android/exoplayer/MediaFormat;->a()Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    move/from16 v17, v0

    move/from16 v73, v3

    goto/16 :goto_1f7

    :cond_182
    iget-object v2, v2, Lq4/s;->b:Le4/o;

    iget v15, v2, Le4/o;->d:I

    const/4 v7, -0x1

    if-ne v15, v7, :cond_18c

    const/16 v54, -0x1

    goto :goto_18e

    :cond_18c
    move/from16 v54, v15

    :goto_18e
    iget v15, v2, Le4/o;->e:I

    if-ne v15, v7, :cond_195

    const/16 v55, -0x1

    goto :goto_197

    :cond_195
    move/from16 v55, v15

    :goto_197
    iget-object v7, v2, Le4/o;->j:Ljava/lang/String;

    if-nez v7, :cond_19e

    move-object/from16 v60, v33

    goto :goto_1a0

    :cond_19e
    move-object/from16 v60, v7

    :goto_1a0
    iget-object v7, v2, Le4/o;->a:Ljava/lang/String;

    iget v2, v2, Le4/o;->c:I

    new-instance v47, Lcom/google/android/exoplayer/MediaFormat;

    iget v15, v13, Lcom/google/android/exoplayer/MediaFormat;->n:I

    move/from16 v17, v0

    iget-object v0, v13, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    move-object/from16 v72, v0

    iget-object v0, v13, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    move-object/from16 v49, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->d:I

    move/from16 v50, v2

    move/from16 v73, v3

    iget-wide v2, v13, Lcom/google/android/exoplayer/MediaFormat;->e:J

    move/from16 v51, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->l:I

    move/from16 v56, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->m:F

    move/from16 v57, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->q:I

    move/from16 v58, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->r:I

    move-wide/from16 v52, v2

    iget-wide v2, v13, Lcom/google/android/exoplayer/MediaFormat;->w:J

    move/from16 v59, v0

    iget-object v0, v13, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    move-object/from16 v63, v0

    iget-boolean v0, v13, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    const/16 v65, -0x1

    const/16 v66, -0x1

    move/from16 v64, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->s:I

    move/from16 v67, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->t:I

    move/from16 v68, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->u:I

    move/from16 v69, v0

    iget-object v0, v13, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    move-object/from16 v70, v0

    move-wide/from16 v61, v2

    move-object/from16 v48, v7

    move/from16 v71, v15

    invoke-direct/range {v47 .. v72}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    move-object/from16 v2, v47

    :goto_1f7
    aput-object v2, v8, v11

    add-int/lit8 v0, v17, 0x1

    move v11, v14

    move/from16 v3, v73

    goto/16 :goto_158

    :cond_200
    move/from16 v73, v3

    goto/16 :goto_276

    :cond_204
    move/from16 v73, v3

    iget-object v0, v1, Lq4/p;->t:[I

    aput v4, v0, v11

    iget-object v0, v1, Lq4/p;->s:[I

    const/4 v7, -0x1

    aput v7, v0, v11

    iget-object v0, v1, Lq4/p;->o:[Lcom/google/android/exoplayer/MediaFormat;

    add-int/lit8 v2, v11, 0x1

    new-instance v20, Lcom/google/android/exoplayer/MediaFormat;

    iget v3, v13, Lcom/google/android/exoplayer/MediaFormat;->n:I

    iget-object v8, v13, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    iget-object v15, v13, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget v7, v13, Lcom/google/android/exoplayer/MediaFormat;->c:I

    move-object/from16 v16, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->d:I

    move/from16 v17, v2

    move/from16 v44, v3

    iget-wide v2, v13, Lcom/google/android/exoplayer/MediaFormat;->e:J

    move/from16 v24, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->h:I

    move/from16 v27, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->i:I

    move/from16 v28, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->l:I

    move/from16 v29, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->m:F

    move/from16 v30, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->q:I

    move/from16 v31, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->r:I

    move-wide/from16 v25, v2

    iget-wide v2, v13, Lcom/google/android/exoplayer/MediaFormat;->w:J

    move/from16 v32, v0

    iget-object v0, v13, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    move-object/from16 v36, v0

    iget-boolean v0, v13, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    move/from16 v37, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->j:I

    move/from16 v38, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->k:I

    move/from16 v39, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->s:I

    move/from16 v40, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->t:I

    move/from16 v41, v0

    iget v0, v13, Lcom/google/android/exoplayer/MediaFormat;->u:I

    iget-object v13, v13, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    move/from16 v42, v0

    move-wide/from16 v34, v2

    move/from16 v23, v7

    move-object/from16 v45, v8

    move-object/from16 v43, v13

    move-object/from16 v21, v14

    move-object/from16 v22, v15

    invoke-direct/range {v20 .. v45}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    aput-object v20, v16, v11

    move/from16 v11, v17

    :goto_276
    add-int/lit8 v4, v4, 0x1

    move/from16 v0, p2

    move-wide/from16 v13, v18

    move/from16 v3, v73

    const/4 v2, -0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    goto/16 :goto_c7

    :cond_283
    const/4 v14, 0x1

    iput-boolean v14, v1, Lq4/p;->j:Z

    invoke-virtual {v1}, Lq4/p;->k()V

    return v14

    :cond_28a
    const/4 v14, 0x1

    const/16 v46, 0x0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v7

    if-le v7, v14, :cond_2a2

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lq4/e;

    invoke-virtual {v7}, Lq4/e;->a()V

    const/4 v7, 0x1

    const/4 v8, 0x0

    goto/16 :goto_2f

    :cond_2a0
    const/16 v46, 0x0

    :cond_2a2
    iget-object v0, v1, Lq4/p;->C:La5/p;

    if-nez v0, :cond_2b9

    new-instance v0, La5/p;

    const-string v4, "Loader:HLS"

    invoke-direct {v0, v4}, La5/p;-><init>(Ljava/lang/String;)V

    iput-object v0, v1, Lq4/p;->C:La5/p;

    iget-object v0, v1, Lq4/p;->f:Lc4/f;

    iget v4, v1, Lq4/p;->c:I

    invoke-virtual {v0, v4, v1}, Lc4/f;->a(ILjava/lang/Object;)V

    const/4 v14, 0x1

    iput-boolean v14, v1, Lq4/p;->k:Z

    :cond_2b9
    iget-object v0, v1, Lq4/p;->C:La5/p;

    iget-boolean v0, v0, La5/p;->c:Z

    if-nez v0, :cond_2c3

    iput-wide v2, v1, Lq4/p;->x:J

    iput-wide v2, v1, Lq4/p;->v:J

    :cond_2c3
    invoke-virtual {v1}, Lq4/p;->k()V

    return v46

    :cond_2c7
    const/16 v46, 0x0

    return v46
.end method

.method public final k()V
    .registers 49

    move-object/from16 v1, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-virtual {v1}, Lq4/p;->f()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-wide v2, v1, Lq4/p;->x:J

    :goto_e
    move-wide v3, v2

    goto :goto_29

    :cond_10
    iget-boolean v0, v1, Lq4/p;->y:Z

    if-nez v0, :cond_27

    iget-boolean v0, v1, Lq4/p;->j:Z

    if-eqz v0, :cond_1d

    iget v0, v1, Lq4/p;->m:I

    if-nez v0, :cond_1d

    goto :goto_27

    :cond_1d
    iget-object v0, v1, Lq4/p;->A:Lq4/r;

    if-eqz v0, :cond_24

    :goto_21
    iget-wide v2, v0, Le4/s;->h:J

    goto :goto_e

    :cond_24
    iget-object v0, v1, Lq4/p;->B:Lq4/r;

    goto :goto_21

    :cond_27
    :goto_27
    const-wide/16 v3, -0x1

    :goto_29
    iget-object v0, v1, Lq4/p;->D:Ljava/io/IOException;

    if-eqz v0, :cond_2f

    const/4 v13, 0x1

    goto :goto_30

    :cond_2f
    const/4 v13, 0x0

    :goto_30
    iget-object v0, v1, Lq4/p;->C:La5/p;

    iget-boolean v0, v0, La5/p;->c:Z

    if-nez v0, :cond_3b

    if-eqz v13, :cond_39

    goto :goto_3b

    :cond_39
    const/4 v6, 0x0

    goto :goto_3c

    :cond_3b
    :goto_3b
    const/4 v6, 0x1

    :goto_3c
    iget-wide v14, v1, Lq4/p;->v:J

    iget-object v0, v1, Lq4/p;->f:Lc4/f;

    move-object v5, v1

    move-wide v1, v14

    invoke-virtual/range {v0 .. v6}, Lc4/f;->d(JJLjava/lang/Object;Z)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v13, :cond_6d

    iget-wide v0, v5, Lq4/p;->F:J

    sub-long/2addr v7, v0

    iget v0, v5, Lq4/p;->E:I

    int-to-long v0, v0

    const-wide/16 v3, 0x1

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x3e8

    mul-long v0, v0, v3

    const-wide/16 v3, 0x1388

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    cmp-long v3, v7, v0

    if-ltz v3, :cond_6a

    iput-object v2, v5, Lq4/p;->D:Ljava/io/IOException;

    iget-object v0, v5, Lq4/p;->C:La5/p;

    iget-object v1, v5, Lq4/p;->z:Le4/c;

    invoke-virtual {v0, v1, v5}, La5/p;->c(La5/p$c;La5/p$a;)V

    return-void

    :cond_6a
    :goto_6a
    move-object v1, v5

    goto/16 :goto_491

    :cond_6d
    iget-object v3, v5, Lq4/p;->C:La5/p;

    iget-boolean v3, v3, La5/p;->c:Z

    if-nez v3, :cond_6a

    if-eqz v1, :cond_6a

    iget-boolean v1, v5, Lq4/p;->j:Z

    if-eqz v1, :cond_7e

    iget v1, v5, Lq4/p;->m:I

    if-nez v1, :cond_7e

    goto :goto_6a

    :cond_7e
    iget-object v1, v5, Lq4/p;->a:Lq4/d;

    iget-object v14, v1, Lq4/d;->b:La5/l;

    iget-object v3, v5, Lq4/p;->B:Lq4/r;

    const-wide/16 v15, -0x1

    iget-wide v9, v5, Lq4/p;->x:J

    const/4 v4, 0x1

    const-wide/high16 v12, -0x8000000000000000L

    cmp-long v6, v9, v12

    if-eqz v6, :cond_90

    goto :goto_92

    :cond_90
    iget-wide v9, v5, Lq4/p;->v:J

    :goto_92
    iget-boolean v6, v1, Lq4/d;->a:Z

    const/16 v17, 0x1

    iget-object v4, v1, Lq4/d;->g:Lbb/a;

    if-nez v3, :cond_9e

    const/16 v18, -0x1

    const/4 v12, -0x1

    goto :goto_a4

    :cond_9e
    iget-object v12, v3, Le4/c;->c:Le4/o;

    invoke-virtual {v1, v12}, Lq4/d;->a(Le4/o;)I

    move-result v12

    :goto_a4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v20

    move-wide/from16 v22, v15

    const/4 v13, 0x0

    :goto_ab
    iget-object v15, v1, Lq4/d;->n:[J

    array-length v2, v15

    const-wide/16 v24, 0x0

    if-ge v13, v2, :cond_c7

    aget-wide v26, v15, v13

    cmp-long v2, v26, v24

    if-eqz v2, :cond_c3

    sub-long v26, v20, v26

    const-wide/32 v28, 0xea60

    cmp-long v2, v26, v28

    if-lez v2, :cond_c3

    aput-wide v24, v15, v13

    :cond_c3
    add-int/lit8 v13, v13, 0x1

    const/4 v2, 0x0

    goto :goto_ab

    :cond_c7
    iget-object v2, v1, Lq4/d;->f:La5/j;

    move v13, v12

    invoke-virtual {v2}, La5/j;->a()J

    move-result-wide v11

    iget-object v2, v1, Lq4/d;->n:[J

    iget v15, v1, Lq4/d;->o:I

    aget-wide v20, v2, v15

    cmp-long v2, v20, v24

    if-eqz v2, :cond_df

    invoke-virtual {v1, v11, v12}, Lq4/d;->b(J)I

    move-result v15

    :goto_dc
    move-wide/from16 v20, v9

    goto :goto_11c

    :cond_df
    if-nez v3, :cond_e2

    goto :goto_e6

    :cond_e2
    cmp-long v2, v11, v22

    if-nez v2, :cond_e7

    :goto_e6
    goto :goto_dc

    :cond_e7
    invoke-virtual {v1, v11, v12}, Lq4/d;->b(J)I

    move-result v15

    iget v2, v1, Lq4/d;->o:I

    if-ne v15, v2, :cond_f1

    move v15, v2

    goto :goto_dc

    :cond_f1
    iget-wide v11, v3, Lq4/r;->n:J

    move-wide/from16 v20, v9

    iget-wide v9, v3, Le4/s;->h:J

    move-wide/from16 v22, v9

    iget-wide v9, v3, Le4/s;->g:J

    sub-long v9, v22, v9

    sub-long/2addr v11, v9

    sub-long v11, v11, v20

    iget-object v9, v1, Lq4/d;->n:[J

    aget-wide v22, v9, v2

    cmp-long v9, v22, v24

    if-nez v9, :cond_11c

    if-le v15, v2, :cond_111

    const-wide/32 v9, 0x1312d00

    cmp-long v16, v11, v9

    if-ltz v16, :cond_11c

    :cond_111
    if-ge v15, v2, :cond_11b

    const-wide/32 v9, 0x4c4b40

    cmp-long v16, v11, v9

    if-lez v16, :cond_11b

    goto :goto_11c

    :cond_11b
    move v15, v2

    :cond_11c
    :goto_11c
    if-eqz v3, :cond_123

    if-eq v13, v15, :cond_123

    const/16 v32, 0x1

    goto :goto_125

    :cond_123
    const/16 v32, 0x0

    :goto_125
    iget-object v2, v1, Lq4/d;->l:[Lq4/g;

    aget-object v9, v2, v15

    iget-object v10, v5, Lq4/p;->d:Le4/e;

    if-nez v9, :cond_138

    invoke-virtual {v1, v15}, Lq4/d;->c(I)Lq4/d$c;

    move-result-object v1

    iput-object v1, v10, Le4/e;->b:Le4/c;

    move-object/from16 v35, v0

    :cond_135
    :goto_135
    move-object v0, v10

    goto/16 :goto_3fc

    :cond_138
    iget v11, v9, Lq4/g;->c:I

    iget-object v12, v9, Lq4/g;->e:Ljava/util/List;

    move-object/from16 v35, v0

    iget-object v0, v9, Lq4/i;->a:Ljava/lang/String;

    iput v15, v1, Lq4/d;->o:I

    move-object/from16 v16, v2

    iget-boolean v2, v1, Lq4/d;->r:Z

    if-eqz v2, :cond_1f0

    if-nez v3, :cond_15f

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    const/4 v13, 0x3

    if-le v2, v13, :cond_157

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v13

    goto :goto_158

    :cond_157
    const/4 v2, 0x0

    :goto_158
    add-int/2addr v2, v11

    move/from16 v21, v2

    move-object/from16 v16, v14

    goto/16 :goto_228

    :cond_15f
    iget v2, v3, Le4/s;->i:I

    if-ne v13, v15, :cond_169

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v16, v14

    goto/16 :goto_1e2

    :cond_169
    move/from16 v22, v13

    aget-object v13, v16, v22

    move-object/from16 v16, v14

    iget v14, v13, Lq4/g;->c:I

    iget-object v13, v13, Lq4/g;->e:Ljava/util/List;

    if-ge v2, v14, :cond_178

    :cond_175
    add-int/lit8 v2, v11, -0x1

    goto :goto_1e2

    :cond_178
    sub-int/2addr v2, v14

    const-wide/16 v20, 0x0

    move-wide/from16 v27, v20

    :goto_17d
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v14

    if-ge v2, v14, :cond_194

    invoke-interface {v13, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lq4/g$a;

    move-object/from16 v23, v13

    iget-wide v13, v14, Lq4/g$a;->b:D

    add-double v27, v27, v13

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v13, v23

    goto :goto_17d

    :cond_194
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    iget-object v2, v1, Lq4/d;->m:[J

    aget-wide v22, v2, v22

    move-wide/from16 v29, v13

    sub-long v13, v29, v22

    long-to-double v13, v13

    const-wide v22, 0x408f400000000000L    # 1000.0

    div-double v13, v13, v22

    add-double v13, v13, v27

    const-wide/high16 v27, 0x4000000000000000L    # 2.0

    add-double v13, v13, v27

    aget-wide v27, v2, v15

    move-wide/from16 v33, v13

    sub-long v13, v29, v27

    long-to-double v13, v13

    div-double v13, v13, v22

    sub-double v13, v33, v13

    cmpg-double v2, v13, v20

    if-gez v2, :cond_1c5

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v11

    add-int/lit8 v2, v2, 0x1

    goto :goto_1e2

    :cond_1c5
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_1cb
    if-ltz v2, :cond_175

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lq4/g$a;

    move-wide/from16 v22, v13

    iget-wide v13, v15, Lq4/g$a;->b:D

    sub-double v13, v22, v13

    cmpg-double v15, v13, v20

    if-gez v15, :cond_1df

    add-int/2addr v2, v11

    goto :goto_1e2

    :cond_1df
    add-int/lit8 v2, v2, -0x1

    goto :goto_1cb

    :goto_1e2
    if-ge v2, v11, :cond_1ed

    new-instance v0, Lc4/a;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    iput-object v0, v1, Lq4/d;->t:Ljava/io/IOException;

    goto/16 :goto_135

    :cond_1ed
    :goto_1ed
    move/from16 v21, v2

    goto :goto_228

    :cond_1f0
    move-object/from16 v16, v14

    if-nez v3, :cond_20a

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sget v13, Lb5/r;->a:I

    invoke-static {v12, v2}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_203

    add-int/lit8 v2, v2, 0x2

    neg-int v2, v2

    :cond_203
    const/4 v13, 0x0

    invoke-static {v13, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    :goto_208
    add-int/2addr v2, v11

    goto :goto_1ed

    :cond_20a
    if-eqz v32, :cond_223

    iget-wide v13, v3, Le4/s;->g:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sget v13, Lb5/r;->a:I

    invoke-static {v12, v2}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_21d

    add-int/lit8 v2, v2, 0x2

    neg-int v2, v2

    :cond_21d
    const/4 v13, 0x0

    invoke-static {v13, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    goto :goto_208

    :cond_223
    iget v2, v3, Le4/s;->i:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_1ed

    :goto_228
    sub-int v2, v21, v11

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v11

    if-lt v2, v11, :cond_25d

    iget-boolean v0, v9, Lq4/g;->f:Z

    if-nez v0, :cond_239

    const/4 v4, 0x1

    iput-boolean v4, v10, Le4/e;->c:Z

    goto/16 :goto_135

    :cond_239
    iget v0, v1, Lq4/d;->o:I

    iget-object v2, v1, Lq4/d;->l:[Lq4/g;

    aget-object v2, v2, v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v6, v1, Lq4/d;->m:[J

    aget-wide v11, v6, v0

    sub-long/2addr v3, v11

    iget v0, v2, Lq4/g;->d:I

    mul-int/lit16 v0, v0, 0x3e8

    div-int/lit8 v0, v0, 0x2

    int-to-long v11, v0

    cmp-long v0, v3, v11

    if-ltz v0, :cond_135

    iget v0, v1, Lq4/d;->o:I

    invoke-virtual {v1, v0}, Lq4/d;->c(I)Lq4/d$c;

    move-result-object v0

    iput-object v0, v10, Le4/e;->b:Le4/c;

    goto/16 :goto_135

    :cond_25d
    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq4/g$a;

    iget-object v11, v2, Lq4/g$a;->a:Ljava/lang/String;

    iget-object v12, v2, Lq4/g$a;->g:Ljava/lang/String;

    iget v13, v2, Lq4/g$a;->c:I

    invoke-static {v0, v11}, La4/c;->o(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v37

    iget-boolean v11, v2, Lq4/g$a;->e:Z

    if-eqz v11, :cond_2bb

    iget-object v11, v2, Lq4/g$a;->f:Ljava/lang/String;

    invoke-static {v0, v11}, La4/c;->o(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object v11, v1, Lq4/d;->u:Landroid/net/Uri;

    invoke-virtual {v0, v11}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2ab

    iget-object v2, v2, Lq4/g$a;->g:Ljava/lang/String;

    iget v3, v1, Lq4/d;->o:I

    new-instance v15, La5/g;

    const/16 v46, 0x0

    const/16 v47, 0x1

    const-wide/16 v40, 0x0

    const-wide/16 v44, -0x1

    move-wide/from16 v42, v40

    move-object/from16 v39, v0

    move-object/from16 v38, v15

    invoke-direct/range {v38 .. v47}, La5/g;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    new-instance v13, Lq4/d$a;

    iget-object v0, v1, Lq4/d;->q:[B

    move-object/from16 v17, v2

    move/from16 v18, v3

    move-object/from16 v14, v16

    move-object/from16 v16, v0

    const-wide/high16 v0, -0x8000000000000000L

    invoke-direct/range {v13 .. v18}, Lq4/d$a;-><init>(La5/l;La5/g;[BLjava/lang/String;I)V

    iput-object v13, v10, Le4/e;->b:Le4/c;

    goto/16 :goto_135

    :cond_2ab
    move-object/from16 v14, v16

    iget-object v11, v1, Lq4/d;->w:Ljava/lang/String;

    invoke-static {v12, v11}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_2c6

    iget-object v11, v1, Lq4/d;->v:[B

    invoke-virtual {v1, v0, v12, v11}, Lq4/d;->e(Landroid/net/Uri;Ljava/lang/String;[B)V

    goto :goto_2c6

    :cond_2bb
    move-object/from16 v14, v16

    const/4 v0, 0x0

    iput-object v0, v1, Lq4/d;->u:Landroid/net/Uri;

    iput-object v0, v1, Lq4/d;->v:[B

    iput-object v0, v1, Lq4/d;->w:Ljava/lang/String;

    iput-object v0, v1, Lq4/d;->x:[B

    :cond_2c6
    :goto_2c6
    new-instance v15, La5/g;

    iget-wide v11, v2, Lq4/g$a;->h:J

    move-object v0, v10

    iget-wide v9, v2, Lq4/g$a;->i:J

    const/16 v44, 0x0

    const/16 v45, 0x0

    move-wide/from16 v40, v11

    move-wide/from16 v42, v9

    move-wide/from16 v38, v11

    move-object/from16 v36, v15

    invoke-direct/range {v36 .. v45}, La5/g;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    iget-boolean v9, v1, Lq4/d;->r:Z

    if-eqz v9, :cond_2f7

    if-nez v3, :cond_2e5

    :goto_2e2
    move-wide/from16 v9, v24

    goto :goto_2f9

    :cond_2e5
    iget-wide v9, v3, Lq4/r;->n:J

    if-eqz v32, :cond_2f2

    iget-wide v11, v3, Le4/s;->h:J

    move-wide/from16 v16, v9

    iget-wide v9, v3, Le4/s;->g:J

    sub-long v24, v11, v9

    goto :goto_2f4

    :cond_2f2
    move-wide/from16 v16, v9

    :goto_2f4
    sub-long v24, v16, v24

    goto :goto_2e2

    :cond_2f7
    iget-wide v9, v2, Lq4/g$a;->d:J

    :goto_2f9
    iget-wide v11, v2, Lq4/g$a;->b:D

    const-wide v16, 0x412e848000000000L    # 1000000.0

    mul-double v11, v11, v16

    double-to-long v11, v11

    add-long v19, v9, v11

    iget-object v11, v1, Lq4/d;->k:[Lq4/s;

    iget v12, v1, Lq4/d;->o:I

    aget-object v11, v11, v12

    iget-object v11, v11, Lq4/s;->b:Le4/o;

    invoke-virtual/range {v37 .. v37}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v36, v0

    const-string v0, ".aac"

    invoke-virtual {v12, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_333

    new-instance v0, Ln4/b;

    invoke-direct {v0, v9, v10}, Ln4/b;-><init>(J)V

    new-instance v27, Lq4/e;

    const/16 v33, -0x1

    const/16 v34, -0x1

    move-object/from16 v31, v0

    move-wide/from16 v29, v9

    move-object/from16 v28, v11

    invoke-direct/range {v27 .. v34}, Lq4/e;-><init>(Le4/o;JLi4/e;ZII)V

    :goto_32f
    move-object/from16 v23, v27

    goto/16 :goto_3e3

    :cond_333
    move-object/from16 v28, v11

    const-string v0, ".mp3"

    invoke-virtual {v12, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_350

    new-instance v0, Lk4/c;

    invoke-direct {v0, v9, v10}, Lk4/c;-><init>(J)V

    new-instance v27, Lq4/e;

    const/16 v33, -0x1

    const/16 v34, -0x1

    move-object/from16 v31, v0

    move-wide/from16 v29, v9

    invoke-direct/range {v27 .. v34}, Lq4/e;-><init>(Le4/o;JLi4/e;ZII)V

    goto :goto_32f

    :cond_350
    move-object/from16 v0, v28

    const-string v11, ".webvtt"

    invoke-virtual {v12, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_362

    const-string v11, ".vtt"

    invoke-virtual {v12, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_365

    :cond_362
    move-object/from16 v28, v0

    goto :goto_3c6

    :cond_365
    if-eqz v3, :cond_37d

    iget v11, v3, Lq4/r;->j:I

    if-ne v11, v13, :cond_37d

    iget-object v11, v3, Le4/c;->c:Le4/o;

    invoke-virtual {v0, v11}, Le4/o;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_374

    goto :goto_37d

    :cond_374
    iget-object v3, v3, Lq4/r;->k:Lq4/e;

    move-object/from16 v28, v0

    move-object/from16 v23, v3

    move-wide/from16 v29, v9

    goto :goto_3e3

    :cond_37d
    :goto_37d
    invoke-virtual {v4, v13, v9, v10, v6}, Lbb/a;->n(IJZ)Ln4/m;

    move-result-object v3

    if-nez v3, :cond_384

    goto :goto_3cc

    :cond_384
    iget-object v4, v0, Le4/o;->i:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    const/16 v11, 0x10

    if-nez v6, :cond_3a2

    invoke-static {v4}, Lb5/i;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v12, "audio/mp4a-latm"

    if-eq v6, v12, :cond_398

    const/16 v11, 0x12

    :cond_398
    invoke-static {v4}, Lb5/i;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "video/avc"

    if-eq v4, v6, :cond_3a2

    or-int/lit8 v11, v11, 0x4

    :cond_3a2
    new-instance v4, Ln4/n;

    invoke-direct {v4, v3, v11}, Ln4/n;-><init>(Ln4/m;I)V

    iget-object v3, v1, Lq4/d;->i:Ljava/util/ArrayList;

    iget v6, v1, Lq4/d;->j:I

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lq4/d$b;

    new-instance v27, Lq4/e;

    iget v6, v3, Lq4/d$b;->c:I

    iget v3, v3, Lq4/d$b;->d:I

    move-object/from16 v28, v0

    move/from16 v34, v3

    move-object/from16 v31, v4

    move/from16 v33, v6

    move-wide/from16 v29, v9

    invoke-direct/range {v27 .. v34}, Lq4/e;-><init>(Le4/o;JLi4/e;ZII)V

    goto/16 :goto_32f

    :goto_3c6
    invoke-virtual {v4, v13, v9, v10, v6}, Lbb/a;->n(IJZ)Ln4/m;

    move-result-object v0

    if-nez v0, :cond_3cf

    :goto_3cc
    move-object/from16 v0, v36

    goto :goto_3fc

    :cond_3cf
    new-instance v3, Lq4/t;

    invoke-direct {v3, v0}, Lq4/t;-><init>(Ln4/m;)V

    new-instance v27, Lq4/e;

    const/16 v33, -0x1

    const/16 v34, -0x1

    move-object/from16 v31, v3

    move-wide/from16 v29, v9

    invoke-direct/range {v27 .. v34}, Lq4/e;-><init>(Le4/o;JLi4/e;ZII)V

    goto/16 :goto_32f

    :goto_3e3
    new-instance v13, Lq4/r;

    iget v0, v2, Lq4/g$a;->c:I

    iget-object v2, v1, Lq4/d;->v:[B

    iget-object v1, v1, Lq4/d;->x:[B

    move/from16 v22, v0

    move-object/from16 v25, v1

    move-object/from16 v24, v2

    move-object/from16 v16, v28

    move-wide/from16 v17, v29

    invoke-direct/range {v13 .. v25}, Lq4/r;-><init>(La5/l;La5/g;Le4/o;JJIILq4/e;[B[B)V

    move-object/from16 v0, v36

    iput-object v13, v0, Le4/e;->b:Le4/c;

    :goto_3fc
    iget-boolean v1, v0, Le4/e;->c:Z

    iget-object v2, v0, Le4/e;->b:Le4/c;

    const/4 v13, 0x0

    iput v13, v0, Le4/e;->a:I

    const/4 v3, 0x0

    iput-object v3, v0, Le4/e;->b:Le4/c;

    iput-boolean v13, v0, Le4/e;->c:Z

    if-eqz v1, :cond_419

    const/4 v4, 0x1

    iput-boolean v4, v5, Lq4/p;->y:Z

    iget-wide v1, v5, Lq4/p;->v:J

    const-wide/16 v3, -0x1

    const/4 v6, 0x0

    move-object/from16 v0, v35

    invoke-virtual/range {v0 .. v6}, Lc4/f;->d(JJLjava/lang/Object;Z)Z

    move-object v1, v5

    return-void

    :cond_419
    move-object v1, v5

    move-object/from16 v0, v35

    if-nez v2, :cond_420

    goto/16 :goto_491

    :cond_420
    iput-wide v7, v1, Lq4/p;->G:J

    iput-object v2, v1, Lq4/p;->z:Le4/c;

    instance-of v3, v2, Lq4/r;

    iget-object v11, v1, Lq4/p;->g:Landroid/os/Handler;

    if-eqz v3, :cond_46e

    move-object v12, v2

    check-cast v12, Lq4/r;

    invoke-virtual {v1}, Lq4/p;->f()Z

    move-result v2

    if-eqz v2, :cond_437

    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, v1, Lq4/p;->x:J

    :cond_437
    iget-object v2, v12, Lq4/r;->k:Lq4/e;

    iget-object v3, v1, Lq4/p;->b:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_447

    invoke-virtual {v3}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v2, :cond_453

    :cond_447
    iget-object v0, v0, Lc4/f;->a:La5/h;

    iput-object v0, v2, Lq4/e;->i:La5/h;

    iget-object v0, v2, Lq4/e;->c:Li4/e;

    invoke-interface {v0, v2}, Li4/e;->f(Li4/f;)V

    invoke-virtual {v3, v2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    :cond_453
    iget-object v0, v12, Le4/c;->d:La5/g;

    iget-wide v2, v0, La5/g;->d:J

    iget v4, v12, Le4/c;->a:I

    iget v5, v12, Le4/c;->b:I

    iget-object v6, v12, Le4/c;->c:Le4/o;

    iget-wide v7, v12, Le4/s;->g:J

    iget-wide v9, v12, Le4/s;->h:J

    if-eqz v11, :cond_46b

    new-instance v0, Lq4/k;

    invoke-direct/range {v0 .. v10}, Lq4/k;-><init>(Lq4/p;JIILe4/o;JJ)V

    invoke-virtual {v11, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_46b
    iput-object v12, v1, Lq4/p;->A:Lq4/r;

    goto :goto_48a

    :cond_46e
    iget-object v0, v2, Le4/c;->d:La5/g;

    iget-wide v3, v0, La5/g;->d:J

    move-wide v5, v3

    iget v4, v2, Le4/c;->a:I

    move-wide v6, v5

    iget v5, v2, Le4/c;->b:I

    iget-object v0, v2, Le4/c;->c:Le4/o;

    if-eqz v11, :cond_48a

    move-wide v2, v6

    move-object v6, v0

    new-instance v0, Lq4/k;

    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    invoke-direct/range {v0 .. v10}, Lq4/k;-><init>(Lq4/p;JIILe4/o;JJ)V

    invoke-virtual {v11, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_48a
    :goto_48a
    iget-object v0, v1, Lq4/p;->C:La5/p;

    iget-object v2, v1, Lq4/p;->z:Le4/c;

    invoke-virtual {v0, v2, v1}, La5/p;->c(La5/p$c;La5/p$a;)V

    :goto_491
    return-void
.end method

.method public final l(La5/p$c;Ljava/io/IOException;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v0, Lq4/p;->z:Le4/c;

    invoke-virtual {v2}, Le4/c;->e()J

    move-result-wide v3

    iget-object v5, v2, Le4/c;->d:La5/g;

    iget-object v5, v5, La5/g;->a:Landroid/net/Uri;

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    cmp-long v9, v3, v7

    if-nez v9, :cond_d5

    instance-of v3, v2, Lq4/r;

    if-nez v3, :cond_21

    instance-of v4, v2, Lq4/d$c;

    if-nez v4, :cond_21

    instance-of v4, v2, Lq4/d$a;

    if-eqz v4, :cond_d5

    :cond_21
    instance-of v4, v1, La5/o;

    if-eqz v4, :cond_d5

    move-object v4, v1

    check-cast v4, La5/o;

    iget v4, v4, La5/o;->a:I

    const/16 v9, 0x194

    if-eq v4, v9, :cond_32

    const/16 v9, 0x19a

    if-ne v4, v9, :cond_d5

    :cond_32
    iget-object v9, v0, Lq4/p;->a:Lq4/d;

    if-eqz v3, :cond_3f

    check-cast v2, Lq4/r;

    iget-object v2, v2, Le4/c;->c:Le4/o;

    invoke-virtual {v9, v2}, Lq4/d;->a(Le4/o;)I

    move-result v2

    goto :goto_4c

    :cond_3f
    instance-of v3, v2, Lq4/d$c;

    if-eqz v3, :cond_48

    check-cast v2, Lq4/d$c;

    iget v2, v2, Lq4/d$c;->j:I

    goto :goto_4c

    :cond_48
    check-cast v2, Lq4/d$a;

    iget v2, v2, Lq4/d$a;->k:I

    :goto_4c
    iget-object v3, v9, Lq4/d;->n:[J

    aget-wide v10, v3, v2

    const/4 v12, 0x0

    cmp-long v13, v10, v7

    if-eqz v13, :cond_57

    const/4 v10, 0x1

    goto :goto_58

    :cond_57
    const/4 v10, 0x0

    :goto_58
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    aput-wide v13, v3, v2

    const-string v3, "): "

    const-string v11, "HlsChunkSource"

    if-eqz v10, :cond_7c

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "Already blacklisted variant ("

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_d5

    :cond_7c
    iget-object v10, v9, Lq4/d;->n:[J

    array-length v13, v10

    const/4 v14, 0x0

    :goto_80
    if-ge v14, v13, :cond_ba

    aget-wide v15, v10, v14

    cmp-long v17, v15, v7

    if-nez v17, :cond_b7

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v6, "Blacklisted variant ("

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v11, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lq4/p;->B:Lq4/r;

    if-nez v2, :cond_ad

    invoke-virtual {v0}, Lq4/p;->f()Z

    move-result v2

    if-nez v2, :cond_ad

    iget-wide v2, v0, Lq4/p;->w:J

    iput-wide v2, v0, Lq4/p;->x:J

    :cond_ad
    const/4 v2, 0x0

    iput-object v2, v0, Lq4/p;->A:Lq4/r;

    iput-object v2, v0, Lq4/p;->z:Le4/c;

    iput-object v2, v0, Lq4/p;->D:Ljava/io/IOException;

    iput v12, v0, Lq4/p;->E:I

    goto :goto_e2

    :cond_b7
    add-int/lit8 v14, v14, 0x1

    goto :goto_80

    :cond_ba
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "Final variant not blacklisted ("

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v11, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v9, Lq4/d;->n:[J

    aput-wide v7, v3, v2

    :cond_d5
    :goto_d5
    iput-object v1, v0, Lq4/p;->D:Ljava/io/IOException;

    iget v2, v0, Lq4/p;->E:I

    add-int/2addr v2, v6

    iput v2, v0, Lq4/p;->E:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, v0, Lq4/p;->F:J

    :goto_e2
    iget-object v2, v0, Lq4/p;->g:Landroid/os/Handler;

    if-eqz v2, :cond_ee

    new-instance v3, Lq4/n;

    invoke-direct {v3, v0, v1}, Lq4/n;-><init>(Lq4/p;Ljava/io/IOException;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_ee
    invoke-virtual {v0}, Lq4/p;->k()V

    return-void
.end method

.method public final m(I)V
    .registers 5

    iget-boolean v0, p0, Lq4/p;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lq4/p;->t(IZ)V

    iget p1, p0, Lq4/p;->m:I

    if-nez p1, :cond_31

    iget-object p1, p0, Lq4/p;->a:Lq4/d;

    const/4 v1, 0x0

    iput-object v1, p1, Lq4/d;->t:Ljava/io/IOException;

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, p0, Lq4/p;->v:J

    iget-boolean p1, p0, Lq4/p;->k:Z

    iget-object v1, p0, Lq4/p;->f:Lc4/f;

    if-eqz p1, :cond_21

    invoke-virtual {v1, p0}, Lc4/f;->c(Ljava/lang/Object;)V

    iput-boolean v0, p0, Lq4/p;->k:Z

    :cond_21
    iget-object p1, p0, Lq4/p;->C:La5/p;

    iget-boolean v0, p1, La5/p;->c:Z

    if-eqz v0, :cond_2b

    invoke-virtual {p1}, La5/p;->a()V

    return-void

    :cond_2b
    invoke-virtual {p0}, Lq4/p;->d()V

    invoke-virtual {v1}, Lc4/f;->b()V

    :cond_31
    return-void
.end method

.method public final n(IJ)V
    .registers 8

    iget-boolean v0, p0, Lq4/p;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lq4/p;->t(IZ)V

    iget-object v1, p0, Lq4/p;->r:[Lcom/google/android/exoplayer/MediaFormat;

    const/4 v2, 0x0

    aput-object v2, v1, p1

    iget-object v1, p0, Lq4/p;->q:[Z

    const/4 v3, 0x0

    aput-boolean v3, v1, p1

    iput-object v2, p0, Lq4/p;->n:Le4/o;

    iget-boolean v1, p0, Lq4/p;->k:Z

    if-nez v1, :cond_22

    iget-object v2, p0, Lq4/p;->f:Lc4/f;

    iget v3, p0, Lq4/p;->c:I

    invoke-virtual {v2, v3, p0}, Lc4/f;->a(ILjava/lang/Object;)V

    iput-boolean v0, p0, Lq4/p;->k:Z

    :cond_22
    iget-object v2, p0, Lq4/p;->a:Lq4/d;

    iget-boolean v3, v2, Lq4/d;->r:Z

    if-eqz v3, :cond_2a

    const-wide/16 p2, 0x0

    :cond_2a
    iget-object v3, p0, Lq4/p;->s:[I

    aget p1, v3, p1

    const/4 v3, -0x1

    if-eq p1, v3, :cond_52

    iget v3, v2, Lq4/d;->j:I

    if-eq p1, v3, :cond_52

    invoke-virtual {v2, p1}, Lq4/d;->d(I)V

    iput-wide p2, p0, Lq4/p;->w:J

    iput-wide p2, p0, Lq4/p;->v:J

    iget-object p1, p0, Lq4/p;->q:[Z

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([ZZ)V

    iget-boolean p1, v2, Lq4/d;->a:Z

    if-eqz p1, :cond_4e

    iget-object p1, v2, Lq4/d;->g:Lbb/a;

    iget-object p1, p1, Lbb/a;->a:Ljava/lang/Object;

    check-cast p1, Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->clear()V

    :cond_4e
    invoke-virtual {p0, p2, p3}, Lq4/p;->s(J)V

    return-void

    :cond_52
    iget p1, p0, Lq4/p;->m:I

    if-ne p1, v0, :cond_69

    iput-wide p2, p0, Lq4/p;->w:J

    if-eqz v1, :cond_64

    iget-wide v0, p0, Lq4/p;->v:J

    cmp-long p1, v0, p2

    if-nez p1, :cond_64

    invoke-virtual {p0}, Lq4/p;->k()V

    return-void

    :cond_64
    iput-wide p2, p0, Lq4/p;->v:J

    invoke-virtual {p0, p2, p3}, Lq4/p;->s(J)V

    :cond_69
    return-void
.end method

.method public final o()Lc4/d0$a;
    .registers 2

    iget v0, p0, Lq4/p;->i:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lq4/p;->i:I

    return-object p0
.end method

.method public final p(IJLc4/a0;Lc4/c0;)I
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p5

    iget-boolean v2, v0, Lq4/p;->j:Z

    invoke-static {v2}, La1/h;->f(Z)V

    move-wide/from16 v2, p2

    iput-wide v2, v0, Lq4/p;->v:J

    iget-object v2, v0, Lq4/p;->q:[Z

    aget-boolean v2, v2, p1

    if-nez v2, :cond_157

    invoke-virtual {v0}, Lq4/p;->f()Z

    move-result v2

    if-eqz v2, :cond_1b

    goto/16 :goto_157

    :cond_1b
    invoke-virtual {v0}, Lq4/p;->e()Lq4/e;

    move-result-object v2

    invoke-virtual {v2}, Lq4/e;->g()Z

    move-result v3

    iget-object v4, v2, Lq4/e;->d:Landroid/util/SparseArray;

    if-nez v3, :cond_29

    goto/16 :goto_157

    :cond_29
    iget-object v3, v2, Lq4/e;->a:Le4/o;

    iget-object v5, v0, Lq4/p;->n:Le4/o;

    invoke-virtual {v3, v5}, Le4/o;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_41

    iget-wide v5, v2, Lq4/e;->b:J

    iget-object v7, v0, Lq4/p;->g:Landroid/os/Handler;

    if-eqz v7, :cond_41

    new-instance v8, Lq4/o;

    invoke-direct {v8, v0, v3, v5, v6}, Lq4/o;-><init>(Lq4/p;Le4/o;J)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_41
    iput-object v3, v0, Lq4/p;->n:Le4/o;

    iget-object v3, v0, Lq4/p;->b:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v5

    const/4 v7, 0x1

    if-le v5, v7, :cond_dd

    invoke-virtual {v3, v7}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lq4/e;

    invoke-virtual {v2}, Lq4/e;->g()Z

    move-result v8

    invoke-static {v8}, La1/h;->f(Z)V

    iget-boolean v8, v2, Lq4/e;->l:Z

    if-nez v8, :cond_dd

    iget-boolean v8, v5, Lq4/e;->e:Z

    if-eqz v8, :cond_dd

    invoke-virtual {v5}, Lq4/e;->g()Z

    move-result v8

    if-nez v8, :cond_69

    goto/16 :goto_dd

    :cond_69
    invoke-virtual {v2}, Lq4/e;->g()Z

    move-result v8

    invoke-static {v8}, La1/h;->f(Z)V

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    :goto_76
    if-ge v9, v8, :cond_d8

    invoke-virtual {v4, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Li4/c;

    iget-object v12, v5, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v12, v9}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Li4/c;

    iget-object v13, v11, Li4/c;->b:Lc4/c0;

    iget-wide v14, v11, Li4/c;->e:J

    const-wide/high16 v16, -0x8000000000000000L

    cmp-long v18, v14, v16

    if-eqz v18, :cond_93

    const/16 p3, 0x1

    goto :goto_d3

    :cond_93
    iget-object v14, v11, Li4/c;->a:Li4/k;

    invoke-virtual {v14, v13}, Li4/k;->b(Lc4/c0;)Z

    move-result v14

    if-eqz v14, :cond_9e

    iget-wide v14, v13, Lc4/c0;->e:J

    goto :goto_a4

    :cond_9e
    iget-wide v14, v11, Li4/c;->d:J

    const-wide/16 v16, 0x1

    add-long v14, v14, v16

    :goto_a4
    iget-object v12, v12, Li4/c;->a:Li4/k;

    :goto_a6
    invoke-virtual {v12, v13}, Li4/k;->b(Lc4/c0;)Z

    move-result v16

    const/16 p3, 0x1

    if-eqz v16, :cond_c6

    iget-wide v6, v13, Lc4/c0;->e:J

    cmp-long v16, v6, v14

    if-ltz v16, :cond_bb

    iget v6, v13, Lc4/c0;->d:I

    and-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_bb

    goto :goto_c6

    :cond_bb
    iget-object v6, v12, Li4/k;->c:Li4/k$a;

    invoke-virtual {v6}, Li4/k$a;->a()J

    move-result-wide v6

    invoke-virtual {v12, v6, v7}, Li4/k;->a(J)V

    const/4 v7, 0x1

    goto :goto_a6

    :cond_c6
    :goto_c6
    invoke-virtual {v12, v13}, Li4/k;->b(Lc4/c0;)Z

    move-result v6

    if-eqz v6, :cond_d2

    iget-wide v6, v13, Lc4/c0;->e:J

    iput-wide v6, v11, Li4/c;->e:J

    const/4 v7, 0x1

    goto :goto_d3

    :cond_d2
    const/4 v7, 0x0

    :goto_d3
    and-int/2addr v10, v7

    add-int/lit8 v9, v9, 0x1

    const/4 v7, 0x1

    goto :goto_76

    :cond_d8
    const/16 p3, 0x1

    iput-boolean v10, v2, Lq4/e;->l:Z

    goto :goto_df

    :cond_dd
    :goto_dd
    const/16 p3, 0x1

    :goto_df
    iget-object v4, v0, Lq4/p;->t:[I

    aget v4, v4, p1

    const/4 v5, 0x0

    :cond_e4
    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v6

    add-int/lit8 v5, v5, 0x1

    if-le v6, v5, :cond_ff

    invoke-virtual {v2, v4}, Lq4/e;->c(I)Z

    move-result v6

    if-nez v6, :cond_ff

    invoke-virtual {v3, v5}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq4/e;

    invoke-virtual {v2}, Lq4/e;->g()Z

    move-result v6

    if-nez v6, :cond_e4

    goto :goto_157

    :cond_ff
    invoke-virtual {v2}, Lq4/e;->g()Z

    move-result v3

    invoke-static {v3}, La1/h;->f(Z)V

    iget-object v3, v2, Lq4/e;->h:[Lcom/google/android/exoplayer/MediaFormat;

    aget-object v3, v3, v4

    if-eqz v3, :cond_124

    iget-object v5, v0, Lq4/p;->r:[Lcom/google/android/exoplayer/MediaFormat;

    aget-object v5, v5, p1

    invoke-virtual {v3, v5}, Lcom/google/android/exoplayer/MediaFormat;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_120

    move-object/from16 v5, p4

    iput-object v3, v5, Lc4/a0;->a:Ljava/lang/Object;

    iget-object v1, v0, Lq4/p;->r:[Lcom/google/android/exoplayer/MediaFormat;

    aput-object v3, v1, p1

    const/4 v1, -0x4

    return v1

    :cond_120
    iget-object v5, v0, Lq4/p;->r:[Lcom/google/android/exoplayer/MediaFormat;

    aput-object v3, v5, p1

    :cond_124
    invoke-virtual {v2}, Lq4/e;->g()Z

    move-result v3

    invoke-static {v3}, La1/h;->f(Z)V

    iget-object v2, v2, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v2, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li4/c;

    invoke-virtual {v2, v1}, Li4/c;->c(Lc4/c0;)Z

    move-result v2

    if-eqz v2, :cond_151

    iget-wide v2, v1, Lc4/c0;->e:J

    iget-wide v4, v0, Lq4/p;->w:J

    cmp-long v6, v2, v4

    if-gez v6, :cond_143

    const/4 v7, 0x1

    goto :goto_144

    :cond_143
    const/4 v7, 0x0

    :goto_144
    iget v2, v1, Lc4/c0;->d:I

    if-eqz v7, :cond_14b

    const/high16 v6, 0x8000000

    goto :goto_14c

    :cond_14b
    const/4 v6, 0x0

    :goto_14c
    or-int/2addr v2, v6

    iput v2, v1, Lc4/c0;->d:I

    const/4 v1, -0x3

    return v1

    :cond_151
    iget-boolean v1, v0, Lq4/p;->y:Z

    if-eqz v1, :cond_157

    const/4 v1, -0x1

    return v1

    :cond_157
    :goto_157
    const/4 v1, -0x2

    return v1
.end method

.method public final q(IJ)Z
    .registers 15

    iget-boolean v0, p0, Lq4/p;->j:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Lq4/p;->p:[Z

    aget-boolean v0, v0, p1

    invoke-static {v0}, La1/h;->f(Z)V

    iput-wide p2, p0, Lq4/p;->v:J

    iget-object p2, p0, Lq4/p;->b:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p3, :cond_61

    invoke-virtual {p0}, Lq4/p;->e()Lq4/e;

    move-result-object p3

    iget-wide v2, p0, Lq4/p;->v:J

    invoke-virtual {p3}, Lq4/e;->g()Z

    move-result v4

    if-nez v4, :cond_25

    goto :goto_61

    :cond_25
    const/4 v4, 0x0

    :goto_26
    iget-object v5, p0, Lq4/p;->u:[Z

    array-length v6, v5

    if-ge v4, v6, :cond_61

    aget-boolean v5, v5, v4

    if-nez v5, :cond_5e

    invoke-virtual {p3}, Lq4/e;->g()Z

    move-result v5

    invoke-static {v5}, La1/h;->f(Z)V

    iget-object v5, p3, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Li4/c;

    iget-object v6, v5, Li4/c;->b:Lc4/c0;

    iget-object v7, v5, Li4/c;->a:Li4/k;

    :goto_42
    invoke-virtual {v7, v6}, Li4/k;->b(Lc4/c0;)Z

    move-result v8

    if-eqz v8, :cond_5a

    iget-wide v8, v6, Lc4/c0;->e:J

    cmp-long v10, v8, v2

    if-gez v10, :cond_5a

    iget-object v8, v7, Li4/k;->c:Li4/k$a;

    invoke-virtual {v8}, Li4/k$a;->a()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Li4/k;->a(J)V

    iput-boolean v0, v5, Li4/c;->c:Z

    goto :goto_42

    :cond_5a
    const-wide/high16 v6, -0x8000000000000000L

    iput-wide v6, v5, Li4/c;->d:J

    :cond_5e
    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    :cond_61
    :goto_61
    invoke-virtual {p0}, Lq4/p;->k()V

    iget-boolean p3, p0, Lq4/p;->y:Z

    if-eqz p3, :cond_69

    goto :goto_94

    :cond_69
    invoke-virtual {p0}, Lq4/p;->f()Z

    move-result p3

    if-nez p3, :cond_98

    invoke-virtual {p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_76

    goto :goto_98

    :cond_76
    const/4 p3, 0x0

    :goto_77
    invoke-virtual {p2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-ge p3, v2, :cond_98

    invoke-virtual {p2, p3}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq4/e;

    invoke-virtual {v2}, Lq4/e;->g()Z

    move-result v3

    if-nez v3, :cond_8a

    goto :goto_98

    :cond_8a
    iget-object v3, p0, Lq4/p;->t:[I

    aget v3, v3, p1

    invoke-virtual {v2, v3}, Lq4/e;->c(I)Z

    move-result v2

    if-eqz v2, :cond_95

    :goto_94
    return v0

    :cond_95
    add-int/lit8 p3, p3, 0x1

    goto :goto_77

    :cond_98
    :goto_98
    return v1
.end method

.method public final r(La5/p$c;)V
    .registers 20

    move-object/from16 v1, p0

    iget-object v0, v1, Lq4/p;->z:Le4/c;

    const/4 v2, 0x1

    move-object/from16 v3, p1

    if-ne v3, v0, :cond_b

    const/4 v0, 0x1

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    invoke-static {v0}, La1/h;->f(Z)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iget-wide v3, v1, Lq4/p;->G:J

    sub-long v13, v11, v3

    iget-object v0, v1, Lq4/p;->z:Le4/c;

    instance-of v3, v0, Lq4/d$c;

    iget-object v4, v1, Lq4/p;->a:Lq4/d;

    if-eqz v3, :cond_46

    check-cast v0, Lq4/d$c;

    iget-object v3, v0, Le4/n;->g:[B

    iput-object v3, v4, Lq4/d;->q:[B

    iget v3, v0, Lq4/d$c;->j:I

    iget-object v0, v0, Lq4/d$c;->n:Lq4/g;

    iget-object v5, v4, Lq4/d;->m:[J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    aput-wide v6, v5, v3

    iget-object v5, v4, Lq4/d;->l:[Lq4/g;

    aput-object v0, v5, v3

    iget-boolean v3, v4, Lq4/d;->r:Z

    iget-boolean v5, v0, Lq4/g;->f:Z

    or-int/2addr v3, v5

    iput-boolean v3, v4, Lq4/d;->r:Z

    if-eqz v3, :cond_41

    const-wide/16 v5, -0x1

    goto :goto_43

    :cond_41
    iget-wide v5, v0, Lq4/g;->g:J

    :goto_43
    iput-wide v5, v4, Lq4/d;->s:J

    goto :goto_5b

    :cond_46
    instance-of v3, v0, Lq4/d$a;

    if-eqz v3, :cond_5b

    check-cast v0, Lq4/d$a;

    iget-object v3, v0, Le4/n;->g:[B

    iput-object v3, v4, Lq4/d;->q:[B

    iget-object v3, v0, Le4/c;->d:La5/g;

    iget-object v3, v3, La5/g;->a:Landroid/net/Uri;

    iget-object v5, v0, Lq4/d$a;->j:Ljava/lang/String;

    iget-object v0, v0, Lq4/d$a;->l:[B

    invoke-virtual {v4, v3, v5, v0}, Lq4/d;->e(Landroid/net/Uri;Ljava/lang/String;[B)V

    :cond_5b
    :goto_5b
    iget-object v0, v1, Lq4/p;->z:Le4/c;

    instance-of v3, v0, Lq4/r;

    iget-object v4, v1, Lq4/p;->g:Landroid/os/Handler;

    if-eqz v3, :cond_9c

    iget-object v3, v1, Lq4/p;->A:Lq4/r;

    if-ne v0, v3, :cond_68

    goto :goto_69

    :cond_68
    const/4 v2, 0x0

    :goto_69
    invoke-static {v2}, La1/h;->f(Z)V

    iget-object v0, v1, Lq4/p;->A:Lq4/r;

    iput-object v0, v1, Lq4/p;->B:Lq4/r;

    iget-object v0, v1, Lq4/p;->z:Le4/c;

    invoke-virtual {v0}, Le4/c;->e()J

    move-result-wide v2

    iget-object v0, v1, Lq4/p;->A:Lq4/r;

    move-object v5, v4

    iget v4, v0, Le4/c;->a:I

    move-object v6, v5

    iget v5, v0, Le4/c;->b:I

    move-object v7, v6

    iget-object v6, v0, Le4/c;->c:Le4/o;

    move-object v9, v7

    iget-wide v7, v0, Le4/s;->g:J

    iget-wide v0, v0, Le4/s;->h:J

    if-eqz v9, :cond_99

    move-wide/from16 v16, v0

    move-object v1, v9

    move-wide/from16 v9, v16

    new-instance v0, Lq4/l;

    move-object v15, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v14}, Lq4/l;-><init>(Lq4/p;JIILe4/o;JJJJ)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b7

    :cond_99
    move-object/from16 v1, p0

    goto :goto_b7

    :cond_9c
    move-object v15, v4

    invoke-virtual {v0}, Le4/c;->e()J

    move-result-wide v2

    iget-object v0, v1, Lq4/p;->z:Le4/c;

    iget v4, v0, Le4/c;->a:I

    iget v5, v0, Le4/c;->b:I

    iget-object v6, v0, Le4/c;->c:Le4/o;

    if-eqz v15, :cond_b7

    new-instance v0, Lq4/l;

    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    invoke-direct/range {v0 .. v14}, Lq4/l;-><init>(Lq4/p;JIILe4/o;JJJJ)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_b7
    :goto_b7
    const/4 v0, 0x0

    iput-object v0, v1, Lq4/p;->A:Lq4/r;

    iput-object v0, v1, Lq4/p;->z:Le4/c;

    iput-object v0, v1, Lq4/p;->D:Ljava/io/IOException;

    const/4 v0, 0x0

    iput v0, v1, Lq4/p;->E:I

    invoke-virtual {v1}, Lq4/p;->k()V

    return-void
.end method

.method public final release()V
    .registers 4

    iget v0, p0, Lq4/p;->i:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Lq4/p;->i:I

    sub-int/2addr v0, v2

    iput v0, p0, Lq4/p;->i:I

    if-nez v0, :cond_2a

    iget-object v0, p0, Lq4/p;->C:La5/p;

    if-eqz v0, :cond_2a

    iget-boolean v0, p0, Lq4/p;->k:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Lq4/p;->f:Lc4/f;

    invoke-virtual {v0, p0}, Lc4/f;->c(Ljava/lang/Object;)V

    iput-boolean v1, p0, Lq4/p;->k:Z

    :cond_22
    iget-object v0, p0, Lq4/p;->C:La5/p;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, La5/p;->b(Li4/g$a;)V

    iput-object v1, p0, Lq4/p;->C:La5/p;

    :cond_2a
    return-void
.end method

.method public final s(J)V
    .registers 3

    iput-wide p1, p0, Lq4/p;->x:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Lq4/p;->y:Z

    iget-object p1, p0, Lq4/p;->C:La5/p;

    iget-boolean p2, p1, La5/p;->c:Z

    if-eqz p2, :cond_f

    invoke-virtual {p1}, La5/p;->a()V

    return-void

    :cond_f
    invoke-virtual {p0}, Lq4/p;->d()V

    invoke-virtual {p0}, Lq4/p;->k()V

    return-void
.end method

.method public final t(IZ)V
    .registers 7

    iget-object v0, p0, Lq4/p;->p:[Z

    aget-boolean v0, v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, p2, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Lq4/p;->t:[I

    aget v0, v0, p1

    iget-object v3, p0, Lq4/p;->u:[Z

    aget-boolean v3, v3, v0

    if-eq v3, p2, :cond_19

    const/4 v1, 0x1

    :cond_19
    invoke-static {v1}, La1/h;->f(Z)V

    iget-object v1, p0, Lq4/p;->p:[Z

    aput-boolean p2, v1, p1

    iget-object p1, p0, Lq4/p;->u:[Z

    aput-boolean p2, p1, v0

    iget p1, p0, Lq4/p;->m:I

    if-eqz p2, :cond_29

    goto :goto_2a

    :cond_29
    const/4 v2, -0x1

    :goto_2a
    add-int/2addr p1, v2

    iput p1, p0, Lq4/p;->m:I

    return-void
.end method

###### Class q4.p.a (q4.p$a)
.class public interface abstract Lq4/p$a;
.super Ljava/lang/Object;

# interfaces
.implements Le4/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation
