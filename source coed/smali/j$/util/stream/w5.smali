###### Class j$.util.stream.w5 (j$.util.stream.w5)
.class public final Lj$/util/stream/w5;
.super Lj$/util/stream/b;


# instance fields
.field public final j:Lj$/util/stream/a;

.field public final k:Ljava/util/function/IntFunction;

.field public final l:J

.field public final m:J

.field public n:J

.field public volatile o:Z


# direct methods
.method public constructor <init>(Lj$/util/stream/a;Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;JJ)V
    .registers 9

    invoke-direct {p0, p2, p3}, Lj$/util/stream/b;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;)V

    iput-object p1, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    iput-object p4, p0, Lj$/util/stream/w5;->k:Ljava/util/function/IntFunction;

    iput-wide p5, p0, Lj$/util/stream/w5;->l:J

    iput-wide p7, p0, Lj$/util/stream/w5;->m:J

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/w5;Lj$/util/Spliterator;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lj$/util/stream/b;-><init>(Lj$/util/stream/b;Lj$/util/Spliterator;)V

    iget-object p2, p1, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    iput-object p2, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    iget-object p2, p1, Lj$/util/stream/w5;->k:Ljava/util/function/IntFunction;

    iput-object p2, p0, Lj$/util/stream/w5;->k:Ljava/util/function/IntFunction;

    iget-wide v0, p1, Lj$/util/stream/w5;->l:J

    iput-wide v0, p0, Lj$/util/stream/w5;->l:J

    iget-wide p1, p1, Lj$/util/stream/w5;->m:J

    iput-wide p1, p0, Lj$/util/stream/w5;->m:J

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 7

    invoke-virtual {p0}, Lj$/util/stream/d;->b()Z

    move-result v0

    const-wide/16 v1, -0x1

    if-eqz v0, :cond_3d

    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    iget-object v3, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    iget v4, v3, Lj$/util/stream/a;->j:I

    iget v0, v0, Lj$/util/stream/z6;->e:I

    and-int/2addr v4, v0

    if-ne v4, v0, :cond_19

    iget-object v0, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v3, v0}, Lj$/util/stream/a;->k0(Lj$/util/Spliterator;)J

    move-result-wide v1

    :cond_19
    iget-object v0, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    iget-object v3, p0, Lj$/util/stream/w5;->k:Ljava/util/function/IntFunction;

    invoke-virtual {v0, v1, v2, v3}, Lj$/util/stream/w3;->B0(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;

    move-result-object v0

    iget-object v1, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    iget-object v2, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    check-cast v2, Lj$/util/stream/a;

    iget v2, v2, Lj$/util/stream/a;->m:I

    invoke-virtual {v1, v2, v0}, Lj$/util/stream/a;->Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;

    move-result-object v1

    iget-object v2, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    invoke-virtual {v2, v1}, Lj$/util/stream/w3;->G0(Lj$/util/stream/m5;)Lj$/util/stream/m5;

    move-result-object v1

    iget-object v3, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v2, v3, v1}, Lj$/util/stream/w3;->g0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Z

    invoke-interface {v0}, Lj$/util/stream/z1;->build()Lj$/util/stream/h2;

    move-result-object v0

    return-object v0

    :cond_3d
    iget-object v0, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    iget-object v3, p0, Lj$/util/stream/w5;->k:Ljava/util/function/IntFunction;

    invoke-virtual {v0, v1, v2, v3}, Lj$/util/stream/w3;->B0(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;

    move-result-object v0

    iget-wide v1, p0, Lj$/util/stream/w5;->l:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_65

    iget-object v1, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    iget-object v2, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    check-cast v2, Lj$/util/stream/a;

    iget v2, v2, Lj$/util/stream/a;->m:I

    invoke-virtual {v1, v2, v0}, Lj$/util/stream/a;->Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;

    move-result-object v1

    iget-object v2, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    invoke-virtual {v2, v1}, Lj$/util/stream/w3;->G0(Lj$/util/stream/m5;)Lj$/util/stream/m5;

    move-result-object v1

    iget-object v3, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v2, v3, v1}, Lj$/util/stream/w3;->g0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Z

    goto :goto_6c

    :cond_65
    iget-object v1, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    iget-object v2, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v1, v2, v0}, Lj$/util/stream/w3;->F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;

    :goto_6c
    invoke-interface {v0}, Lj$/util/stream/z1;->build()Lj$/util/stream/h2;

    move-result-object v0

    invoke-interface {v0}, Lj$/util/stream/h2;->count()J

    move-result-wide v1

    iput-wide v1, p0, Lj$/util/stream/w5;->n:J

    const/4 v1, 0x1

    iput-boolean v1, p0, Lj$/util/stream/w5;->o:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    return-object v0
