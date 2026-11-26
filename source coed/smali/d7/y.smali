###### Class d7.y (d7.y)
.class public final synthetic Ld7/y;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Ld7/y;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 7

    iget v0, p0, Ld7/y;->a:I

    packed-switch v0, :pswitch_data_2e

    check-cast p1, [B

    check-cast p2, [B

    array-length v0, p1

    array-length v1, p2

    if-eq v0, v1, :cond_11

    array-length p1, p1

    array-length p2, p2

    sub-int/2addr p1, p2

    goto :goto_23

    :cond_11
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_13
    array-length v2, p1

    if-ge v1, v2, :cond_22

    aget-byte v2, p1, v1

    aget-byte v3, p2, v1

    if-eq v2, v3, :cond_1f

    sub-int p1, v2, v3

    goto :goto_23

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_22
    const/4 p1, 0x0

    :goto_23
    return p1

    :pswitch_24
    check-cast p1, Ld7/a0$a;

    check-cast p2, Ld7/a0$a;

    iget p1, p1, Ld7/a0$a;->a:I

    iget p2, p2, Ld7/a0$a;->a:I

    sub-int/2addr p1, p2

    return p1

    :pswitch_data_2e
    .packed-switch 0x0
        :pswitch_24
    .end packed-switch
.end method
