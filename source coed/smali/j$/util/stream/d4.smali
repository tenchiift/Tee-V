###### Class j$.util.stream.d4 (j$.util.stream.d4)
.class public final Lj$/util/stream/d4;
.super Lj$/util/stream/w3;


# instance fields
.field public final synthetic h:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lj$/util/stream/d4;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final E0()Lj$/util/stream/r4;
    .registers 2

    iget v0, p0, Lj$/util/stream/d4;->h:I

    packed-switch v0, :pswitch_data_1e

    new-instance v0, Lj$/util/stream/u4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :pswitch_b
    new-instance v0, Lj$/util/stream/w4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :pswitch_11
    new-instance v0, Lj$/util/stream/t4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :pswitch_17
    new-instance v0, Lj$/util/stream/v4;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    nop

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_17
        :pswitch_11
        :pswitch_b
    .end packed-switch
.end method

.method public final f(Lj$/util/stream/a;Lj$/util/Spliterator;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lj$/util/stream/d4;->h:I

    packed-switch v0, :pswitch_data_6e

    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-interface {p2}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_1e

    :cond_18
    invoke-super {p0, p1, p2}, Lj$/util/stream/w3;->f(Lj$/util/stream/a;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :goto_1e
    return-object p1

    :pswitch_1f
    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {p2}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_38

    :cond_32
    invoke-super {p0, p1, p2}, Lj$/util/stream/w3;->f(Lj$/util/stream/a;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :goto_38
    return-object p1

    :pswitch_39
    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-interface {p2}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_52

    :cond_4c
    invoke-super {p0, p1, p2}, Lj$/util/stream/w3;->f(Lj$/util/stream/a;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :goto_52
    return-object p1

    :pswitch_53
    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-interface {p2}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_6c

    :cond_66
    invoke-super {p0, p1, p2}, Lj$/util/stream/w3;->f(Lj$/util/stream/a;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :goto_6c
    return-object p1

    nop

    :pswitch_data_6e
    .packed-switch 0x0
        :pswitch_53
        :pswitch_39
        :pswitch_1f
    .end packed-switch
.end method

.method public final i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lj$/util/stream/d4;->h:I

    packed-switch v0, :pswitch_data_7a

    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    move-object v1, p1

    check-cast v1, Lj$/util/stream/a;

    iget v1, v1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-interface {p2}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_21

    :cond_1b
    invoke-super {p0, p1, p2}, Lj$/util/stream/w3;->i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :goto_21
    return-object p1

    :pswitch_22
    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    move-object v1, p1

    check-cast v1, Lj$/util/stream/a;

    iget v1, v1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-interface {p2}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_3e

    :cond_38
    invoke-super {p0, p1, p2}, Lj$/util/stream/w3;->i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :goto_3e
    return-object p1

    :pswitch_3f
    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    move-object v1, p1

    check-cast v1, Lj$/util/stream/a;

    iget v1, v1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-interface {p2}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_5b

    :cond_55
    invoke-super {p0, p1, p2}, Lj$/util/stream/w3;->i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :goto_5b
    return-object p1

    :pswitch_5c
    sget-object v0, Lj$/util/stream/z6;->SIZED:Lj$/util/stream/z6;

    move-object v1, p1

    check-cast v1, Lj$/util/stream/a;

    iget v1, v1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_72

    invoke-interface {p2}, Lj$/util/Spliterator;->getExactSizeIfKnown()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_78

    :cond_72
    invoke-super {p0, p1, p2}, Lj$/util/stream/w3;->i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    :goto_78
    return-object p1

    nop

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_5c
        :pswitch_3f
        :pswitch_22
    .end packed-switch
.end method

.method public final v()I
    .registers 2

    iget v0, p0, Lj$/util/stream/d4;->h:I

    packed-switch v0, :pswitch_data_12

    sget v0, Lj$/util/stream/z6;->r:I

    return v0

    :pswitch_8
    sget v0, Lj$/util/stream/z6;->r:I

    return v0

    :pswitch_b
    sget v0, Lj$/util/stream/z6;->r:I

    return v0

    :pswitch_e
    sget v0, Lj$/util/stream/z6;->r:I

    return v0

    nop

    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_e
        :pswitch_b
        :pswitch_8
    .end packed-switch
.end method
