###### Class j$.util.stream.u8 (j$.util.stream.u8)
.class public final Lj$/util/stream/u8;
.super Lj$/util/stream/b;


# instance fields
.field public final j:Lj$/util/stream/a;

.field public final k:Ljava/util/function/IntFunction;

.field public final l:Z

.field public m:J

.field public n:Z

.field public volatile o:Z


# direct methods
.method public constructor <init>(Lj$/util/stream/a;Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)V
    .registers 5

    invoke-direct {p0, p2, p3}, Lj$/util/stream/b;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;)V

    iput-object p1, p0, Lj$/util/stream/u8;->j:Lj$/util/stream/a;

    iput-object p4, p0, Lj$/util/stream/u8;->k:Ljava/util/function/IntFunction;

    sget-object p1, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    check-cast p2, Lj$/util/stream/a;

    iget p2, p2, Lj$/util/stream/a;->m:I

    invoke-virtual {p1, p2}, Lj$/util/stream/z6;->l(I)Z

    move-result p1

    iput-boolean p1, p0, Lj$/util/stream/u8;->l:Z

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/u8;Lj$/util/Spliterator;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lj$/util/stream/b;-><init>(Lj$/util/stream/b;Lj$/util/Spliterator;)V

    iget-object p2, p1, Lj$/util/stream/u8;->j:Lj$/util/stream/a;

    iput-object p2, p0, Lj$/util/stream/u8;->j:Lj$/util/stream/a;

    iget-object p2, p1, Lj$/util/stream/u8;->k:Ljava/util/function/IntFunction;

    iput-object p2, p0, Lj$/util/stream/u8;->k:Ljava/util/function/IntFunction;

    iget-boolean p1, p1, Lj$/util/stream/u8;->l:Z

    iput-boolean p1, p0, Lj$/util/stream/u8;->l:Z

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    const-wide/16 v1, -0x1

    iget-object v3, p0, Lj$/util/stream/u8;->k:Ljava/util/function/IntFunction;

    invoke-virtual {v0, v1, v2, v3}, Lj$/util/stream/w3;->B0(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;

    move-result-object v0

    iget-object v1, p0, Lj$/util/stream/u8;->j:Lj$/util/stream/a;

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

    move-result v1

    iput-boolean v1, p0, Lj$/util/stream/u8;->n:Z

    if-eqz v1, :cond_29

    invoke-virtual {p0}, Lj$/util/stream/b;->g()V

    :cond_29
    invoke-interface {v0}, Lj$/util/stream/z1;->build()Lj$/util/stream/h2;

    move-result-object v0

    invoke-interface {v0}, Lj$/util/stream/h2;->count()J

    move-result-wide v1

    iput-wide v1, p0, Lj$/util/stream/u8;->m:J

    return-object v0
.end method

.method public final c(Lj$/util/Spliterator;)Lj$/util/stream/d;
    .registers 3

    new-instance v0, Lj$/util/stream/u8;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/u8;-><init>(Lj$/util/stream/u8;Lj$/util/Spliterator;)V

    return-object v0
.end method

.method public final f()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/b;->i:Z

    iget-boolean v0, p0, Lj$/util/stream/u8;->l:Z

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Lj$/util/stream/u8;->o:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Lj$/util/stream/u8;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/w3;->i0(Lj$/util/stream/a7;)Lj$/util/stream/a3;

    move-result-object v0

    invoke-virtual {p0, v0}, Lj$/util/stream/b;->d(Ljava/lang/Object;)V

    :cond_18
    return-void
.end method

.method public final h()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/u8;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/w3;->i0(Lj$/util/stream/a7;)Lj$/util/stream/a3;

    move-result-object v0

    return-object v0
.end method

.method public final onCompletion(Ljava/util/concurrent/CountedCompleter;)V
    .registers 10

    iget-object v0, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    if-nez v0, :cond_6

    goto/16 :goto_8b

    :cond_6
    check-cast v0, Lj$/util/stream/u8;

    iget-boolean v0, v0, Lj$/util/stream/u8;->n:Z

    iget-object v1, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v1, Lj$/util/stream/u8;

    iget-boolean v1, v1, Lj$/util/stream/u8;->n:Z

    or-int/2addr v0, v1

    iput-boolean v0, p0, Lj$/util/stream/u8;->n:Z

    iget-boolean v0, p0, Lj$/util/stream/u8;->l:Z

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_2a

    iget-boolean v0, p0, Lj$/util/stream/b;->i:Z

    if-eqz v0, :cond_2a

    iput-wide v1, p0, Lj$/util/stream/u8;->m:J

    iget-object v0, p0, Lj$/util/stream/u8;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/w3;->i0(Lj$/util/stream/a7;)Lj$/util/stream/a3;

    move-result-object v0

    goto :goto_88

    :cond_2a
    iget-boolean v0, p0, Lj$/util/stream/u8;->l:Z

    if-eqz v0, :cond_41

    iget-object v0, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    check-cast v0, Lj$/util/stream/u8;

    iget-boolean v3, v0, Lj$/util/stream/u8;->n:Z

    if-eqz v3, :cond_41

    iget-wide v1, v0, Lj$/util/stream/u8;->m:J

    iput-wide v1, p0, Lj$/util/stream/u8;->m:J

    invoke-virtual {v0}, Lj$/util/stream/b;->i()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/h2;

    goto :goto_88

    :cond_41
    iget-object v0, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    check-cast v0, Lj$/util/stream/u8;

    iget-wide v3, v0, Lj$/util/stream/u8;->m:J

    iget-object v5, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v5, Lj$/util/stream/u8;

    iget-wide v6, v5, Lj$/util/stream/u8;->m:J

    add-long/2addr v3, v6

    iput-wide v3, p0, Lj$/util/stream/u8;->m:J

    iget-wide v3, v0, Lj$/util/stream/u8;->m:J

    cmp-long v6, v3, v1

    if-nez v6, :cond_5d

    invoke-virtual {v5}, Lj$/util/stream/b;->i()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/h2;

    goto :goto_88

    :cond_5d
    iget-wide v3, v5, Lj$/util/stream/u8;->m:J

    cmp-long v5, v3, v1

    if-nez v5, :cond_6a

    invoke-virtual {v0}, Lj$/util/stream/b;->i()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/h2;

    goto :goto_88

    :cond_6a
    iget-object v0, p0, Lj$/util/stream/u8;->j:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    iget-object v1, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    check-cast v1, Lj$/util/stream/u8;

    invoke-virtual {v1}, Lj$/util/stream/b;->i()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj$/util/stream/h2;

    iget-object v2, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v2, Lj$/util/stream/u8;

    invoke-virtual {v2}, Lj$/util/stream/b;->i()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lj$/util/stream/h2;

    invoke-static {v0, v1, v2}, Lj$/util/stream/w3;->e0(Lj$/util/stream/a7;Lj$/util/stream/h2;Lj$/util/stream/h2;)Lj$/util/stream/j2;

    move-result-object v0

    :goto_88
    invoke-virtual {p0, v0}, Lj$/util/stream/b;->d(Ljava/lang/Object;)V

    :goto_8b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/u8;->o:Z

    invoke-super {p0, p1}, Lj$/util/stream/d;->onCompletion(Ljava/util/concurrent/CountedCompleter;)V

    return-void
.end method
