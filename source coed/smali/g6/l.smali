###### Class g6.l (g6.l)
.class public final Lg6/l;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/o;
.implements Lg6/o$a;


# instance fields
.field public final a:Lg6/q$a;

.field public final b:J

.field public final c:Lc7/m;

.field public d:Lg6/q;

.field public e:Lg6/o;

.field public f:Lg6/o$a;

.field public g:Z

.field public h:J


# direct methods
.method public constructor <init>(Lg6/q$a;Lc7/m;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/l;->a:Lg6/q$a;

    iput-object p2, p0, Lg6/l;->c:Lc7/m;

    iput-wide p3, p0, Lg6/l;->b:J

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lg6/l;->h:J

    return-void
.end method


# virtual methods
.method public final a(Lg6/b0;)V
    .registers 3

    check-cast p1, Lg6/o;

    iget-object p1, p0, Lg6/l;->f:Lg6/o$a;

    sget v0, Ld7/j0;->a:I

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    return-void
.end method

.method public final b(Lg6/q$a;)V
    .registers 7

    iget-wide v0, p0, Lg6/l;->h:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    goto :goto_e

    :cond_c
    iget-wide v0, p0, Lg6/l;->b:J

    :goto_e
    iget-object v2, p0, Lg6/l;->d:Lg6/q;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lg6/l;->c:Lc7/m;

    invoke-interface {v2, p1, v3, v0, v1}, Lg6/q;->n(Lg6/q$a;Lc7/m;J)Lg6/o;

    move-result-object p1

    iput-object p1, p0, Lg6/l;->e:Lg6/o;

    iget-object v2, p0, Lg6/l;->f:Lg6/o$a;

    if-eqz v2, :cond_22

    invoke-interface {p1, p0, v0, v1}, Lg6/o;->h(Lg6/o$a;J)V

    :cond_22
    return-void
.end method

.method public final c(J)J
    .registers 5

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0, p1, p2}, Lg6/o;->c(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final e(Lg6/o;)V
    .registers 3

    iget-object p1, p0, Lg6/l;->f:Lg6/o$a;

    sget v0, Ld7/j0;->a:I

    invoke-interface {p1, p0}, Lg6/o$a;->e(Lg6/o;)V

    return-void
.end method

.method public final f(JLc5/m1;)J
    .registers 6

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0, p1, p2, p3}, Lg6/o;->f(JLc5/m1;)J

    move-result-wide p1

    return-wide p1
.end method

.method public final g()J
    .registers 3

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0}, Lg6/b0;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final h(Lg6/o$a;J)V
    .registers 7

    iput-object p1, p0, Lg6/l;->f:Lg6/o$a;

    iget-object p1, p0, Lg6/l;->e:Lg6/o;

    if-eqz p1, :cond_17

    iget-wide p2, p0, Lg6/l;->h:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, p2, v0

    if-eqz v2, :cond_12

    goto :goto_14

    :cond_12
    iget-wide p2, p0, Lg6/l;->b:J

    :goto_14
    invoke-interface {p1, p0, p2, p3}, Lg6/o;->h(Lg6/o$a;J)V

    :cond_17
    return-void
.end method

.method public final i()J
    .registers 3

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0}, Lg6/b0;->i()J

    move-result-wide v0

    return-wide v0
.end method

.method public final isLoading()Z
    .registers 2

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lg6/b0;->isLoading()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public final k()J
    .registers 3

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0}, Lg6/o;->k()J

    move-result-wide v0

    return-wide v0
.end method

.method public final l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J
    .registers 21

    iget-wide v0, p0, Lg6/l;->h:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_15

    iget-wide v4, p0, Lg6/l;->b:J

    cmp-long v6, p5, v4

    if-nez v6, :cond_15

    iput-wide v2, p0, Lg6/l;->h:J

    move-wide v12, v0

    goto :goto_17

    :cond_15
    move-wide/from16 v12, p5

    :goto_17
    iget-object v7, p0, Lg6/l;->e:Lg6/o;

    sget v0, Ld7/j0;->a:I

    move-object v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    invoke-interface/range {v7 .. v13}, Lg6/o;->l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final n()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lg6/o;->n()V

    return-void

    :catch_8
    move-exception v0

    goto :goto_12

    :cond_a
    iget-object v0, p0, Lg6/l;->d:Lg6/q;

    if-eqz v0, :cond_11

    invoke-interface {v0}, Lg6/q;->k()V
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_11} :catch_8

    :cond_11
    return-void

    :goto_12
    throw v0
.end method

.method public final o(J)Z
    .registers 4

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    if-eqz v0, :cond_c

    invoke-interface {v0, p1, p2}, Lg6/b0;->o(J)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x1

    return p1

    :cond_c
    const/4 p1, 0x0

    return p1
.end method

.method public final q()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 3

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0}, Lg6/o;->q()Lcom/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v0

    return-object v0
.end method

.method public final s(JZ)V
    .registers 6

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0, p1, p2, p3}, Lg6/o;->s(JZ)V

    return-void
.end method

.method public final t(J)V
    .registers 5

    iget-object v0, p0, Lg6/l;->e:Lg6/o;

    sget v1, Ld7/j0;->a:I

    invoke-interface {v0, p1, p2}, Lg6/b0;->t(J)V

    return-void
.end method