.end method

.method public final c(Lj$/util/Spliterator;)Lj$/util/stream/d;
    .registers 3

    new-instance v0, Lj$/util/stream/w5;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/w5;-><init>(Lj$/util/stream/w5;Lj$/util/Spliterator;)V

    return-object v0
.end method

.method public final f()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/b;->i:Z

    iget-boolean v0, p0, Lj$/util/stream/w5;->o:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/w3;->i0(Lj$/util/stream/a7;)Lj$/util/stream/a3;

    move-result-object v0

    invoke-virtual {p0, v0}, Lj$/util/stream/b;->d(Ljava/lang/Object;)V

    :cond_14
    return-void
.end method

.method public final h()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/w3;->i0(Lj$/util/stream/a7;)Lj$/util/stream/a3;

    move-result-object v0

    return-object v0
.end method

.method public final j(J)J
    .registers 7

    iget-boolean v0, p0, Lj$/util/stream/w5;->o:Z

    if-eqz v0, :cond_7

    iget-wide p1, p0, Lj$/util/stream/w5;->n:J

    return-wide p1

    :cond_7
    iget-object v0, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    check-cast v0, Lj$/util/stream/w5;

    iget-object v1, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v1, Lj$/util/stream/w5;

    if-eqz v0, :cond_23

    if-nez v1, :cond_14

    goto :goto_23

    :cond_14
    invoke-virtual {v0, p1, p2}, Lj$/util/stream/w5;->j(J)J

    move-result-wide v2

    cmp-long v0, v2, p1

    if-ltz v0, :cond_1d

    return-wide v2

    :cond_1d
    invoke-virtual {v1, p1, p2}, Lj$/util/stream/w5;->j(J)J

    move-result-wide p1

    add-long/2addr p1, v2

    return-wide p1

    :cond_23
    :goto_23
    iget-wide p1, p0, Lj$/util/stream/w5;->n:J

    return-wide p1
.end method

