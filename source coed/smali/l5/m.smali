###### Class l5.m (l5.m)
.class public final Ll5/m;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ld7/x;Ll5/p;ILl5/m$a;)Z
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Ld7/x;->b:I

    invoke-virtual {v0}, Ld7/x;->r()J

    move-result-wide v3

    const/16 v5, 0x10

    ushr-long v5, v3, v5

    move/from16 v7, p2

    int-to-long v7, v7

    const/4 v9, 0x0

    cmp-long v10, v5, v7

    if-eqz v10, :cond_18

    goto/16 :goto_c3

    :cond_18
    const-wide/16 v7, 0x1

    and-long/2addr v5, v7

    const/4 v10, 0x1

    cmp-long v11, v5, v7

    if-nez v11, :cond_22

    const/4 v5, 0x1

    goto :goto_23

    :cond_22
    const/4 v5, 0x0

    :goto_23
    const/16 v6, 0xc

    shr-long v11, v3, v6

    const-wide/16 v13, 0xf

    and-long/2addr v11, v13

    long-to-int v12, v11

    const/16 v11, 0x8

    shr-long v15, v3, v11

    move-wide/from16 v17, v7

    and-long v7, v15, v13

    long-to-int v8, v7

    const/4 v7, 0x4

    shr-long v15, v3, v7

    and-long/2addr v13, v15

    long-to-int v7, v13

    shr-long v13, v3, v10

    const-wide/16 v15, 0x7

    and-long/2addr v13, v15

    long-to-int v11, v13

    and-long v3, v3, v17

    cmp-long v13, v3, v17

    if-nez v13, :cond_47

    const/4 v3, 0x1

    goto :goto_48

    :cond_47
    const/4 v3, 0x0

    :goto_48
    const/4 v4, 0x7

    if-gt v7, v4, :cond_51

    iget v4, v1, Ll5/p;->g:I

    sub-int/2addr v4, v10

    if-ne v7, v4, :cond_c3

    goto :goto_5a

    :cond_51
    const/16 v4, 0xa

    if-gt v7, v4, :cond_c3

    iget v4, v1, Ll5/p;->g:I

    const/4 v7, 0x2

    if-ne v4, v7, :cond_c3

    :goto_5a
    if-nez v11, :cond_5d

    goto :goto_61

    :cond_5d
    iget v4, v1, Ll5/p;->i:I

    if-ne v11, v4, :cond_c3

    :goto_61
    if-nez v3, :cond_c3

    :try_start_63
    invoke-virtual {v0}, Ld7/x;->w()J

    move-result-wide v3
    :try_end_67
    .catch Ljava/lang/NumberFormatException; {:try_start_63 .. :try_end_67} :catch_c3

    if-eqz v5, :cond_6c

    :goto_69
    move-object/from16 v5, p3

    goto :goto_72

    :cond_6c
    iget v5, v1, Ll5/p;->b:I

    int-to-long v13, v5

    mul-long v3, v3, v13

    goto :goto_69

    :goto_72
    iput-wide v3, v5, Ll5/m$a;->a:J

    invoke-static {v12, v0}, Ll5/m;->b(ILd7/x;)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_c3

    iget v4, v1, Ll5/p;->b:I

    if-gt v3, v4, :cond_c3

    iget v3, v1, Ll5/p;->e:I

    if-nez v8, :cond_84

    goto :goto_a6

    :cond_84
    const/16 v4, 0xb

    if-gt v8, v4, :cond_8d

    iget v1, v1, Ll5/p;->f:I

    if-ne v8, v1, :cond_c3

    goto :goto_a6

    :cond_8d
    if-ne v8, v6, :cond_98

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    if-ne v1, v3, :cond_c3

    goto :goto_a6

    :cond_98
    const/16 v1, 0xe

    if-gt v8, v1, :cond_c3

    invoke-virtual {v0}, Ld7/x;->v()I

    move-result v4

    if-ne v8, v1, :cond_a4

    mul-int/lit8 v4, v4, 0xa

    :cond_a4
    if-ne v4, v3, :cond_c3

    :goto_a6
    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v1

    iget v3, v0, Ld7/x;->b:I

    iget-object v0, v0, Ld7/x;->a:[B

    sub-int/2addr v3, v10

    const/4 v4, 0x0

    :goto_b0
    if-ge v2, v3, :cond_be

    sget-object v5, Ld7/j0;->n:[I

    aget-byte v6, v0, v2

    and-int/lit16 v6, v6, 0xff

    xor-int/2addr v4, v6

    aget v4, v5, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_b0

    :cond_be
    sget v0, Ld7/j0;->a:I

    if-ne v1, v4, :cond_c3

    return v10

    :catch_c3
    :cond_c3
    :goto_c3
    return v9
.end method

.method public static b(ILd7/x;)I
    .registers 2

    packed-switch p0, :pswitch_data_24

    const/4 p0, -0x1

    return p0

    :pswitch_5
    add-int/lit8 p0, p0, -0x8

    const/16 p1, 0x100

    shl-int p0, p1, p0

    return p0

    :pswitch_c
    invoke-virtual {p1}, Ld7/x;->v()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0

    :pswitch_13
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    return p0

    :pswitch_1a
    add-int/lit8 p0, p0, -0x2

    const/16 p1, 0x240

    shl-int p0, p1, p0

    return p0

    :pswitch_21
    const/16 p0, 0xc0

    return p0

    :pswitch_data_24
    .packed-switch 0x1
        :pswitch_21
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_1a
        :pswitch_13
        :pswitch_c
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

###### Class l5.m.a (l5.m$a)
.class public final Ll5/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:J
