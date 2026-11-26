###### Class k4.b (k4.b)
.class public final Lk4/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:I

.field public static final b:[Ljava/nio/charset/Charset;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const-string v0, "ID3"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lk4/b;->a:I

    const-string v0, "ISO-8859-1"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    const-string v1, "UTF-16LE"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    const-string v2, "UTF-16BE"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/nio/charset/Charset;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    sput-object v4, Lk4/b;->b:[Ljava/nio/charset/Charset;

    return-void
.end method

.method public static a(Lb5/m;Z)Z
    .registers 13

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lb5/m;->w(I)V

    :goto_4
    invoke-virtual {p0}, Lb5/m;->a()I

    move-result v1

    const/16 v2, 0xa

    const/4 v3, 0x1

    if-lt v1, v2, :cond_62

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v1

    if-nez v1, :cond_14

    goto :goto_62

    :cond_14
    invoke-virtual {p0}, Lb5/m;->o()J

    move-result-wide v1

    if-nez p1, :cond_42

    const-wide/32 v4, 0x808080

    and-long/2addr v4, v1

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-eqz v8, :cond_25

    goto :goto_5c

    :cond_25
    const-wide/16 v4, 0x7f

    and-long v6, v1, v4

    const/16 v8, 0x8

    shr-long v8, v1, v8

    and-long/2addr v8, v4

    const/4 v10, 0x7

    shl-long/2addr v8, v10

    or-long/2addr v6, v8

    const/16 v8, 0x10

    shr-long v8, v1, v8

    and-long/2addr v8, v4

    const/16 v10, 0xe

    shl-long/2addr v8, v10

    or-long/2addr v6, v8

    const/16 v8, 0x18

    shr-long/2addr v1, v8

    and-long/2addr v1, v4

    const/16 v4, 0x15

    shl-long/2addr v1, v4

    or-long/2addr v1, v6

    :cond_42
    invoke-virtual {p0}, Lb5/m;->a()I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    int-to-long v4, v4

    cmp-long v6, v1, v4

    if-lez v6, :cond_4e

    goto :goto_5c

    :cond_4e
    invoke-virtual {p0}, Lb5/m;->s()I

    move-result v4

    and-int/2addr v3, v4

    if-eqz v3, :cond_5d

    invoke-virtual {p0}, Lb5/m;->a()I

    move-result v3

    const/4 v4, 0x4

    if-ge v3, v4, :cond_5d

    :goto_5c
    return v0

    :cond_5d
    long-to-int v2, v1

    invoke-virtual {p0, v2}, Lb5/m;->x(I)V

    goto :goto_4

    :cond_62
    :goto_62
    return v3
.end method

.method public static b(Lb5/m;Z)V
    .registers 12

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lb5/m;->w(I)V

    iget-object v1, p0, Lb5/m;->a:[B

    :goto_6
    invoke-virtual {p0}, Lb5/m;->a()I

    move-result v2

    const/16 v3, 0xa

    if-lt v2, v3, :cond_ba

    invoke-virtual {p0}, Lb5/m;->e()I

    move-result v2

    if-nez v2, :cond_16

    goto/16 :goto_ba

    :cond_16
    if-eqz p1, :cond_1d

    invoke-virtual {p0}, Lb5/m;->q()I

    move-result v2

    goto :goto_21

    :cond_1d
    invoke-virtual {p0}, Lb5/m;->m()I

    move-result v2

    :goto_21
    invoke-virtual {p0}, Lb5/m;->s()I

    move-result v3

    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_42

    iget v4, p0, Lb5/m;->b:I

    add-int/lit8 v5, v4, 0x4

    invoke-virtual {p0}, Lb5/m;->a()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-static {v1, v5, v1, v4, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v2, v2, -0x4

    and-int/lit8 v4, v3, -0x2

    iget v5, p0, Lb5/m;->c:I

    add-int/lit8 v5, v5, -0x4

    invoke-virtual {p0, v5}, Lb5/m;->v(I)V

    goto :goto_43

    :cond_42
    move v4, v3

    :goto_43
    and-int/lit8 v5, v4, 0x2

    if-eqz v5, :cond_7f

    iget v5, p0, Lb5/m;->b:I

    add-int/lit8 v5, v5, 0x1

    move v6, v5

    const/4 v7, 0x0

    :goto_4d
    add-int/lit8 v7, v7, 0x1

    if-ge v7, v2, :cond_6d

    add-int/lit8 v8, v5, -0x1

    aget-byte v8, v1, v8

    const/16 v9, 0xff

    and-int/2addr v8, v9

    if-ne v8, v9, :cond_62

    aget-byte v8, v1, v5

    if-nez v8, :cond_62

    add-int/lit8 v5, v5, 0x1

    add-int/lit8 v2, v2, -0x1

    :cond_62
    add-int/lit8 v8, v6, 0x1

    add-int/lit8 v9, v5, 0x1

    aget-byte v5, v1, v5

    aput-byte v5, v1, v6

    move v6, v8

    move v5, v9

    goto :goto_4d

    :cond_6d
    iget v7, p0, Lb5/m;->c:I

    sub-int v8, v5, v6

    sub-int/2addr v7, v8

    invoke-virtual {p0, v7}, Lb5/m;->v(I)V

    invoke-virtual {p0}, Lb5/m;->a()I

    move-result v7

    sub-int/2addr v7, v5

    invoke-static {v1, v5, v1, v6, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    and-int/lit8 v4, v4, -0x3

    :cond_7f
    if-ne v4, v3, :cond_83

    if-eqz p1, :cond_b5

    :cond_83
    iget v3, p0, Lb5/m;->b:I

    add-int/lit8 v5, v3, -0x6

    shr-int/lit8 v6, v2, 0x15

    and-int/lit8 v6, v6, 0x7f

    int-to-byte v6, v6

    aput-byte v6, v1, v5

    add-int/lit8 v5, v3, -0x5

    shr-int/lit8 v6, v2, 0xe

    and-int/lit8 v6, v6, 0x7f

    int-to-byte v6, v6

    aput-byte v6, v1, v5

    add-int/lit8 v5, v3, -0x4

    shr-int/lit8 v6, v2, 0x7

    and-int/lit8 v6, v6, 0x7f

    int-to-byte v6, v6

    aput-byte v6, v1, v5

    add-int/lit8 v5, v3, -0x3

    and-int/lit8 v6, v2, 0x7f

    int-to-byte v6, v6

    aput-byte v6, v1, v5

    add-int/lit8 v5, v3, -0x2

    shr-int/lit8 v6, v4, 0x8

    int-to-byte v6, v6

    aput-byte v6, v1, v5

    add-int/lit8 v3, v3, -0x1

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v1, v3

    :cond_b5
    invoke-virtual {p0, v2}, Lb5/m;->x(I)V

    goto/16 :goto_6

    :cond_ba
    :goto_ba
    return-void
.end method
