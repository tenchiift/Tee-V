###### Class zb.a (zb.a)
.class public final Lzb/a;
.super Ljava/lang/Object;


# instance fields
.field public a:[I

.field public b:I


# virtual methods
.method public final a(II)V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p2, :cond_15

    sub-int v2, p2, v1

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    ushr-int v2, p1, v2

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_e

    goto :goto_f

    :cond_e
    const/4 v3, 0x0

    :goto_f
    invoke-virtual {p0, v3}, Lzb/a;->b(Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_15
    return-void
.end method

.method public final b(Z)V
    .registers 6

    iget v0, p0, Lzb/a;->b:I

    iget-object v1, p0, Lzb/a;->a:[I

    array-length v2, v1

    mul-int/lit8 v2, v2, 0x8

    if-ne v0, v2, :cond_12

    array-length v0, v1

    add-int/lit8 v0, v0, 0x20

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    iput-object v0, p0, Lzb/a;->a:[I

    :cond_12
    if-eqz p1, :cond_27

    iget-object p1, p0, Lzb/a;->a:[I

    iget v0, p0, Lzb/a;->b:I

    div-int/lit8 v1, v0, 0x8

    div-int/lit8 v2, v0, 0x8

    aget v2, p1, v2

    const/16 v3, 0x80

    rem-int/lit8 v0, v0, 0x8

    ushr-int v0, v3, v0

    or-int/2addr v0, v2

    aput v0, p1, v1

    :cond_27
    iget p1, p0, Lzb/a;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lzb/a;->b:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lzb/a;->b:I

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v1, :cond_24

    iget-object v3, p0, Lzb/a;->a:[I

    div-int/lit8 v4, v2, 0x8

    aget v3, v3, v4

    rem-int/lit8 v4, v2, 0x8

    rsub-int/lit8 v4, v4, 0x7

    ushr-int/2addr v3, v4

    const/4 v4, 0x1

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_1c

    const/16 v3, 0x31

    goto :goto_1e

    :cond_1c
    const/16 v3, 0x30

    :goto_1e
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
