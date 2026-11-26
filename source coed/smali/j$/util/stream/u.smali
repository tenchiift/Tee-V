###### Class j$.util.stream.u (j$.util.stream.u)
.class public final Lj$/util/stream/u;
.super Lj$/util/stream/a1;


# instance fields
.field public final synthetic s:I


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/a;II)V
    .registers 4

    iput p3, p0, Lj$/util/stream/u;->s:I

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method


# virtual methods
.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 4

    iget p1, p0, Lj$/util/stream/u;->s:I

    packed-switch p1, :pswitch_data_22

    new-instance p1, Lj$/util/stream/d1;

    const/4 v0, 0x2

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/d1;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_c
    new-instance p1, Lj$/util/stream/u0;

    const/4 v0, 0x5

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/u0;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_13
    return-object p2

    :pswitch_14
    new-instance p1, Lj$/util/stream/u0;

    const/4 v0, 0x2

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/u0;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_1b
    new-instance p1, Lj$/util/stream/r;

    const/4 v0, 0x2

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/r;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_14
        :pswitch_13
        :pswitch_c
    .end packed-switch
.end method
