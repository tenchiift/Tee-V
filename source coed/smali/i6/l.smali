###### Class i6.l (i6.l)
.class public final Li6/l;
.super Li6/e;


# instance fields
.field public final j:Li6/f;

.field public k:Li6/f$a;

.field public l:J

.field public volatile m:Z


# direct methods
.method public constructor <init>(Lc7/i;Lc7/l;Lcom/google/android/exoplayer2/Format;ILjava/lang/Object;Li6/f;)V
    .registers 18

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v3, 0x2

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v10}, Li6/e;-><init>(Lc7/i;Lc7/l;ILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    move-object/from16 p1, p6

    iput-object p1, p0, Li6/l;->j:Li6/f;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-wide v0, p0, Li6/l;->l:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-nez v4, :cond_1c

    iget-object v0, p0, Li6/l;->j:Li6/f;

    iget-object v2, p0, Li6/l;->k:Li6/f$a;

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    move-object v1, v0

    check-cast v1, Li6/d;

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual/range {v1 .. v6}, Li6/d;->c(Li6/f$a;JJ)V

    :cond_1c
    :try_start_1c
    iget-object v0, p0, Li6/e;->b:Lc7/l;

    iget-wide v1, p0, Li6/l;->l:J

    invoke-virtual {v0, v1, v2}, Lc7/l;->b(J)Lc7/l;

    move-result-object v0

    new-instance v1, Ll5/e;

    iget-object v2, p0, Li6/e;->i:Lc7/b0;

    iget-wide v3, v0, Lc7/l;->e:J

    invoke-virtual {v2, v0}, Lc7/b0;->m(Lc7/l;)J

    move-result-wide v5

    invoke-direct/range {v1 .. v6}, Ll5/e;-><init>(Lc7/g;JJ)V
    :try_end_31
    .catchall {:try_start_1c .. :try_end_31} :catchall_62

    :goto_31
    :try_start_31
    iget-boolean v0, p0, Li6/l;->m:Z

    if-nez v0, :cond_53

    iget-object v0, p0, Li6/l;->j:Li6/f;

    check-cast v0, Li6/d;

    iget-object v0, v0, Li6/d;->a:Ll5/h;

    sget-object v2, Li6/d;->j:Ll5/t;

    invoke-interface {v0, v1, v2}, Ll5/h;->i(Ll5/i;Ll5/t;)I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_47

    const/4 v4, 0x1

    goto :goto_48

    :cond_47
    const/4 v4, 0x0

    :goto_48
    invoke-static {v4}, Ld7/a;->d(Z)V
    :try_end_4b
    .catchall {:try_start_31 .. :try_end_4b} :catchall_51

    if-nez v0, :cond_4e

    const/4 v2, 0x1

    :cond_4e
    if-eqz v2, :cond_53

    goto :goto_31

    :catchall_51
    move-exception v0

    goto :goto_64

    :cond_53
    :try_start_53
    iget-wide v0, v1, Ll5/e;->d:J

    iget-object v2, p0, Li6/e;->b:Lc7/l;

    iget-wide v2, v2, Lc7/l;->e:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Li6/l;->l:J
    :try_end_5c
    .catchall {:try_start_53 .. :try_end_5c} :catchall_62

    iget-object v0, p0, Li6/e;->i:Lc7/b0;

    invoke-static {v0}, Ld7/j0;->h(Lc7/i;)V

    return-void

    :catchall_62
    move-exception v0

    goto :goto_6e

    :goto_64
    :try_start_64
    iget-wide v1, v1, Ll5/e;->d:J

    iget-object v3, p0, Li6/e;->b:Lc7/l;

    iget-wide v3, v3, Lc7/l;->e:J

    sub-long/2addr v1, v3

    iput-wide v1, p0, Li6/l;->l:J

    throw v0
    :try_end_6e
    .catchall {:try_start_64 .. :try_end_6e} :catchall_62

    :goto_6e
    iget-object v1, p0, Li6/e;->i:Lc7/b0;

    invoke-static {v1}, Ld7/j0;->h(Lc7/i;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Li6/l;->m:Z

    return-void
.end method
