###### Class i6.o (i6.o)
.class public final Li6/o;
.super Li6/a;


# instance fields
.field public final o:I

.field public final p:Lcom/google/android/exoplayer2/Format;

.field public q:J

.field public r:Z


# direct methods
.method public constructor <init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJILcom/google/android/exoplayer2/Format;)V
    .registers 30

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    move-wide/from16 v14, p10

    invoke-direct/range {v0 .. v15}, Li6/a;-><init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    move/from16 v1, p12

    iput v1, v0, Li6/o;->o:I

    move-object/from16 v1, p13

    iput-object v1, v0, Li6/o;->p:Lcom/google/android/exoplayer2/Format;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v1, p0, Li6/e;->i:Lc7/b0;

    iget-object v0, p0, Li6/a;->m:Li6/c;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v2, v0, Li6/c;->b:[Lg6/z;

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_c
    const/4 v6, 0x1

    if-ge v5, v3, :cond_20

    aget-object v7, v2, v5

    iget-wide v8, v7, Lg6/z;->G:J

    const-wide/16 v10, 0x0

    cmp-long v12, v8, v10

    if-eqz v12, :cond_1d

    iput-wide v10, v7, Lg6/z;->G:J

    iput-boolean v6, v7, Lg6/z;->A:Z

    :cond_1d
    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    :cond_20
    iget v2, p0, Li6/o;->o:I

    invoke-virtual {v0, v2}, Li6/c;->a(I)Ll5/w;

    move-result-object v7

    iget-object v0, p0, Li6/o;->p:Lcom/google/android/exoplayer2/Format;

    invoke-interface {v7, v0}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    :try_start_2b
    iget-object v0, p0, Li6/e;->b:Lc7/l;

    iget-wide v2, p0, Li6/o;->q:J

    invoke-virtual {v0, v2, v3}, Lc7/l;->b(J)Lc7/l;

    move-result-object v0

    invoke-virtual {v1, v0}, Lc7/b0;->m(Lc7/l;)J

    move-result-wide v2

    const-wide/16 v8, -0x1

    cmp-long v0, v2, v8

    if-eqz v0, :cond_40

    iget-wide v8, p0, Li6/o;->q:J

    add-long/2addr v2, v8

    :cond_40
    move-wide v12, v2

    goto :goto_44

    :catchall_42
    move-exception v0

    goto :goto_6f

    :goto_44
    new-instance v8, Ll5/e;

    iget-object v9, p0, Li6/e;->i:Lc7/b0;

    iget-wide v10, p0, Li6/o;->q:J

    invoke-direct/range {v8 .. v13}, Ll5/e;-><init>(Lc7/g;JJ)V

    :goto_4d
    const/4 v0, -0x1

    if-eq v4, v0, :cond_5e

    iget-wide v2, p0, Li6/o;->q:J

    int-to-long v4, v4

    add-long/2addr v2, v4

    iput-wide v2, p0, Li6/o;->q:J

    const v0, 0x7fffffff

    invoke-interface {v7, v8, v0, v6}, Ll5/w;->e(Lc7/g;IZ)I

    move-result v4

    goto :goto_4d

    :cond_5e
    iget-wide v2, p0, Li6/o;->q:J

    long-to-int v11, v2

    iget-wide v8, p0, Li6/e;->g:J

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v10, 0x1

    invoke-interface/range {v7 .. v13}, Ll5/w;->d(JIIILl5/w$a;)V
    :try_end_69
    .catchall {:try_start_2b .. :try_end_69} :catchall_42

    invoke-static {v1}, Ld7/j0;->h(Lc7/i;)V

    iput-boolean v6, p0, Li6/o;->r:Z

    return-void

    :goto_6f
    invoke-static {v1}, Ld7/j0;->h(Lc7/i;)V

    throw v0
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final d()Z
    .registers 2

    iget-boolean v0, p0, Li6/o;->r:Z

    return v0
.end method
