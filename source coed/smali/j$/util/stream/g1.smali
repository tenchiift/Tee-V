###### Class j$.util.stream.g1 (j$.util.stream.g1)
.class public final Lj$/util/stream/g1;
.super Lj$/util/stream/j1;


# instance fields
.field public final synthetic s:I

.field public final synthetic t:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/a;ILjava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lj$/util/stream/g1;->s:I

    iput-object p3, p0, Lj$/util/stream/g1;->t:Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/k1;Ljava/util/function/LongConsumer;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lj$/util/stream/g1;->s:I

    iput-object p2, p0, Lj$/util/stream/g1;->t:Ljava/lang/Object;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method


# virtual methods
.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 4

    iget p1, p0, Lj$/util/stream/g1;->s:I

    packed-switch p1, :pswitch_data_20

    new-instance p1, Lj$/util/stream/n;

    const/4 v0, 0x5

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/n;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_c
    new-instance p1, Lj$/util/stream/z4;

    invoke-direct {p1, p0, p2}, Lj$/util/stream/z4;-><init>(Lj$/util/stream/g1;Lj$/util/stream/m5;)V

    return-object p1

    :pswitch_12
    new-instance p1, Lj$/util/stream/d1;

    const/4 v0, 0x5

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/d1;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_19
    new-instance p1, Lj$/util/stream/f1;

    invoke-direct {p1, p0, p2}, Lj$/util/stream/f1;-><init>(Lj$/util/stream/g1;Lj$/util/stream/m5;)V

    return-object p1

    nop

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_19
        :pswitch_12
        :pswitch_c
    .end packed-switch
.end method
