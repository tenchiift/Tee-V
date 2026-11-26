###### Class b7.a (b7.a)
.class public final synthetic Lb7/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lb7/a;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    iget v0, p0, Lb7/a;->a:I

    packed-switch v0, :pswitch_data_28

    check-cast p1, Lk6/b;

    check-cast p2, Lk6/b;

    iget v0, p1, Lk6/b;->c:I

    iget v1, p2, Lk6/b;->c:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_1c

    :cond_14
    iget-object p1, p1, Lk6/b;->b:Ljava/lang/String;

    iget-object p2, p2, Lk6/b;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :goto_1c
    return v0

    :pswitch_1d
    check-cast p1, Lcom/google/android/exoplayer2/Format;

    check-cast p2, Lcom/google/android/exoplayer2/Format;

    iget p2, p2, Lcom/google/android/exoplayer2/Format;->h:I

    iget p1, p1, Lcom/google/android/exoplayer2/Format;->h:I

    sub-int/2addr p2, p1

    return p2

    nop

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_1d
    .end packed-switch
.end method
