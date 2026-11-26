###### Class j$.util.stream.g6 (j$.util.stream.g6)
.class public final Lj$/util/stream/g6;
.super Lj$/util/stream/i1;

# interfaces
.implements Lj$/util/stream/r8;


# instance fields
.field public final synthetic s:I


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/a;II)V
    .registers 4

    iput p3, p0, Lj$/util/stream/g6;->s:I

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method


# virtual methods
.method public final N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 6

    iget v0, p0, Lj$/util/stream/g6;->s:I

    packed-switch v0, :pswitch_data_48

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

    :pswitch_1d
    sget-object v0, Lj$/util/stream/z6;->SORTED:Lj$/util/stream/z6;

    move-object v1, p1

    check-cast v1, Lj$/util/stream/a;

    iget v1, v1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_30

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0, p3}, Lj$/util/stream/w3;->j0(Lj$/util/Spliterator;ZLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    goto :goto_46

    :cond_30
    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0, p3}, Lj$/util/stream/w3;->j0(Lj$/util/Spliterator;ZLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    check-cast p1, Lj$/util/stream/f2;

    invoke-interface {p1}, Lj$/util/stream/g2;->b()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [J

    invoke-static {p1}, Ljava/util/Arrays;->sort([J)V

    new-instance p2, Lj$/util/stream/l3;

    invoke-direct {p2, p1}, Lj$/util/stream/l3;-><init>([J)V

    move-object p1, p2

    :goto_46
    return-object p1

    nop

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_11
    .end packed-switch
.end method

.method public O0(Lj$/util/stream/a;Lj$/util/Spliterator;)Lj$/util/Spliterator;
    .registers 5

    iget v0, p0, Lj$/util/stream/g6;->s:I

    packed-switch v0, :pswitch_data_5a

    invoke-super {p0, p1, p2}, Lj$/util/stream/a;->O0(Lj$/util/stream/a;Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object p1

    return-object p1

    :pswitch_a
    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_24

    new-instance v0, Lj$/util/stream/c1;

    const/16 v1, 0x16

    invoke-direct {v0, v1}, Lj$/util/stream/c1;-><init>(I)V

    invoke-virtual {p0, p1, p2, v0}, Lj$/util/stream/g6;->N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    invoke-interface {p1}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object p1

    goto :goto_31

    :cond_24
    new-instance v0, Lj$/util/stream/x8;

    invoke-virtual {p1, p2}, Lj$/util/stream/a;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object p1

    check-cast p1, Lj$/util/b1;

    const/4 p2, 0x0

    invoke-direct {v0, p1, p2}, Lj$/util/stream/x8;-><init>(Lj$/util/Spliterator;I)V

    move-object p1, v0

    :goto_31
    return-object p1

    :pswitch_32
    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_4c

    new-instance v0, Lj$/util/stream/c1;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, Lj$/util/stream/c1;-><init>(I)V

    invoke-virtual {p0, p1, p2, v0}, Lj$/util/stream/g6;->N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    invoke-interface {p1}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object p1

    goto :goto_59

    :cond_4c
    new-instance v0, Lj$/util/stream/x8;

    invoke-virtual {p1, p2}, Lj$/util/stream/a;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object p1

    check-cast p1, Lj$/util/b1;

    const/4 p2, 0x1

    invoke-direct {v0, p1, p2}, Lj$/util/stream/x8;-><init>(Lj$/util/Spliterator;I)V

    move-object p1, v0

    :goto_59
    return-object p1

    :pswitch_data_5a
    .packed-switch 0x1
        :pswitch_32
        :pswitch_a
    .end packed-switch
.end method

.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 4

    iget v0, p0, Lj$/util/stream/g6;->s:I

    packed-switch v0, :pswitch_data_34

    new-instance p1, Lj$/util/stream/o8;

    const/4 v0, 0x0

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/o8;-><init>(Lj$/util/stream/g6;Lj$/util/stream/m5;Z)V

    return-object p1

    :pswitch_c
    new-instance p1, Lj$/util/stream/n8;

    invoke-direct {p1, p0, p2}, Lj$/util/stream/n8;-><init>(Lj$/util/stream/g6;Lj$/util/stream/m5;)V

    return-object p1

    :pswitch_12
    invoke-static {p2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lj$/util/stream/z6;->SORTED:Lj$/util/stream/z6;

    invoke-virtual {v0, p1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_33

    :cond_1e
    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    invoke-virtual {v0, p1}, Lj$/util/stream/z6;->l(I)Z

    move-result p1

    if-eqz p1, :cond_2d

    new-instance p1, Lj$/util/stream/l6;

    invoke-direct {p1, p2}, Lj$/util/stream/h5;-><init>(Lj$/util/stream/m5;)V

    :goto_2b
    move-object p2, p1

    goto :goto_33

    :cond_2d
    new-instance p1, Lj$/util/stream/d6;

    invoke-direct {p1, p2}, Lj$/util/stream/h5;-><init>(Lj$/util/stream/m5;)V

    goto :goto_2b

    :goto_33
    return-object p2

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_12
        :pswitch_c
    .end packed-switch
.end method

.method public h(Lj$/util/stream/z1;Z)Lj$/util/stream/s8;
    .registers 4

    new-instance v0, Lj$/util/stream/o8;

    invoke-direct {v0, p0, p1, p2}, Lj$/util/stream/o8;-><init>(Lj$/util/stream/g6;Lj$/util/stream/m5;Z)V

    return-object v0
.end method
