###### Class j$.util.stream.v0 (j$.util.stream.v0)
.class public final Lj$/util/stream/v0;
.super Lj$/util/stream/a1;


# instance fields
.field public final synthetic s:I

.field public final synthetic t:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/a;ILjava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lj$/util/stream/v0;->s:I

    iput-object p3, p0, Lj$/util/stream/v0;->t:Ljava/lang/Object;

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/b1;Ljava/util/function/IntConsumer;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lj$/util/stream/v0;->s:I

    iput-object p2, p0, Lj$/util/stream/v0;->t:Ljava/lang/Object;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lj$/util/stream/a;-><init>(Lj$/util/stream/a;I)V

    return-void
.end method


# virtual methods
.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 4

    iget p1, p0, Lj$/util/stream/v0;->s:I

    packed-switch p1, :pswitch_data_20

    new-instance p1, Lj$/util/stream/z4;

    invoke-direct {p1, p0, p2}, Lj$/util/stream/z4;-><init>(Lj$/util/stream/v0;Lj$/util/stream/m5;)V

    return-object p1

    :pswitch_b
    new-instance p1, Lj$/util/stream/n;

    const/4 v0, 0x4

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/n;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    :pswitch_12
    new-instance p1, Lj$/util/stream/x0;

    invoke-direct {p1, p0, p2}, Lj$/util/stream/x0;-><init>(Lj$/util/stream/v0;Lj$/util/stream/m5;)V

    return-object p1

    :pswitch_18
    new-instance p1, Lj$/util/stream/u0;

    const/4 v0, 0x1

    invoke-direct {p1, p0, p2, v0}, Lj$/util/stream/u0;-><init>(Lj$/util/stream/a;Lj$/util/stream/m5;I)V

    return-object p1

    nop

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_18
        :pswitch_12
        :pswitch_b
    .end packed-switch
.end method
