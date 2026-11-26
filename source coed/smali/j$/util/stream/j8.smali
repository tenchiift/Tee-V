###### Class j$.util.stream.j8 (j$.util.stream.j8)
.class public final Lj$/util/stream/j8;
.super Lj$/util/stream/c5;

# interfaces
.implements Lj$/util/stream/r8;


# instance fields
.field public final synthetic s:I

.field public final synthetic t:Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/e5;ILjava/util/function/Predicate;I)V
    .registers 5

    iput p4, p0, Lj$/util/stream/j8;->s:I

    iput-object p3, p0, Lj$/util/stream/j8;->t:Ljava/util/function/Predicate;

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method


# virtual methods
.method public final N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 5

    iget v0, p0, Lj$/util/stream/j8;->s:I

    packed-switch v0, :pswitch_data_1e

    new-instance v0, Lj$/util/stream/t8;

    invoke-direct {v0, p0, p1, p2, p3}, Lj$/util/stream/t8;-><init>(Lj$/util/stream/a;Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/h2;

    return-object p1

    :pswitch_11
    new-instance v0, Lj$/util/stream/u8;

    invoke-direct {v0, p0, p1, p2, p3}, Lj$/util/stream/u8;-><init>(Lj$/util/stream/a;Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/h2;

    return-object p1

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method

.method public final O0(Lj$/util/stream/a;Lj$/util/Spliterator;)Lj$/util/Spliterator;
    .registers 5

    iget v0, p0, Lj$/util/stream/j8;->s:I

    packed-switch v0, :pswitch_data_54

    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    new-instance v0, Lj$/util/stream/c1;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lj$/util/stream/c1;-><init>(I)V

    invoke-virtual {p0, p1, p2, v0}, Lj$/util/stream/j8;->N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    invoke-interface {p1}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object p1

    goto :goto_2b

    :cond_1e
    new-instance v0, Lj$/util/stream/y8;

    invoke-virtual {p1, p2}, Lj$/util/stream/a;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object p1

    iget-object p2, p0, Lj$/util/stream/j8;->t:Ljava/util/function/Predicate;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lj$/util/stream/y8;-><init>(Lj$/util/Spliterator;Ljava/util/function/Predicate;I)V

    move-object p1, v0

    :goto_2b
    return-object p1

    :pswitch_2c
    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_45

    new-instance v0, Lj$/util/stream/c1;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lj$/util/stream/c1;-><init>(I)V

    invoke-virtual {p0, p1, p2, v0}, Lj$/util/stream/j8;->N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    invoke-interface {p1}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object p1

    goto :goto_52

    :cond_45
    new-instance v0, Lj$/util/stream/y8;

    invoke-virtual {p1, p2}, Lj$/util/stream/a;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object p1

    iget-object p2, p0, Lj$/util/stream/j8;->t:Ljava/util/function/Predicate;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, v1}, Lj$/util/stream/y8;-><init>(Lj$/util/Spliterator;Ljava/util/function/Predicate;I)V

    move-object p1, v0

    :goto_52
    return-object p1

    nop

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_2c
    .end packed-switch
.end method

.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 4

    iget p1, p0, Lj$/util/stream/j8;->s:I

    packed-switch p1, :pswitch_data_12

    new-instance p1, Lj$/util/stream/k8;

    const/4 v0, 0x0

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/k8;-><init>(Lj$/util/stream/j8;Lj$/util/stream/m5;Z)V

    return-object p1

    :pswitch_c
    new-instance p1, Lj$/util/stream/m;

    invoke-direct {p1, p0, p2}, Lj$/util/stream/m;-><init>(Lj$/util/stream/j8;Lj$/util/stream/m5;)V

    return-object p1

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_c
    .end packed-switch
.end method

.method public h(Lj$/util/stream/z1;Z)Lj$/util/stream/s8;
    .registers 4

    new-instance v0, Lj$/util/stream/k8;

    invoke-direct {v0, p0, p1, p2}, Lj$/util/stream/k8;-><init>(Lj$/util/stream/j8;Lj$/util/stream/m5;Z)V

    return-object v0
.end method
