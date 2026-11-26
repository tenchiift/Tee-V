###### Class i6.j (i6.j)
.class public final Li6/j;
.super Li6/a;


# instance fields
.field public final o:I

.field public final p:J

.field public final q:Li6/f;

.field public r:J

.field public volatile s:Z

.field public t:Z


# direct methods
.method public constructor <init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJIJLi6/f;)V
    .registers 20

    invoke-direct/range {p0 .. p15}, Li6/a;-><init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJJJJ)V

    move/from16 p1, p16

    iput p1, p0, Li6/j;->o:I

    move-wide/from16 p1, p17

    iput-wide p1, p0, Li6/j;->p:J

    move-object/from16 p1, p19

    iput-object p1, p0, Li6/j;->q:Li6/f;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Li6/j;->r:J

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    cmp-long v6, v0, v2

    if-nez v6, :cond_4c

    iget-object v8, p0, Li6/a;->m:Li6/c;

    invoke-static {v8}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-wide v0, p0, Li6/j;->p:J

    iget-object v2, v8, Li6/c;->b:[Lg6/z;

    array-length v3, v2

    const/4 v6, 0x0

    :goto_15
    if-ge v6, v3, :cond_26

    aget-object v7, v2, v6

    iget-wide v9, v7, Lg6/z;->G:J

    cmp-long v11, v9, v0

    if-eqz v11, :cond_23

    iput-wide v0, v7, Lg6/z;->G:J

    iput-boolean v5, v7, Lg6/z;->A:Z

    :cond_23
    add-int/lit8 v6, v6, 0x1

    goto :goto_15

    :cond_26
    iget-object v0, p0, Li6/j;->q:Li6/f;

    iget-wide v1, p0, Li6/a;->k:J

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v1, v6

    if-nez v3, :cond_35

    move-wide v9, v6

    goto :goto_39

    :cond_35
    iget-wide v9, p0, Li6/j;->p:J

    sub-long/2addr v1, v9

    move-wide v9, v1

    :goto_39
    iget-wide v1, p0, Li6/a;->l:J

    cmp-long v3, v1, v6

    if-nez v3, :cond_41

    :goto_3f
    move-wide v11, v6

    goto :goto_46

    :cond_41
    iget-wide v6, p0, Li6/j;->p:J

    sub-long v6, v1, v6

    goto :goto_3f

    :goto_46
    move-object v7, v0

    check-cast v7, Li6/d;

    invoke-virtual/range {v7 .. v12}, Li6/d;->c(Li6/f$a;JJ)V

    :cond_4c
    :try_start_4c
    iget-object v0, p0, Li6/e;->b:Lc7/l;

    iget-wide v1, p0, Li6/j;->r:J

    invoke-virtual {v0, v1, v2}, Lc7/l;->b(J)Lc7/l;

    move-result-object v0

    new-instance v6, Ll5/e;

    iget-object v7, p0, Li6/e;->i:Lc7/b0;

    iget-wide v8, v0, Lc7/l;->e:J

    invoke-virtual {v7, v0}, Lc7/b0;->m(Lc7/l;)J

    move-result-wide v10

    invoke-direct/range {v6 .. v11}, Ll5/e;-><init>(Lc7/g;JJ)V
    :try_end_61
    .catchall {:try_start_4c .. :try_end_61} :catchall_97

    :goto_61
    :try_start_61
    iget-boolean v0, p0, Li6/j;->s:Z

    if-nez v0, :cond_83

    iget-object v0, p0, Li6/j;->q:Li6/f;

    check-cast v0, Li6/d;

    iget-object v0, v0, Li6/d;->a:Ll5/h;

    sget-object v1, Li6/d;->j:Ll5/t;

    invoke-interface {v0, v6, v1}, Ll5/h;->i(Ll5/i;Ll5/t;)I

    move-result v0

    if-eq v0, v5, :cond_75

    const/4 v1, 0x1

    goto :goto_76

    :cond_75
    const/4 v1, 0x0

    :goto_76
    invoke-static {v1}, Ld7/a;->d(Z)V
    :try_end_79
    .catchall {:try_start_61 .. :try_end_79} :catchall_81

    if-nez v0, :cond_7d

    const/4 v0, 0x1

    goto :goto_7e

    :cond_7d
    const/4 v0, 0x0

    :goto_7e
    if-eqz v0, :cond_83

    goto :goto_61

    :catchall_81
    move-exception v0

    goto :goto_99

    :cond_83
    :try_start_83
    iget-wide v0, v6, Ll5/e;->d:J

    iget-object v2, p0, Li6/e;->b:Lc7/l;

    iget-wide v2, v2, Lc7/l;->e:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Li6/j;->r:J
    :try_end_8c
    .catchall {:try_start_83 .. :try_end_8c} :catchall_97

    iget-object v0, p0, Li6/e;->i:Lc7/b0;

    invoke-static {v0}, Ld7/j0;->h(Lc7/i;)V

    iget-boolean v0, p0, Li6/j;->s:Z

    xor-int/2addr v0, v5

    iput-boolean v0, p0, Li6/j;->t:Z

    return-void

    :catchall_97
    move-exception v0

    goto :goto_a3

    :goto_99
    :try_start_99
    iget-wide v1, v6, Ll5/e;->d:J

    iget-object v3, p0, Li6/e;->b:Lc7/l;

    iget-wide v3, v3, Lc7/l;->e:J

    sub-long/2addr v1, v3

    iput-wide v1, p0, Li6/j;->r:J

    throw v0
    :try_end_a3
    .catchall {:try_start_99 .. :try_end_a3} :catchall_97

    :goto_a3
    iget-object v1, p0, Li6/e;->i:Lc7/b0;

    invoke-static {v1}, Ld7/j0;->h(Lc7/i;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Li6/j;->s:Z

    return-void
.end method

.method public final c()J
    .registers 5

    iget v0, p0, Li6/j;->o:I

    int-to-long v0, v0

    iget-wide v2, p0, Li6/m;->j:J

    add-long/2addr v2, v0

    return-wide v2
.end method

.method public final d()Z
    .registers 2

    iget-boolean v0, p0, Li6/j;->t:Z

    return v0
.end method
