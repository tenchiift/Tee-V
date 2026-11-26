###### Class vh.r (vh.r)
.class public final Lvh/r;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lvh/r;->a:[I

    return-void

    :array_a
    .array-data 4
        0x0
        0x0
        0x1f
        0x3b
        0x5a
        0x78
        0x97
        0xb5
        0xd4
        0xf3
        0x111
        0x130
        0x14e
    .end array-data
.end method

.method public static a(ILjava/lang/String;)Z
    .registers 3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge p0, v0, :cond_14

    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 p1, 0x30

    if-gt p1, p0, :cond_14

    const/16 p1, 0x3a

    if-ge p0, p1, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static b(IILjava/lang/String;)I
    .registers 5

    const/4 v0, 0x0

    :goto_1
    if-ge p0, p1, :cond_f

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p2, p0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x30

    add-int/2addr v0, v1

    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    :cond_f
    return v0
.end method

.method public static final c(Ljava/lang/String;)J
    .registers 15

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const-wide/16 v1, 0x0

    const/16 v3, 0xa

    if-lt v0, v3, :cond_120

    const/4 v4, 0x0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v5

    if-nez v5, :cond_17

    goto/16 :goto_120

    :cond_17
    if-ne v0, v3, :cond_28

    :try_start_19
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_1d
    .catch Ljava/lang/NumberFormatException; {:try_start_19 .. :try_end_1d} :catch_23

    const/16 p0, 0x3e8

    int-to-long v2, p0

    mul-long v0, v0, v2

    return-wide v0

    :catch_23
    move-exception p0

    invoke-static {p0}, Log/b0;->b(Ljava/lang/Exception;)V

    return-wide v1

    :cond_28
    const/16 v5, 0xc

    if-ge v0, v5, :cond_2e

    goto/16 :goto_120

    :cond_2e
    const/4 v6, 0x4

    invoke-static {v4, v6, p0}, Lvh/r;->b(IILjava/lang/String;)I

    move-result v7

    const/4 v8, 0x6

    invoke-static {v6, v8, p0}, Lvh/r;->b(IILjava/lang/String;)I

    move-result v6

    const/16 v9, 0x8

    invoke-static {v8, v9, p0}, Lvh/r;->b(IILjava/lang/String;)I

    move-result v8

    invoke-static {v9, v3, p0}, Lvh/r;->b(IILjava/lang/String;)I

    move-result v9

    invoke-static {v3, v5, p0}, Lvh/r;->b(IILjava/lang/String;)I

    move-result v3

    const/16 v10, 0xd

    const/16 v11, 0xe

    if-lt v0, v11, :cond_5f

    invoke-static {v5, p0}, Lvh/r;->a(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-static {v10, p0}, Lvh/r;->a(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-static {v5, v11, p0}, Lvh/r;->b(IILjava/lang/String;)I

    move-result v0

    const/16 v5, 0xe

    goto :goto_60

    :cond_5f
    const/4 v0, 0x0

    :goto_60
    const/16 v11, 0x7b2

    if-lt v7, v11, :cond_120

    const/16 v11, 0x834

    if-gt v7, v11, :cond_120

    const/4 v11, 0x1

    if-gt v11, v6, :cond_120

    if-ge v6, v10, :cond_120

    if-gt v11, v8, :cond_120

    const/16 v10, 0x20

    if-ge v8, v10, :cond_120

    const/16 v12, 0x17

    if-gt v9, v12, :cond_120

    const/16 v12, 0x3b

    if-gt v3, v12, :cond_120

    if-le v0, v12, :cond_7f

    goto/16 :goto_120

    :cond_7f
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    :goto_83
    if-ge v5, v1, :cond_8e

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, v10, :cond_8e

    add-int/lit8 v5, v5, 0x1

    goto :goto_83

    :cond_8e
    if-lt v5, v1, :cond_91

    goto :goto_cc

    :cond_91
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v10, 0x2b

    if-eq v2, v10, :cond_a2

    const/16 v10, 0x2d

    if-eq v2, v10, :cond_9e

    goto :goto_a4

    :cond_9e
    add-int/lit8 v5, v5, 0x1

    const/4 v11, -0x1

    goto :goto_a4

    :cond_a2
    add-int/lit8 v5, v5, 0x1

    :goto_a4
    add-int/lit8 v2, v5, 0x2

    if-le v2, v1, :cond_a9

    goto :goto_cc

    :cond_a9
    invoke-static {v5, v2, p0}, Lvh/r;->b(IILjava/lang/String;)I

    move-result v10

    if-ge v2, v1, :cond_b9

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v12

    const/16 v13, 0x3a

    if-ne v12, v13, :cond_b9

    add-int/lit8 v2, v5, 0x3

    :cond_b9
    add-int/lit8 v5, v2, 0x2

    if-gt v5, v1, :cond_c7

    invoke-static {v2, p0}, Lvh/r;->a(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c7

    invoke-static {v2, v5, p0}, Lvh/r;->b(IILjava/lang/String;)I

    move-result v4

    :cond_c7
    mul-int/lit8 v10, v10, 0x3c

    add-int/2addr v10, v4

    mul-int v4, v10, v11

    :goto_cc
    int-to-long v1, v7

    const-wide/16 v10, 0x7b2

    sub-long/2addr v1, v10

    add-int/lit8 p0, v7, -0x1

    div-int/lit8 v5, p0, 0x4

    div-int/lit8 v10, p0, 0x64

    sub-int/2addr v5, v10

    div-int/lit16 p0, p0, 0x190

    add-int/2addr p0, v5

    int-to-long v10, p0

    const/16 p0, 0x1dd

    int-to-long v12, p0

    sub-long/2addr v10, v12

    const/16 p0, 0x16d

    int-to-long v12, p0

    mul-long v1, v1, v12

    add-long/2addr v1, v10

    sget-object p0, Lvh/r;->a:[I

    aget p0, p0, v6

    int-to-long v10, p0

    add-long/2addr v1, v10

    int-to-long v10, v8

    add-long/2addr v1, v10

    const-wide/16 v10, 0x1

    sub-long v10, v1, v10

    const/4 p0, 0x2

    if-le v6, p0, :cond_101

    rem-int/lit8 p0, v7, 0x4

    if-nez p0, :cond_101

    rem-int/lit8 p0, v7, 0x64

    if-nez p0, :cond_102

    rem-int/lit16 v7, v7, 0x190

    if-nez v7, :cond_101

    goto :goto_102

    :cond_101
    move-wide v1, v10

    :cond_102
    :goto_102
    const-wide/32 v5, 0x5265c00

    mul-long v1, v1, v5

    int-to-long v5, v9

    const-wide/32 v7, 0x36ee80

    mul-long v5, v5, v7

    add-long/2addr v5, v1

    int-to-long v1, v3

    const-wide/32 v7, 0xea60

    mul-long v1, v1, v7

    add-long/2addr v1, v5

    int-to-long v5, v0

    const-wide/16 v9, 0x3e8

    mul-long v5, v5, v9

    add-long/2addr v5, v1

    int-to-long v0, v4

    mul-long v0, v0, v7

    sub-long/2addr v5, v0

    return-wide v5

    :cond_120
    :goto_120
    return-wide v1
.end method
