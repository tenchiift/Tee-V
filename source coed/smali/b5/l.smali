###### Class b5.l (b5.l)
.class public final Lb5/l;
.super Ljava/lang/Object;


# instance fields
.field public final synthetic a:I

.field public b:[B

.field public c:I

.field public d:I

.field public e:I


# direct methods
.method public synthetic constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lb5/l;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>([BI)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lb5/l;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb5/l;->b:[B

    iput p2, p0, Lb5/l;->e:I

    return-void
.end method

.method public constructor <init>([BII)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Lb5/l;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb5/l;->b:[B

    iput p2, p0, Lb5/l;->d:I

    iput p3, p0, Lb5/l;->c:I

    const/4 p1, 0x0

    iput p1, p0, Lb5/l;->e:I

    invoke-virtual {p0}, Lb5/l;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    iget v0, p0, Lb5/l;->a:I

    packed-switch v0, :pswitch_data_36

    iget v0, p0, Lb5/l;->d:I

    if-ltz v0, :cond_15

    iget v1, p0, Lb5/l;->c:I

    if-lt v0, v1, :cond_13

    if-ne v0, v1, :cond_15

    iget v0, p0, Lb5/l;->e:I

    if-nez v0, :cond_15

    :cond_13
    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    invoke-static {v0}, Ld7/a;->d(Z)V

    return-void

    :pswitch_1a
    iget v0, p0, Lb5/l;->c:I

    if-ltz v0, :cond_30

    iget v1, p0, Lb5/l;->d:I

    if-ltz v1, :cond_30

    const/16 v2, 0x8

    if-ge v1, v2, :cond_30

    iget v2, p0, Lb5/l;->e:I

    if-lt v0, v2, :cond_2e

    if-ne v0, v2, :cond_30

    if-nez v1, :cond_30

    :cond_2e
    const/4 v0, 0x1

    goto :goto_31

    :cond_30
    const/4 v0, 0x0

    :goto_31
    invoke-static {v0}, La1/h;->f(Z)V

    return-void

    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_1a
    .end packed-switch
.end method

.method public b()I
    .registers 3

    iget v0, p0, Lb5/l;->e:I

    iget v1, p0, Lb5/l;->c:I

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x8

    iget v1, p0, Lb5/l;->d:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public c(I)Z
    .registers 6

    iget v0, p0, Lb5/l;->d:I

    div-int/lit8 v1, p1, 0x8

    add-int v2, v0, v1

    iget v3, p0, Lb5/l;->e:I

    add-int/2addr v3, p1

    mul-int/lit8 v1, v1, 0x8

    sub-int/2addr v3, v1

    const/4 p1, 0x7

    if-le v3, p1, :cond_13

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, -0x8

    :cond_13
    const/4 p1, 0x1

    :cond_14
    :goto_14
    add-int/2addr v0, p1

    if-gt v0, v2, :cond_26

    iget v1, p0, Lb5/l;->c:I

    if-ge v2, v1, :cond_26

    invoke-virtual {p0, v0}, Lb5/l;->j(I)Z

    move-result v1

    if-eqz v1, :cond_14

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, 0x2

    goto :goto_14

    :cond_26
    iget v0, p0, Lb5/l;->c:I

    if-lt v2, v0, :cond_30

    if-ne v2, v0, :cond_2f

    if-nez v3, :cond_2f

    goto :goto_30

    :cond_2f
    const/4 p1, 0x0

    :cond_30
    :goto_30
    return p1
.end method

.method public final d()Z
    .registers 8

    iget v0, p0, Lb5/l;->a:I

    packed-switch v0, :pswitch_data_66

    iget v0, p0, Lb5/l;->d:I

    iget v1, p0, Lb5/l;->e:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_b
    iget v4, p0, Lb5/l;->d:I

    iget v5, p0, Lb5/l;->c:I

    if-ge v4, v5, :cond_1a

    invoke-virtual {p0}, Lb5/l;->e()Z

    move-result v4

    if-nez v4, :cond_1a

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_1a
    iget v4, p0, Lb5/l;->d:I

    iget v5, p0, Lb5/l;->c:I

    const/4 v6, 0x1

    if-ne v4, v5, :cond_23

    const/4 v4, 0x1

    goto :goto_24

    :cond_23
    const/4 v4, 0x0

    :goto_24
    iput v0, p0, Lb5/l;->d:I

    iput v1, p0, Lb5/l;->e:I

    if-nez v4, :cond_34

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v6

    invoke-virtual {p0, v3}, Lb5/l;->c(I)Z

    move-result v0

    if-eqz v0, :cond_34

    const/4 v2, 0x1

    :cond_34
    return v2

    :pswitch_35
    iget v0, p0, Lb5/l;->c:I

    iget v1, p0, Lb5/l;->d:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_3b
    iget v4, p0, Lb5/l;->c:I

    iget v5, p0, Lb5/l;->e:I

    if-ge v4, v5, :cond_4a

    invoke-virtual {p0}, Lb5/l;->e()Z

    move-result v4

    if-nez v4, :cond_4a

    add-int/lit8 v3, v3, 0x1

    goto :goto_3b

    :cond_4a
    iget v4, p0, Lb5/l;->c:I

    iget v5, p0, Lb5/l;->e:I

    const/4 v6, 0x1

    if-ne v4, v5, :cond_53

    const/4 v4, 0x1

    goto :goto_54

    :cond_53
    const/4 v4, 0x0

    :goto_54
    iput v0, p0, Lb5/l;->c:I

    iput v1, p0, Lb5/l;->d:I

    if-nez v4, :cond_64

    invoke-virtual {p0}, Lb5/l;->b()I

    move-result v0

    mul-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v6

    if-lt v0, v3, :cond_64

    const/4 v2, 0x1

    :cond_64
    return v2

    nop

    :pswitch_data_66
    .packed-switch 0x0
        :pswitch_35
    .end packed-switch
.end method

.method public final e()Z
    .registers 4

    iget v0, p0, Lb5/l;->a:I

    packed-switch v0, :pswitch_data_24

    iget-object v0, p0, Lb5/l;->b:[B

    iget v1, p0, Lb5/l;->d:I

    aget-byte v0, v0, v1

    const/16 v1, 0x80

    iget v2, p0, Lb5/l;->e:I

    shr-int/2addr v1, v2

    and-int/2addr v0, v1

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    goto :goto_16

    :cond_15
    const/4 v0, 0x0

    :goto_16
    invoke-virtual {p0}, Lb5/l;->k()V

    return v0

    :pswitch_1a
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lb5/l;->f(I)I

    move-result v1

    if-ne v1, v0, :cond_22

    goto :goto_23

    :cond_22
    const/4 v0, 0x0

    :goto_23
    return v0

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_1a
    .end packed-switch
.end method

.method public final f(I)I
    .registers 11

    iget v0, p0, Lb5/l;->a:I

    packed-switch v0, :pswitch_data_d4

    iget v0, p0, Lb5/l;->e:I

    add-int/2addr v0, p1

    iput v0, p0, Lb5/l;->e:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_c
    iget v2, p0, Lb5/l;->e:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/16 v5, 0x8

    if-le v2, v5, :cond_31

    add-int/lit8 v2, v2, -0x8

    iput v2, p0, Lb5/l;->e:I

    iget-object v5, p0, Lb5/l;->b:[B

    iget v6, p0, Lb5/l;->d:I

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    shl-int v2, v5, v2

    or-int/2addr v1, v2

    add-int/lit8 v2, v6, 0x1

    invoke-virtual {p0, v2}, Lb5/l;->j(I)Z

    move-result v2

    if-eqz v2, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v3, 0x1

    :goto_2d
    add-int/2addr v6, v3

    iput v6, p0, Lb5/l;->d:I

    goto :goto_c

    :cond_31
    iget-object v6, p0, Lb5/l;->b:[B

    iget v7, p0, Lb5/l;->d:I

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    rsub-int/lit8 v8, v2, 0x8

    shr-int/2addr v6, v8

    or-int/2addr v1, v6

    rsub-int/lit8 p1, p1, 0x20

    const/4 v6, -0x1

    ushr-int p1, v6, p1

    and-int/2addr p1, v1

    if-ne v2, v5, :cond_54

    iput v0, p0, Lb5/l;->e:I

    add-int/lit8 v0, v7, 0x1

    invoke-virtual {p0, v0}, Lb5/l;->j(I)Z

    move-result v0

    if-eqz v0, :cond_50

    goto :goto_51

    :cond_50
    const/4 v3, 0x1

    :goto_51
    add-int/2addr v7, v3

    iput v7, p0, Lb5/l;->d:I

    :cond_54
    invoke-virtual {p0}, Lb5/l;->a()V

    return p1

    :pswitch_58
    const/4 v0, 0x0

    if-nez p1, :cond_5d

    goto/16 :goto_d2

    :cond_5d
    div-int/lit8 v1, p1, 0x8

    const/4 v2, 0x0

    :goto_60
    const/16 v3, 0xff

    if-ge v0, v1, :cond_8f

    iget v4, p0, Lb5/l;->d:I

    if-eqz v4, :cond_7b

    iget-object v5, p0, Lb5/l;->b:[B

    iget v6, p0, Lb5/l;->c:I

    aget-byte v7, v5, v6

    and-int/2addr v7, v3

    shl-int/2addr v7, v4

    add-int/lit8 v6, v6, 0x1

    aget-byte v5, v5, v6

    and-int/2addr v5, v3

    rsub-int/lit8 v4, v4, 0x8

    ushr-int v4, v5, v4

    or-int/2addr v4, v7

    goto :goto_81

    :cond_7b
    iget-object v4, p0, Lb5/l;->b:[B

    iget v5, p0, Lb5/l;->c:I

    aget-byte v4, v4, v5

    :goto_81
    add-int/lit8 p1, p1, -0x8

    and-int/2addr v3, v4

    shl-int/2addr v3, p1

    or-int/2addr v2, v3

    iget v3, p0, Lb5/l;->c:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lb5/l;->c:I

    add-int/lit8 v0, v0, 0x1

    goto :goto_60

    :cond_8f
    if-lez p1, :cond_ce

    iget v0, p0, Lb5/l;->d:I

    add-int/2addr v0, p1

    const/16 v1, 0x8

    rsub-int/lit8 p1, p1, 0x8

    shr-int p1, v3, p1

    int-to-byte p1, p1

    if-le v0, v1, :cond_b7

    iget-object v4, p0, Lb5/l;->b:[B

    iget v5, p0, Lb5/l;->c:I

    aget-byte v6, v4, v5

    and-int/2addr v6, v3

    add-int/lit8 v7, v0, -0x8

    shl-int/2addr v6, v7

    add-int/lit8 v7, v5, 0x1

    aget-byte v4, v4, v7

    and-int/2addr v3, v4

    rsub-int/lit8 v4, v0, 0x10

    shr-int/2addr v3, v4

    or-int/2addr v3, v6

    and-int/2addr p1, v3

    or-int/2addr p1, v2

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lb5/l;->c:I

    goto :goto_c9

    :cond_b7
    iget-object v4, p0, Lb5/l;->b:[B

    iget v5, p0, Lb5/l;->c:I

    aget-byte v4, v4, v5

    and-int/2addr v3, v4

    rsub-int/lit8 v4, v0, 0x8

    shr-int/2addr v3, v4

    and-int/2addr p1, v3

    or-int/2addr p1, v2

    if-ne v0, v1, :cond_c9

    add-int/lit8 v5, v5, 0x1

    iput v5, p0, Lb5/l;->c:I

    :cond_c9
    :goto_c9
    rem-int/2addr v0, v1

    iput v0, p0, Lb5/l;->d:I

    move v0, p1

    goto :goto_cf

    :cond_ce
    move v0, v2

    :goto_cf
    invoke-virtual {p0}, Lb5/l;->a()V

    :goto_d2
    return v0

    nop

    :pswitch_data_d4
    .packed-switch 0x0
        :pswitch_58
    .end packed-switch
.end method

.method public final g()I
    .registers 5

    iget v0, p0, Lb5/l;->a:I

    packed-switch v0, :pswitch_data_34

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_7
    invoke-virtual {p0}, Lb5/l;->e()Z

    move-result v2

    if-nez v2, :cond_10

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_10
    const/4 v2, 0x1

    shl-int v3, v2, v1

    sub-int/2addr v3, v2

    if-lez v1, :cond_1a

    invoke-virtual {p0, v1}, Lb5/l;->f(I)I

    move-result v0

    :cond_1a
    add-int/2addr v3, v0

    return v3

    :pswitch_1c
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_1e
    invoke-virtual {p0}, Lb5/l;->e()Z

    move-result v2

    if-nez v2, :cond_27

    add-int/lit8 v1, v1, 0x1

    goto :goto_1e

    :cond_27
    const/4 v2, 0x1

    shl-int v3, v2, v1

    sub-int/2addr v3, v2

    if-lez v1, :cond_31

    invoke-virtual {p0, v1}, Lb5/l;->f(I)I

    move-result v0

    :cond_31
    add-int/2addr v3, v0

    return v3

    nop

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_1c
    .end packed-switch
.end method

.method public final h()I
    .registers 4

    iget v0, p0, Lb5/l;->a:I

    packed-switch v0, :pswitch_data_28

    invoke-virtual {p0}, Lb5/l;->g()I

    move-result v0

    rem-int/lit8 v1, v0, 0x2

    const/4 v2, 0x1

    if-nez v1, :cond_10

    const/4 v1, -0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x1

    :goto_11
    add-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    :goto_14
    mul-int v0, v0, v1

    return v0

    :pswitch_17
    invoke-virtual {p0}, Lb5/l;->g()I

    move-result v0

    rem-int/lit8 v1, v0, 0x2

    const/4 v2, 0x1

    if-nez v1, :cond_22

    const/4 v1, -0x1

    goto :goto_23

    :cond_22
    const/4 v1, 0x1

    :goto_23
    add-int/2addr v0, v2

    div-int/lit8 v0, v0, 0x2

    goto :goto_14

    nop

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_17
    .end packed-switch
.end method

.method public i(I)V
    .registers 3

    div-int/lit8 v0, p1, 0x8

    iput v0, p0, Lb5/l;->c:I

    mul-int/lit8 v0, v0, 0x8

    sub-int/2addr p1, v0

    iput p1, p0, Lb5/l;->d:I

    invoke-virtual {p0}, Lb5/l;->a()V

    return-void
.end method

.method public j(I)Z
    .registers 5

    const/4 v0, 0x2

    if-gt v0, p1, :cond_1b

    iget v0, p0, Lb5/l;->c:I

    if-ge p1, v0, :cond_1b

    iget-object v0, p0, Lb5/l;->b:[B

    aget-byte v1, v0, p1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1b

    add-int/lit8 v1, p1, -0x2

    aget-byte v1, v0, v1

    if-nez v1, :cond_1b

    const/4 v1, 0x1

    sub-int/2addr p1, v1

    aget-byte p1, v0, p1

    if-nez p1, :cond_1b

    return v1

    :cond_1b
    const/4 p1, 0x0

    return p1
.end method

.method public k()V
    .registers 4

    iget v0, p0, Lb5/l;->e:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lb5/l;->e:I

    const/16 v2, 0x8

    if-ne v0, v2, :cond_1b

    const/4 v0, 0x0

    iput v0, p0, Lb5/l;->e:I

    iget v0, p0, Lb5/l;->d:I

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {p0, v2}, Lb5/l;->j(I)Z

    move-result v2

    if-eqz v2, :cond_18

    const/4 v1, 0x2

    :cond_18
    add-int/2addr v0, v1

    iput v0, p0, Lb5/l;->d:I

    :cond_1b
    invoke-virtual {p0}, Lb5/l;->a()V

    return-void
.end method

.method public final l(I)V
    .registers 6

    iget v0, p0, Lb5/l;->a:I

    packed-switch v0, :pswitch_data_56

    iget v0, p0, Lb5/l;->d:I

    div-int/lit8 v1, p1, 0x8

    add-int v2, v0, v1

    iput v2, p0, Lb5/l;->d:I

    iget v3, p0, Lb5/l;->e:I

    mul-int/lit8 v1, v1, 0x8

    sub-int/2addr p1, v1

    add-int/2addr p1, v3

    iput p1, p0, Lb5/l;->e:I

    const/4 v1, 0x7

    if-le p1, v1, :cond_20

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lb5/l;->d:I

    add-int/lit8 p1, p1, -0x8

    iput p1, p0, Lb5/l;->e:I

    :cond_20
    :goto_20
    add-int/lit8 v0, v0, 0x1

    iget p1, p0, Lb5/l;->d:I

    if-gt v0, p1, :cond_35

    invoke-virtual {p0, v0}, Lb5/l;->j(I)Z

    move-result p1

    if-eqz p1, :cond_20

    iget p1, p0, Lb5/l;->d:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lb5/l;->d:I

    add-int/lit8 v0, v0, 0x2

    goto :goto_20

    :cond_35
    invoke-virtual {p0}, Lb5/l;->a()V

    return-void

    :pswitch_39
    iget v0, p0, Lb5/l;->c:I

    div-int/lit8 v1, p1, 0x8

    add-int/2addr v1, v0

    iput v1, p0, Lb5/l;->c:I

    iget v0, p0, Lb5/l;->d:I

    rem-int/lit8 p1, p1, 0x8

    add-int/2addr p1, v0

    iput p1, p0, Lb5/l;->d:I

    const/4 v0, 0x7

    if-le p1, v0, :cond_52

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lb5/l;->c:I

    add-int/lit8 p1, p1, -0x8

    iput p1, p0, Lb5/l;->d:I

    :cond_52
    invoke-virtual {p0}, Lb5/l;->a()V

    return-void

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_39
    .end packed-switch
.end method
