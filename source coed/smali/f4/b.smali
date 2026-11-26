###### Class f4.b (f4.b)
.class public final Lf4/b;
.super Ljava/lang/Object;

# interfaces
.implements Le4/l;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Lf4/b$a;

.field public final c:La5/l;

.field public final d:Le4/p;

.field public final e:Le4/p$b;

.field public final f:Lb5/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lb5/h<",
            "Lg4/d;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lf4/d;

.field public final h:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lf4/b$b;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lf4/b$c;",
            ">;"
        }
    .end annotation
.end field

.field public final j:La4/b;

.field public final k:J

.field public final l:J

.field public final m:[J

.field public final n:Z

.field public final o:I

.field public p:Lg4/d;

.field public q:Lg4/d;

.field public r:Lf4/b$b;

.field public s:I

.field public t:Lc4/g0;

.field public u:Z

.field public v:Z

.field public w:Z

.field public x:Ljava/io/IOException;


# direct methods
.method public constructor <init>(Lb5/h;Lf4/d;La5/l;Le4/p$a;JLandroid/os/Handler;Lf4/b$a;I)V
    .registers 14

    iget-object v0, p1, Lb5/h;->l:Ljava/lang/Object;

    check-cast v0, Lg4/d;

    new-instance v1, La4/b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const-wide/16 v2, 0x3e8

    mul-long p5, p5, v2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf4/b;->f:Lb5/h;

    iput-object v0, p0, Lf4/b;->p:Lg4/d;

    iput-object p2, p0, Lf4/b;->g:Lf4/d;

    iput-object p3, p0, Lf4/b;->c:La5/l;

    iput-object p4, p0, Lf4/b;->d:Le4/p;

    iput-object v1, p0, Lf4/b;->j:La4/b;

    const-wide/32 p1, 0x1c9c380

    iput-wide p1, p0, Lf4/b;->k:J

    iput-wide p5, p0, Lf4/b;->l:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lf4/b;->v:Z

    iput-object p7, p0, Lf4/b;->a:Landroid/os/Handler;

    iput-object p8, p0, Lf4/b;->b:Lf4/b$a;

    iput p9, p0, Lf4/b;->o:I

    new-instance p1, Le4/p$b;

    invoke-direct {p1}, Le4/p$b;-><init>()V

    iput-object p1, p0, Lf4/b;->e:Le4/p$b;

    const/4 p1, 0x2

    new-array p1, p1, [J

    iput-object p1, p0, Lf4/b;->m:[J

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lf4/b;->i:Landroid/util/SparseArray;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lf4/b;->h:Ljava/util/ArrayList;

    iget-boolean p1, v0, Lg4/d;->c:Z

    iput-boolean p1, p0, Lf4/b;->n:Z

    return-void
.end method

.method public static h(Le4/o;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Le4/o;->b:Ljava/lang/String;

    iget-object p0, p0, Le4/o;->i:Ljava/lang/String;

    invoke-static {v0}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-static {p0}, Lb5/i;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_15
    invoke-static {v0}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "video"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-static {p0}, Lb5/i;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_26
    invoke-static {v0}, Lf4/b;->k(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2d

    return-object v0

    :cond_2d
    const-string v1, "application/mp4"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    const-string v0, "stpp"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    const-string p0, "application/ttml+xml"

    return-object p0

    :cond_40
    const-string v0, "wvtt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4b

    const-string p0, "application/x-mp4vtt"

    return-object p0

    :cond_4b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static i(ILe4/o;Ljava/lang/String;J)Lcom/google/android/exoplayer/MediaFormat;
    .registers 19

    if-eqz p0, :cond_36

    const/4 v1, 0x1

    if-eq p0, v1, :cond_1f

    const/4 v1, 0x2

    if-eq p0, v1, :cond_a

    const/4 p0, 0x0

    return-object p0

    :cond_a
    iget-object v5, p1, Le4/o;->a:Ljava/lang/String;

    iget p0, p1, Le4/o;->c:I

    iget-object v7, p1, Le4/o;->j:Ljava/lang/String;

    const-wide v3, 0x7fffffffffffffffL

    move v0, p0

    move-object/from16 v6, p2

    move-wide/from16 v1, p3

    invoke-static/range {v0 .. v7}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p0

    return-object p0

    :cond_1f
    iget-object p0, p1, Le4/o;->a:Ljava/lang/String;

    iget v2, p1, Le4/o;->c:I

    iget v6, p1, Le4/o;->g:I

    iget v7, p1, Le4/o;->h:I

    iget-object v9, p1, Le4/o;->j:Ljava/lang/String;

    const/4 v10, -0x1

    const/4 v3, -0x1

    const/4 v8, 0x0

    move-object v0, p0

    move-object/from16 v1, p2

    move-wide/from16 v4, p3

    invoke-static/range {v0 .. v10}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p0

    return-object p0

    :cond_36
    iget-object p0, p1, Le4/o;->a:Ljava/lang/String;

    iget v2, p1, Le4/o;->c:I

    iget v6, p1, Le4/o;->d:I

    iget v7, p1, Le4/o;->e:I

    const/4 v12, -0x1

    const/4 v13, 0x0

    const/4 v3, -0x1

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/high16 v10, -0x40800000    # -1.0f

    const/4 v11, 0x0

    move-object v0, p0

    move-object/from16 v1, p2

    move-wide/from16 v4, p3

    invoke-static/range {v0 .. v13}, Lcom/google/android/exoplayer/MediaFormat;->i(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;IF[BILcom/google/android/exoplayer/ColorInfo;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p0

    return-object p0
.end method

.method public static k(Ljava/lang/String;)Z
    .registers 2

    const-string v0, "text/vtt"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "application/ttml+xml"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final a()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lf4/b;->x:Ljava/io/IOException;

    if-nez v0, :cond_15

    iget-object v0, p0, Lf4/b;->f:Lb5/h;

    if-eqz v0, :cond_14

    iget-object v1, v0, Lb5/h;->k:Lb5/h$b;

    if-eqz v1, :cond_14

    iget v2, v0, Lb5/h;->i:I

    iget v0, v0, Lb5/h;->c:I

    if-gt v2, v0, :cond_13

    goto :goto_14

    :cond_13
    throw v1

    :cond_14
    :goto_14
    return-void

    :cond_15
    throw v0
.end method

.method public final b(I)Lcom/google/android/exoplayer/MediaFormat;
    .registers 3

    iget-object v0, p0, Lf4/b;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lf4/b$b;

    iget-object p1, p1, Lf4/b$b;->a:Lcom/google/android/exoplayer/MediaFormat;

    return-object p1
.end method

.method public final c(Le4/c;)V
    .registers 7

    instance-of v0, p1, Le4/r;

    if-eqz v0, :cond_47

    check-cast p1, Le4/r;

    iget-object v0, p1, Le4/c;->c:Le4/o;

    iget-object v0, v0, Le4/o;->a:Ljava/lang/String;

    iget-object v1, p0, Lf4/b;->i:Landroid/util/SparseArray;

    iget v2, p1, Le4/c;->e:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf4/b$c;

    if-nez v1, :cond_17

    goto :goto_47

    :cond_17
    iget-object v2, v1, Lf4/b$c;->c:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf4/b$d;

    iget-object v2, p1, Le4/r;->h:Lcom/google/android/exoplayer/MediaFormat;

    if-eqz v2, :cond_25

    iput-object v2, v0, Lf4/b$d;->d:Lcom/google/android/exoplayer/MediaFormat;

    :cond_25
    iget-object v2, v0, Lf4/b$d;->c:Lf4/c;

    if-nez v2, :cond_3d

    iget-object v2, p1, Le4/r;->j:Li4/l;

    if-eqz v2, :cond_3d

    new-instance v3, Lcom/google/android/gms/internal/cast/m;

    check-cast v2, Li4/a;

    iget-object v4, p1, Le4/c;->d:La5/g;

    iget-object v4, v4, La5/g;->a:Landroid/net/Uri;

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    invoke-direct {v3, v2}, Lcom/google/android/gms/internal/cast/m;-><init>(Ljava/lang/Object;)V

    iput-object v3, v0, Lf4/b$d;->c:Lf4/c;

    :cond_3d
    iget-object v0, v1, Lf4/b$c;->e:Lh4/a;

    if-nez v0, :cond_47

    iget-object p1, p1, Le4/r;->i:Lh4/a;

    if-eqz p1, :cond_47

    iput-object p1, v1, Lf4/b$c;->e:Lh4/a;

    :cond_47
    :goto_47
    return-void
.end method

.method public final d(Ljava/util/List;JLe4/e;)V
    .registers 51
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Le4/s;",
            ">;J",
            "Le4/e;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v7, p4

    iget-object v1, v0, Lf4/b;->x:Ljava/io/IOException;

    const/4 v8, 0x0

    if-eqz v1, :cond_c

    iput-object v8, v7, Le4/e;->b:Le4/c;

    return-void

    :cond_c
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v9, v0, Lf4/b;->e:Le4/p$b;

    iput v1, v9, Le4/p$b;->a:I

    iget-object v1, v9, Le4/p$b;->c:Le4/o;

    if-eqz v1, :cond_22

    iget-boolean v1, v0, Lf4/b;->w:Z

    if-nez v1, :cond_1d

    goto :goto_22

    :cond_1d
    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    goto :goto_3f

    :cond_22
    :goto_22
    iget-object v1, v0, Lf4/b;->r:Lf4/b$b;

    iget-object v5, v1, Lf4/b$b;->f:[Le4/o;

    if-eqz v5, :cond_34

    iget-object v1, v0, Lf4/b;->d:Le4/p;

    iget-object v6, v0, Lf4/b;->e:Le4/p$b;

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    invoke-interface/range {v1 .. v6}, Le4/p;->a(Ljava/util/List;J[Le4/o;Le4/p$b;)V

    goto :goto_3f

    :cond_34
    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    iget-object v1, v1, Lf4/b$b;->e:Le4/o;

    iput-object v1, v9, Le4/p$b;->c:Le4/o;

    const/4 v1, 0x2

    iput v1, v9, Le4/p$b;->b:I

    :goto_3f
    iget-object v1, v9, Le4/p$b;->c:Le4/o;

    iget v5, v9, Le4/p$b;->a:I

    iput v5, v7, Le4/e;->a:I

    if-nez v1, :cond_4a

    iput-object v8, v7, Le4/e;->b:Le4/c;

    return-void

    :cond_4a
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ne v5, v6, :cond_5e

    iget-object v5, v7, Le4/e;->b:Le4/c;

    if-eqz v5, :cond_5e

    iget-object v5, v5, Le4/c;->c:Le4/o;

    invoke-virtual {v5, v1}, Le4/o;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5e

    goto/16 :goto_14d

    :cond_5e
    iput-object v8, v7, Le4/e;->b:Le4/c;

    iget-object v5, v0, Lf4/b;->t:Lc4/g0;

    iget-object v6, v0, Lf4/b;->m:[J

    invoke-interface {v5, v6}, Lc4/g0;->a([J)[J

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v5

    iget-boolean v10, v0, Lf4/b;->n:Z

    iget-object v11, v0, Lf4/b;->i:Landroid/util/SparseArray;

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v5, :cond_e3

    if-eqz v10, :cond_9d

    const-wide/16 v14, 0x0

    cmp-long v5, v3, v14

    if-eqz v5, :cond_7d

    iput-boolean v12, v0, Lf4/b;->v:Z

    :cond_7d
    iget-boolean v5, v0, Lf4/b;->v:Z

    if-eqz v5, :cond_8d

    aget-wide v3, v6, v12

    aget-wide v5, v6, v13

    iget-wide v14, v0, Lf4/b;->k:J

    sub-long/2addr v5, v14

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    goto :goto_9d

    :cond_8d
    aget-wide v14, v6, v13

    const-wide/16 v16, 0x1

    sub-long v14, v14, v16

    invoke-static {v3, v4, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    aget-wide v5, v6, v12

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    :cond_9d
    :goto_9d
    invoke-virtual {v11, v12}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lf4/b$c;

    iget-wide v5, v5, Lf4/b$c;->h:J

    cmp-long v10, v3, v5

    if-gez v10, :cond_b0

    invoke-virtual {v11, v12}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lf4/b$c;

    goto :goto_e0

    :cond_b0
    const/4 v5, 0x0

    :goto_b1
    invoke-virtual {v11}, Landroid/util/SparseArray;->size()I

    move-result v6

    sub-int/2addr v6, v13

    if-ge v5, v6, :cond_d5

    invoke-virtual {v11, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf4/b$c;

    iget-boolean v10, v6, Lf4/b$c;->f:Z

    if-nez v10, :cond_cd

    iget-wide v14, v6, Lf4/b$c;->i:J

    cmp-long v10, v3, v14

    if-gez v10, :cond_ca

    move-object v5, v6

    goto :goto_e0

    :cond_ca
    add-int/lit8 v5, v5, 0x1

    goto :goto_b1

    :cond_cd
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Period has unbounded index"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_d5
    invoke-virtual {v11}, Landroid/util/SparseArray;->size()I

    move-result v5

    sub-int/2addr v5, v13

    invoke-virtual {v11, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lf4/b$c;

    :goto_e0
    const/4 v10, 0x1

    goto/16 :goto_193

    :cond_e3
    iget-boolean v5, v0, Lf4/b;->v:Z

    if-eqz v5, :cond_e9

    iput-boolean v12, v0, Lf4/b;->v:Z

    :cond_e9
    iget v5, v7, Le4/e;->a:I

    sub-int/2addr v5, v13

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Le4/s;

    iget-wide v14, v5, Le4/s;->h:J

    iget v8, v5, Le4/s;->i:I

    const/16 v17, 0x0

    iget-object v12, v5, Le4/c;->c:Le4/o;

    iget v5, v5, Le4/c;->e:I

    if-eqz v10, :cond_10c

    aget-wide v18, v6, v17

    cmp-long v10, v14, v18

    if-gez v10, :cond_10c

    new-instance v1, Lc4/a;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    iput-object v1, v0, Lf4/b;->x:Ljava/io/IOException;

    return-void

    :cond_10c
    iget-object v10, v0, Lf4/b;->p:Lg4/d;

    iget-boolean v10, v10, Lg4/d;->c:Z

    if-eqz v10, :cond_119

    aget-wide v18, v6, v13

    cmp-long v6, v14, v18

    if-ltz v6, :cond_119

    goto :goto_14d

    :cond_119
    invoke-virtual {v11}, Landroid/util/SparseArray;->size()I

    move-result v6

    sub-int/2addr v6, v13

    invoke-virtual {v11, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf4/b$c;

    iget v10, v6, Lf4/b$c;->a:I

    const/4 v14, -0x1

    if-ne v5, v10, :cond_14e

    iget-object v6, v6, Lf4/b$c;->c:Ljava/util/HashMap;

    iget-object v10, v12, Le4/o;->a:Ljava/lang/String;

    invoke-virtual {v6, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf4/b$d;

    add-int/lit8 v10, v8, 0x1

    iget-object v15, v6, Lf4/b$d;->c:Lf4/c;

    iget-wide v3, v6, Lf4/b$d;->f:J

    invoke-interface {v15, v3, v4}, Lf4/c;->l(J)I

    move-result v3

    if-ne v3, v14, :cond_140

    goto :goto_14e

    :cond_140
    iget v4, v6, Lf4/b$d;->g:I

    add-int/2addr v3, v4

    if-le v10, v3, :cond_14e

    iget-object v1, v0, Lf4/b;->p:Lg4/d;

    iget-boolean v1, v1, Lg4/d;->c:Z

    if-nez v1, :cond_14d

    iput-boolean v13, v7, Le4/e;->c:Z

    :cond_14d
    :goto_14d
    return-void

    :cond_14e
    :goto_14e
    invoke-virtual {v11, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf4/b$c;

    if-nez v3, :cond_162

    const/4 v4, 0x0

    invoke-virtual {v11, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lf4/b$c;

    move-wide/from16 v3, p2

    goto/16 :goto_e0

    :cond_162
    iget-boolean v4, v3, Lf4/b$c;->f:Z

    if-nez v4, :cond_18e

    iget-object v4, v3, Lf4/b$c;->c:Ljava/util/HashMap;

    iget-object v6, v12, Le4/o;->a:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lf4/b$d;

    add-int/2addr v8, v13

    iget-object v6, v4, Lf4/b$d;->c:Lf4/c;

    const/4 v10, 0x1

    iget-wide v12, v4, Lf4/b$d;->f:J

    invoke-interface {v6, v12, v13}, Lf4/c;->l(J)I

    move-result v6

    if-ne v6, v14, :cond_17d

    goto :goto_18f

    :cond_17d
    iget v4, v4, Lf4/b$d;->g:I

    add-int/2addr v6, v4

    if-le v8, v6, :cond_18f

    add-int/2addr v5, v10

    invoke-virtual {v11, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lf4/b$c;

    move-wide/from16 v3, p2

    const/4 v13, 0x1

    goto :goto_193

    :cond_18e
    const/4 v10, 0x1

    :cond_18f
    :goto_18f
    move-object v5, v3

    const/4 v13, 0x0

    move-wide/from16 v3, p2

    :goto_193
    iget-object v6, v5, Lf4/b$c;->c:Ljava/util/HashMap;

    iget-object v1, v1, Le4/o;->a:Ljava/lang/String;

    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf4/b$d;

    iget-object v6, v1, Lf4/b$d;->b:Lg4/h;

    iget-wide v11, v1, Lf4/b$d;->e:J

    iget-object v8, v1, Lf4/b$d;->d:Lcom/google/android/exoplayer/MediaFormat;

    if-nez v8, :cond_1a8

    iget-object v14, v6, Lg4/h;->e:Lg4/g;

    goto :goto_1a9

    :cond_1a8
    const/4 v14, 0x0

    :goto_1a9
    iget-object v15, v1, Lf4/b$d;->c:Lf4/c;

    if-nez v15, :cond_1b2

    invoke-virtual {v6}, Lg4/h;->e()Lg4/g;

    move-result-object v15

    goto :goto_1b3

    :cond_1b2
    const/4 v15, 0x0

    :goto_1b3
    if-nez v14, :cond_297

    if-eqz v15, :cond_1b9

    goto/16 :goto_297

    :cond_1b9
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1ce

    iget-object v2, v1, Lf4/b$d;->c:Lf4/c;

    sub-long/2addr v3, v11

    iget-wide v13, v1, Lf4/b$d;->f:J

    invoke-interface {v2, v3, v4, v13, v14}, Lf4/c;->b(JJ)I

    move-result v2

    iget v3, v1, Lf4/b$d;->g:I

    :goto_1ca
    add-int/2addr v2, v3

    :goto_1cb
    move/from16 v27, v2

    goto :goto_1e6

    :cond_1ce
    if-eqz v13, :cond_1d9

    iget-object v2, v1, Lf4/b$d;->c:Lf4/c;

    invoke-interface {v2}, Lf4/c;->d()I

    move-result v2

    iget v3, v1, Lf4/b$d;->g:I

    goto :goto_1ca

    :cond_1d9
    iget v3, v7, Le4/e;->a:I

    sub-int/2addr v3, v10

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le4/s;

    iget v2, v2, Le4/s;->i:I

    add-int/2addr v2, v10

    goto :goto_1cb

    :goto_1e6
    iget-object v2, v0, Lf4/b;->r:Lf4/b$b;

    iget v3, v9, Le4/p$b;->b:I

    if-eqz v8, :cond_1ef

    const/16 v35, 0x1

    goto :goto_1f1

    :cond_1ef
    const/16 v35, 0x0

    :goto_1f1
    iget-object v4, v1, Lf4/b$d;->b:Lg4/h;

    iget-object v6, v4, Lg4/h;->a:Le4/o;

    iget-object v9, v1, Lf4/b$d;->c:Lf4/c;

    iget v10, v1, Lf4/b$d;->g:I

    sub-int v10, v27, v10

    invoke-interface {v9, v10}, Lf4/c;->m(I)J

    move-result-wide v9

    add-long v22, v9, v11

    iget-object v9, v1, Lf4/b$d;->c:Lf4/c;

    iget v10, v1, Lf4/b$d;->g:I

    sub-int v10, v27, v10

    invoke-interface {v9, v10}, Lf4/c;->m(I)J

    move-result-wide v9

    add-long/2addr v9, v11

    iget-object v11, v1, Lf4/b$d;->c:Lf4/c;

    iget v12, v1, Lf4/b$d;->g:I

    sub-int v12, v27, v12

    iget-wide v13, v1, Lf4/b$d;->f:J

    invoke-interface {v11, v12, v13, v14}, Lf4/c;->g(IJ)J

    move-result-wide v11

    add-long v24, v11, v9

    iget-object v9, v1, Lf4/b$d;->c:Lf4/c;

    iget v10, v1, Lf4/b$d;->g:I

    sub-int v10, v27, v10

    invoke-interface {v9, v10}, Lf4/c;->h(I)Lg4/g;

    move-result-object v9

    new-instance v20, La5/g;

    iget-object v10, v4, Lg4/h;->c:Ljava/lang/String;

    iget-object v11, v9, Lg4/g;->c:Ljava/lang/String;

    invoke-static {v10, v11}, La4/c;->o(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v37

    iget-wide v10, v9, Lg4/g;->a:J

    iget-wide v12, v9, Lg4/g;->b:J

    iget-object v9, v4, Lg4/h;->d:Ljava/lang/String;

    const/16 v45, 0x0

    move-wide/from16 v40, v10

    move-object/from16 v44, v9

    move-wide/from16 v38, v10

    move-wide/from16 v42, v12

    move-object/from16 v36, v20

    invoke-direct/range {v36 .. v45}, La5/g;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    iget-wide v9, v5, Lf4/b$c;->b:J

    iget-wide v11, v4, Lg4/h;->b:J

    sub-long v28, v9, v11

    iget-object v4, v6, Le4/o;->b:Ljava/lang/String;

    invoke-static {v4}, Lf4/b;->k(Ljava/lang/String;)Z

    move-result v4

    iget-object v9, v0, Lf4/b;->c:La5/l;

    if-eqz v4, :cond_26a

    new-instance v18, Le4/t;

    iget-object v1, v2, Lf4/b$b;->a:Lcom/google/android/exoplayer/MediaFormat;

    iget v2, v5, Lf4/b$c;->a:I

    move/from16 v28, v2

    move-object/from16 v21, v6

    move-object/from16 v19, v9

    move/from16 v26, v27

    move-object/from16 v27, v1

    invoke-direct/range {v18 .. v28}, Le4/t;-><init>(La5/l;La5/g;Le4/o;JJILcom/google/android/exoplayer/MediaFormat;I)V

    :goto_266
    move-object/from16 v1, v18

    const/4 v4, 0x0

    goto :goto_292

    :cond_26a
    move-object/from16 v21, v6

    move-object/from16 v19, v9

    new-instance v18, Le4/m;

    iget-object v1, v1, Lf4/b$d;->a:Le4/d;

    iget v4, v2, Lf4/b$b;->b:I

    iget v2, v2, Lf4/b$b;->c:I

    iget-object v6, v5, Lf4/b$c;->e:Lh4/a;

    iget v5, v5, Lf4/b$c;->a:I

    move-object/from16 v30, v1

    move/from16 v33, v2

    move/from16 v32, v4

    move/from16 v36, v5

    move-object/from16 v34, v6

    move-object/from16 v31, v8

    move-wide/from16 v25, v24

    move-wide/from16 v23, v22

    move-object/from16 v22, v21

    move/from16 v21, v3

    invoke-direct/range {v18 .. v36}, Le4/m;-><init>(La5/l;La5/g;ILe4/o;JJIJLe4/d;Lcom/google/android/exoplayer/MediaFormat;IILh4/a;ZI)V

    goto :goto_266

    :goto_292
    iput-boolean v4, v0, Lf4/b;->w:Z

    iput-object v1, v7, Le4/e;->b:Le4/c;

    return-void

    :cond_297
    :goto_297
    iget-object v1, v1, Lf4/b$d;->a:Le4/d;

    iget v2, v5, Lf4/b$c;->a:I

    iget v3, v9, Le4/p$b;->b:I

    if-eqz v14, :cond_31f

    iget-object v4, v6, Lg4/h;->c:Ljava/lang/String;

    iget-object v5, v14, Lg4/g;->c:Ljava/lang/String;

    invoke-static {v4, v5}, La4/c;->n(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v15, :cond_2b7

    iget-wide v8, v15, Lg4/g;->b:J

    iget-object v11, v15, Lg4/g;->c:Ljava/lang/String;

    invoke-static {v4, v11}, La4/c;->n(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2bd

    :cond_2b7
    move-object/from16 v24, v1

    move/from16 v25, v2

    goto/16 :goto_319

    :cond_2bd
    iget-wide v11, v14, Lg4/g;->b:J

    const-wide/16 v17, -0x1

    cmp-long v4, v11, v17

    if-eqz v4, :cond_2f0

    move-wide/from16 v19, v11

    iget-wide v10, v14, Lg4/g;->a:J

    add-long v12, v10, v19

    move-object/from16 v24, v1

    move/from16 v25, v2

    iget-wide v1, v15, Lg4/g;->a:J

    cmp-long v21, v12, v1

    move-wide/from16 v1, v17

    if-nez v21, :cond_2ed

    new-instance v17, Lg4/g;

    cmp-long v4, v8, v1

    if-nez v4, :cond_2e4

    :goto_2dd
    move-wide/from16 v21, v1

    move-object/from16 v18, v5

    move-wide/from16 v19, v10

    goto :goto_2e7

    :cond_2e4
    add-long v1, v19, v8

    goto :goto_2dd

    :goto_2e7
    invoke-direct/range {v17 .. v22}, Lg4/g;-><init>(Ljava/lang/String;JJ)V

    :goto_2ea
    move-object/from16 v8, v17

    goto :goto_31a

    :cond_2ed
    :goto_2ed
    move-object/from16 v18, v5

    goto :goto_2f9

    :cond_2f0
    move-object/from16 v24, v1

    move/from16 v25, v2

    move-wide/from16 v19, v11

    move-wide/from16 v1, v17

    goto :goto_2ed

    :goto_2f9
    cmp-long v5, v8, v1

    if-eqz v5, :cond_319

    iget-wide v10, v15, Lg4/g;->a:J

    add-long v12, v10, v8

    iget-wide v1, v14, Lg4/g;->a:J

    cmp-long v5, v12, v1

    if-nez v5, :cond_319

    new-instance v17, Lg4/g;

    if-nez v4, :cond_310

    const-wide/16 v21, -0x1

    :goto_30d
    move-wide/from16 v19, v10

    goto :goto_315

    :cond_310
    add-long v1, v8, v19

    move-wide/from16 v21, v1

    goto :goto_30d

    :goto_315
    invoke-direct/range {v17 .. v22}, Lg4/g;-><init>(Ljava/lang/String;JJ)V

    goto :goto_2ea

    :cond_319
    :goto_319
    const/4 v8, 0x0

    :goto_31a
    if-nez v8, :cond_31d

    goto :goto_324

    :cond_31d
    move-object v14, v8

    goto :goto_324

    :cond_31f
    move-object/from16 v24, v1

    move/from16 v25, v2

    move-object v14, v15

    :goto_324
    new-instance v13, La5/g;

    iget-object v1, v6, Lg4/h;->c:Ljava/lang/String;

    iget-object v2, v14, Lg4/g;->c:Ljava/lang/String;

    invoke-static {v1, v2}, La4/c;->o(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v27

    iget-wide v1, v14, Lg4/g;->a:J

    iget-wide v4, v14, Lg4/g;->b:J

    iget-object v8, v6, Lg4/h;->d:Ljava/lang/String;

    const/16 v35, 0x0

    move-wide/from16 v30, v1

    move-wide/from16 v28, v1

    move-wide/from16 v32, v4

    move-object/from16 v34, v8

    move-object/from16 v26, v13

    invoke-direct/range {v26 .. v35}, La5/g;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    new-instance v11, Le4/r;

    iget-object v15, v6, Lg4/h;->a:Le4/o;

    iget-object v12, v0, Lf4/b;->c:La5/l;

    move v14, v3

    move-object/from16 v16, v24

    move/from16 v17, v25

    invoke-direct/range {v11 .. v17}, Le4/r;-><init>(La5/l;La5/g;ILe4/o;Le4/d;I)V

    const/4 v10, 0x1

    iput-boolean v10, v0, Lf4/b;->w:Z

    iput-object v11, v7, Le4/e;->b:Le4/c;

    return-void
.end method

.method public final disable()V
    .registers 4

    iget-object v0, p0, Lf4/b;->r:Lf4/b$b;

    iget-object v0, v0, Lf4/b$b;->f:[Le4/o;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lf4/b;->d:Le4/p;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_b
    const/4 v0, 0x0

    iget-object v1, p0, Lf4/b;->f:Lb5/h;

    if-eqz v1, :cond_21

    iget v2, v1, Lb5/h;->e:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lb5/h;->e:I

    if-nez v2, :cond_21

    iget-object v2, v1, Lb5/h;->f:La5/p;

    if-eqz v2, :cond_21

    invoke-virtual {v2, v0}, La5/p;->b(Li4/g$a;)V

    iput-object v0, v1, Lb5/h;->f:La5/p;

    :cond_21
    iget-object v1, p0, Lf4/b;->i:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    iget-object v1, p0, Lf4/b;->e:Le4/p$b;

    iput-object v0, v1, Le4/p$b;->c:Le4/o;

    iput-object v0, p0, Lf4/b;->t:Lc4/g0;

    iput-object v0, p0, Lf4/b;->x:Ljava/io/IOException;

    iput-object v0, p0, Lf4/b;->r:Lf4/b$b;

    return-void
.end method

.method public final e()V
    .registers 7

    iget-object v0, p0, Lf4/b;->f:Lb5/h;

    if-eqz v0, :cond_3c

    iget-object v1, p0, Lf4/b;->p:Lg4/d;

    iget-boolean v1, v1, Lg4/d;->c:Z

    if-eqz v1, :cond_3c

    iget-object v1, p0, Lf4/b;->x:Ljava/io/IOException;

    if-eqz v1, :cond_f

    goto :goto_3c

    :cond_f
    iget-object v0, v0, Lb5/h;->l:Ljava/lang/Object;

    check-cast v0, Lg4/d;

    if-eqz v0, :cond_1e

    iget-object v1, p0, Lf4/b;->q:Lg4/d;

    if-eq v0, v1, :cond_1e

    invoke-virtual {p0, v0}, Lf4/b;->l(Lg4/d;)V

    iput-object v0, p0, Lf4/b;->q:Lg4/d;

    :cond_1e
    iget-object v0, p0, Lf4/b;->p:Lg4/d;

    iget-wide v0, v0, Lg4/d;->d:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_2a

    const-wide/16 v0, 0x1388

    :cond_2a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-object v4, p0, Lf4/b;->f:Lb5/h;

    iget-wide v4, v4, Lb5/h;->m:J

    add-long/2addr v4, v0

    cmp-long v0, v2, v4

    if-lez v0, :cond_3c

    iget-object v0, p0, Lf4/b;->f:Lb5/h;

    invoke-virtual {v0}, Lb5/h;->a()V

    :cond_3c
    :goto_3c
    return-void
.end method

.method public final f(I)V
    .registers 4

    iget-object v0, p0, Lf4/b;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lf4/b$b;

    iput-object p1, p0, Lf4/b;->r:Lf4/b$b;

    iget-object p1, p1, Lf4/b$b;->f:[Le4/o;

    if-eqz p1, :cond_13

    iget-object p1, p0, Lf4/b;->d:Le4/p;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_13
    iget-object p1, p0, Lf4/b;->f:Lb5/h;

    if-eqz p1, :cond_2d

    iget v0, p1, Lb5/h;->e:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p1, Lb5/h;->e:I

    if-nez v0, :cond_25

    const/4 v0, 0x0

    iput v0, p1, Lb5/h;->i:I

    const/4 v0, 0x0

    iput-object v0, p1, Lb5/h;->k:Lb5/h$b;

    :cond_25
    iget-object p1, p1, Lb5/h;->l:Ljava/lang/Object;

    check-cast p1, Lg4/d;

    invoke-virtual {p0, p1}, Lf4/b;->l(Lg4/d;)V

    return-void

    :cond_2d
    iget-object p1, p0, Lf4/b;->p:Lg4/d;

    invoke-virtual {p0, p1}, Lf4/b;->l(Lg4/d;)V

    return-void
.end method

.method public final g(Lg4/d;II)V
    .registers 13

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lg4/d;->b(I)Lg4/f;

    move-result-object v0

    iget-object v0, v0, Lg4/f;->b:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg4/a;

    iget-object v1, v0, Lg4/a;->b:Ljava/util/List;

    invoke-interface {v1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lg4/h;

    iget-object p3, p3, Lg4/h;->a:Le4/o;

    invoke-static {p3}, Lf4/b;->h(Le4/o;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p3, Le4/o;->a:Ljava/lang/String;

    const-string v3, "Skipped track "

    const-string v4, "DashChunkSource"

    if-nez v1, :cond_38

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " (unknown media mime type)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_38
    iget v0, v0, Lg4/a;->a:I

    iget-boolean v5, p1, Lg4/d;->c:Z

    if-eqz v5, :cond_41

    const-wide/16 v5, -0x1

    goto :goto_47

    :cond_41
    iget-wide v5, p1, Lg4/d;->b:J

    const-wide/16 v7, 0x3e8

    mul-long v5, v5, v7

    :goto_47
    invoke-static {v0, p3, v1, v5, v6}, Lf4/b;->i(ILe4/o;Ljava/lang/String;J)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p1

    if-nez p1, :cond_62

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " (unknown media format)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_62
    new-instance v0, Lf4/b$b;

    invoke-direct {v0, p1, p2, p3}, Lf4/b$b;-><init>(Lcom/google/android/exoplayer/MediaFormat;ILe4/o;)V

    iget-object p1, p0, Lf4/b;->h:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final getTrackCount()I
    .registers 2

    iget-object v0, p0, Lf4/b;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final j()Z
    .registers 4

    iget-boolean v0, p0, Lf4/b;->u:Z

    const/4 v1, 0x1

    if-nez v0, :cond_12

    iput-boolean v1, p0, Lf4/b;->u:Z

    :try_start_7
    iget-object v0, p0, Lf4/b;->g:Lf4/d;

    iget-object v2, p0, Lf4/b;->p:Lg4/d;

    invoke-virtual {v0, v2, p0}, Lf4/d;->a(Lg4/d;Lf4/b;)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_e} :catch_f

    goto :goto_12

    :catch_f
    move-exception v0

    iput-object v0, p0, Lf4/b;->x:Ljava/io/IOException;

    :cond_12
    :goto_12
    iget-object v0, p0, Lf4/b;->x:Ljava/io/IOException;

    if-nez v0, :cond_17

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    return v1
.end method

.method public final l(Lg4/d;)V
    .registers 23

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lg4/d;->b(I)Lg4/f;

    move-result-object v3

    iget-object v4, v0, Lg4/d;->h:Ljava/util/List;

    :goto_b
    iget-object v5, v1, Lf4/b;->i:Landroid/util/SparseArray;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v6

    const-wide/16 v7, 0x3e8

    if-lez v6, :cond_31

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf4/b$c;

    iget-wide v9, v6, Lf4/b$c;->b:J

    iget-wide v11, v3, Lg4/f;->a:J

    mul-long v11, v11, v7

    cmp-long v6, v9, v11

    if-gez v6, :cond_31

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf4/b$c;

    iget v6, v6, Lf4/b$c;->a:I

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_b

    :cond_31
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v3

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-le v3, v6, :cond_3c

    return-void

    :cond_3c
    :try_start_3c
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v3

    const/4 v6, 0x1

    if-lez v3, :cond_60

    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lf4/b$c;

    iget-object v10, v1, Lf4/b;->r:Lf4/b$b;

    invoke-virtual {v9, v0, v2, v10}, Lf4/b$c;->c(Lg4/d;ILf4/b$b;)V

    if-le v3, v6, :cond_60

    sub-int/2addr v3, v6

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lf4/b$c;

    iget-object v10, v1, Lf4/b;->r:Lf4/b$b;

    invoke-virtual {v9, v0, v3, v10}, Lf4/b$c;->c(Lg4/d;ILf4/b$b;)V
    :try_end_5c
    .catch Lc4/a; {:try_start_3c .. :try_end_5c} :catch_5d

    goto :goto_60

    :catch_5d
    move-exception v0

    goto/16 :goto_12d

    :cond_60
    :goto_60
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v3

    :goto_64
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    if-ge v3, v9, :cond_80

    new-instance v9, Lf4/b$c;

    iget v10, v1, Lf4/b;->s:I

    iget-object v11, v1, Lf4/b;->r:Lf4/b$b;

    invoke-direct {v9, v10, v0, v3, v11}, Lf4/b$c;-><init>(ILg4/d;ILf4/b$b;)V

    iget v10, v1, Lf4/b;->s:I

    invoke-virtual {v5, v10, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget v9, v1, Lf4/b;->s:I

    add-int/2addr v9, v6

    iput v9, v1, Lf4/b;->s:I

    add-int/lit8 v3, v3, 0x1

    goto :goto_64

    :cond_80
    const-wide/16 v3, 0x0

    iget-object v9, v1, Lf4/b;->j:La4/b;

    iget-wide v10, v1, Lf4/b;->l:J

    cmp-long v12, v10, v3

    if-eqz v12, :cond_95

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    mul-long v3, v3, v7

    add-long/2addr v3, v10

    goto :goto_9b

    :cond_95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    mul-long v3, v3, v7

    :goto_9b
    invoke-virtual {v5, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lf4/b$c;

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v10

    sub-int/2addr v10, v6

    invoke-virtual {v5, v10}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lf4/b$c;

    iget-object v6, v1, Lf4/b;->p:Lg4/d;

    iget-boolean v6, v6, Lg4/d;->c:Z

    const-string v10, "Period has unbounded index"

    if-eqz v6, :cond_fb

    iget-boolean v6, v5, Lf4/b$c;->g:Z

    if-eqz v6, :cond_b9

    goto :goto_fb

    :cond_b9
    iget-wide v12, v2, Lf4/b$c;->h:J

    iget-boolean v2, v5, Lf4/b$c;->f:Z

    if-eqz v2, :cond_c6

    const-wide v5, 0x7fffffffffffffffL

    :goto_c4
    move-wide v14, v5

    goto :goto_cb

    :cond_c6
    if-nez v2, :cond_f5

    iget-wide v5, v5, Lf4/b$c;->i:J

    goto :goto_c4

    :goto_cb
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    mul-long v5, v5, v7

    iget-object v2, v1, Lf4/b;->p:Lg4/d;

    iget-wide v9, v2, Lg4/d;->a:J

    mul-long v9, v9, v7

    sub-long/2addr v3, v9

    sub-long v16, v5, v3

    iget-wide v2, v2, Lg4/d;->e:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-nez v6, :cond_e8

    :goto_e5
    move-wide/from16 v18, v4

    goto :goto_eb

    :cond_e8
    mul-long v4, v2, v7

    goto :goto_e5

    :goto_eb
    new-instance v11, Lc4/g0$a;

    iget-object v2, v1, Lf4/b;->j:La4/b;

    move-object/from16 v20, v2

    invoke-direct/range {v11 .. v20}, Lc4/g0$a;-><init>(JJJJLa4/b;)V

    goto :goto_108

    :cond_f5
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_fb
    :goto_fb
    new-instance v11, Lc4/g0$b;

    iget-wide v2, v2, Lf4/b$c;->h:J

    iget-boolean v4, v5, Lf4/b$c;->f:Z

    if-nez v4, :cond_127

    iget-wide v4, v5, Lf4/b$c;->i:J

    invoke-direct {v11, v2, v3, v4, v5}, Lc4/g0$b;-><init>(JJ)V

    :goto_108
    iget-object v2, v1, Lf4/b;->t:Lc4/g0;

    if-eqz v2, :cond_112

    invoke-virtual {v2, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_124

    :cond_112
    iput-object v11, v1, Lf4/b;->t:Lc4/g0;

    iget-object v2, v1, Lf4/b;->a:Landroid/os/Handler;

    if-eqz v2, :cond_124

    iget-object v3, v1, Lf4/b;->b:Lf4/b$a;

    if-eqz v3, :cond_124

    new-instance v3, Lf4/a;

    invoke-direct {v3, v1, v11}, Lf4/a;-><init>(Lf4/b;Lc4/g0;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_124
    iput-object v0, v1, Lf4/b;->p:Lg4/d;

    return-void

    :cond_127
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_12d
    iput-object v0, v1, Lf4/b;->x:Ljava/io/IOException;

    return-void
.end method

###### Class f4.b.a (f4.b$a)
.class public interface abstract Lf4/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract f(ILc4/g0;)V
.end method

###### Class f4.b.C0225b (f4.b$b)
.class public final Lf4/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer/MediaFormat;

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:Le4/o;

.field public final f:[Le4/o;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer/MediaFormat;ILe4/o;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf4/b$b;->a:Lcom/google/android/exoplayer/MediaFormat;

    iput p2, p0, Lf4/b$b;->d:I

    iput-object p3, p0, Lf4/b$b;->e:Le4/o;

    const/4 p1, 0x0

    iput-object p1, p0, Lf4/b$b;->f:[Le4/o;

    const/4 p1, -0x1

    iput p1, p0, Lf4/b$b;->b:I

    iput p1, p0, Lf4/b$b;->c:I

    return-void
.end method

.method public constructor <init>(Lcom/google/android/exoplayer/MediaFormat;I[Le4/o;II)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf4/b$b;->a:Lcom/google/android/exoplayer/MediaFormat;

    iput p2, p0, Lf4/b$b;->d:I

    iput-object p3, p0, Lf4/b$b;->f:[Le4/o;

    iput p4, p0, Lf4/b$b;->b:I

    iput p5, p0, Lf4/b$b;->c:I

    const/4 p1, 0x0

    iput-object p1, p0, Lf4/b$b;->e:Le4/o;

    return-void
.end method

###### Class f4.b.c (f4.b$c)
.class public final Lf4/b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:J

.field public final c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lf4/b$d;",
            ">;"
        }
    .end annotation
.end field

.field public final d:[I

.field public e:Lh4/a;

.field public f:Z

.field public g:Z

.field public h:J

.field public i:J


# direct methods
.method public constructor <init>(ILg4/d;ILf4/b$b;)V
    .registers 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lf4/b$c;->a:I

    invoke-virtual {p2, p3}, Lg4/d;->b(I)Lg4/f;

    move-result-object p1

    invoke-static {p2, p3}, Lf4/b$c;->a(Lg4/d;I)J

    move-result-wide v3

    iget-object p2, p1, Lg4/f;->b:Ljava/util/List;

    iget p3, p4, Lf4/b$b;->d:I

    iget-object v0, p4, Lf4/b$b;->f:[Le4/o;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lg4/a;

    iget-object p3, p2, Lg4/a;->b:Ljava/util/List;

    iget-wide v1, p1, Lg4/f;->a:J

    const-wide/16 v5, 0x3e8

    mul-long v1, v1, v5

    iput-wide v1, p0, Lf4/b$c;->b:J

    iget-object p1, p2, Lg4/a;->c:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    const/4 v6, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_2e

    goto :goto_54

    :cond_2e
    const/4 p2, 0x0

    :goto_2f
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge p2, v2, :cond_54

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg4/b;

    iget-object v5, v2, Lg4/b;->b:Ljava/util/UUID;

    iget-object v7, v2, Lg4/b;->c:Lh4/a$b;

    if-eqz v5, :cond_51

    if-eqz v7, :cond_51

    if-nez v1, :cond_4a

    new-instance v1, Lh4/a$a;

    invoke-direct {v1}, Lh4/a$a;-><init>()V

    :cond_4a
    iget-object v2, v2, Lg4/b;->b:Ljava/util/UUID;

    iget-object v5, v1, Lh4/a$a;->a:Ljava/util/HashMap;

    invoke-virtual {v5, v2, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_51
    add-int/lit8 p2, p2, 0x1

    goto :goto_2f

    :cond_54
    :goto_54
    iput-object v1, p0, Lf4/b$c;->e:Lh4/a;

    if-eqz v0, :cond_70

    array-length p1, v0

    new-array p1, p1, [I

    iput-object p1, p0, Lf4/b$c;->d:[I

    const/4 p1, 0x0

    :goto_5e
    array-length p2, v0

    if-ge p1, p2, :cond_7e

    iget-object p2, p0, Lf4/b$c;->d:[I

    aget-object p4, v0, p1

    iget-object p4, p4, Le4/o;->a:Ljava/lang/String;

    invoke-static {p4, p3}, Lf4/b$c;->b(Ljava/lang/String;Ljava/util/List;)I

    move-result p4

    aput p4, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_5e

    :cond_70
    iget-object p1, p4, Lf4/b$b;->e:Le4/o;

    iget-object p1, p1, Le4/o;->a:Ljava/lang/String;

    invoke-static {p1, p3}, Lf4/b$c;->b(Ljava/lang/String;Ljava/util/List;)I

    move-result p1

    filled-new-array {p1}, [I

    move-result-object p1

    iput-object p1, p0, Lf4/b$c;->d:[I

    :cond_7e
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lf4/b$c;->c:Ljava/util/HashMap;

    const/4 p1, 0x0

    :goto_86
    iget-object p2, p0, Lf4/b$c;->d:[I

    array-length p4, p2

    if-ge p1, p4, :cond_a7

    aget p2, p2, p1

    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    move-object v5, p2

    check-cast v5, Lg4/h;

    new-instance v0, Lf4/b$d;

    iget-wide v1, p0, Lf4/b$c;->b:J

    invoke-direct/range {v0 .. v5}, Lf4/b$d;-><init>(JJLg4/h;)V

    iget-object p2, p0, Lf4/b$c;->c:Ljava/util/HashMap;

    iget-object p4, v5, Lg4/h;->a:Le4/o;

    iget-object p4, p4, Le4/o;->a:Ljava/lang/String;

    invoke-virtual {p2, p4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto :goto_86

    :cond_a7
    aget p1, p2, v6

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg4/h;

    invoke-virtual {p0, v3, v4, p1}, Lf4/b$c;->d(JLg4/h;)V

    return-void
.end method

.method public static a(Lg4/d;I)J
    .registers 8

    iget-object v0, p0, Lg4/d;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const-wide/16 v2, -0x1

    if-ne p1, v1, :cond_1e

    iget-wide v4, p0, Lg4/d;->b:J

    cmp-long p0, v4, v2

    if-nez p0, :cond_14

    move-wide v4, v2

    goto :goto_31

    :cond_14
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg4/f;

    iget-wide p0, p0, Lg4/f;->a:J

    :goto_1c
    sub-long/2addr v4, p0

    goto :goto_31

    :cond_1e
    add-int/lit8 p0, p1, 0x1

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg4/f;

    iget-wide v4, p0, Lg4/f;->a:J

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg4/f;

    iget-wide p0, p0, Lg4/f;->a:J

    goto :goto_1c

    :goto_31
    cmp-long p0, v4, v2

    if-nez p0, :cond_36

    return-wide v2

    :cond_36
    const-wide/16 p0, 0x3e8

    mul-long v4, v4, p0

    return-wide v4
.end method

.method public static b(Ljava/lang/String;Ljava/util/List;)I
    .registers 4

    const/4 v0, 0x0

    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg4/h;

    iget-object v1, v1, Lg4/h;->a:Le4/o;

    iget-object v1, v1, Le4/o;->a:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_18

    return v0

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Missing format id: "

    invoke-static {v0, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final c(Lg4/d;ILf4/b$b;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/a;
        }
    .end annotation

    invoke-virtual {p1, p2}, Lg4/d;->b(I)Lg4/f;

    move-result-object v0

    invoke-static {p1, p2}, Lf4/b$c;->a(Lg4/d;I)J

    move-result-wide p1

    iget-object v0, v0, Lg4/f;->b:Ljava/util/List;

    iget p3, p3, Lf4/b$b;->d:I

    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lg4/a;

    iget-object p3, p3, Lg4/a;->b:Ljava/util/List;

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_16
    iget-object v2, p0, Lf4/b$c;->d:[I

    array-length v3, v2

    if-ge v1, v3, :cond_8c

    aget v2, v2, v1

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg4/h;

    iget-object v3, v2, Lg4/h;->a:Le4/o;

    iget-object v3, v3, Le4/o;->a:Ljava/lang/String;

    iget-object v4, p0, Lf4/b$c;->c:Ljava/util/HashMap;

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lf4/b$d;

    iget-object v4, v3, Lf4/b$d;->b:Lg4/h;

    invoke-virtual {v4}, Lg4/h;->a()Lf4/c;

    move-result-object v4

    invoke-virtual {v2}, Lg4/h;->a()Lf4/c;

    move-result-object v5

    iput-wide p1, v3, Lf4/b$d;->f:J

    iput-object v2, v3, Lf4/b$d;->b:Lg4/h;

    if-nez v4, :cond_40

    goto :goto_83

    :cond_40
    iput-object v5, v3, Lf4/b$d;->c:Lf4/c;

    invoke-interface {v4}, Lf4/c;->c()Z

    move-result v2

    if-nez v2, :cond_49

    goto :goto_83

    :cond_49
    iget-wide v6, v3, Lf4/b$d;->f:J

    invoke-interface {v4, v6, v7}, Lf4/c;->l(J)I

    move-result v2

    invoke-interface {v4, v2}, Lf4/c;->m(I)J

    move-result-wide v6

    iget-wide v8, v3, Lf4/b$d;->f:J

    invoke-interface {v4, v2, v8, v9}, Lf4/c;->g(IJ)J

    move-result-wide v8

    add-long/2addr v8, v6

    invoke-interface {v5}, Lf4/c;->d()I

    move-result v2

    invoke-interface {v5, v2}, Lf4/c;->m(I)J

    move-result-wide v5

    cmp-long v7, v8, v5

    if-nez v7, :cond_75

    iget v5, v3, Lf4/b$d;->g:I

    iget-wide v6, v3, Lf4/b$d;->f:J

    invoke-interface {v4, v6, v7}, Lf4/c;->l(J)I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    sub-int/2addr v4, v2

    add-int/2addr v4, v5

    iput v4, v3, Lf4/b$d;->g:I

    goto :goto_83

    :cond_75
    if-ltz v7, :cond_86

    iget v7, v3, Lf4/b$d;->g:I

    iget-wide v8, v3, Lf4/b$d;->f:J

    invoke-interface {v4, v5, v6, v8, v9}, Lf4/c;->b(JJ)I

    move-result v4

    sub-int/2addr v4, v2

    add-int/2addr v4, v7

    iput v4, v3, Lf4/b$d;->g:I

    :goto_83
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_86
    new-instance p1, Lc4/a;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    :cond_8c
    aget v0, v2, v0

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lg4/h;

    invoke-virtual {p0, p1, p2, p3}, Lf4/b$c;->d(JLg4/h;)V

    return-void
.end method

.method public final d(JLg4/h;)V
    .registers 11

    invoke-virtual {p3}, Lg4/h;->a()Lf4/c;

    move-result-object p3

    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-wide v2, p0, Lf4/b$c;->b:J

    if-eqz p3, :cond_36

    invoke-interface {p3}, Lf4/c;->d()I

    move-result v4

    invoke-interface {p3, p1, p2}, Lf4/c;->l(J)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_16

    const/4 v0, 0x1

    :cond_16
    iput-boolean v0, p0, Lf4/b$c;->f:Z

    invoke-interface {p3}, Lf4/c;->c()Z

    move-result v0

    iput-boolean v0, p0, Lf4/b$c;->g:Z

    invoke-interface {p3, v4}, Lf4/c;->m(I)J

    move-result-wide v0

    add-long/2addr v0, v2

    iput-wide v0, p0, Lf4/b$c;->h:J

    iget-boolean v0, p0, Lf4/b$c;->f:Z

    if-nez v0, :cond_35

    invoke-interface {p3, v5}, Lf4/c;->m(I)J

    move-result-wide v0

    add-long/2addr v0, v2

    invoke-interface {p3, v5, p1, p2}, Lf4/c;->g(IJ)J

    move-result-wide p1

    add-long/2addr p1, v0

    iput-wide p1, p0, Lf4/b$c;->i:J

    :cond_35
    return-void

    :cond_36
    iput-boolean v0, p0, Lf4/b$c;->f:Z

    iput-boolean v1, p0, Lf4/b$c;->g:Z

    iput-wide v2, p0, Lf4/b$c;->h:J

    add-long/2addr v2, p1

    iput-wide v2, p0, Lf4/b$c;->i:J

    return-void
.end method

###### Class f4.b.d (f4.b$d)
.class public final Lf4/b$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Le4/d;

.field public b:Lg4/h;

.field public c:Lf4/c;

.field public d:Lcom/google/android/exoplayer/MediaFormat;

.field public final e:J

.field public f:J

.field public g:I


# direct methods
.method public constructor <init>(JJLg4/h;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lf4/b$d;->e:J

    iput-wide p3, p0, Lf4/b$d;->f:J

    iput-object p5, p0, Lf4/b$d;->b:Lg4/h;

    iget-object p1, p5, Lg4/h;->a:Le4/o;

    iget-object p1, p1, Le4/o;->b:Ljava/lang/String;

    invoke-static {p1}, Lf4/b;->k(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_15

    const/4 p1, 0x0

    goto :goto_45

    :cond_15
    new-instance p2, Le4/d;

    const-string p3, "video/webm"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_36

    const-string p3, "audio/webm"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_36

    const-string p3, "application/webm"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_30

    goto :goto_36

    :cond_30
    new-instance p1, Ll4/d;

    invoke-direct {p1}, Ll4/d;-><init>()V

    goto :goto_41

    :cond_36
    :goto_36
    new-instance p1, Lp4/d;

    new-instance p3, Lp4/a;

    invoke-direct {p3}, Lp4/a;-><init>()V

    const/4 p4, 0x1

    invoke-direct {p1, p3, p4}, Lp4/d;-><init>(Lp4/a;I)V

    :goto_41
    invoke-direct {p2, p1}, Le4/d;-><init>(Li4/e;)V

    move-object p1, p2

    :goto_45
    iput-object p1, p0, Lf4/b$d;->a:Le4/d;

    invoke-virtual {p5}, Lg4/h;->a()Lf4/c;

    move-result-object p1

    iput-object p1, p0, Lf4/b$d;->c:Lf4/c;

    return-void
.end method
