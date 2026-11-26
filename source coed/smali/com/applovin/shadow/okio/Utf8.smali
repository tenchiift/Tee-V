###### Class com.applovin.shadow.okio.Utf8 (com.applovin.shadow.okio.Utf8)
.class public final Lcom/applovin/shadow/okio/Utf8;
.super Ljava/lang/Object;


# static fields
.field public static final HIGH_SURROGATE_HEADER:I = 0xd7c0

.field public static final LOG_SURROGATE_HEADER:I = 0xdc00

.field public static final MASK_2BYTES:I = 0xf80

.field public static final MASK_3BYTES:I = -0x1e080

.field public static final MASK_4BYTES:I = 0x381f80

.field public static final REPLACEMENT_BYTE:B = 0x3ft

.field public static final REPLACEMENT_CHARACTER:C = '\ufffd'

.field public static final REPLACEMENT_CODE_POINT:I = 0xfffd


# direct methods
.method public static final isIsoControl(I)Z
    .registers 2

    if-ltz p0, :cond_7

    const/16 v0, 0x20

    if-ge p0, v0, :cond_7

    goto :goto_f

    :cond_7
    const/16 v0, 0x7f

    if-gt v0, p0, :cond_11

    const/16 v0, 0xa0

    if-ge p0, v0, :cond_11

    :goto_f
    const/4 p0, 0x1

    return p0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method public static final isUtf8Continuation(B)Z
    .registers 2

    and-int/lit16 p0, p0, 0xc0

    const/16 v0, 0x80

    if-ne p0, v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public static final process2Utf8Bytes([BIILpc/l;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lpc/l<",
            "-",
            "Ljava/lang/Integer;",
            "Lcc/r;",
            ">;)I"
        }
    .end annotation

    const v0, 0xfffd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    add-int/lit8 v1, p1, 0x1

    const/4 v2, 0x1

    if-gt p2, v1, :cond_10

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v2

    :cond_10
    aget-byte p1, p0, p1

    aget-byte p0, p0, v1

    and-int/lit16 p2, p0, 0xc0

    const/16 v1, 0x80

    if-ne p2, v1, :cond_2e

    xor-int/lit16 p0, p0, 0xf80

    shl-int/lit8 p1, p1, 0x6

    xor-int/2addr p0, p1

    if-ge p0, v1, :cond_25

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2c

    :cond_25
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_2c
    const/4 p0, 0x2

    return p0

    :cond_2e
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v2
.end method

.method public static final process3Utf8Bytes([BIILpc/l;)I
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lpc/l<",
            "-",
            "Ljava/lang/Integer;",
            "Lcc/r;",
            ">;)I"
        }
    .end annotation

    const v0, 0xfffd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    add-int/lit8 v1, p1, 0x2

    const/16 v2, 0x80

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-gt p2, v1, :cond_1d

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/2addr p1, v3

    if-le p2, p1, :cond_1c

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xc0

    if-ne p0, v2, :cond_1c

    return v4

    :cond_1c
    return v3

    :cond_1d
    aget-byte p2, p0, p1

    add-int/2addr p1, v3

    aget-byte p1, p0, p1

    and-int/lit16 v5, p1, 0xc0

    if-ne v5, v2, :cond_59

    aget-byte p0, p0, v1

    and-int/lit16 v1, p0, 0xc0

    if-ne v1, v2, :cond_55

    const v1, -0x1e080

    xor-int/2addr p0, v1

    shl-int/lit8 p1, p1, 0x6

    xor-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0xc

    xor-int/2addr p0, p1

    const/16 p1, 0x800

    if-ge p0, p1, :cond_3e

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    :cond_3e
    const p1, 0xd800

    if-gt p1, p0, :cond_4c

    const p1, 0xe000

    if-ge p0, p1, :cond_4c

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    :cond_4c
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_53
    const/4 p0, 0x3

    return p0

    :cond_55
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v4

    :cond_59
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v3
.end method

.method public static final process4Utf8Bytes([BIILpc/l;)I
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lpc/l<",
            "-",
            "Ljava/lang/Integer;",
            "Lcc/r;",
            ">;)I"
        }
    .end annotation

    const v0, 0xfffd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    add-int/lit8 v1, p1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/16 v4, 0x80

    const/4 v5, 0x3

    if-gt p2, v1, :cond_29

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p3, p1, 0x1

    if-le p2, p3, :cond_28

    aget-byte p3, p0, p3

    and-int/lit16 p3, p3, 0xc0

    if-ne p3, v4, :cond_28

    add-int/2addr p1, v2

    if-le p2, p1, :cond_27

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xc0

    if-ne p0, v4, :cond_27

    return v5

    :cond_27
    return v2

    :cond_28
    return v3

    :cond_29
    aget-byte p2, p0, p1

    add-int/lit8 v6, p1, 0x1

    aget-byte v6, p0, v6

    and-int/lit16 v7, v6, 0xc0

    if-ne v7, v4, :cond_7d

    add-int/2addr p1, v2

    aget-byte p1, p0, p1

    and-int/lit16 v3, p1, 0xc0

    if-ne v3, v4, :cond_79

    aget-byte p0, p0, v1

    and-int/lit16 v1, p0, 0xc0

    if-ne v1, v4, :cond_75

    const v1, 0x381f80

    xor-int/2addr p0, v1

    shl-int/lit8 p1, p1, 0x6

    xor-int/2addr p0, p1

    shl-int/lit8 p1, v6, 0xc

    xor-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x12

    xor-int/2addr p0, p1

    const p1, 0x10ffff

    if-le p0, p1, :cond_56

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_73

    :cond_56
    const p1, 0xd800

    if-gt p1, p0, :cond_64

    const p1, 0xe000

    if-ge p0, p1, :cond_64

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_73

    :cond_64
    const/high16 p1, 0x10000

    if-ge p0, p1, :cond_6c

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_73

    :cond_6c
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p3, p0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_73
    const/4 p0, 0x4

    return p0

    :cond_75
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v5

    :cond_79
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v2

    :cond_7d
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return v3
.end method

.method public static final processUtf16Chars([BIILpc/l;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lpc/l<",
            "-",
            "Ljava/lang/Character;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    const v0, 0xfffd

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    :cond_7
    :goto_7
    if-ge p1, p2, :cond_15f

    aget-byte v2, p0, p1

    if-ltz v2, :cond_28

    int-to-char v2, v2

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    :goto_17
    if-ge p1, p2, :cond_7

    aget-byte v2, p0, p1

    if-ltz v2, :cond_7

    add-int/lit8 p1, p1, 0x1

    int-to-char v2, v2

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17

    :cond_28
    shr-int/lit8 v3, v2, 0x5

    const/4 v4, -0x2

    const/4 v5, 0x2

    const/16 v6, 0x80

    const/4 v7, 0x1

    if-ne v3, v4, :cond_5d

    add-int/lit8 v3, p1, 0x1

    if-gt p2, v3, :cond_41

    :cond_35
    int-to-char v2, v0

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    :cond_3f
    :goto_3f
    const/4 v5, 0x1

    goto :goto_5b

    :cond_41
    aget-byte v3, p0, v3

    and-int/lit16 v4, v3, 0xc0

    if-ne v4, v6, :cond_35

    xor-int/lit16 v3, v3, 0xf80

    shl-int/lit8 v2, v2, 0x6

    xor-int/2addr v2, v3

    if-ge v2, v6, :cond_59

    int-to-char v2, v0

    :goto_4f
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_5b

    :cond_59
    int-to-char v2, v2

    goto :goto_4f

    :cond_5b
    :goto_5b
    add-int/2addr p1, v5

    goto :goto_7

    :cond_5d
    shr-int/lit8 v3, v2, 0x4

    const v8, 0xe000

    const v9, 0xd800

    const/4 v10, 0x3

    if-ne v3, v4, :cond_c8

    add-int/lit8 v3, p1, 0x2

    if-gt p2, v3, :cond_81

    int-to-char v2, v0

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    add-int/lit8 v2, p1, 0x1

    if-le p2, v2, :cond_3f

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xc0

    if-ne v2, v6, :cond_3f

    goto :goto_5b

    :cond_81
    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v11, v4, 0xc0

    if-ne v11, v6, :cond_bc

    aget-byte v3, p0, v3

    and-int/lit16 v7, v3, 0xc0

    if-ne v7, v6, :cond_b1

    const v5, -0x1e080

    xor-int/2addr v3, v5

    shl-int/lit8 v4, v4, 0x6

    xor-int/2addr v3, v4

    shl-int/lit8 v2, v2, 0xc

    xor-int/2addr v2, v3

    const/16 v3, 0x800

    if-ge v2, v3, :cond_a8

    :goto_9d
    int-to-char v2, v0

    :goto_9e
    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_af

    :cond_a8
    if-gt v9, v2, :cond_ad

    if-ge v2, v8, :cond_ad

    goto :goto_9d

    :cond_ad
    int-to-char v2, v2

    goto :goto_9e

    :goto_af
    const/4 v5, 0x3

    goto :goto_5b

    :cond_b1
    int-to-char v2, v0

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_5b

    :cond_bc
    int-to-char v2, v0

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_3f

    :cond_c8
    shr-int/lit8 v3, v2, 0x3

    if-ne v3, v4, :cond_158

    add-int/lit8 v3, p1, 0x3

    if-gt p2, v3, :cond_ea

    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    add-int/lit8 v2, p1, 0x1

    if-le p2, v2, :cond_3f

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xc0

    if-ne v2, v6, :cond_3f

    add-int/lit8 v2, p1, 0x2

    if-le p2, v2, :cond_5b

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xc0

    if-ne v2, v6, :cond_5b

    :goto_e9
    goto :goto_af

    :cond_ea
    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    and-int/lit16 v11, v4, 0xc0

    if-ne v11, v6, :cond_151

    add-int/lit8 v7, p1, 0x2

    aget-byte v7, p0, v7

    and-int/lit16 v11, v7, 0xc0

    if-ne v11, v6, :cond_14a

    aget-byte v3, p0, v3

    and-int/lit16 v5, v3, 0xc0

    if-ne v5, v6, :cond_144

    const v5, 0x381f80

    xor-int/2addr v3, v5

    shl-int/lit8 v5, v7, 0x6

    xor-int/2addr v3, v5

    shl-int/lit8 v4, v4, 0xc

    xor-int/2addr v3, v4

    shl-int/lit8 v2, v2, 0x12

    xor-int/2addr v2, v3

    const v3, 0x10ffff

    if-le v2, v3, :cond_118

    :cond_112
    :goto_112
    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_115
    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_141

    :cond_118
    if-gt v9, v2, :cond_11d

    if-ge v2, v8, :cond_11d

    goto :goto_112

    :cond_11d
    const/high16 v3, 0x10000

    if-ge v2, v3, :cond_122

    goto :goto_112

    :cond_122
    if-eq v2, v0, :cond_112

    ushr-int/lit8 v3, v2, 0xa

    const v4, 0xd7c0

    add-int/2addr v3, v4

    int-to-char v3, v3

    invoke-static {v3}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v3

    invoke-interface {p3, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    and-int/lit16 v2, v2, 0x3ff

    const v3, 0xdc00

    add-int/2addr v2, v3

    int-to-char v2, v2

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_115

    :goto_141
    const/4 v5, 0x4

    goto/16 :goto_5b

    :cond_144
    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_e9

    :cond_14a
    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_5b

    :cond_151
    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto/16 :goto_3f

    :cond_158
    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_7

    :cond_15f
    return-void
.end method

.method public static final processUtf8Bytes(Ljava/lang/String;IILpc/l;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Lpc/l<",
            "-",
            "Ljava/lang/Byte;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    :cond_0
    :goto_0
    if-ge p1, p2, :cond_e5

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x80

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v2

    if-gez v2, :cond_34

    int-to-byte v0, v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    :goto_18
    if-ge p1, p2, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v0

    if-gez v0, :cond_0

    add-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    int-to-byte p1, p1

    invoke-static {p1}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p1

    invoke-interface {p3, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move p1, v0

    goto :goto_18

    :cond_34
    const/16 v2, 0x800

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v2

    if-gez v2, :cond_56

    shr-int/lit8 v2, v0, 0x6

    or-int/lit16 v2, v2, 0xc0

    int-to-byte v2, v2

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v0, v1

    int-to-byte v0, v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_53
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_56
    const v2, 0xd800

    const/16 v3, 0x3f

    if-gt v2, v0, :cond_c0

    const v2, 0xe000

    if-ge v0, v2, :cond_c0

    const v4, 0xdbff

    invoke-static {v0, v4}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v4

    if-gtz v4, :cond_b8

    add-int/lit8 v4, p1, 0x1

    if-le p2, v4, :cond_b8

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const v6, 0xdc00

    if-gt v6, v5, :cond_b8

    if-ge v5, v2, :cond_b8

    shl-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/2addr v2, v0

    const v0, -0x35fdc00

    add-int/2addr v2, v0

    shr-int/lit8 v0, v2, 0x12

    or-int/lit16 v0, v0, 0xf0

    int-to-byte v0, v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    shr-int/lit8 v0, v2, 0xc

    and-int/2addr v0, v3

    or-int/2addr v0, v1

    int-to-byte v0, v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    shr-int/lit8 v0, v2, 0x6

    and-int/2addr v0, v3

    or-int/2addr v0, v1

    int-to-byte v0, v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    and-int/lit8 v0, v2, 0x3f

    or-int/2addr v0, v1

    int-to-byte v0, v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x2

    goto/16 :goto_0

    :cond_b8
    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_53

    :cond_c0
    shr-int/lit8 v2, v0, 0xc

    or-int/lit16 v2, v2, 0xe0

    int-to-byte v2, v2

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    shr-int/lit8 v2, v0, 0x6

    and-int/2addr v2, v3

    or-int/2addr v2, v1

    int-to-byte v2, v2

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-interface {p3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    and-int/lit8 v0, v0, 0x3f

    or-int/2addr v0, v1

    int-to-byte v0, v0

    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_53

    :cond_e5
    return-void
.end method

.method public static final processUtf8CodePoints([BIILpc/l;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII",
            "Lpc/l<",
            "-",
            "Ljava/lang/Integer;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    const v0, 0xfffd

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_7
    :goto_7
    if-ge p1, p2, :cond_133

    aget-byte v1, p0, p1

    if-ltz v1, :cond_26

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    :goto_16
    if-ge p1, p2, :cond_7

    aget-byte v1, p0, p1

    if-ltz v1, :cond_7

    add-int/lit8 p1, p1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_16

    :cond_26
    shr-int/lit8 v2, v1, 0x5

    const/4 v3, -0x2

    const/4 v4, 0x2

    const/16 v5, 0x80

    const/4 v6, 0x1

    if-ne v2, v3, :cond_57

    add-int/lit8 v2, p1, 0x1

    if-gt p2, v2, :cond_3a

    :cond_33
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    :cond_38
    :goto_38
    const/4 v4, 0x1

    goto :goto_55

    :cond_3a
    aget-byte v2, p0, v2

    and-int/lit16 v3, v2, 0xc0

    if-ne v3, v5, :cond_33

    xor-int/lit16 v2, v2, 0xf80

    shl-int/lit8 v1, v1, 0x6

    xor-int/2addr v1, v2

    if-ge v1, v5, :cond_4d

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4a
    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_55

    :cond_4d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4a

    :cond_55
    :goto_55
    add-int/2addr p1, v4

    goto :goto_7

    :cond_57
    shr-int/lit8 v2, v1, 0x4

    const v7, 0xe000

    const v8, 0xd800

    const/4 v9, 0x3

    if-ne v2, v3, :cond_b3

    add-int/lit8 v2, p1, 0x2

    if-gt p2, v2, :cond_76

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    add-int/lit8 v1, p1, 0x1

    if-le p2, v1, :cond_38

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xc0

    if-ne v1, v5, :cond_38

    goto :goto_55

    :cond_76
    add-int/lit8 v3, p1, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v10, v3, 0xc0

    if-ne v10, v5, :cond_ad

    aget-byte v2, p0, v2

    and-int/lit16 v6, v2, 0xc0

    if-ne v6, v5, :cond_a7

    const v4, -0x1e080

    xor-int/2addr v2, v4

    shl-int/lit8 v3, v3, 0x6

    xor-int/2addr v2, v3

    shl-int/lit8 v1, v1, 0xc

    xor-int/2addr v1, v2

    const/16 v2, 0x800

    if-ge v1, v2, :cond_98

    :goto_92
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_95
    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_a5

    :cond_98
    if-gt v8, v1, :cond_9d

    if-ge v1, v7, :cond_9d

    goto :goto_92

    :cond_9d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_95

    :goto_a5
    const/4 v4, 0x3

    goto :goto_55

    :cond_a7
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_55

    :cond_ad
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_38

    :cond_b3
    shr-int/lit8 v2, v1, 0x3

    if-ne v2, v3, :cond_12c

    add-int/lit8 v2, p1, 0x3

    if-gt p2, v2, :cond_d5

    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    add-int/lit8 v1, p1, 0x1

    if-le p2, v1, :cond_38

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xc0

    if-ne v1, v5, :cond_38

    add-int/lit8 v1, p1, 0x2

    if-le p2, v1, :cond_55

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xc0

    if-ne v1, v5, :cond_55

    :goto_d4
    goto :goto_a5

    :cond_d5
    add-int/lit8 v3, p1, 0x1

    aget-byte v3, p0, v3

    and-int/lit16 v10, v3, 0xc0

    if-ne v10, v5, :cond_125

    add-int/lit8 v6, p1, 0x2

    aget-byte v6, p0, v6

    and-int/lit16 v10, v6, 0xc0

    if-ne v10, v5, :cond_11e

    aget-byte v2, p0, v2

    and-int/lit16 v4, v2, 0xc0

    if-ne v4, v5, :cond_118

    const v4, 0x381f80

    xor-int/2addr v2, v4

    shl-int/lit8 v4, v6, 0x6

    xor-int/2addr v2, v4

    shl-int/lit8 v3, v3, 0xc

    xor-int/2addr v2, v3

    shl-int/lit8 v1, v1, 0x12

    xor-int/2addr v1, v2

    const v2, 0x10ffff

    if-le v1, v2, :cond_103

    :goto_fd
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_100
    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_115

    :cond_103
    if-gt v8, v1, :cond_108

    if-ge v1, v7, :cond_108

    goto :goto_fd

    :cond_108
    const/high16 v2, 0x10000

    if-ge v1, v2, :cond_10d

    goto :goto_fd

    :cond_10d
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p3, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_100

    :goto_115
    const/4 v4, 0x4

    goto/16 :goto_55

    :cond_118
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_d4

    :cond_11e
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_55

    :cond_125
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_38

    :cond_12c
    invoke-interface {p3, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_7

    :cond_133
    return-void
.end method

.method public static final size(Ljava/lang/String;)J
    .registers 4

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v2, v0, v1}, Lcom/applovin/shadow/okio/Utf8;->size$default(Ljava/lang/String;IIILjava/lang/Object;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static final size(Ljava/lang/String;I)J
    .registers 5

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/applovin/shadow/okio/Utf8;->size$default(Ljava/lang/String;IIILjava/lang/Object;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final size(Ljava/lang/String;II)J
    .registers 12

    if-ltz p1, :cond_81

    if-lt p2, p1, :cond_6f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p2, v0, :cond_52

    const-wide/16 v0, 0x0

    :goto_c
    if-ge p1, p2, :cond_51

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x80

    const-wide/16 v4, 0x1

    if-ge v2, v3, :cond_1c

    add-long/2addr v0, v4

    :goto_19
    add-int/lit8 p1, p1, 0x1

    goto :goto_c

    :cond_1c
    const/16 v3, 0x800

    if-ge v2, v3, :cond_24

    const/4 v2, 0x2

    :goto_21
    int-to-long v2, v2

    add-long/2addr v0, v2

    goto :goto_19

    :cond_24
    const v3, 0xd800

    if-lt v2, v3, :cond_4f

    const v3, 0xdfff

    if-le v2, v3, :cond_2f

    goto :goto_4f

    :cond_2f
    add-int/lit8 v6, p1, 0x1

    if-ge v6, p2, :cond_38

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v7

    goto :goto_39

    :cond_38
    const/4 v7, 0x0

    :goto_39
    const v8, 0xdbff

    if-gt v2, v8, :cond_4c

    const v2, 0xdc00

    if-lt v7, v2, :cond_4c

    if-le v7, v3, :cond_46

    goto :goto_4c

    :cond_46
    const/4 v2, 0x4

    int-to-long v2, v2

    add-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    goto :goto_c

    :cond_4c
    :goto_4c
    add-long/2addr v0, v4

    move p1, v6

    goto :goto_c

    :cond_4f
    :goto_4f
    const/4 v2, 0x3

    goto :goto_21

    :cond_51
    return-wide v0

    :cond_52
    const-string p1, "endIndex > string.length: "

    const-string v0, " > "

    invoke-static {p2, p1, v0}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6f
    const-string p0, "endIndex < beginIndex: "

    const-string v0, " < "

    invoke-static {p2, p0, p1, v0}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_81
    const-string p0, "beginIndex < 0: "

    invoke-static {p1, p0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static synthetic size$default(Ljava/lang/String;IIILjava/lang/Object;)J
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_5

    const/4 p1, 0x0

    :cond_5
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    :cond_d
    invoke-static {p0, p1, p2}, Lcom/applovin/shadow/okio/Utf8;->size(Ljava/lang/String;II)J

    move-result-wide p0

    return-wide p0
.end method
