###### Class com.applovin.shadow.okio.internal._Utf8Kt (com.applovin.shadow.okio.internal._Utf8Kt)
.class public final Lcom/applovin/shadow/okio/internal/_Utf8Kt;
.super Ljava/lang/Object;


# direct methods
.method public static final commonAsUtf8ToByteArray(Ljava/lang/String;)[B
    .registers 12

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    new-array v0, v0, [B

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_ef

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x80

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v5

    if-ltz v5, :cond_e8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    move v3, v2

    :cond_20
    :goto_20
    if-ge v2, v1, :cond_e3

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v6

    if-gez v6, :cond_4d

    int-to-byte v5, v5

    add-int/lit8 v6, v3, 0x1

    aput-byte v5, v0, v3

    add-int/lit8 v2, v2, 0x1

    :goto_33
    move v3, v6

    if-ge v2, v1, :cond_20

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5, v4}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v5

    if-gez v5, :cond_20

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    int-to-byte v2, v2

    add-int/lit8 v6, v3, 0x1

    aput-byte v2, v0, v3

    move v2, v5

    goto :goto_33

    :cond_4d
    const/16 v6, 0x800

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v6

    if-gez v6, :cond_69

    shr-int/lit8 v6, v5, 0x6

    or-int/lit16 v6, v6, 0xc0

    int-to-byte v6, v6

    add-int/lit8 v7, v3, 0x1

    aput-byte v6, v0, v3

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    add-int/lit8 v3, v3, 0x2

    aput-byte v5, v0, v7

    :goto_66
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_69
    const v6, 0xd800

    const/16 v7, 0x3f

    if-gt v6, v5, :cond_c8

    const v6, 0xe000

    if-ge v5, v6, :cond_c8

    const v8, 0xdbff

    invoke-static {v5, v8}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v8

    if-gtz v8, :cond_bf

    add-int/lit8 v8, v2, 0x1

    if-le v1, v8, :cond_bf

    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const v10, 0xdc00

    if-gt v10, v9, :cond_bf

    if-ge v9, v6, :cond_bf

    shl-int/lit8 v5, v5, 0xa

    invoke-virtual {p0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v6

    add-int/2addr v6, v5

    const v5, -0x35fdc00

    add-int/2addr v6, v5

    shr-int/lit8 v5, v6, 0x12

    or-int/lit16 v5, v5, 0xf0

    int-to-byte v5, v5

    add-int/lit8 v8, v3, 0x1

    aput-byte v5, v0, v3

    shr-int/lit8 v5, v6, 0xc

    and-int/2addr v5, v7

    or-int/2addr v5, v4

    int-to-byte v5, v5

    add-int/lit8 v9, v3, 0x2

    aput-byte v5, v0, v8

    shr-int/lit8 v5, v6, 0x6

    and-int/2addr v5, v7

    or-int/2addr v5, v4

    int-to-byte v5, v5

    add-int/lit8 v8, v3, 0x3

    aput-byte v5, v0, v9

    and-int/lit8 v5, v6, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    add-int/lit8 v3, v3, 0x4

    aput-byte v5, v0, v8

    add-int/lit8 v2, v2, 0x2

    goto/16 :goto_20

    :cond_bf
    add-int/lit8 v5, v3, 0x1

    aput-byte v7, v0, v3

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    goto/16 :goto_20

    :cond_c8
    shr-int/lit8 v6, v5, 0xc

    or-int/lit16 v6, v6, 0xe0

    int-to-byte v6, v6

    add-int/lit8 v8, v3, 0x1

    aput-byte v6, v0, v3

    shr-int/lit8 v6, v5, 0x6

    and-int/2addr v6, v7

    or-int/2addr v6, v4

    int-to-byte v6, v6

    add-int/lit8 v7, v3, 0x2

    aput-byte v6, v0, v8

    and-int/lit8 v5, v5, 0x3f

    or-int/2addr v5, v4

    int-to-byte v5, v5

    add-int/lit8 v3, v3, 0x3

    aput-byte v5, v0, v7

    goto :goto_66

    :cond_e3
    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0

    :cond_e8
    int-to-byte v3, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_d

    :cond_ef
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-static {v0, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static final commonToUtf8String([BII)Ljava/lang/String;
    .registers 19

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    if-ltz v1, :cond_188

    array-length v3, v0

    if-gt v2, v3, :cond_188

    if-gt v1, v2, :cond_188

    sub-int v3, v2, v1

    new-array v3, v3, [C

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_13
    :goto_13
    if-ge v1, v2, :cond_183

    aget-byte v6, v0, v1

    if-ltz v6, :cond_2f

    int-to-char v6, v6

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    add-int/lit8 v1, v1, 0x1

    :goto_20
    move v5, v7

    if-ge v1, v2, :cond_13

    aget-byte v6, v0, v1

    if-ltz v6, :cond_13

    add-int/lit8 v1, v1, 0x1

    int-to-char v6, v6

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    goto :goto_20

    :cond_2f
    shr-int/lit8 v7, v6, 0x5

    const/4 v8, -0x2

    const/16 v10, 0x80

    const v11, 0xfffd

    const/4 v12, 0x1

    if-ne v7, v8, :cond_6e

    add-int/lit8 v7, v1, 0x1

    if-gt v2, v7, :cond_48

    int-to-char v6, v11

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    :goto_43
    sget-object v5, Lcc/r;->a:Lcc/r;

    :cond_45
    :goto_45
    move v5, v7

    :goto_46
    const/4 v9, 0x1

    goto :goto_6c

    :cond_48
    aget-byte v7, v0, v7

    and-int/lit16 v8, v7, 0xc0

    if-ne v8, v10, :cond_66

    xor-int/lit16 v7, v7, 0xf80

    shl-int/lit8 v6, v6, 0x6

    xor-int/2addr v6, v7

    if-ge v6, v10, :cond_5d

    int-to-char v6, v11

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    :goto_5a
    sget-object v5, Lcc/r;->a:Lcc/r;

    goto :goto_63

    :cond_5d
    int-to-char v6, v6

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    goto :goto_5a

    :goto_63
    move v5, v7

    :goto_64
    const/4 v9, 0x2

    goto :goto_6c

    :cond_66
    int-to-char v6, v11

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    goto :goto_43

    :goto_6c
    add-int/2addr v1, v9

    goto :goto_13

    :cond_6e
    shr-int/lit8 v7, v6, 0x4

    const v13, 0xe000

    const v14, 0xd800

    const/4 v15, 0x3

    if-ne v7, v8, :cond_d7

    add-int/lit8 v7, v1, 0x2

    if-gt v2, v7, :cond_8f

    int-to-char v6, v11

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    sget-object v5, Lcc/r;->a:Lcc/r;

    add-int/lit8 v5, v1, 0x1

    if-le v2, v5, :cond_45

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xc0

    if-ne v5, v10, :cond_45

    :goto_8e
    goto :goto_63

    :cond_8f
    add-int/lit8 v8, v1, 0x1

    aget-byte v8, v0, v8

    and-int/lit16 v9, v8, 0xc0

    if-ne v9, v10, :cond_ce

    aget-byte v7, v0, v7

    and-int/lit16 v9, v7, 0xc0

    if-ne v9, v10, :cond_c6

    const v9, -0x1e080

    xor-int/2addr v7, v9

    shl-int/lit8 v8, v8, 0x6

    xor-int/2addr v7, v8

    shl-int/lit8 v6, v6, 0xc

    xor-int/2addr v6, v7

    const/16 v7, 0x800

    if-ge v6, v7, :cond_b3

    int-to-char v6, v11

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    :goto_b0
    sget-object v5, Lcc/r;->a:Lcc/r;

    goto :goto_c3

    :cond_b3
    if-gt v14, v6, :cond_bd

    if-ge v6, v13, :cond_bd

    int-to-char v6, v11

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    goto :goto_b0

    :cond_bd
    int-to-char v6, v6

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    goto :goto_b0

    :goto_c3
    move v5, v7

    :goto_c4
    const/4 v9, 0x3

    goto :goto_6c

    :cond_c6
    int-to-char v6, v11

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    sget-object v5, Lcc/r;->a:Lcc/r;

    goto :goto_8e

    :cond_ce
    int-to-char v6, v11

    add-int/lit8 v7, v5, 0x1

    aput-char v6, v3, v5

    sget-object v5, Lcc/r;->a:Lcc/r;

    goto/16 :goto_45

    :cond_d7
    shr-int/lit8 v7, v6, 0x3

    if-ne v7, v8, :cond_17a

    add-int/lit8 v7, v1, 0x3

    if-gt v2, v7, :cond_101

    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    sget-object v5, Lcc/r;->a:Lcc/r;

    add-int/lit8 v5, v1, 0x1

    if-le v2, v5, :cond_fe

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xc0

    if-ne v5, v10, :cond_fe

    add-int/lit8 v5, v1, 0x2

    if-le v2, v5, :cond_fb

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xc0

    if-ne v5, v10, :cond_fb

    :goto_f9
    move v5, v6

    goto :goto_c4

    :cond_fb
    :goto_fb
    move v5, v6

    goto/16 :goto_64

    :cond_fe
    :goto_fe
    move v5, v6

    goto/16 :goto_46

    :cond_101
    add-int/lit8 v8, v1, 0x1

    aget-byte v8, v0, v8

    and-int/lit16 v9, v8, 0xc0

    if-ne v9, v10, :cond_173

    add-int/lit8 v9, v1, 0x2

    aget-byte v9, v0, v9

    and-int/lit16 v12, v9, 0xc0

    if-ne v12, v10, :cond_16c

    aget-byte v7, v0, v7

    and-int/lit16 v12, v7, 0xc0

    if-ne v12, v10, :cond_165

    const v10, 0x381f80

    xor-int/2addr v7, v10

    shl-int/lit8 v9, v9, 0x6

    xor-int/2addr v7, v9

    shl-int/lit8 v8, v8, 0xc

    xor-int/2addr v7, v8

    shl-int/lit8 v6, v6, 0x12

    xor-int/2addr v6, v7

    const v7, 0x10ffff

    if-le v6, v7, :cond_130

    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    :goto_12d
    sget-object v5, Lcc/r;->a:Lcc/r;

    goto :goto_161

    :cond_130
    if-gt v14, v6, :cond_139

    if-ge v6, v13, :cond_139

    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    goto :goto_12d

    :cond_139
    const/high16 v7, 0x10000

    if-ge v6, v7, :cond_142

    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    goto :goto_12d

    :cond_142
    if-eq v6, v11, :cond_15c

    ushr-int/lit8 v7, v6, 0xa

    const v8, 0xd7c0

    add-int/2addr v7, v8

    int-to-char v7, v7

    add-int/lit8 v8, v5, 0x1

    aput-char v7, v3, v5

    and-int/lit16 v6, v6, 0x3ff

    const v7, 0xdc00

    add-int/2addr v6, v7

    int-to-char v6, v6

    add-int/lit8 v5, v5, 0x2

    aput-char v6, v3, v8

    move v6, v5

    goto :goto_12d

    :cond_15c
    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    goto :goto_12d

    :goto_161
    const/4 v9, 0x4

    move v5, v6

    goto/16 :goto_6c

    :cond_165
    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    sget-object v5, Lcc/r;->a:Lcc/r;

    goto :goto_f9

    :cond_16c
    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    sget-object v5, Lcc/r;->a:Lcc/r;

    goto :goto_fb

    :cond_173
    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    sget-object v5, Lcc/r;->a:Lcc/r;

    goto :goto_fe

    :cond_17a
    add-int/lit8 v6, v5, 0x1

    aput-char v11, v3, v5

    add-int/lit8 v1, v1, 0x1

    move v5, v6

    goto/16 :goto_13

    :cond_183
    invoke-static {v3, v4, v5}, Lxc/l;->p([CII)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_188
    new-instance v3, Ljava/lang/ArrayIndexOutOfBoundsException;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "size="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v0, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " beginIndex="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " endIndex="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method public static synthetic commonToUtf8String$default([BIIILjava/lang/Object;)Ljava/lang/String;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_5

    const/4 p1, 0x0

    :cond_5
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_a

    array-length p2, p0

    :cond_a
    invoke-static {p0, p1, p2}, Lcom/applovin/shadow/okio/internal/_Utf8Kt;->commonToUtf8String([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
