###### Class j$.util.stream.t (j$.util.stream.t)
.class public final Lj$/util/stream/t;
.super Lj$/util/stream/a0;


# instance fields
.field public final synthetic s:I


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/a;II)V
    .registers 4

    iput p3, p0, Lj$/util/stream/t;->s:I

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method


# virtual methods
.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 4

    iget p1, p0, Lj$/util/stream/t;->s:I

    packed-switch p1, :pswitch_data_30

    new-instance p1, Lj$/util/stream/d1;

    const/4 v0, 0x3

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/d1;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_c
    new-instance p1, Lj$/util/stream/e1;

    invoke-direct {p1, p2}, Lj$/util/stream/h5;-><init>(Lj$/util/stream/m5;)V

    return-object p1

    :pswitch_12
    new-instance p1, Lj$/util/stream/u0;

    const/4 v0, 0x4

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/u0;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_19
    new-instance p1, Lj$/util/stream/w0;

    const/4 v0, 0x1

    invoke-direct {p1, v0, p2}, Lj$/util/stream/w0;-><init>(ILj$/util/stream/m5;)V

    return-object p1

    :pswitch_20
    new-instance p1, Lj$/util/stream/r;

    const/4 v0, 0x4

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/r;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_27
    return-object p2

    :pswitch_28
    new-instance p1, Lj$/util/stream/r;

    const/4 v0, 0x1

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/r;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    nop

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_28
        :pswitch_27
        :pswitch_20
        :pswitch_19
        :pswitch_12
        :pswitch_c
    .end packed-switch
.end method
