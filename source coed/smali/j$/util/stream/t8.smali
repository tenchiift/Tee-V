###### Class j$.util.stream.t8 (j$.util.stream.t8)
.class public final Lj$/util/stream/t8;
.super Lj$/util/stream/d;


# instance fields
.field public final h:Lj$/util/stream/a;

.field public final i:Ljava/util/function/IntFunction;

.field public final j:Z

.field public k:J

.field public l:J


# direct methods
.method public constructor <init>(Lj$/util/stream/a;Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)V
    .registers 5

    invoke-direct {p0, p2, p3}, Lj$/util/stream/d;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;)V

    iput-object p1, p0, Lj$/util/stream/t8;->h:Lj$/util/stream/a;

    iput-object p4, p0, Lj$/util/stream/t8;->i:Ljava/util/function/IntFunction;

    sget-object p1, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    check-cast p2, Lj$/util/stream/a;

    iget p2, p2, Lj$/util/stream/a;->m:I

    invoke-virtual {p1, p2}, Lj$/util/stream/z6;->l(I)Z

    move-result p1

    iput-boolean p1, p0, Lj$/util/stream/t8;->j:Z

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/t8;Lj$/util/Spliterator;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lj$/util/stream/d;-><init>(Lj$/util/stream/d;Lj$/util/Spliterator;)V

    iget-object p2, p1, Lj$/util/stream/t8;->h:Lj$/util/stream/a;

    iput-object p2, p0, Lj$/util/stream/t8;->h:Lj$/util/stream/a;

    iget-object p2, p1, Lj$/util/stream/t8;->i:Ljava/util/function/IntFunction;

    iput-object p2, p0, Lj$/util/stream/t8;->i:Ljava/util/function/IntFunction;

    iget-boolean p1, p1, Lj$/util/stream/t8;->j:Z

    iput-boolean p1, p0, Lj$/util/stream/t8;->j:Z

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .registers 6

    invoke-virtual {p0}, Lj$/util/stream/d;->b()Z

    move-result v0

    if-nez v0, :cond_1c

    iget-boolean v1, p0, Lj$/util/stream/t8;->j:Z

    if-eqz v1, :cond_1c

    sget-object v1, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    iget-object v2, p0, Lj$/util/stream/t8;->h:Lj$/util/stream/a;

    iget v3, v2, Lj$/util/stream/a;->j:I

    iget v1, v1, Lj$/util/stream/z6;->e:I

    and-int/2addr v3, v1

    if-ne v3, v1, :cond_1c

    iget-object v1, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v2, v1}, Lj$/util/stream/a;->k0(Lj$/util/Spliterator;)J

    move-result-wide v1

    goto :goto_1e

    :cond_1c
    const-wide/16 v1, -0x1

    :goto_1e
    iget-object v3, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    iget-object v4, p0, Lj$/util/stream/t8;->i:Ljava/util/function/IntFunction;

    invoke-virtual {v3, v1, v2, v4}, Lj$/util/stream/w3;->B0(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;

    move-result-object v1

    iget-object v2, p0, Lj$/util/stream/t8;->h:Lj$/util/stream/a;

    check-cast v2, Lj$/util/stream/r8;

    iget-boolean v3, p0, Lj$/util/stream/t8;->j:Z

    if-eqz v3, :cond_32

    if-nez v0, :cond_32

    const/4 v0, 0x1

    goto :goto_33

    :cond_32
    const/4 v0, 0x0

    :goto_33
    invoke-interface {v2, v1, v0}, Lj$/util/stream/r8;->h(Lj$/util/stream/z1;Z)Lj$/util/stream/s8;

    move-result-object v0

    iget-object v2, p0, Lj$/util/stream/d;->a:Lj$/util/stream/w3;

    iget-object v3, p0, Lj$/util/stream/d;->b:Lj$/util/Spliterator;

    invoke-virtual {v2, v3, v0}, Lj$/util/stream/w3;->F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;

    invoke-interface {v1}, Lj$/util/stream/z1;->build()Lj$/util/stream/h2;

    move-result-object v1

    invoke-interface {v1}, Lj$/util/stream/h2;->count()J

    move-result-wide v2

    iput-wide v2, p0, Lj$/util/stream/t8;->k:J

    invoke-interface {v0}, Lj$/util/stream/s8;->h()J

    move-result-wide v2

    iput-wide v2, p0, Lj$/util/stream/t8;->l:J

    return-object v1
.end method

.method public final c(Lj$/util/Spliterator;)Lj$/util/stream/d;
    .registers 3

    new-instance v0, Lj$/util/stream/t8;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/t8;-><init>(Lj$/util/stream/t8;Lj$/util/Spliterator;)V

    return-object v0
.end method

.method public final onCompletion(Ljava/util/concurrent/CountedCompleter;)V
    .registers 9

    iget-object v0, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    if-nez v0, :cond_6

    goto/16 :goto_79

    :cond_6
    iget-boolean v1, p0, Lj$/util/stream/t8;->j:Z

    if-eqz v1, :cond_20

    move-object v1, v0

    check-cast v1, Lj$/util/stream/t8;

    iget-wide v2, v1, Lj$/util/stream/t8;->l:J

    iput-wide v2, p0, Lj$/util/stream/t8;->l:J

    iget-wide v4, v1, Lj$/util/stream/t8;->k:J

    cmp-long v1, v2, v4

    if-nez v1, :cond_20

    iget-object v1, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v1, Lj$/util/stream/t8;

    iget-wide v4, v1, Lj$/util/stream/t8;->l:J

    add-long/2addr v2, v4

    iput-wide v2, p0, Lj$/util/stream/t8;->l:J

    :cond_20
    check-cast v0, Lj$/util/stream/t8;

    iget-wide v1, v0, Lj$/util/stream/t8;->k:J

    iget-object v3, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v3, Lj$/util/stream/t8;

    iget-wide v4, v3, Lj$/util/stream/t8;->k:J

    add-long/2addr v1, v4

    iput-wide v1, p0, Lj$/util/stream/t8;->k:J

    iget-wide v1, v0, Lj$/util/stream/t8;->k:J

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-nez v6, :cond_3b

    iget-object v0, v3, Lj$/util/stream/d;->f:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/h2;

    :goto_39
    move-object v1, v0

    goto :goto_61

    :cond_3b
    iget-wide v1, v3, Lj$/util/stream/t8;->k:J

    cmp-long v3, v1, v4

    if-nez v3, :cond_46

    iget-object v0, v0, Lj$/util/stream/d;->f:Ljava/lang/Object;

    check-cast v0, Lj$/util/stream/h2;

    goto :goto_39

    :cond_46
    iget-object v0, p0, Lj$/util/stream/t8;->h:Lj$/util/stream/a;

    invoke-virtual {v0}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v0

    iget-object v1, p0, Lj$/util/stream/d;->d:Lj$/util/stream/d;

    check-cast v1, Lj$/util/stream/t8;

    iget-object v1, v1, Lj$/util/stream/d;->f:Ljava/lang/Object;

    check-cast v1, Lj$/util/stream/h2;

    iget-object v2, p0, Lj$/util/stream/d;->e:Lj$/util/stream/d;

    check-cast v2, Lj$/util/stream/t8;

    iget-object v2, v2, Lj$/util/stream/d;->f:Ljava/lang/Object;

    check-cast v2, Lj$/util/stream/h2;

    invoke-static {v0, v1, v2}, Lj$/util/stream/w3;->e0(Lj$/util/stream/a7;Lj$/util/stream/h2;Lj$/util/stream/h2;)Lj$/util/stream/j2;

    move-result-object v0

    goto :goto_39

    :goto_61
    invoke-virtual {p0}, Lj$/util/stream/d;->b()Z

    move-result v0

    if-eqz v0, :cond_77

    iget-boolean v0, p0, Lj$/util/stream/t8;->j:Z

    if-eqz v0, :cond_77

    iget-wide v2, p0, Lj$/util/stream/t8;->l:J

    invoke-interface {v1}, Lj$/util/stream/h2;->count()J

    move-result-wide v4

    iget-object v6, p0, Lj$/util/stream/t8;->i:Ljava/util/function/IntFunction;

    invoke-interface/range {v1 .. v6}, Lj$/util/stream/h2;->i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object v1

    :cond_77
    iput-object v1, p0, Lj$/util/stream/d;->f:Ljava/lang/Object;

    :goto_79
    invoke-super {p0, p1}, Lj$/util/stream/d;->onCompletion(Ljava/util/concurrent/CountedCompleter;)V

    return-void
.end method
