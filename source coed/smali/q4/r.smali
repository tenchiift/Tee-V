###### Class q4.r (q4.r)
.class public final Lq4/r;
.super Le4/s;


# instance fields
.field public final j:I

.field public final k:Lq4/e;

.field public final l:Z

.field public m:I

.field public n:J

.field public volatile o:Z


# direct methods
.method public constructor <init>(La5/l;La5/g;Le4/o;JJIILq4/e;[B[B)V
    .registers 24

    move-object/from16 v0, p11

    move-object/from16 v1, p12

    if-eqz v0, :cond_10

    if-nez v1, :cond_9

    goto :goto_10

    :cond_9
    new-instance v2, Lq4/a;

    invoke-direct {v2, p1, v0, v1}, Lq4/a;-><init>(La5/l;[B[B)V

    move-object v1, v2

    goto :goto_11

    :cond_10
    :goto_10
    move-object v1, p1

    :goto_11
    const/4 v10, -0x1

    const/4 v3, 0x0

    move-object v0, p0

    move-object v2, p2

    move-object v4, p3

    move-wide v5, p4

    move-wide/from16 v7, p6

    move/from16 v9, p8

    invoke-direct/range {v0 .. v10}, Le4/s;-><init>(La5/e;La5/g;ILe4/o;JJII)V

    move-object v3, v1

    move/from16 v1, p9

    iput v1, p0, Lq4/r;->j:I

    move-object/from16 v1, p10

    iput-object v1, p0, Lq4/r;->k:Lq4/e;

    instance-of v1, v3, Lq4/a;

    iput-boolean v1, p0, Lq4/r;->l:Z

    iput-wide v7, p0, Lq4/r;->n:J

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-boolean v0, p0, Lq4/r;->l:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_e

    iget-object v0, p0, Le4/c;->d:La5/g;

    iget v3, p0, Lq4/r;->m:I

    if-eqz v3, :cond_16

    const/4 v3, 0x1

    goto :goto_17

    :cond_e
    iget-object v0, p0, Le4/c;->d:La5/g;

    iget v3, p0, Lq4/r;->m:I

    invoke-static {v0, v3}, Lb5/r;->j(La5/g;I)La5/g;

    move-result-object v0

    :cond_16
    const/4 v3, 0x0

    :goto_17
    :try_start_17
    new-instance v4, Li4/b;

    iget-object v5, p0, Le4/c;->f:La5/e;

    iget-wide v6, v0, La5/g;->b:J

    invoke-interface {v5, v0}, La5/e;->a(La5/g;)J

    move-result-wide v8

    invoke-direct/range {v4 .. v9}, Li4/b;-><init>(La5/e;JJ)V

    if-eqz v3, :cond_2e

    iget v0, p0, Lq4/r;->m:I

    invoke-virtual {v4, v0}, Li4/b;->f(I)V
    :try_end_2b
    .catchall {:try_start_17 .. :try_end_2b} :catchall_2c

    goto :goto_2e

    :catchall_2c
    move-exception v0

    goto :goto_88

    :cond_2e
    :goto_2e
    const/4 v0, 0x0

    :goto_2f
    if-nez v0, :cond_49

    :try_start_31
    iget-boolean v0, p0, Lq4/r;->o:Z

    if-nez v0, :cond_49

    iget-object v0, p0, Lq4/r;->k:Lq4/e;

    iget-object v0, v0, Lq4/e;->c:Li4/e;

    const/4 v3, 0x0

    invoke-interface {v0, v4, v3}, Li4/e;->g(Li4/b;Li4/j;)I

    move-result v0

    if-eq v0, v1, :cond_42

    const/4 v3, 0x1

    goto :goto_43

    :cond_42
    const/4 v3, 0x0

    :goto_43
    invoke-static {v3}, La1/h;->f(Z)V

    goto :goto_2f

    :catchall_47
    move-exception v0

    goto :goto_7d

    :cond_49
    iget-object v0, p0, Lq4/r;->k:Lq4/e;

    const-wide/high16 v5, -0x8000000000000000L

    move-wide v7, v5

    :goto_4e
    iget-object v1, v0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v2, v1, :cond_67

    iget-object v1, v0, Lq4/e;->d:Landroid/util/SparseArray;

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Li4/c;

    iget-wide v9, v1, Li4/c;->f:J

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_4e

    :cond_67
    cmp-long v0, v7, v5

    if-eqz v0, :cond_6d

    iput-wide v7, p0, Lq4/r;->n:J
    :try_end_6d
    .catchall {:try_start_31 .. :try_end_6d} :catchall_47

    :cond_6d
    :try_start_6d
    iget-wide v0, v4, Li4/b;->c:J

    iget-object v2, p0, Le4/c;->d:La5/g;

    iget-wide v2, v2, La5/g;->b:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Lq4/r;->m:I
    :try_end_77
    .catchall {:try_start_6d .. :try_end_77} :catchall_2c

    iget-object v0, p0, Le4/c;->f:La5/e;

    invoke-static {v0}, Lb5/r;->d(La5/e;)V

    return-void

    :goto_7d
    :try_start_7d
    iget-wide v1, v4, Li4/b;->c:J

    iget-object v3, p0, Le4/c;->d:La5/g;

    iget-wide v3, v3, La5/g;->b:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, p0, Lq4/r;->m:I

    throw v0
    :try_end_88
    .catchall {:try_start_7d .. :try_end_88} :catchall_2c

    :goto_88
    iget-object v1, p0, Le4/c;->f:La5/e;

    invoke-static {v1}, Lb5/r;->d(La5/e;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lq4/r;->o:Z

    return-void
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Lq4/r;->o:Z

    return v0
.end method

.method public final e()J
    .registers 3

    iget v0, p0, Lq4/r;->m:I

    int-to-long v0, v0

    return-wide v0
.end method
