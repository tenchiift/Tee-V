###### Class c6.a (c6.a)
.class public final Lc6/a;
.super Lk7/c;


# static fields
.field public static final b:Landroidx/appcompat/widget/z;


# instance fields
.field public final a:Lc6/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/appcompat/widget/z;

    invoke-direct {v0}, Landroidx/appcompat/widget/z;-><init>()V

    sput-object v0, Lc6/a;->b:Landroidx/appcompat/widget/z;

    return-void
.end method

.method public constructor <init>(Lc6/a$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc6/a;->a:Lc6/a$a;

    return-void
.end method

.method public static A(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    new-array v0, p0, [B

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, p0}, Ld7/x;->c(I[BI)V

    invoke-static {v1, v0}, Lc6/a;->K(I[B)I

    move-result p1

    new-instance v2, Ljava/lang/String;

    const-string v3, "ISO-8859-1"

    invoke-direct {v2, v0, v1, p1, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    if-gt p0, p1, :cond_18

    sget-object p0, Ld7/j0;->f:[B

    goto :goto_1c

    :cond_18
    invoke-static {v0, p1, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    :goto_1c
    new-instance p1, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;

    invoke-direct {p1, v2, p0}, Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;-><init>(Ljava/lang/String;[B)V

    return-object p1
.end method

.method public static B(IILjava/lang/String;[B)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    if-le p1, p0, :cond_d

    array-length v0, p3

    if-le p1, v0, :cond_6

    goto :goto_d

    :cond_6
    new-instance v0, Ljava/lang/String;

    sub-int/2addr p1, p0

    invoke-direct {v0, p3, p0, p1, p2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    return-object v0

    :cond_d
    :goto_d
    const-string p0, ""

    return-object p0
.end method

.method public static C(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ge p0, v1, :cond_5

    return-object v0

    :cond_5
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v2

    invoke-static {v2}, Lc6/a;->H(I)Ljava/lang/String;

    move-result-object v3

    sub-int/2addr p0, v1

    new-array v1, p0, [B

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v1, p0}, Ld7/x;->c(I[BI)V

    invoke-static {v4, v1, v2}, Lc6/a;->J(I[BI)I

    move-result p0

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v1, v4, p0, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    new-instance p0, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    invoke-direct {p0, p2, v0, p1}, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static D(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x1

    if-ge p0, v0, :cond_5

    const/4 p0, 0x0

    return-object p0

    :cond_5
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v1

    invoke-static {v1}, Lc6/a;->H(I)Ljava/lang/String;

    move-result-object v2

    sub-int/2addr p0, v0

    new-array v0, p0, [B

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0, p0}, Ld7/x;->c(I[BI)V

    invoke-static {v3, v0, v1}, Lc6/a;->J(I[BI)I

    move-result p0

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v3, p0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v1}, Lc6/a;->G(I)I

    move-result v3

    add-int/2addr v3, p0

    invoke-static {v3, v0, v1}, Lc6/a;->J(I[BI)I

    move-result p0

    invoke-static {v3, p0, v2, v0}, Lc6/a;->B(IILjava/lang/String;[B)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    const-string v1, "TXXX"

    invoke-direct {v0, v1, p1, p0}, Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static E(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/UrlLinkFrame;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    new-array v0, p0, [B

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0, p0}, Ld7/x;->c(I[BI)V

    invoke-static {v1, v0}, Lc6/a;->K(I[B)I

    move-result p0

    new-instance p1, Ljava/lang/String;

    const-string v2, "ISO-8859-1"

    invoke-direct {p1, v0, v1, p0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    new-instance p0, Lcom/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p1}, Lcom/google/android/exoplayer2/metadata/id3/UrlLinkFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public static F(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/UrlLinkFrame;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x1

    if-ge p0, v0, :cond_5

    const/4 p0, 0x0

    return-object p0

    :cond_5
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v1

    invoke-static {v1}, Lc6/a;->H(I)Ljava/lang/String;

    move-result-object v2

    sub-int/2addr p0, v0

    new-array v0, p0, [B

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v0, p0}, Ld7/x;->c(I[BI)V

    invoke-static {v3, v0, v1}, Lc6/a;->J(I[BI)I

    move-result p0

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v3, p0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v1}, Lc6/a;->G(I)I

    move-result v1

    add-int/2addr v1, p0

    invoke-static {v1, v0}, Lc6/a;->K(I[B)I

    move-result p0

    const-string v2, "ISO-8859-1"

    invoke-static {v1, p0, v2, v0}, Lc6/a;->B(IILjava/lang/String;[B)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    const-string v1, "WXXX"

    invoke-direct {v0, v1, p1, p0}, Lcom/google/android/exoplayer2/metadata/id3/UrlLinkFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static G(I)I
    .registers 2

    if-eqz p0, :cond_8

    const/4 v0, 0x3

    if-ne p0, v0, :cond_6

    goto :goto_8

    :cond_6
    const/4 p0, 0x2

    return p0

    :cond_8
    :goto_8
    const/4 p0, 0x1

    return p0
.end method

.method public static H(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_12

    const/4 v0, 0x2

    if-eq p0, v0, :cond_f

    const/4 v0, 0x3

    if-eq p0, v0, :cond_c

    const-string p0, "ISO-8859-1"

    return-object p0

    :cond_c
    const-string p0, "UTF-8"

    return-object p0

    :cond_f
    const-string p0, "UTF-16BE"

    return-object p0

    :cond_12
    const-string p0, "UTF-16"

    return-object p0
.end method

.method public static I(IIIII)Ljava/lang/String;
    .registers 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x2

    if-ne p0, v3, :cond_23

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-array p4, v2, [Ljava/lang/Object;

    aput-object p1, p4, v1

    aput-object p2, p4, v0

    aput-object p3, p4, v3

    const-string p1, "%c%c%c"

    invoke-static {p0, p1, p4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_23
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v1

    aput-object p2, v4, v0

    aput-object p3, v4, v3

    aput-object p4, v4, v2

    const-string p1, "%c%c%c%c"

    invoke-static {p0, p1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static J(I[BI)I
    .registers 5

    invoke-static {p0, p1}, Lc6/a;->K(I[B)I

    move-result v0

    if-eqz p2, :cond_25

    const/4 v1, 0x3

    if-ne p2, v1, :cond_a

    goto :goto_25

    :cond_a
    :goto_a
    array-length p2, p1

    add-int/lit8 p2, p2, -0x1

    if-ge v0, p2, :cond_23

    sub-int p2, v0, p0

    rem-int/lit8 p2, p2, 0x2

    if-nez p2, :cond_1c

    add-int/lit8 p2, v0, 0x1

    aget-byte p2, p1, p2

    if-nez p2, :cond_1c

    return v0

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    invoke-static {v0, p1}, Lc6/a;->K(I[B)I

    move-result v0

    goto :goto_a

    :cond_23
    array-length p0, p1

    return p0

    :cond_25
    :goto_25
    return v0
.end method

.method public static K(I[B)I
    .registers 3

    :goto_0
    array-length v0, p1

    if-ge p0, v0, :cond_b

    aget-byte v0, p1, p0

    if-nez v0, :cond_8

    return p0

    :cond_8
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_b
    array-length p0, p1

    return p0
.end method

.method public static L(ILd7/x;)I
    .registers 7

    iget-object v0, p1, Ld7/x;->a:[B

    iget p1, p1, Ld7/x;->b:I

    move v1, p1

    :goto_5
    add-int/lit8 v2, v1, 0x1

    add-int v3, p1, p0

    if-ge v2, v3, :cond_25

    aget-byte v3, v0, v1

    const/16 v4, 0xff

    and-int/2addr v3, v4

    if-ne v3, v4, :cond_23

    aget-byte v3, v0, v2

    if-nez v3, :cond_23

    sub-int v3, v1, p1

    add-int/lit8 v1, v1, 0x2

    sub-int v3, p0, v3

    add-int/lit8 v3, v3, -0x2

    invoke-static {v0, v1, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 p0, p0, -0x1

    :cond_23
    move v1, v2

    goto :goto_5

    :cond_25
    return p0
.end method

.method public static M(Ld7/x;IIZ)Z
    .registers 22

    move-object/from16 v1, p0

    move/from16 v0, p1

    iget v2, v1, Ld7/x;->b:I

    :goto_6
    :try_start_6
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v3

    const/4 v4, 0x1

    move/from16 v5, p2

    if-lt v3, v5, :cond_aa

    const/4 v3, 0x3

    const/4 v6, 0x0

    if-lt v0, v3, :cond_23

    invoke-virtual {v1}, Ld7/x;->d()I

    move-result v7

    invoke-virtual {v1}, Ld7/x;->r()J

    move-result-wide v8

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v10

    goto :goto_2d

    :catchall_20
    move-exception v0

    goto/16 :goto_ae

    :cond_23
    invoke-virtual {v1}, Ld7/x;->s()I

    move-result v7

    invoke-virtual {v1}, Ld7/x;->s()I

    move-result v8
    :try_end_2b
    .catchall {:try_start_6 .. :try_end_2b} :catchall_20

    int-to-long v8, v8

    const/4 v10, 0x0

    :goto_2d
    const-wide/16 v11, 0x0

    if-nez v7, :cond_3b

    cmp-long v7, v8, v11

    if-nez v7, :cond_3b

    if-nez v10, :cond_3b

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    return v4

    :cond_3b
    const/4 v7, 0x4

    if-ne v0, v7, :cond_6c

    if-nez p3, :cond_6c

    const-wide/32 v13, 0x808080

    and-long/2addr v13, v8

    cmp-long v15, v13, v11

    if-eqz v15, :cond_4c

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    return v6

    :cond_4c
    const-wide/16 v11, 0xff

    and-long v13, v8, v11

    const/16 v15, 0x8

    shr-long v15, v8, v15

    and-long/2addr v15, v11

    const/16 v17, 0x7

    shl-long v15, v15, v17

    or-long/2addr v13, v15

    const/16 v15, 0x10

    shr-long v15, v8, v15

    and-long/2addr v15, v11

    const/16 v17, 0xe

    shl-long v15, v15, v17

    or-long/2addr v13, v15

    const/16 v15, 0x18

    shr-long/2addr v8, v15

    and-long/2addr v8, v11

    const/16 v11, 0x15

    shl-long/2addr v8, v11

    or-long/2addr v8, v13

    :cond_6c
    if-ne v0, v7, :cond_7a

    and-int/lit8 v3, v10, 0x40

    if-eqz v3, :cond_74

    const/4 v3, 0x1

    goto :goto_75

    :cond_74
    const/4 v3, 0x0

    :goto_75
    and-int/lit8 v7, v10, 0x1

    if-eqz v7, :cond_89

    goto :goto_8a

    :cond_7a
    if-ne v0, v3, :cond_88

    and-int/lit8 v3, v10, 0x20

    if-eqz v3, :cond_82

    const/4 v3, 0x1

    goto :goto_83

    :cond_82
    const/4 v3, 0x0

    :goto_83
    and-int/lit16 v7, v10, 0x80

    if-eqz v7, :cond_89

    goto :goto_8a

    :cond_88
    const/4 v3, 0x0

    :cond_89
    const/4 v4, 0x0

    :goto_8a
    if-eqz v4, :cond_8e

    add-int/lit8 v3, v3, 0x4

    :cond_8e
    int-to-long v3, v3

    cmp-long v7, v8, v3

    if-gez v7, :cond_97

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    return v6

    :cond_97
    :try_start_97
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v3
    :try_end_9b
    .catchall {:try_start_97 .. :try_end_9b} :catchall_20

    int-to-long v3, v3

    cmp-long v7, v3, v8

    if-gez v7, :cond_a4

    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    return v6

    :cond_a4
    long-to-int v3, v8

    :try_start_a5
    invoke-virtual {v1, v3}, Ld7/x;->B(I)V
    :try_end_a8
    .catchall {:try_start_a5 .. :try_end_a8} :catchall_20

    goto/16 :goto_6

    :cond_aa
    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    return v4

    :goto_ae
    invoke-virtual {v1, v2}, Ld7/x;->A(I)V

    throw v0
.end method

.method public static t(Ld7/x;II)Lcom/google/android/exoplayer2/metadata/id3/ApicFrame;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result v0

    invoke-static {v0}, Lc6/a;->H(I)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 p1, p1, -0x1

    new-array v2, p1, [B

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v2, p1}, Ld7/x;->c(I[BI)V

    const-string p0, "ISO-8859-1"

    const-string v4, "image/"

    const/4 v5, 0x2

    if-ne p2, v5, :cond_39

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/lang/String;

    const/4 v6, 0x3

    invoke-direct {v4, v2, v3, v6, p0}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v4}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "image/jpg"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_37

    const-string p0, "image/jpeg"

    :cond_37
    const/4 p2, 0x2

    goto :goto_53

    :cond_39
    invoke-static {v3, v2}, Lc6/a;->K(I[B)I

    move-result p2

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v2, v3, p2, p0}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v6}, Lcd/f;->u(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 v3, 0x2f

    invoke-virtual {p0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v6, -0x1

    if-ne v3, v6, :cond_53

    invoke-virtual {v4, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_53
    :goto_53
    add-int/lit8 v3, p2, 0x1

    aget-byte v3, v2, v3

    and-int/lit16 v3, v3, 0xff

    add-int/2addr p2, v5

    invoke-static {p2, v2, v0}, Lc6/a;->J(I[BI)I

    move-result v4

    new-instance v5, Ljava/lang/String;

    sub-int v6, v4, p2

    invoke-direct {v5, v2, p2, v6, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v0}, Lc6/a;->G(I)I

    move-result p2

    add-int/2addr p2, v4

    if-gt p1, p2, :cond_6f

    sget-object p1, Ld7/j0;->f:[B

    goto :goto_73

    :cond_6f
    invoke-static {v2, p2, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p1

    :goto_73
    new-instance p2, Lcom/google/android/exoplayer2/metadata/id3/ApicFrame;

    invoke-direct {p2, p0, v5, v3, p1}, Lcom/google/android/exoplayer2/metadata/id3/ApicFrame;-><init>(Ljava/lang/String;Ljava/lang/String;I[B)V

    return-object p2
.end method

.method public static u(Ld7/x;IIZILc6/a$a;)Lcom/google/android/exoplayer2/metadata/id3/ChapterFrame;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    iget v0, p0, Ld7/x;->b:I

    iget-object v1, p0, Ld7/x;->a:[B

    invoke-static {v0, v1}, Lc6/a;->K(I[B)I

    move-result v1

    new-instance v3, Ljava/lang/String;

    iget-object v2, p0, Ld7/x;->a:[B

    sub-int v4, v1, v0

    const-string v5, "ISO-8859-1"

    invoke-direct {v3, v2, v0, v4, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ld7/x;->A(I)V

    invoke-virtual {p0}, Ld7/x;->d()I

    move-result v4

    invoke-virtual {p0}, Ld7/x;->d()I

    move-result v5

    invoke-virtual {p0}, Ld7/x;->r()J

    move-result-wide v1

    const-wide/16 v6, -0x1

    const-wide v8, 0xffffffffL

    cmp-long v10, v1, v8

    if-nez v10, :cond_30

    move-wide v1, v6

    :cond_30
    invoke-virtual {p0}, Ld7/x;->r()J

    move-result-wide v10

    cmp-long v12, v10, v8

    if-nez v12, :cond_3a

    move-wide v8, v6

    goto :goto_3b

    :cond_3a
    move-wide v8, v10

    :goto_3b
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    add-int/2addr v0, p1

    :cond_41
    :goto_41
    iget v7, p0, Ld7/x;->b:I

    if-ge v7, v0, :cond_57

    move/from16 v7, p2

    move/from16 v10, p3

    move/from16 v11, p4

    move-object/from16 v12, p5

    invoke-static {v7, p0, v10, v11, v12}, Lc6/a;->x(ILd7/x;ZILc6/a$a;)Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v13

    if-eqz v13, :cond_41

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_41

    :cond_57
    const/4 p0, 0x0

    new-array p0, p0, [Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    invoke-virtual {v6, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    move-object v10, p0

    check-cast v10, [Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-wide v6, v1

    new-instance v2, Lcom/google/android/exoplayer2/metadata/id3/ChapterFrame;

    invoke-direct/range {v2 .. v10}, Lcom/google/android/exoplayer2/metadata/id3/ChapterFrame;-><init>(Ljava/lang/String;IIJJ[Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;)V

    return-object v2
.end method

.method public static v(Ld7/x;IIZILc6/a$a;)Lcom/google/android/exoplayer2/metadata/id3/ChapterTocFrame;
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    move-object/from16 v0, p0

    iget v1, v0, Ld7/x;->b:I

    iget-object v2, v0, Ld7/x;->a:[B

    invoke-static {v1, v2}, Lc6/a;->K(I[B)I

    move-result v2

    new-instance v3, Ljava/lang/String;

    iget-object v4, v0, Ld7/x;->a:[B

    sub-int v5, v2, v1

    const-string v6, "ISO-8859-1"

    invoke-direct {v3, v4, v1, v5, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-virtual {v0, v2}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v2

    and-int/lit8 v5, v2, 0x2

    const/4 v7, 0x0

    if-eqz v5, :cond_25

    const/4 v5, 0x1

    goto :goto_26

    :cond_25
    const/4 v5, 0x0

    :goto_26
    and-int/2addr v2, v4

    if-eqz v2, :cond_2b

    const/4 v2, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v2, 0x0

    :goto_2c
    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v8

    new-array v9, v8, [Ljava/lang/String;

    const/4 v10, 0x0

    :goto_33
    if-ge v10, v8, :cond_4f

    iget v11, v0, Ld7/x;->b:I

    iget-object v12, v0, Ld7/x;->a:[B

    invoke-static {v11, v12}, Lc6/a;->K(I[B)I

    move-result v12

    new-instance v13, Ljava/lang/String;

    iget-object v14, v0, Ld7/x;->a:[B

    sub-int v15, v12, v11

    invoke-direct {v13, v14, v11, v15, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v13, v9, v10

    add-int/2addr v12, v4

    invoke-virtual {v0, v12}, Ld7/x;->A(I)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_33

    :cond_4f
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    add-int v1, v1, p1

    :cond_56
    :goto_56
    iget v6, v0, Ld7/x;->b:I

    if-ge v6, v1, :cond_6c

    move/from16 v6, p2

    move/from16 v8, p3

    move/from16 v10, p4

    move-object/from16 v11, p5

    invoke-static {v6, v0, v8, v10, v11}, Lc6/a;->x(ILd7/x;ZILc6/a$a;)Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object v12

    if-eqz v12, :cond_56

    invoke-virtual {v4, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_56

    :cond_6c
    new-array v0, v7, [Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    new-instance v1, Lcom/google/android/exoplayer2/metadata/id3/ChapterTocFrame;

    move-object/from16 p5, v0

    move-object/from16 p0, v1

    move/from16 p3, v2

    move-object/from16 p1, v3

    move/from16 p2, v5

    move-object/from16 p4, v9

    invoke-direct/range {p0 .. p5}, Lcom/google/android/exoplayer2/metadata/id3/ChapterTocFrame;-><init>(Ljava/lang/String;ZZ[Ljava/lang/String;[Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;)V

    move-object/from16 v0, p0

    return-object v0
.end method

.method public static w(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/CommentFrame;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x4

    if-ge p0, v0, :cond_5

    const/4 p0, 0x0

    return-object p0

    :cond_5
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v1

    invoke-static {v1}, Lc6/a;->H(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    new-array v4, v3, [B

    const/4 v5, 0x0

    invoke-virtual {p1, v5, v4, v3}, Ld7/x;->c(I[BI)V

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4, v5, v3}, Ljava/lang/String;-><init>([BII)V

    sub-int/2addr p0, v0

    new-array v0, p0, [B

    invoke-virtual {p1, v5, v0, p0}, Ld7/x;->c(I[BI)V

    invoke-static {v5, v0, v1}, Lc6/a;->J(I[BI)I

    move-result p0

    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v5, p0, v2}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-static {v1}, Lc6/a;->G(I)I

    move-result v3

    add-int/2addr v3, p0

    invoke-static {v3, v0, v1}, Lc6/a;->J(I[BI)I

    move-result p0

    invoke-static {v3, p0, v2, v0}, Lc6/a;->B(IILjava/lang/String;[B)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Lcom/google/android/exoplayer2/metadata/id3/CommentFrame;

    invoke-direct {v0, v6, p1, p0}, Lcom/google/android/exoplayer2/metadata/id3/CommentFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static x(ILd7/x;ZILc6/a$a;)Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;
    .registers 25

    move/from16 v3, p0

    move-object/from16 v6, p1

    const-string v7, "Failed to decode frame: id="

    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v2

    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v0

    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v4

    const/4 v9, 0x3

    if-lt v3, v9, :cond_1b

    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v1

    move v5, v1

    goto :goto_1c

    :cond_1b
    const/4 v5, 0x0

    :goto_1c
    const/4 v10, 0x4

    if-ne v3, v10, :cond_3e

    invoke-virtual {v6}, Ld7/x;->t()I

    move-result v1

    if-nez p2, :cond_3c

    and-int/lit16 v11, v1, 0xff

    shr-int/lit8 v12, v1, 0x8

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0x7

    or-int/2addr v11, v12

    shr-int/lit8 v12, v1, 0x10

    and-int/lit16 v12, v12, 0xff

    shl-int/lit8 v12, v12, 0xe

    or-int/2addr v11, v12

    shr-int/lit8 v1, v1, 0x18

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x15

    or-int/2addr v1, v11

    :cond_3c
    :goto_3c
    move v11, v1

    goto :goto_4a

    :cond_3e
    if-ne v3, v9, :cond_45

    invoke-virtual {v6}, Ld7/x;->t()I

    move-result v1

    goto :goto_3c

    :cond_45
    invoke-virtual {v6}, Ld7/x;->s()I

    move-result v1

    goto :goto_3c

    :goto_4a
    if-lt v3, v9, :cond_52

    invoke-virtual {v6}, Ld7/x;->v()I

    move-result v1

    move v12, v1

    goto :goto_53

    :cond_52
    const/4 v12, 0x0

    :goto_53
    const/4 v13, 0x0

    if-nez v2, :cond_66

    if-nez v0, :cond_66

    if-nez v4, :cond_66

    if-nez v5, :cond_66

    if-nez v11, :cond_66

    if-nez v12, :cond_66

    iget v0, v6, Ld7/x;->c:I

    invoke-virtual {v6, v0}, Ld7/x;->A(I)V

    return-object v13

    :cond_66
    iget v1, v6, Ld7/x;->b:I

    add-int v14, v1, v11

    iget v1, v6, Ld7/x;->c:I

    const-string v15, "Id3Decoder"

    if-le v14, v1, :cond_7b

    const-string v0, "Frame size exceeds remaining tag data"

    invoke-static {v15, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iget v0, v6, Ld7/x;->c:I

    invoke-virtual {v6, v0}, Ld7/x;->A(I)V

    return-object v13

    :cond_7b
    if-eqz p4, :cond_91

    move v1, v3

    move v3, v0

    move-object/from16 v0, p4

    invoke-interface/range {v0 .. v5}, Lc6/a$a;->a(IIIII)Z

    move-result v16

    move v0, v3

    move v3, v1

    move v1, v0

    move v0, v2

    move v2, v4

    move v4, v5

    if-nez v16, :cond_95

    invoke-virtual {v6, v14}, Ld7/x;->A(I)V

    return-object v13

    :cond_91
    move v1, v0

    move v0, v2

    move v2, v4

    move v4, v5

    :cond_95
    const/4 v5, 0x1

    if-ne v3, v9, :cond_b7

    and-int/lit16 v9, v12, 0x80

    if-eqz v9, :cond_9e

    const/4 v9, 0x1

    goto :goto_9f

    :cond_9e
    const/4 v9, 0x0

    :goto_9f
    and-int/lit8 v16, v12, 0x40

    if-eqz v16, :cond_a6

    const/16 v16, 0x1

    goto :goto_a8

    :cond_a6
    const/16 v16, 0x0

    :goto_a8
    and-int/lit8 v12, v12, 0x20

    if-eqz v12, :cond_ae

    const/4 v12, 0x1

    goto :goto_af

    :cond_ae
    const/4 v12, 0x0

    :goto_af
    move/from16 v17, v16

    const/16 v18, 0x0

    move/from16 v16, v12

    move v12, v9

    goto :goto_f0

    :cond_b7
    if-ne v3, v10, :cond_e8

    and-int/lit8 v9, v12, 0x40

    if-eqz v9, :cond_bf

    const/4 v9, 0x1

    goto :goto_c0

    :cond_bf
    const/4 v9, 0x0

    :goto_c0
    and-int/lit8 v16, v12, 0x8

    if-eqz v16, :cond_c7

    const/16 v16, 0x1

    goto :goto_c9

    :cond_c7
    const/16 v16, 0x0

    :goto_c9
    and-int/lit8 v17, v12, 0x4

    if-eqz v17, :cond_d0

    const/16 v17, 0x1

    goto :goto_d2

    :cond_d0
    const/16 v17, 0x0

    :goto_d2
    and-int/lit8 v18, v12, 0x2

    if-eqz v18, :cond_d9

    const/16 v18, 0x1

    goto :goto_db

    :cond_d9
    const/16 v18, 0x0

    :goto_db
    and-int/2addr v12, v5

    if-eqz v12, :cond_e0

    const/4 v12, 0x1

    goto :goto_e1

    :cond_e0
    const/4 v12, 0x0

    :goto_e1
    move/from16 v19, v16

    move/from16 v16, v9

    move/from16 v9, v19

    goto :goto_f0

    :cond_e8
    const/4 v9, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_f0
    if-nez v9, :cond_f4

    if-eqz v17, :cond_f9

    :cond_f4
    move-object v1, v6

    move-object/from16 v16, v13

    goto/16 :goto_25a

    :cond_f9
    if-eqz v16, :cond_100

    add-int/lit8 v11, v11, -0x1

    invoke-virtual {v6, v5}, Ld7/x;->B(I)V

    :cond_100
    if-eqz v12, :cond_107

    add-int/lit8 v11, v11, -0x4

    invoke-virtual {v6, v10}, Ld7/x;->B(I)V

    :cond_107
    if-eqz v18, :cond_10d

    invoke-static {v11, v6}, Lc6/a;->L(ILd7/x;)I

    move-result v11

    :cond_10d
    const/16 v9, 0x54

    const/16 v5, 0x58

    const/4 v10, 0x2

    if-ne v0, v9, :cond_133

    if-ne v1, v5, :cond_133

    if-ne v2, v5, :cond_133

    if-eq v3, v10, :cond_11c

    if-ne v4, v5, :cond_133

    :cond_11c
    :try_start_11c
    invoke-static {v11, v6}, Lc6/a;->D(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v5

    :goto_120
    move v10, v11

    move v11, v2

    move v2, v10

    move v10, v1

    move v12, v4

    move-object v1, v6

    move-object/from16 v16, v13

    goto/16 :goto_22c

    :catchall_12a
    move-exception v0

    move-object v1, v6

    goto/16 :goto_256

    :catch_12e
    move-object v1, v6

    move-object/from16 v16, v13

    goto/16 :goto_24d

    :cond_133
    if-ne v0, v9, :cond_13e

    invoke-static {v3, v0, v1, v2, v4}, Lc6/a;->I(IIIII)Ljava/lang/String;

    move-result-object v5

    invoke-static {v11, v6, v5}, Lc6/a;->C(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/TextInformationFrame;

    move-result-object v5

    goto :goto_120

    :cond_13e
    const/16 v12, 0x57

    if-ne v0, v12, :cond_14f

    if-ne v1, v5, :cond_14f

    if-ne v2, v5, :cond_14f

    if-eq v3, v10, :cond_14a

    if-ne v4, v5, :cond_14f

    :cond_14a
    invoke-static {v11, v6}, Lc6/a;->F(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    move-result-object v5

    goto :goto_120

    :cond_14f
    if-ne v0, v12, :cond_15a

    invoke-static {v3, v0, v1, v2, v4}, Lc6/a;->I(IIIII)Ljava/lang/String;

    move-result-object v5

    invoke-static {v11, v6, v5}, Lc6/a;->E(ILd7/x;Ljava/lang/String;)Lcom/google/android/exoplayer2/metadata/id3/UrlLinkFrame;

    move-result-object v5
    :try_end_159
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_11c .. :try_end_159} :catch_12e
    .catchall {:try_start_11c .. :try_end_159} :catchall_12a

    goto :goto_120

    :cond_15a
    const/16 v5, 0x49

    const/16 v12, 0x50

    move-object/from16 v16, v13

    if-ne v0, v12, :cond_17b

    const/16 v13, 0x52

    if-ne v1, v13, :cond_17b

    if-ne v2, v5, :cond_17b

    const/16 v13, 0x56

    if-ne v4, v13, :cond_17b

    :try_start_16c
    invoke-static {v11, v6}, Lc6/a;->A(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/PrivFrame;

    move-result-object v5

    :goto_170
    move v10, v11

    move v11, v2

    move v2, v10

    move v10, v1

    move v12, v4

    move-object v1, v6

    goto/16 :goto_22c

    :catch_178
    move-object v1, v6

    goto/16 :goto_24d

    :cond_17b
    const/16 v13, 0x47

    const/16 v8, 0x4f

    if-ne v0, v13, :cond_192

    const/16 v13, 0x45

    if-ne v1, v13, :cond_192

    if-ne v2, v8, :cond_192

    const/16 v13, 0x42

    if-eq v4, v13, :cond_18d

    if-ne v3, v10, :cond_192

    :cond_18d
    invoke-static {v11, v6}, Lc6/a;->y(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/GeobFrame;

    move-result-object v5

    goto :goto_170

    :cond_192
    const/16 v13, 0x41

    const/16 v9, 0x43

    if-ne v3, v10, :cond_19f

    if-ne v0, v12, :cond_1ac

    if-ne v1, v5, :cond_1ac

    if-ne v2, v9, :cond_1ac

    goto :goto_1a7

    :cond_19f
    if-ne v0, v13, :cond_1ac

    if-ne v1, v12, :cond_1ac

    if-ne v2, v5, :cond_1ac

    if-ne v4, v9, :cond_1ac

    :goto_1a7
    invoke-static {v6, v11, v3}, Lc6/a;->t(Ld7/x;II)Lcom/google/android/exoplayer2/metadata/id3/ApicFrame;

    move-result-object v5

    goto :goto_170

    :cond_1ac
    const/16 v5, 0x4d

    if-ne v0, v9, :cond_1bd

    if-ne v1, v8, :cond_1bd

    if-ne v2, v5, :cond_1bd

    if-eq v4, v5, :cond_1b8

    if-ne v3, v10, :cond_1bd

    :cond_1b8
    invoke-static {v11, v6}, Lc6/a;->w(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/CommentFrame;

    move-result-object v5
    :try_end_1bc
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_16c .. :try_end_1bc} :catch_178
    .catchall {:try_start_16c .. :try_end_1bc} :catchall_12a

    goto :goto_170

    :cond_1bd
    if-ne v0, v9, :cond_1e5

    const/16 v10, 0x48

    if-ne v1, v10, :cond_1e5

    if-ne v2, v13, :cond_1e5

    if-ne v4, v12, :cond_1e5

    move v5, v11

    move v11, v2

    move v2, v5

    move/from16 v5, p3

    move v10, v1

    move v12, v4

    move-object v1, v6

    move/from16 v4, p2

    move-object/from16 v6, p4

    :try_start_1d3
    invoke-static/range {v1 .. v6}, Lc6/a;->u(Ld7/x;IIZILc6/a$a;)Lcom/google/android/exoplayer2/metadata/id3/ChapterFrame;

    move-result-object v5
    :try_end_1d7
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1d3 .. :try_end_1d7} :catch_1e1
    .catchall {:try_start_1d3 .. :try_end_1d7} :catchall_1dc

    move/from16 v3, p0

    move-object/from16 v1, p1

    goto :goto_22c

    :catchall_1dc
    move-exception v0

    move-object/from16 v1, p1

    goto/16 :goto_256

    :catch_1e1
    move-object/from16 v1, p1

    goto/16 :goto_24d

    :cond_1e5
    move v10, v11

    move v11, v2

    move v2, v10

    move v10, v1

    move v12, v4

    const/16 v13, 0x4d

    if-ne v0, v9, :cond_207

    const/16 v1, 0x54

    if-ne v10, v1, :cond_207

    if-ne v11, v8, :cond_207

    if-ne v12, v9, :cond_207

    move/from16 v3, p0

    move-object/from16 v1, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    :try_start_200
    invoke-static/range {v1 .. v6}, Lc6/a;->v(Ld7/x;IIZILc6/a$a;)Lcom/google/android/exoplayer2/metadata/id3/ChapterTocFrame;

    move-result-object v5

    goto :goto_22c

    :catchall_205
    move-exception v0

    goto :goto_256

    :cond_207
    move/from16 v3, p0

    move-object/from16 v1, p1

    if-ne v0, v13, :cond_21c

    const/16 v4, 0x4c

    if-ne v10, v4, :cond_21c

    if-ne v11, v4, :cond_21c

    const/16 v4, 0x54

    if-ne v12, v4, :cond_21c

    invoke-static {v2, v1}, Lc6/a;->z(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;

    move-result-object v5

    goto :goto_22c

    :cond_21c
    invoke-static {v3, v0, v10, v11, v12}, Lc6/a;->I(IIIII)Ljava/lang/String;

    move-result-object v4

    new-array v5, v2, [B

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v5, v2}, Ld7/x;->c(I[BI)V

    new-instance v6, Lcom/google/android/exoplayer2/metadata/id3/BinaryFrame;

    invoke-direct {v6, v4, v5}, Lcom/google/android/exoplayer2/metadata/id3/BinaryFrame;-><init>(Ljava/lang/String;[B)V

    move-object v5, v6

    :goto_22c
    if-nez v5, :cond_249

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v0, v10, v11, v12}, Lc6/a;->I(IIIII)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", frameSize="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_249
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_200 .. :try_end_249} :catch_24d
    .catchall {:try_start_200 .. :try_end_249} :catchall_205

    :cond_249
    invoke-virtual {v1, v14}, Ld7/x;->A(I)V

    return-object v5

    :catch_24d
    :goto_24d
    :try_start_24d
    const-string v0, "Unsupported character encoding"

    invoke-static {v15, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_252
    .catchall {:try_start_24d .. :try_end_252} :catchall_205

    invoke-virtual {v1, v14}, Ld7/x;->A(I)V

    return-object v16

    :goto_256
    invoke-virtual {v1, v14}, Ld7/x;->A(I)V

    throw v0

    :goto_25a
    const-string v0, "Skipping unsupported compressed or encrypted frame"

    invoke-static {v15, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v14}, Ld7/x;->A(I)V

    return-object v16
.end method

.method public static y(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/GeobFrame;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v0

    invoke-static {v0}, Lc6/a;->H(I)Ljava/lang/String;

    move-result-object v1

    add-int/lit8 p0, p0, -0x1

    new-array v2, p0, [B

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v2, p0}, Ld7/x;->c(I[BI)V

    invoke-static {v3, v2}, Lc6/a;->K(I[B)I

    move-result p1

    new-instance v4, Ljava/lang/String;

    const-string v5, "ISO-8859-1"

    invoke-direct {v4, v2, v3, p1, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1, v2, v0}, Lc6/a;->J(I[BI)I

    move-result v3

    invoke-static {p1, v3, v1, v2}, Lc6/a;->B(IILjava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0}, Lc6/a;->G(I)I

    move-result v5

    add-int/2addr v5, v3

    invoke-static {v5, v2, v0}, Lc6/a;->J(I[BI)I

    move-result v3

    invoke-static {v5, v3, v1, v2}, Lc6/a;->B(IILjava/lang/String;[B)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lc6/a;->G(I)I

    move-result v0

    add-int/2addr v0, v3

    if-gt p0, v0, :cond_3c

    sget-object p0, Ld7/j0;->f:[B

    goto :goto_40

    :cond_3c
    invoke-static {v2, v0, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p0

    :goto_40
    new-instance v0, Lcom/google/android/exoplayer2/metadata/id3/GeobFrame;

    invoke-direct {v0, v4, p1, v1, p0}, Lcom/google/android/exoplayer2/metadata/id3/GeobFrame;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[B)V

    return-object v0
.end method

.method public static z(ILd7/x;)Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;
    .registers 12

    invoke-virtual {p1}, Ld7/x;->v()I

    move-result v1

    invoke-virtual {p1}, Ld7/x;->s()I

    move-result v2

    invoke-virtual {p1}, Ld7/x;->s()I

    move-result v3

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v0

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v4

    new-instance v5, Ld7/w;

    invoke-direct {v5}, Ld7/w;-><init>()V

    iget-object v6, p1, Ld7/x;->a:[B

    iget v7, p1, Ld7/x;->c:I

    invoke-virtual {v5, v7, v6}, Ld7/w;->i(I[B)V

    iget p1, p1, Ld7/x;->b:I

    mul-int/lit8 p1, p1, 0x8

    invoke-virtual {v5, p1}, Ld7/w;->j(I)V

    add-int/lit8 p0, p0, -0xa

    mul-int/lit8 p0, p0, 0x8

    add-int p1, v0, v4

    div-int/2addr p0, p1

    move p1, v4

    new-array v4, p0, [I

    move-object v6, v5

    new-array v5, p0, [I

    const/4 v7, 0x0

    :goto_35
    if-ge v7, p0, :cond_46

    invoke-virtual {v6, v0}, Ld7/w;->f(I)I

    move-result v8

    invoke-virtual {v6, p1}, Ld7/w;->f(I)I

    move-result v9

    aput v8, v4, v7

    aput v9, v5, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_35

    :cond_46
    new-instance v0, Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;

    invoke-direct/range {v0 .. v5}, Lcom/google/android/exoplayer2/metadata/id3/MlltFrame;-><init>(III[I[I)V

    return-object v0
.end method


# virtual methods
.method public final i(Ly5/b;Ljava/nio/ByteBuffer;)Lcom/google/android/exoplayer2/metadata/Metadata;
    .registers 3

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p2}, Ljava/nio/Buffer;->limit()I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lc6/a;->s(I[B)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object p1

    return-object p1
.end method

.method public final s(I[B)Lcom/google/android/exoplayer2/metadata/Metadata;
    .registers 15

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ld7/x;

    invoke-direct {v1, p2, p1}, Ld7/x;-><init>([BI)V

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result p1

    const/4 p2, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v6, "Id3Decoder"

    const/16 v7, 0xa

    if-ge p1, v7, :cond_21

    const-string p1, "Data too short to be an ID3 tag"

    invoke-static {v6, p1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1e
    move-object v10, v5

    goto/16 :goto_99

    :cond_21
    invoke-virtual {v1}, Ld7/x;->s()I

    move-result p1

    const v8, 0x494433

    if-eq p1, v8, :cond_42

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v8, v3, [Ljava/lang/Object;

    aput-object p1, v8, v2

    const-string p1, "%06X"

    invoke-static {p1, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v8, "Unexpected first three bytes of ID3 tag header: 0x"

    invoke-virtual {v8, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1e

    :cond_42
    invoke-virtual {v1}, Ld7/x;->q()I

    move-result p1

    invoke-virtual {v1, v3}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v8

    invoke-virtual {v1}, Ld7/x;->p()I

    move-result v9

    if-ne p1, p2, :cond_5d

    and-int/lit8 v10, v8, 0x40

    if-eqz v10, :cond_84

    const-string p1, "Skipped ID3 tag with majorVersion=2 and undefined compression scheme"

    invoke-static {v6, p1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1e

    :cond_5d
    const/4 v10, 0x3

    if-ne p1, v10, :cond_6e

    and-int/lit8 v10, v8, 0x40

    if-eqz v10, :cond_84

    invoke-virtual {v1}, Ld7/x;->d()I

    move-result v10

    invoke-virtual {v1, v10}, Ld7/x;->B(I)V

    add-int/2addr v10, v4

    sub-int/2addr v9, v10

    goto :goto_84

    :cond_6e
    if-ne p1, v4, :cond_93

    and-int/lit8 v10, v8, 0x40

    if-eqz v10, :cond_7e

    invoke-virtual {v1}, Ld7/x;->p()I

    move-result v10

    add-int/lit8 v11, v10, -0x4

    invoke-virtual {v1, v11}, Ld7/x;->B(I)V

    sub-int/2addr v9, v10

    :cond_7e
    and-int/lit8 v10, v8, 0x10

    if-eqz v10, :cond_84

    add-int/lit8 v9, v9, -0xa

    :cond_84
    :goto_84
    if-ge p1, v4, :cond_8c

    and-int/lit16 v8, v8, 0x80

    if-eqz v8, :cond_8c

    const/4 v8, 0x1

    goto :goto_8d

    :cond_8c
    const/4 v8, 0x0

    :goto_8d
    new-instance v10, Lc6/a$b;

    invoke-direct {v10, p1, v9, v8}, Lc6/a$b;-><init>(IIZ)V

    goto :goto_99

    :cond_93
    const-string v8, "Skipped ID3 tag with unsupported majorVersion="

    invoke-static {p1, v8, v6}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1e

    :goto_99
    if-nez v10, :cond_9c

    return-object v5

    :cond_9c
    iget p1, v10, Lc6/a$b;->a:I

    iget v8, v1, Ld7/x;->b:I

    if-ne p1, p2, :cond_a3

    const/4 v7, 0x6

    :cond_a3
    iget p2, v10, Lc6/a$b;->c:I

    iget-boolean v9, v10, Lc6/a$b;->b:Z

    if-eqz v9, :cond_ad

    invoke-static {p2, v1}, Lc6/a;->L(ILd7/x;)I

    move-result p2

    :cond_ad
    add-int/2addr v8, p2

    invoke-virtual {v1, v8}, Ld7/x;->z(I)V

    invoke-static {v1, p1, v7, v2}, Lc6/a;->M(Ld7/x;IIZ)Z

    move-result p2

    if-nez p2, :cond_c7

    if-ne p1, v4, :cond_c1

    invoke-static {v1, v4, v7, v3}, Lc6/a;->M(Ld7/x;IIZ)Z

    move-result p2

    if-eqz p2, :cond_c1

    const/4 v2, 0x1

    goto :goto_c7

    :cond_c1
    const-string p2, "Failed to validate ID3 tag with majorVersion="

    invoke-static {p1, p2, v6}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    return-object v5

    :cond_c7
    :goto_c7
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result p2

    if-lt p2, v7, :cond_d9

    iget-object p2, p0, Lc6/a;->a:Lc6/a$a;

    invoke-static {p1, v1, v2, v7, p2}, Lc6/a;->x(ILd7/x;ZILc6/a$a;)Lcom/google/android/exoplayer2/metadata/id3/Id3Frame;

    move-result-object p2

    if-eqz p2, :cond_c7

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c7

    :cond_d9
    new-instance p1, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {p1, v0}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/ArrayList;)V

    return-object p1
.end method

###### Class c6.a.InterfaceC0052a (c6.a$a)
.class public interface abstract Lc6/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(IIIII)Z
.end method

###### Class c6.a.b (c6.a$b)
.class public final Lc6/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:Z

.field public final c:I


# direct methods
.method public constructor <init>(IIZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lc6/a$b;->a:I

    iput-boolean p3, p0, Lc6/a$b;->b:Z

    iput p2, p0, Lc6/a$b;->c:I

    return-void
.end method
