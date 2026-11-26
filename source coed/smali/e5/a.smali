###### Class e5.a (e5.a)
.class public final Le5/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I

.field public static final b:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_14

    sput-object v0, Le5/a;->a:[I

    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_32

    sput-object v0, Le5/a;->b:[I

    return-void

    nop

    :array_14
    .array-data 4
        0x17700
        0x15888
        0xfa00
        0xbb80
        0xac44
        0x7d00
        0x5dc0
        0x5622
        0x3e80
        0x2ee0
        0x2b11
        0x1f40
        0x1cb6
    .end array-data

    :array_32
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x8
        -0x1
        -0x1
        -0x1
        0x7
        0x8
        -0x1
        0x8
        -0x1
    .end array-data
.end method

.method public static a(II)[B
    .registers 7

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, -0x1

    :goto_4
    const/16 v4, 0xd

    if-ge v2, v4, :cond_12

    sget-object v4, Le5/a;->a:[I

    aget v4, v4, v2

    if-ne p0, v4, :cond_f

    move v3, v2

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_12
    const/4 v2, -0x1

    :goto_13
    const/16 v4, 0x10

    if-ge v1, v4, :cond_21

    sget-object v4, Le5/a;->b:[I

    aget v4, v4, v1

    if-ne p1, v4, :cond_1e

    move v2, v1

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    :cond_21
    if-eq p0, v0, :cond_2b

    if-eq v2, v0, :cond_2b

    const/4 p0, 0x2

    invoke-static {p0, v3, v2}, Le5/a;->b(III)[B

    move-result-object p0

    return-object p0

    :cond_2b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid sample rate or number of channels: "

    const-string v2, ", "

    invoke-static {p0, v1, p1, v2}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static b(III)[B
    .registers 4

    shl-int/lit8 p0, p0, 0x3

    and-int/lit16 p0, p0, 0xf8

    shr-int/lit8 v0, p1, 0x1

    and-int/lit8 v0, v0, 0x7

    or-int/2addr p0, v0

    int-to-byte p0, p0

    shl-int/lit8 p1, p1, 0x7

    and-int/lit16 p1, p1, 0x80

    shl-int/lit8 p2, p2, 0x3

    and-int/lit8 p2, p2, 0x78

    or-int/2addr p1, p2

    int-to-byte p1, p1

    const/4 p2, 0x2

    new-array p2, p2, [B

    const/4 v0, 0x0

    aput-byte p0, p2, v0

    const/4 p0, 0x1

    aput-byte p1, p2, p0

    return-object p2
.end method

.method public static c(I)I
    .registers 2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_27

    const/4 v0, 0x5

    if-eq p0, v0, :cond_24

    const/16 v0, 0x1d

    if-eq p0, v0, :cond_21

    const/16 v0, 0x2a

    if-eq p0, v0, :cond_1e

    const/16 v0, 0x16

    if-eq p0, v0, :cond_1b

    const/16 v0, 0x17

    if-eq p0, v0, :cond_18

    const/4 p0, 0x0

    return p0

    :cond_18
    const/16 p0, 0xf

    return p0

    :cond_1b
    const/high16 p0, 0x40000000    # 2.0f

    return p0

    :cond_1e
    const/16 p0, 0x10

    return p0

    :cond_21
    const/16 p0, 0xc

    return p0

    :cond_24
    const/16 p0, 0xb

    return p0

    :cond_27
    const/16 p0, 0xa

    return p0
.end method

.method public static d(Ld7/w;Z)Le5/a$a;
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v2

    const/4 v3, 0x6

    const/16 v4, 0x1f

    if-ne v2, v4, :cond_12

    invoke-virtual {v0, v3}, Ld7/w;->f(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x20

    :cond_12
    const/4 v5, 0x4

    invoke-virtual {v0, v5}, Ld7/w;->f(I)I

    move-result v6

    sget-object v7, Le5/a;->a:[I

    const/16 v8, 0xd

    const/16 v9, 0x18

    const/16 v10, 0xf

    const/4 v11, 0x0

    if-ne v6, v10, :cond_27

    invoke-virtual {v0, v9}, Ld7/w;->f(I)I

    move-result v6

    goto :goto_2b

    :cond_27
    if-ge v6, v8, :cond_10c

    aget v6, v7, v6

    :goto_2b
    invoke-virtual {v0, v5}, Ld7/w;->f(I)I

    move-result v12

    const-string v13, "mp4a.40."

    invoke-static {v2, v13}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x16

    if-eq v2, v1, :cond_3d

    const/16 v15, 0x1d

    if-ne v2, v15, :cond_61

    :cond_3d
    invoke-virtual {v0, v5}, Ld7/w;->f(I)I

    move-result v2

    if-ne v2, v10, :cond_49

    invoke-virtual {v0, v9}, Ld7/w;->f(I)I

    move-result v2

    :goto_47
    move v6, v2

    goto :goto_4e

    :cond_49
    if-ge v2, v8, :cond_107

    aget v2, v7, v2

    goto :goto_47

    :goto_4e
    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v1

    if-ne v1, v4, :cond_5a

    invoke-virtual {v0, v3}, Ld7/w;->f(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x20

    :cond_5a
    move v2, v1

    if-ne v2, v14, :cond_61

    invoke-virtual {v0, v5}, Ld7/w;->f(I)I

    move-result v12

    :cond_61
    if-eqz p1, :cond_f5

    const/16 v1, 0x11

    const/4 v4, 0x1

    const/4 v7, 0x3

    const/4 v8, 0x2

    if-eq v2, v4, :cond_8d

    if-eq v2, v8, :cond_8d

    if-eq v2, v7, :cond_8d

    if-eq v2, v5, :cond_8d

    if-eq v2, v3, :cond_8d

    const/4 v5, 0x7

    if-eq v2, v5, :cond_8d

    if-eq v2, v1, :cond_8d

    packed-switch v2, :pswitch_data_112

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported audio object type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_8d
    :pswitch_8d
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v5

    if-eqz v5, :cond_9a

    const-string v5, "AacUtil"

    const-string v9, "Unexpected frameLengthFlag = 1"

    invoke-static {v5, v9}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9a
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v5

    if-eqz v5, :cond_a5

    const/16 v5, 0xe

    invoke-virtual {v0, v5}, Ld7/w;->l(I)V

    :cond_a5
    invoke-virtual {v0}, Ld7/w;->e()Z

    move-result v5

    if-eqz v12, :cond_ef

    const/16 v9, 0x14

    if-eq v2, v3, :cond_b1

    if-ne v2, v9, :cond_b4

    :cond_b1
    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_b4
    if-eqz v5, :cond_cf

    if-ne v2, v14, :cond_bd

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    :cond_bd
    if-eq v2, v1, :cond_c9

    const/16 v1, 0x13

    if-eq v2, v1, :cond_c9

    if-eq v2, v9, :cond_c9

    const/16 v1, 0x17

    if-ne v2, v1, :cond_cc

    :cond_c9
    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    :cond_cc
    invoke-virtual {v0, v4}, Ld7/w;->l(I)V

    :cond_cf
    packed-switch v2, :pswitch_data_120

    :pswitch_d2
    goto :goto_f5

    :pswitch_d3
    invoke-virtual {v0, v8}, Ld7/w;->f(I)I

    move-result v0

    if-eq v0, v8, :cond_dc

    if-eq v0, v7, :cond_dc

    goto :goto_f5

    :cond_dc
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported epConfig: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc5/c1;->c(Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_ef
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    :cond_f5
    :goto_f5
    sget-object v0, Le5/a;->b:[I

    aget v0, v0, v12

    const/4 v1, -0x1

    if-eq v0, v1, :cond_102

    new-instance v1, Le5/a$a;

    invoke-direct {v1, v6, v0, v13}, Le5/a$a;-><init>(IILjava/lang/String;)V

    return-object v1

    :cond_102
    invoke-static {v11, v11}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_107
    invoke-static {v11, v11}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_10c
    invoke-static {v11, v11}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    nop

    :pswitch_data_112
    .packed-switch 0x13
        :pswitch_8d
        :pswitch_8d
        :pswitch_8d
        :pswitch_8d
        :pswitch_8d
    .end packed-switch

    :pswitch_data_120
    .packed-switch 0x11
        :pswitch_d3
        :pswitch_d2
        :pswitch_d3
        :pswitch_d3
        :pswitch_d3
        :pswitch_d3
        :pswitch_d3
    .end packed-switch
.end method

###### Class e5.a.C0217a (e5.a$a)
.class public final Le5/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(IILjava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Le5/a$a;->a:I

    iput p2, p0, Le5/a$a;->b:I

    iput-object p3, p0, Le5/a$a;->c:Ljava/lang/String;

    return-void
.end method
