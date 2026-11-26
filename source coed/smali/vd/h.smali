###### Class vd.h (vd.h)
.class public Lvd/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Lvd/h;",
        ">;"
    }
.end annotation


# static fields
.field public static final d:Lvd/h;


# instance fields
.field public final a:[B

.field public transient b:I

.field public transient c:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lvd/h;

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    sput-object v0, Lvd/h;->d:Lvd/h;

    return-void
.end method

.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/h;->a:[B

    return-void
.end method

.method public static A(Lvd/h;III)Lvd/h;
    .registers 5

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_5

    const/4 p1, 0x0

    :cond_5
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    sget p2, Lvd/b;->b:I

    :cond_b
    invoke-virtual {p0, p1, p2}, Lvd/h;->z(II)Lvd/h;

    move-result-object p0

    return-object p0
.end method

.method public static s(Lvd/h;Lvd/h;)I
    .registers 3

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Lvd/h;->u()[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lvd/h;->r([BI)I

    move-result p0

    return p0
.end method


# virtual methods
.method public C()Lvd/h;
    .registers 7

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lvd/h;->a:[B

    array-length v2, v1

    if-ge v0, v2, :cond_38

    aget-byte v2, v1, v0

    const/16 v3, 0x41

    if-lt v2, v3, :cond_35

    const/16 v4, 0x5a

    if-le v2, v4, :cond_11

    goto :goto_35

    :cond_11
    array-length v5, v1

    invoke-static {v1, v5}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    add-int/lit8 v5, v0, 0x1

    add-int/lit8 v2, v2, 0x20

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    :goto_1d
    array-length v0, v1

    if-ge v5, v0, :cond_2f

    aget-byte v0, v1, v5

    if-lt v0, v3, :cond_2c

    if-le v0, v4, :cond_27

    goto :goto_2c

    :cond_27
    add-int/lit8 v0, v0, 0x20

    int-to-byte v0, v0

    aput-byte v0, v1, v5

    :cond_2c
    :goto_2c
    add-int/lit8 v5, v5, 0x1

    goto :goto_1d

    :cond_2f
    new-instance v0, Lvd/h;

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    return-object v0

    :cond_35
    :goto_35
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_38
    return-object p0
.end method

.method public final E()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lvd/h;->c:Ljava/lang/String;

    if-nez v0, :cond_12

    invoke-virtual {p0}, Lvd/h;->u()[B

    move-result-object v0

    new-instance v1, Ljava/lang/String;

    sget-object v2, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    iput-object v1, p0, Lvd/h;->c:Ljava/lang/String;

    return-object v1

    :cond_12
    return-object v0
.end method

.method public F(ILvd/e;)V
    .registers 5

    const/4 v0, 0x0

    iget-object v1, p0, Lvd/h;->a:[B

    invoke-virtual {p2, v1, v0, p1}, Lvd/e;->write([BII)V

    return-void
.end method

.method public final bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    check-cast p1, Lvd/h;

    invoke-virtual {p0, p1}, Lvd/h;->l(Lvd/h;)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lvd/h;

    const/4 v2, 0x0

    if-eqz v1, :cond_1c

    check-cast p1, Lvd/h;

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result v1

    iget-object v3, p0, Lvd/h;->a:[B

    array-length v4, v3

    if-ne v1, v4, :cond_1c

    array-length v1, v3

    invoke-virtual {p1, v2, v3, v2, v1}, Lvd/h;->y(I[BII)Z

    move-result p1

    if-eqz p1, :cond_1c

    return v0

    :cond_1c
    return v2
.end method

.method public hashCode()I
    .registers 2

    iget v0, p0, Lvd/h;->b:I

    if-eqz v0, :cond_5

    return v0

    :cond_5
    iget-object v0, p0, Lvd/h;->a:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    iput v0, p0, Lvd/h;->b:I

    return v0
.end method

.method public k()Ljava/lang/String;
    .registers 14

    sget-object v0, Lvd/a;->a:[B

    iget-object v1, p0, Lvd/h;->a:[B

    array-length v2, v1

    const/4 v3, 0x2

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x3

    mul-int/lit8 v2, v2, 0x4

    new-array v2, v2, [B

    array-length v4, v1

    array-length v5, v1

    rem-int/lit8 v5, v5, 0x3

    sub-int/2addr v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_14
    if-ge v5, v4, :cond_51

    add-int/lit8 v7, v5, 0x1

    aget-byte v8, v1, v5

    add-int/lit8 v9, v5, 0x2

    aget-byte v7, v1, v7

    add-int/lit8 v5, v5, 0x3

    aget-byte v9, v1, v9

    add-int/lit8 v10, v6, 0x1

    and-int/lit16 v11, v8, 0xff

    shr-int/2addr v11, v3

    aget-byte v11, v0, v11

    aput-byte v11, v2, v6

    add-int/lit8 v11, v6, 0x2

    and-int/lit8 v8, v8, 0x3

    shl-int/lit8 v8, v8, 0x4

    and-int/lit16 v12, v7, 0xff

    shr-int/lit8 v12, v12, 0x4

    or-int/2addr v8, v12

    aget-byte v8, v0, v8

    aput-byte v8, v2, v10

    add-int/lit8 v8, v6, 0x3

    and-int/lit8 v7, v7, 0xf

    shl-int/2addr v7, v3

    and-int/lit16 v10, v9, 0xff

    shr-int/lit8 v10, v10, 0x6

    or-int/2addr v7, v10

    aget-byte v7, v0, v7

    aput-byte v7, v2, v11

    add-int/lit8 v6, v6, 0x4

    and-int/lit8 v7, v9, 0x3f

    aget-byte v7, v0, v7

    aput-byte v7, v2, v8

    goto :goto_14

    :cond_51
    array-length v7, v1

    sub-int/2addr v7, v4

    const/4 v4, 0x1

    const/16 v8, 0x3d

    if-eq v7, v4, :cond_85

    if-eq v7, v3, :cond_5b

    goto :goto_a1

    :cond_5b
    add-int/lit8 v4, v5, 0x1

    aget-byte v5, v1, v5

    aget-byte v1, v1, v4

    add-int/lit8 v4, v6, 0x1

    and-int/lit16 v7, v5, 0xff

    shr-int/2addr v7, v3

    aget-byte v7, v0, v7

    aput-byte v7, v2, v6

    add-int/lit8 v7, v6, 0x2

    and-int/lit8 v5, v5, 0x3

    shl-int/lit8 v5, v5, 0x4

    and-int/lit16 v9, v1, 0xff

    shr-int/lit8 v9, v9, 0x4

    or-int/2addr v5, v9

    aget-byte v5, v0, v5

    aput-byte v5, v2, v4

    add-int/lit8 v6, v6, 0x3

    and-int/lit8 v1, v1, 0xf

    shl-int/2addr v1, v3

    aget-byte v0, v0, v1

    aput-byte v0, v2, v7

    aput-byte v8, v2, v6

    goto :goto_a1

    :cond_85
    aget-byte v1, v1, v5

    add-int/lit8 v4, v6, 0x1

    and-int/lit16 v5, v1, 0xff

    shr-int/lit8 v3, v5, 0x2

    aget-byte v3, v0, v3

    aput-byte v3, v2, v6

    add-int/lit8 v3, v6, 0x2

    and-int/lit8 v1, v1, 0x3

    shl-int/lit8 v1, v1, 0x4

    aget-byte v0, v0, v1

    aput-byte v0, v2, v4

    add-int/lit8 v6, v6, 0x3

    aput-byte v8, v2, v3

    aput-byte v8, v2, v6

    :goto_a1
    new-instance v0, Ljava/lang/String;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v0, v2, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public final l(Lvd/h;)I
    .registers 11

    invoke-virtual {p0}, Lvd/h;->p()I

    move-result v0

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_e
    const/4 v5, -0x1

    const/4 v6, 0x1

    if-ge v4, v2, :cond_27

    invoke-virtual {p0, v4}, Lvd/h;->v(I)B

    move-result v7

    and-int/lit16 v7, v7, 0xff

    invoke-virtual {p1, v4}, Lvd/h;->v(I)B

    move-result v8

    and-int/lit16 v8, v8, 0xff

    if-ne v7, v8, :cond_23

    add-int/lit8 v4, v4, 0x1

    goto :goto_e

    :cond_23
    if-ge v7, v8, :cond_26

    return v5

    :cond_26
    return v6

    :cond_27
    if-ne v0, v1, :cond_2a

    return v3

    :cond_2a
    if-ge v0, v1, :cond_2d

    return v5

    :cond_2d
    return v6
.end method

.method public m(Ljava/lang/String;)Lvd/h;
    .registers 5

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0}, Lvd/h;->p()I

    move-result v1

    iget-object v2, p0, Lvd/h;->a:[B

    invoke-virtual {p1, v2, v0, v1}, Ljava/security/MessageDigest;->update([BII)V

    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    new-instance v0, Lvd/h;

    invoke-direct {v0, p1}, Lvd/h;-><init>([B)V

    return-object v0
.end method

.method public p()I
    .registers 2

    iget-object v0, p0, Lvd/h;->a:[B

    array-length v0, v0

    return v0
.end method

.method public q()Ljava/lang/String;
    .registers 10

    iget-object v0, p0, Lvd/h;->a:[B

    array-length v1, v0

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [C

    array-length v2, v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    if-ge v3, v2, :cond_25

    aget-byte v5, v0, v3

    add-int/lit8 v6, v4, 0x1

    shr-int/lit8 v7, v5, 0x4

    and-int/lit8 v7, v7, 0xf

    sget-object v8, Lwd/b;->a:[C

    aget-char v7, v8, v7

    aput-char v7, v1, v4

    add-int/lit8 v4, v4, 0x2

    and-int/lit8 v5, v5, 0xf

    aget-char v5, v8, v5

    aput-char v5, v1, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_25
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public r([BI)I
    .registers 7

    iget-object v0, p0, Lvd/h;->a:[B

    array-length v1, v0

    array-length v2, p1

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {p2, v2}, Ljava/lang/Math;->max(II)I

    move-result p2

    if-gt p2, v1, :cond_19

    :goto_c
    array-length v3, p1

    invoke-static {v0, p2, p1, v2, v3}, Lvd/b;->a([BI[BII)Z

    move-result v3

    if-eqz v3, :cond_14

    return p2

    :cond_14
    if-eq p2, v1, :cond_19

    add-int/lit8 p2, p2, 0x1

    goto :goto_c

    :cond_19
    const/4 p1, -0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .registers 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lvd/h;->a:[B

    array-length v2, v1

    if-nez v2, :cond_a

    const-string v1, "[size=0]"

    return-object v1

    :cond_a
    array-length v2, v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_e
    :goto_e
    const/16 v8, 0x40

    if-ge v4, v2, :cond_1b9

    aget-byte v9, v1, v4

    const v10, 0xfffd

    const/16 v11, 0xa0

    const/16 v12, 0x7f

    const/16 v13, 0x20

    const/16 v14, 0xd

    const/16 v15, 0xa

    const/high16 v3, 0x10000

    const/16 v16, 0x2

    const/16 v17, 0x1

    if-ltz v9, :cond_76

    add-int/lit8 v18, v6, 0x1

    if-ne v6, v8, :cond_2f

    goto/16 :goto_1b9

    :cond_2f
    if-eq v9, v15, :cond_3f

    if-eq v9, v14, :cond_3f

    if-ltz v9, :cond_39

    if-ge v9, v13, :cond_39

    goto/16 :goto_1b8

    :cond_39
    if-gt v12, v9, :cond_3f

    if-ge v9, v11, :cond_3f

    goto/16 :goto_1b8

    :cond_3f
    if-ne v9, v10, :cond_43

    goto/16 :goto_1b8

    :cond_43
    if-ge v9, v3, :cond_47

    const/4 v6, 0x1

    goto :goto_48

    :cond_47
    const/4 v6, 0x2

    :goto_48
    add-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    :goto_4b
    move/from16 v6, v18

    if-ge v4, v2, :cond_e

    aget-byte v9, v1, v4

    if-ltz v9, :cond_e

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v18, v6, 0x1

    if-ne v6, v8, :cond_5b

    goto/16 :goto_1b9

    :cond_5b
    if-eq v9, v15, :cond_6b

    if-eq v9, v14, :cond_6b

    if-ltz v9, :cond_65

    if-ge v9, v13, :cond_65

    goto/16 :goto_1b8

    :cond_65
    if-gt v12, v9, :cond_6b

    if-ge v9, v11, :cond_6b

    goto/16 :goto_1b8

    :cond_6b
    if-ne v9, v10, :cond_6f

    goto/16 :goto_1b8

    :cond_6f
    if-ge v9, v3, :cond_73

    const/4 v6, 0x1

    goto :goto_74

    :cond_73
    const/4 v6, 0x2

    :goto_74
    add-int/2addr v5, v6

    goto :goto_4b

    :cond_76
    shr-int/lit8 v7, v9, 0x5

    const/4 v3, -0x2

    const/16 v10, 0x80

    if-ne v7, v3, :cond_c6

    add-int/lit8 v3, v4, 0x1

    if-gt v2, v3, :cond_85

    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_85
    aget-byte v3, v1, v3

    and-int/lit16 v7, v3, 0xc0

    if-ne v7, v10, :cond_c2

    xor-int/lit16 v3, v3, 0xf80

    shl-int/lit8 v7, v9, 0x6

    xor-int/2addr v3, v7

    if-ge v3, v10, :cond_96

    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_96
    add-int/lit8 v7, v6, 0x1

    if-ne v6, v8, :cond_9c

    goto/16 :goto_1b9

    :cond_9c
    if-eq v3, v15, :cond_ac

    if-eq v3, v14, :cond_ac

    if-ltz v3, :cond_a6

    if-ge v3, v13, :cond_a6

    goto/16 :goto_1b8

    :cond_a6
    if-gt v12, v3, :cond_ac

    if-ge v3, v11, :cond_ac

    goto/16 :goto_1b8

    :cond_ac
    const v6, 0xfffd

    if-ne v3, v6, :cond_b3

    goto/16 :goto_1b8

    :cond_b3
    const/high16 v6, 0x10000

    if-ge v3, v6, :cond_b9

    const/16 v16, 0x1

    :cond_b9
    add-int v5, v5, v16

    sget-object v3, Lcc/r;->a:Lcc/r;

    add-int/lit8 v4, v4, 0x2

    :goto_bf
    move v6, v7

    goto/16 :goto_e

    :cond_c2
    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_c6
    shr-int/lit8 v7, v9, 0x4

    const v11, 0xe000

    const v12, 0xd800

    if-ne v7, v3, :cond_138

    add-int/lit8 v3, v4, 0x2

    if-gt v2, v3, :cond_d8

    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_d8
    add-int/lit8 v7, v4, 0x1

    aget-byte v7, v1, v7

    and-int/lit16 v13, v7, 0xc0

    if-ne v13, v10, :cond_134

    aget-byte v3, v1, v3

    and-int/lit16 v13, v3, 0xc0

    if-ne v13, v10, :cond_130

    const v10, -0x1e080

    xor-int/2addr v3, v10

    shl-int/lit8 v7, v7, 0x6

    xor-int/2addr v3, v7

    shl-int/lit8 v7, v9, 0xc

    xor-int/2addr v3, v7

    const/16 v7, 0x800

    if-ge v3, v7, :cond_f8

    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_f8
    if-gt v12, v3, :cond_100

    if-ge v3, v11, :cond_100

    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_100
    add-int/lit8 v7, v6, 0x1

    if-ne v6, v8, :cond_106

    goto/16 :goto_1b9

    :cond_106
    if-eq v3, v15, :cond_11c

    if-eq v3, v14, :cond_11c

    if-ltz v3, :cond_112

    const/16 v6, 0x20

    if-ge v3, v6, :cond_112

    goto/16 :goto_1b8

    :cond_112
    const/16 v6, 0x7f

    if-gt v6, v3, :cond_11c

    const/16 v6, 0xa0

    if-ge v3, v6, :cond_11c

    goto/16 :goto_1b8

    :cond_11c
    const v6, 0xfffd

    if-ne v3, v6, :cond_123

    goto/16 :goto_1b8

    :cond_123
    const/high16 v6, 0x10000

    if-ge v3, v6, :cond_129

    const/16 v16, 0x1

    :cond_129
    add-int v5, v5, v16

    sget-object v3, Lcc/r;->a:Lcc/r;

    add-int/lit8 v4, v4, 0x3

    goto :goto_bf

    :cond_130
    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_134
    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_138
    shr-int/lit8 v7, v9, 0x3

    if-ne v7, v3, :cond_1b5

    add-int/lit8 v3, v4, 0x3

    if-gt v2, v3, :cond_144

    if-ne v6, v8, :cond_1b8

    goto/16 :goto_1b9

    :cond_144
    add-int/lit8 v7, v4, 0x1

    aget-byte v7, v1, v7

    and-int/lit16 v13, v7, 0xc0

    if-ne v13, v10, :cond_1b2

    add-int/lit8 v13, v4, 0x2

    aget-byte v13, v1, v13

    and-int/lit16 v14, v13, 0xc0

    if-ne v14, v10, :cond_1af

    aget-byte v3, v1, v3

    and-int/lit16 v14, v3, 0xc0

    if-ne v14, v10, :cond_1ac

    const v10, 0x381f80

    xor-int/2addr v3, v10

    shl-int/lit8 v10, v13, 0x6

    xor-int/2addr v3, v10

    shl-int/lit8 v7, v7, 0xc

    xor-int/2addr v3, v7

    shl-int/lit8 v7, v9, 0x12

    xor-int/2addr v3, v7

    const v7, 0x10ffff

    if-le v3, v7, :cond_16f

    if-ne v6, v8, :cond_1b8

    goto :goto_1b9

    :cond_16f
    if-gt v12, v3, :cond_176

    if-ge v3, v11, :cond_176

    if-ne v6, v8, :cond_1b8

    goto :goto_1b9

    :cond_176
    const/high16 v7, 0x10000

    if-ge v3, v7, :cond_17d

    if-ne v6, v8, :cond_1b8

    goto :goto_1b9

    :cond_17d
    add-int/lit8 v7, v6, 0x1

    if-ne v6, v8, :cond_182

    goto :goto_1b9

    :cond_182
    if-eq v3, v15, :cond_198

    const/16 v6, 0xd

    if-eq v3, v6, :cond_198

    if-ltz v3, :cond_18f

    const/16 v6, 0x20

    if-ge v3, v6, :cond_18f

    goto :goto_1b8

    :cond_18f
    const/16 v6, 0x7f

    if-gt v6, v3, :cond_198

    const/16 v6, 0xa0

    if-ge v3, v6, :cond_198

    goto :goto_1b8

    :cond_198
    const v6, 0xfffd

    if-ne v3, v6, :cond_19e

    goto :goto_1b8

    :cond_19e
    const/high16 v6, 0x10000

    if-ge v3, v6, :cond_1a4

    const/16 v16, 0x1

    :cond_1a4
    add-int v5, v5, v16

    sget-object v3, Lcc/r;->a:Lcc/r;

    add-int/lit8 v4, v4, 0x4

    goto/16 :goto_bf

    :cond_1ac
    if-ne v6, v8, :cond_1b8

    goto :goto_1b9

    :cond_1af
    if-ne v6, v8, :cond_1b8

    goto :goto_1b9

    :cond_1b2
    if-ne v6, v8, :cond_1b8

    goto :goto_1b9

    :cond_1b5
    if-ne v6, v8, :cond_1b8

    goto :goto_1b9

    :cond_1b8
    :goto_1b8
    const/4 v5, -0x1

    :cond_1b9
    :goto_1b9
    const-string v2, "\u2026]"

    const-string v3, "[size="

    const/16 v4, 0x5d

    const/4 v6, -0x1

    if-ne v5, v6, :cond_238

    array-length v5, v1

    if-gt v5, v8, :cond_1db

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "[hex="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lvd/h;->q()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_1db
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v3, v1

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " hex="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v3, Lvd/b;->b:I

    if-ne v8, v3, :cond_1f1

    invoke-virtual {v0}, Lvd/h;->p()I

    move-result v8

    :cond_1f1
    array-length v3, v1

    if-gt v8, v3, :cond_220

    if-ltz v8, :cond_218

    array-length v3, v1

    if-ne v8, v3, :cond_1fb

    move-object v3, v0

    goto :goto_209

    :cond_1fb
    new-instance v3, Lvd/h;

    array-length v5, v1

    invoke-static {v8, v5}, La8/d;->h(II)V

    const/4 v5, 0x0

    invoke-static {v1, v5, v8}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    invoke-direct {v3, v1}, Lvd/h;-><init>([B)V

    :goto_209
    invoke-virtual {v3}, Lvd/h;->q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_218
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "endIndex < beginIndex"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_220
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "endIndex > length("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, v1

    const/16 v3, 0x29

    invoke-static {v2, v1, v3}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_238
    invoke-virtual {v0}, Lvd/h;->E()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const-string v9, "\\"

    const-string v10, "\\\\"

    invoke-static {v8, v9, v10, v7}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    const-string v9, "\n"

    const-string v10, "\\n"

    invoke-static {v8, v9, v10, v7}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    const-string v9, "\r"

    const-string v10, "\\r"

    invoke-static {v8, v9, v10, v7}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_278

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " text="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_278
    const-string v1, "[text="

    invoke-static {v4, v1, v7}, La3/c;->d(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public u()[B
    .registers 2

    iget-object v0, p0, Lvd/h;->a:[B

    return-object v0
.end method

.method public v(I)B
    .registers 3

    iget-object v0, p0, Lvd/h;->a:[B

    aget-byte p1, v0, p1

    return p1
.end method

.method public w([BI)I
    .registers 6

    sget v0, Lvd/b;->b:I

    if-ne p2, v0, :cond_8

    invoke-virtual {p0}, Lvd/h;->p()I

    move-result p2

    :cond_8
    iget-object v0, p0, Lvd/h;->a:[B

    array-length v1, v0

    array-length v2, p1

    sub-int/2addr v1, v2

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    :goto_11
    const/4 v1, -0x1

    if-ge v1, p2, :cond_20

    const/4 v1, 0x0

    array-length v2, p1

    invoke-static {v0, p2, p1, v1, v2}, Lvd/b;->a([BI[BII)Z

    move-result v1

    if-eqz v1, :cond_1d

    return p2

    :cond_1d
    add-int/lit8 p2, p2, -0x1

    goto :goto_11

    :cond_20
    return v1
.end method

.method public x(ILvd/h;I)Z
    .registers 6

    const/4 v0, 0x0

    iget-object v1, p0, Lvd/h;->a:[B

    invoke-virtual {p2, v0, v1, p1, p3}, Lvd/h;->y(I[BII)Z

    move-result p1

    return p1
.end method

.method public y(I[BII)Z
    .registers 7

    if-ltz p1, :cond_16

    iget-object v0, p0, Lvd/h;->a:[B

    array-length v1, v0

    sub-int/2addr v1, p4

    if-gt p1, v1, :cond_16

    if-ltz p3, :cond_16

    array-length v1, p2

    sub-int/2addr v1, p4

    if-gt p3, v1, :cond_16

    invoke-static {v0, p1, p2, p3, p4}, Lvd/b;->a([BI[BII)Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method public z(II)Lvd/h;
    .registers 6

    sget v0, Lvd/b;->b:I

    if-ne p2, v0, :cond_8

    invoke-virtual {p0}, Lvd/h;->p()I

    move-result p2

    :cond_8
    if-ltz p1, :cond_47

    iget-object v0, p0, Lvd/h;->a:[B

    array-length v1, v0

    if-gt p2, v1, :cond_2f

    sub-int v1, p2, p1

    if-ltz v1, :cond_27

    if-nez p1, :cond_19

    array-length v1, v0

    if-ne p2, v1, :cond_19

    return-object p0

    :cond_19
    new-instance v1, Lvd/h;

    array-length v2, v0

    invoke-static {p2, v2}, La8/d;->h(II)V

    invoke-static {v0, p1, p2}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    invoke-direct {v1, p1}, Lvd/h;-><init>([B)V

    return-object v1

    :cond_27
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "endIndex < beginIndex"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "endIndex > length("

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p2, v0

    const/16 v0, 0x29

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_47
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "beginIndex < 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class vd.h.a (vd.h$a)
.class public final Lvd/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Lvd/h;
    .registers 15

    sget-object v0, Lvd/a;->a:[B

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_6
    const/16 v1, 0x9

    const/16 v2, 0x20

    const/16 v3, 0xd

    const/16 v4, 0xa

    if-lez v0, :cond_26

    add-int/lit8 v5, v0, -0x1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x3d

    if-eq v5, v6, :cond_23

    if-eq v5, v4, :cond_23

    if-eq v5, v3, :cond_23

    if-eq v5, v2, :cond_23

    if-eq v5, v1, :cond_23

    goto :goto_26

    :cond_23
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_26
    :goto_26
    int-to-long v5, v0

    const-wide/16 v7, 0x6

    mul-long v5, v5, v7

    const-wide/16 v7, 0x8

    div-long/2addr v5, v7

    long-to-int v6, v5

    new-array v5, v6, [B

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_35
    const/4 v11, 0x0

    if-ge v7, v0, :cond_9e

    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const/16 v13, 0x41

    if-gt v13, v12, :cond_47

    const/16 v13, 0x5b

    if-ge v12, v13, :cond_47

    add-int/lit8 v12, v12, -0x41

    goto :goto_7f

    :cond_47
    const/16 v13, 0x61

    if-gt v13, v12, :cond_52

    const/16 v13, 0x7b

    if-ge v12, v13, :cond_52

    add-int/lit8 v12, v12, -0x47

    goto :goto_7f

    :cond_52
    const/16 v13, 0x30

    if-gt v13, v12, :cond_5d

    const/16 v13, 0x3a

    if-ge v12, v13, :cond_5d

    add-int/lit8 v12, v12, 0x4

    goto :goto_7f

    :cond_5d
    const/16 v13, 0x2b

    if-eq v12, v13, :cond_7d

    const/16 v13, 0x2d

    if-ne v12, v13, :cond_66

    goto :goto_7d

    :cond_66
    const/16 v13, 0x2f

    if-eq v12, v13, :cond_7a

    const/16 v13, 0x5f

    if-ne v12, v13, :cond_6f

    goto :goto_7a

    :cond_6f
    if-eq v12, v4, :cond_9b

    if-eq v12, v3, :cond_9b

    if-eq v12, v2, :cond_9b

    if-ne v12, v1, :cond_78

    goto :goto_9b

    :cond_78
    move-object v5, v11

    goto :goto_cc

    :cond_7a
    :goto_7a
    const/16 v12, 0x3f

    goto :goto_7f

    :cond_7d
    :goto_7d
    const/16 v12, 0x3e

    :goto_7f
    shl-int/lit8 v9, v9, 0x6

    or-int/2addr v9, v12

    add-int/lit8 v8, v8, 0x1

    rem-int/lit8 v11, v8, 0x4

    if-nez v11, :cond_9b

    add-int/lit8 v11, v10, 0x1

    shr-int/lit8 v12, v9, 0x10

    int-to-byte v12, v12

    aput-byte v12, v5, v10

    add-int/lit8 v12, v10, 0x2

    shr-int/lit8 v13, v9, 0x8

    int-to-byte v13, v13

    aput-byte v13, v5, v11

    add-int/lit8 v10, v10, 0x3

    int-to-byte v11, v9

    aput-byte v11, v5, v12

    :cond_9b
    :goto_9b
    add-int/lit8 v7, v7, 0x1

    goto :goto_35

    :cond_9e
    rem-int/lit8 v8, v8, 0x4

    const/4 p0, 0x1

    if-eq v8, p0, :cond_78

    const/4 p0, 0x2

    if-eq v8, p0, :cond_bb

    const/4 p0, 0x3

    if-eq v8, p0, :cond_aa

    goto :goto_c5

    :cond_aa
    shl-int/lit8 p0, v9, 0x6

    add-int/lit8 v0, v10, 0x1

    shr-int/lit8 v1, p0, 0x10

    int-to-byte v1, v1

    aput-byte v1, v5, v10

    add-int/lit8 v10, v10, 0x2

    shr-int/lit8 p0, p0, 0x8

    int-to-byte p0, p0

    aput-byte p0, v5, v0

    goto :goto_c5

    :cond_bb
    shl-int/lit8 p0, v9, 0xc

    add-int/lit8 v0, v10, 0x1

    shr-int/lit8 p0, p0, 0x10

    int-to-byte p0, p0

    aput-byte p0, v5, v10

    move v10, v0

    :goto_c5
    if-ne v10, v6, :cond_c8

    goto :goto_cc

    :cond_c8
    invoke-static {v5, v10}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    :goto_cc
    if-eqz v5, :cond_d4

    new-instance p0, Lvd/h;

    invoke-direct {p0, v5}, Lvd/h;-><init>([B)V

    return-object p0

    :cond_d4
    return-object v11
.end method

.method public static b(Ljava/lang/String;)Lvd/h;
    .registers 6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_36

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v0, :cond_30

    mul-int/lit8 v3, v2, 0x2

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lwd/b;->a(C)I

    move-result v4

    shl-int/lit8 v4, v4, 0x4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lwd/b;->a(C)I

    move-result v3

    add-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_30
    new-instance p0, Lvd/h;

    invoke-direct {p0, v1}, Lvd/h;-><init>([B)V

    return-object p0

    :cond_36
    const-string v0, "Unexpected hex string: "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static c(Ljava/lang/String;)Lvd/h;
    .registers 3

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object p0, v0, Lvd/h;->c:Ljava/lang/String;

    return-object v0
.end method

.method public static d([B)Lvd/h;
    .registers 9

    sget-object v0, Lvd/b;->a:Lvd/e$a;

    array-length v0, p0

    array-length v1, p0

    int-to-long v2, v1

    const/4 v1, 0x0

    int-to-long v4, v1

    int-to-long v6, v0

    invoke-static/range {v2 .. v7}, Lvd/b;->b(JJJ)V

    new-instance v2, Lvd/h;

    array-length v3, p0

    invoke-static {v0, v3}, La8/d;->h(II)V

    invoke-static {p0, v1, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    invoke-direct {v2, p0}, Lvd/h;-><init>([B)V

    return-object v2
.end method
