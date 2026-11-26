###### Class j$.util.stream.u5 (j$.util.stream.u5)
.class public final Lj$/util/stream/u5;
.super Lj$/util/stream/z;


# instance fields
.field public final synthetic s:J

.field public final synthetic t:J


# direct methods
.method public constructor <init>(Lj$/util/stream/b0;IJJ)V
    .registers 7

    iput-wide p3, p0, Lj$/util/stream/u5;->s:J

    iput-wide p5, p0, Lj$/util/stream/u5;->t:J

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method


# virtual methods
.method public final N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 16

    invoke-virtual {p1, p2}, Lj$/util/stream/w3;->k0(Lj$/util/Spliterator;)J

    move-result-wide v0

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_2f

    const/16 v5, 0x4000

    invoke-interface {p2, v5}, Lj$/util/Spliterator;->hasCharacteristics(I)Z

    move-result v5

    if-eqz v5, :cond_2f

    move-object p3, p1

    check-cast p3, Lj$/util/stream/a;

    :goto_16
    iget v0, p3, Lj$/util/stream/a;->l:I

    if-lez v0, :cond_1d

    iget-object p3, p3, Lj$/util/stream/a;->i:Lj$/util/stream/a;

    goto :goto_16

    :cond_1d
    invoke-virtual {p3}, Lj$/util/stream/a;->M0()Lj$/util/stream/a7;

    move-result-object v3

    iget-wide v5, p0, Lj$/util/stream/u5;->s:J

    iget-wide v7, p0, Lj$/util/stream/u5;->t:J

    move-object v4, p2

    invoke-static/range {v3 .. v8}, Lj$/util/stream/w3;->X(Lj$/util/stream/a7;Lj$/util/Spliterator;JJ)Lj$/util/Spliterator;

    move-result-object p2

    invoke-static {p1, p2, v2}, Lj$/util/stream/w3;->b0(Lj$/util/stream/w3;Lj$/util/Spliterator;Z)Lj$/util/stream/b2;

    move-result-object p1

    return-object p1

    :cond_2f
    move-wide v4, v3

    move-object v3, p2

    sget-object p2, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    move-object v6, p1

    check-cast v6, Lj$/util/stream/a;

    iget v6, v6, Lj$/util/stream/a;->m:I

    invoke-virtual {p2, v6}, Lj$/util/stream/z6;->l(I)Z

    move-result p2

    if-nez p2, :cond_68

    invoke-virtual {p1, v3}, Lj$/util/stream/w3;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Lj$/util/v0;

    iget-wide p1, p0, Lj$/util/stream/u5;->s:J

    iget-wide v8, p0, Lj$/util/stream/u5;->t:J

    cmp-long p3, p1, v0

    if-gtz p3, :cond_5c

    cmp-long p3, v8, v4

    sub-long/2addr v0, p1

    if-ltz p3, :cond_58

    invoke-static {v8, v9, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    move-wide v8, p1

    goto :goto_59

    :cond_58
    move-wide v8, v0

    :goto_59
    move-wide v10, v8

    move-wide v8, v4

    goto :goto_5e

    :cond_5c
    move-wide v10, v8

    move-wide v8, p1

    :goto_5e
    new-instance v6, Lj$/util/stream/v7;

    invoke-direct/range {v6 .. v11}, Lj$/util/stream/b8;-><init>(Lj$/util/Spliterator;JJ)V

    invoke-static {p0, v6, v2}, Lj$/util/stream/w3;->b0(Lj$/util/stream/w3;Lj$/util/Spliterator;Z)Lj$/util/stream/b2;

    move-result-object p1

    return-object p1

    :cond_68
    new-instance v0, Lj$/util/stream/w5;

    iget-wide v5, p0, Lj$/util/stream/u5;->s:J

    iget-wide v7, p0, Lj$/util/stream/u5;->t:J

    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    invoke-direct/range {v0 .. v8}, Lj$/util/stream/w5;-><init>(Lj$/util/stream/a;Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;JJ)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/h2;

    return-object p1
.end method

.method public final O0(Lj$/util/stream/a;Lj$/util/Spliterator;)Lj$/util/Spliterator;
    .registers 15

    invoke-virtual/range {p1 .. p2}, Lj$/util/stream/a;->k0(Lj$/util/Spliterator;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_27

    const/16 v0, 0x4000

    invoke-interface {p2, v0}, Lj$/util/Spliterator;->hasCharacteristics(I)Z

    move-result v0

    if-eqz v0, :cond_27

    new-instance v6, Lj$/util/stream/p7;

    invoke-virtual/range {p1 .. p2}, Lj$/util/stream/a;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lj$/util/v0;

    iget-wide v8, p0, Lj$/util/stream/u5;->s:J

    iget-wide v2, p0, Lj$/util/stream/u5;->t:J

    invoke-static {v8, v9, v2, v3}, Lj$/util/stream/w3;->Z(JJ)J

    move-result-wide v10

    invoke-direct/range {v6 .. v11}, Lj$/util/stream/s7;-><init>(Lj$/util/e1;JJ)V

    return-object v6

    :cond_27
    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v7, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v7}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-nez v0, :cond_51

    invoke-virtual/range {p1 .. p2}, Lj$/util/stream/a;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lj$/util/v0;

    iget-wide v8, p0, Lj$/util/stream/u5;->s:J

    iget-wide v10, p0, Lj$/util/stream/u5;->t:J

    cmp-long v0, v8, v2

    if-gtz v0, :cond_4b

    cmp-long v0, v10, v4

    sub-long/2addr v2, v8

    if-ltz v0, :cond_49

    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    :cond_49
    move-wide v10, v2

    move-wide v8, v4

    :cond_4b
    new-instance v6, Lj$/util/stream/v7;

    invoke-direct/range {v6 .. v11}, Lj$/util/stream/b8;-><init>(Lj$/util/Spliterator;JJ)V

    return-object v6

    :cond_51
    new-instance v0, Lj$/util/stream/w5;

    new-instance v4, Lj$/util/stream/c1;

    const/16 v2, 0x10

    invoke-direct {v4, v2}, Lj$/util/stream/c1;-><init>(I)V

    iget-wide v5, p0, Lj$/util/stream/u5;->s:J

    iget-wide v7, p0, Lj$/util/stream/u5;->t:J

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v8}, Lj$/util/stream/w5;-><init>(Lj$/util/stream/a;Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;JJ)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lj$/util/stream/h2;

    invoke-interface {v0}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 3

    new-instance p1, Lj$/util/stream/t5;

    invoke-direct {p1, p0, p2}, Lj$/util/stream/t5;-><init>(Lj$/util/stream/u5;Lj$/util/stream/m5;)V

    return-object p1
.end method