.method public final onCompletion(Ljava/util/concurrent/CountedCompleter;)V
    .registers 13

    iget-object v0, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_8

    goto/16 :goto_98

    :cond_8
    check-cast v0, Lj$/util/stream/w5;

    iget-wide v3, v0, Lj$/util/stream/w5;->n:J

    iget-object v0, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v0, Lj$/util/stream/w5;

    iget-wide v5, v0, Lj$/util/stream/w5;->n:J

    add-long/2addr v3, v5

    iput-wide v3, p0, Lj$/util/stream/w5;->n:J

    iget-boolean v0, p0, Lj$/util/stream/b;->i:Z

    if-eqz v0, :cond_27

    iput-wide v1, p0, Lj$/util/stream/w5;->n:J

    iget-object v0, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/w3;->i0(Lj$/util/stream/a7;)Lj$/util/stream/a3;

    move-result-object v0

    :goto_25
    move-object v3, v0

    goto :goto_6c

    :cond_27
    iget-wide v3, p0, Lj$/util/stream/w5;->n:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_38

    iget-object v0, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/w3;->i0(Lj$/util/stream/a7;)Lj$/util/stream/a3;

    move-result-object v0

    goto :goto_25

    :cond_38
    iget-object v0, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    check-cast v0, Lj$/util/stream/w5;

    iget-wide v3, v0, Lj$/util/stream/w5;->n:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_4d

    iget-object v0, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v0, Lj$/util/stream/w5;

    invoke-virtual {v0}, Lj$/util/stream/b;->i()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/h2;

    goto :goto_25

    :cond_4d
    iget-object v0, p0, Lj$/util/stream/w5;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    iget-object v3, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    check-cast v3, Lj$/util/stream/w5;

    invoke-virtual {v3}, Lj$/util/stream/b;->i()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lj$/util/stream/h2;

    iget-object v4, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v4, Lj$/util/stream/w5;

    invoke-virtual {v4}, Lj$/util/stream/b;->i()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lj$/util/stream/h2;

    invoke-static {v0, v3, v4}, Lj$/util/stream/w3;->e0(Lj$/util/stream/a7;Lj$/util/stream/h2;Lj$/util/stream/h2;)Lj$/util/stream/j2;

    move-result-object v0

    goto :goto_25

    :goto_6c
    invoke-virtual {p0}, Lj$/util/stream/d;->b()Z

    move-result v0

    if-eqz v0, :cond_92

    iget-wide v4, p0, Lj$/util/stream/w5;->m:J

    cmp-long v0, v4, v1

    if-ltz v0, :cond_87

    invoke-interface {v3}, Lj$/util/stream/h2;->count()J

    move-result-wide v4

    iget-wide v6, p0, Lj$/util/stream/w5;->l:J

    iget-wide v8, p0, Lj$/util/stream/w5;->m:J

    add-long/2addr v6, v8

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    :goto_85
    move-wide v6, v4

    goto :goto_8a

    :cond_87
    iget-wide v4, p0, Lj$/util/stream/w5;->n:J

    goto :goto_85

    :goto_8a
    iget-wide v4, p0, Lj$/util/stream/w5;->l:J

    iget-object v8, p0, Lj$/util/stream/w5;->k:Ljava/util/function/IntFunction;

    invoke-interface/range {v3 .. v8}, Lj$/util/stream/h2;->i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object v3

    :cond_92
    invoke-virtual {p0, v3}, Lj$/util/stream/b;->d(Ljava/lang/Object;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/w5;->o:Z

    :goto_98
    iget-wide v3, p0, Lj$/util/stream/w5;->m:J

    cmp-long v0, v3, v1

    if-ltz v0, :cond_ec

    invoke-virtual {p0}, Lj$/util/stream/d;->b()Z

    move-result v0

    if-nez v0, :cond_ec

    iget-wide v0, p0, Lj$/util/stream/w5;->l:J

    iget-wide v2, p0, Lj$/util/stream/w5;->m:J

    add-long/2addr v0, v2

    iget-boolean v2, p0, Lj$/util/stream/w5;->o:Z

    if-eqz v2, :cond_b0

    iget-wide v2, p0, Lj$/util/stream/w5;->n:J

    goto :goto_b4

    :cond_b0
    invoke-virtual {p0, v0, v1}, Lj$/util/stream/w5;->j(J)J

    move-result-wide v2

    :goto_b4
    cmp-long v4, v2, v0

    if-ltz v4, :cond_b9

    goto :goto_e9

    :cond_b9
    invoke-virtual {p0}, Ljava/util/concurrent/CountedCompleter;->getCompleter()Ljava/util/concurrent/CountedCompleter;

    move-result-object v4

    check-cast v4, Lj$/util/stream/d;

    check-cast v4, Lj$/util/stream/w5;

    move-object v5, p0

    :goto_c2
    if-eqz v4, :cond_e5

    iget-object v6, v4, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    if-ne v5, v6, :cond_d9

    iget-object v5, v4, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    check-cast v5, Lj$/util/stream/w5;

    if-eqz v5, :cond_d9

    invoke-virtual {v5, v0, v1}, Lj$/util/stream/w5;->j(J)J

    move-result-wide v5

    add-long/2addr v5, v2

    cmp-long v2, v5, v0

    if-ltz v2, :cond_d8

    goto :goto_e9

    :cond_d8
    move-wide v2, v5

    :cond_d9
    invoke-virtual {v4}, Ljava/util/concurrent/CountedCompleter;->getCompleter()Ljava/util/concurrent/CountedCompleter;

    move-result-object v5

    check-cast v5, Lj$/util/stream/d;

    check-cast v5, Lj$/util/stream/w5;

    move-object v10, v5

    move-object v5, v4

    move-object v4, v10

    goto :goto_c2

    :cond_e5
    cmp-long v4, v2, v0

    if-ltz v4, :cond_ec

    :goto_e9
    invoke-virtual {p0}, Lj$/util/stream/b;->g()V

    :cond_ec
    invoke-super {p0, p1}, Lj$/util/stream/d;->onCompletion(Ljava/util/concurrent/CountedCompleter;)V

    return-void
.end method
