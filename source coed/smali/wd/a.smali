###### Class wd.a (wd.a)
.class public final Lwd/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "0123456789abcdef"

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Lwd/a;->a:[B

    return-void
.end method

.method public static final a(Lvd/d0;I[BI)Z
    .registers 11

    iget v0, p0, Lvd/d0;->c:I

    iget-object v1, p0, Lvd/d0;->a:[B

    const/4 v2, 0x1

    const/4 v3, 0x1

    :goto_6
    if-ge v3, p3, :cond_23

    if-ne p1, v0, :cond_16

    iget-object p0, p0, Lvd/d0;->f:Lvd/d0;

    iget-object p1, p0, Lvd/d0;->a:[B

    iget v0, p0, Lvd/d0;->b:I

    iget v1, p0, Lvd/d0;->c:I

    move v6, v1

    move-object v1, p1

    move p1, v0

    move v0, v6

    :cond_16
    aget-byte v4, v1, p1

    aget-byte v5, p2, v3

    if-eq v4, v5, :cond_1e

    const/4 p0, 0x0

    return p0

    :cond_1e
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_23
    return v2
.end method

.method public static final b(Lvd/e;J)Ljava/lang/String;
    .registers 9

    const-wide/16 v0, 0x0

    const-wide/16 v2, 0x1

    cmp-long v4, p1, v0

    if-lez v4, :cond_1e

    sub-long v0, p1, v2

    invoke-virtual {p0, v0, v1}, Lvd/e;->i(J)B

    move-result v4

    const/16 v5, 0xd

    if-ne v4, v5, :cond_1e

    sget-object p1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0, v1, p1}, Lvd/e;->readString(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    const-wide/16 v0, 0x2

    invoke-virtual {p0, v0, v1}, Lvd/e;->skip(J)V

    return-object p1

    :cond_1e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1, p2, v0}, Lvd/e;->readString(JLjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, v3}, Lvd/e;->skip(J)V

    return-object p1
.end method

.method public static final c(Lvd/e;Lvd/x;Z)I
    .registers 19

    move-object/from16 v0, p0

    iget-object v0, v0, Lvd/e;->a:Lvd/d0;

    const/4 v1, -0x1

    if-nez v0, :cond_b

    if-eqz p2, :cond_a

    goto :goto_53

    :cond_a
    return v1

    :cond_b
    iget-object v2, v0, Lvd/d0;->a:[B

    iget v3, v0, Lvd/d0;->b:I

    iget v4, v0, Lvd/d0;->c:I

    move-object/from16 v5, p1

    iget-object v5, v5, Lvd/x;->b:[I

    const/4 v6, 0x0

    move-object v8, v0

    const/4 v7, 0x0

    const/4 v9, -0x1

    :goto_19
    add-int/lit8 v10, v7, 0x1

    aget v11, v5, v7

    add-int/lit8 v7, v7, 0x2

    aget v10, v5, v10

    if-eq v10, v1, :cond_24

    move v9, v10

    :cond_24
    if-nez v8, :cond_27

    goto :goto_51

    :cond_27
    const/4 v10, 0x0

    if-gez v11, :cond_69

    mul-int/lit8 v11, v11, -0x1

    add-int v12, v11, v7

    :goto_2e
    add-int/lit8 v11, v3, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v13, v7, 0x1

    aget v7, v5, v7

    if-eq v3, v7, :cond_3b

    goto :goto_73

    :cond_3b
    if-ne v13, v12, :cond_3f

    const/4 v3, 0x1

    goto :goto_40

    :cond_3f
    const/4 v3, 0x0

    :goto_40
    if-ne v11, v4, :cond_59

    iget-object v2, v8, Lvd/d0;->f:Lvd/d0;

    iget v4, v2, Lvd/d0;->b:I

    iget-object v7, v2, Lvd/d0;->a:[B

    iget v8, v2, Lvd/d0;->c:I

    if-ne v2, v0, :cond_55

    if-eqz v3, :cond_51

    move-object v2, v7

    move-object v7, v10

    goto :goto_5c

    :cond_51
    :goto_51
    if-eqz p2, :cond_73

    :goto_53
    const/4 v0, -0x2

    return v0

    :cond_55
    move-object v15, v7

    move-object v7, v2

    move-object v2, v15

    goto :goto_5c

    :cond_59
    move-object v7, v8

    move v8, v4

    move v4, v11

    :goto_5c
    if-eqz v3, :cond_64

    aget v3, v5, v13

    move v15, v8

    move-object v8, v7

    move v7, v15

    goto :goto_92

    :cond_64
    move v3, v4

    move v4, v8

    move-object v8, v7

    move v7, v13

    goto :goto_2e

    :cond_69
    add-int/lit8 v12, v3, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    add-int v13, v7, v11

    :goto_71
    if-ne v7, v13, :cond_74

    :cond_73
    :goto_73
    return v9

    :cond_74
    aget v14, v5, v7

    if-ne v3, v14, :cond_9c

    add-int/2addr v7, v11

    aget v3, v5, v7

    if-ne v12, v4, :cond_90

    iget-object v8, v8, Lvd/d0;->f:Lvd/d0;

    iget v2, v8, Lvd/d0;->b:I

    iget-object v4, v8, Lvd/d0;->a:[B

    iget v7, v8, Lvd/d0;->c:I

    if-ne v8, v0, :cond_8c

    move-object v8, v4

    move v4, v2

    move-object v2, v8

    move-object v8, v10

    goto :goto_92

    :cond_8c
    move-object v15, v4

    move v4, v2

    move-object v2, v15

    goto :goto_92

    :cond_90
    move v7, v4

    move v4, v12

    :goto_92
    if-ltz v3, :cond_95

    return v3

    :cond_95
    neg-int v3, v3

    move v15, v7

    move v7, v3

    move v3, v4

    move v4, v15

    goto/16 :goto_19

    :cond_9c
    add-int/lit8 v7, v7, 0x1

    goto :goto_71
.end method
