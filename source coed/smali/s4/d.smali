###### Class s4.d (s4.d)
.class public final Ls4/d;
.super Ljava/lang/Object;


# direct methods
.method public static a(I)Ljava/lang/String;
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

.method public static b(I[BI)I
    .registers 4

    invoke-static {p0, p1}, Ls4/d;->c(I[B)I

    move-result p0

    if-eqz p2, :cond_22

    const/4 v0, 0x3

    if-ne p2, v0, :cond_a

    goto :goto_22

    :cond_a
    :goto_a
    array-length p2, p1

    add-int/lit8 p2, p2, -0x1

    if-ge p0, p2, :cond_21

    rem-int/lit8 p2, p0, 0x2

    if-nez p2, :cond_1a

    add-int/lit8 p2, p0, 0x1

    aget-byte p2, p1, p2

    if-nez p2, :cond_1a

    return p0

    :cond_1a
    add-int/lit8 p0, p0, 0x1

    invoke-static {p0, p1}, Ls4/d;->c(I[B)I

    move-result p0

    goto :goto_a

    :cond_21
    array-length p0, p1

    :cond_22
    :goto_22
    return p0
.end method

.method public static c(I[B)I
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

.method public static e(ILb5/m;)Ls4/a;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result v0

    invoke-static {v0}, Ls4/d;->a(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    sub-int/2addr p0, v2

    new-array v3, p0, [B

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v3, p0}, Lb5/m;->c(I[BI)V

    invoke-static {v4, v3}, Ls4/d;->c(I[B)I

    move-result p1

    new-instance v5, Ljava/lang/String;

    const-string v6, "ISO-8859-1"

    invoke-direct {v5, v3, v4, p1, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, v3, v4

    const/4 v4, 0x2

    add-int/2addr p1, v4

    invoke-static {p1, v3, v0}, Ls4/d;->b(I[BI)I

    move-result v5

    new-instance v6, Ljava/lang/String;

    sub-int v7, v5, p1

    invoke-direct {v6, v3, p1, v7, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    if-eqz v0, :cond_33

    const/4 p1, 0x3

    if-ne v0, p1, :cond_32

    goto :goto_33

    :cond_32
    const/4 v2, 0x2

    :cond_33
    :goto_33
    add-int/2addr v2, v5

    invoke-static {v3, v2, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    new-instance p0, Ls4/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-object p0
.end method

.method public static f(ILb5/m;)Ls4/c;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    invoke-virtual {p1}, Lb5/m;->n()I

    move-result v0

    invoke-static {v0}, Ls4/d;->a(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    sub-int/2addr p0, v2

    new-array v3, p0, [B

    const/4 v4, 0x0

    invoke-virtual {p1, v4, v3, p0}, Lb5/m;->c(I[BI)V

    invoke-static {v4, v3}, Ls4/d;->c(I[B)I

    move-result p1

    new-instance v5, Ljava/lang/String;

    const-string v6, "ISO-8859-1"

    invoke-direct {v5, v3, v4, p1, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/2addr p1, v2

    invoke-static {p1, v3, v0}, Ls4/d;->b(I[BI)I

    move-result v4

    new-instance v5, Ljava/lang/String;

    sub-int v6, v4, p1

    invoke-direct {v5, v3, p1, v6, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    const/4 p1, 0x2

    const/4 v5, 0x3

    if-eqz v0, :cond_30

    if-ne v0, v5, :cond_2e

    goto :goto_30

    :cond_2e
    const/4 v6, 0x2

    goto :goto_31

    :cond_30
    :goto_30
    const/4 v6, 0x1

    :goto_31
    add-int/2addr v6, v4

    invoke-static {v6, v3, v0}, Ls4/d;->b(I[BI)I

    move-result v4

    new-instance v7, Ljava/lang/String;

    sub-int v8, v4, v6

    invoke-direct {v7, v3, v6, v8, v1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    if-eqz v0, :cond_43

    if-ne v0, v5, :cond_42

    goto :goto_43

    :cond_42
    const/4 v2, 0x2

    :cond_43
    :goto_43
    add-int/2addr v2, v4

    invoke-static {v3, v2, p0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    new-instance p0, Ls4/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-object p0
.end method


# virtual methods
.method public final d(I[B)Ljava/util/List;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lb5/m;

    move/from16 v2, p1

    move-object/from16 v3, p2

    invoke-direct {v1, v3, v2}, Lb5/m;-><init>([BI)V

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v2

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v3

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v4

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v8, 0x2

    const/16 v9, 0x49

    if-ne v2, v9, :cond_17f

    const/16 v10, 0x44

    if-ne v3, v10, :cond_17f

    const/16 v10, 0x33

    if-ne v4, v10, :cond_17f

    invoke-virtual {v1, v8}, Lb5/m;->x(I)V

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v2

    invoke-virtual {v1}, Lb5/m;->m()I

    move-result v3

    and-int/lit8 v4, v2, 0x2

    const/4 v10, 0x4

    if-eqz v4, :cond_46

    invoke-virtual {v1}, Lb5/m;->m()I

    move-result v4

    if-le v4, v10, :cond_45

    add-int/lit8 v11, v4, -0x4

    invoke-virtual {v1, v11}, Lb5/m;->x(I)V

    :cond_45
    sub-int/2addr v3, v4

    :cond_46
    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_4c

    add-int/lit8 v3, v3, -0xa

    :cond_4c
    :goto_4c
    if-lez v3, :cond_178

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v2

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v4

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v11

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v12

    invoke-virtual {v1}, Lb5/m;->m()I

    move-result v13

    if-gt v13, v7, :cond_66

    goto/16 :goto_178

    :cond_66
    invoke-virtual {v1, v8}, Lb5/m;->x(I)V

    const/16 v14, 0x54

    if-ne v2, v14, :cond_a9

    const/16 v15, 0x58

    if-ne v4, v15, :cond_a9

    if-ne v11, v15, :cond_a9

    if-ne v12, v15, :cond_a9

    :try_start_75
    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v2

    invoke-static {v2}, Ls4/d;->a(I)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v11, v13, -0x1

    new-array v12, v11, [B

    invoke-virtual {v1, v6, v12, v11}, Lb5/m;->c(I[BI)V

    invoke-static {v6, v12, v2}, Ls4/d;->b(I[BI)I

    move-result v11

    new-instance v14, Ljava/lang/String;

    invoke-direct {v14, v12, v6, v11, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    if-eqz v2, :cond_94

    if-ne v2, v5, :cond_92

    goto :goto_94

    :cond_92
    const/4 v14, 0x2

    goto :goto_95

    :cond_94
    :goto_94
    const/4 v14, 0x1

    :goto_95
    add-int/2addr v14, v11

    invoke-static {v14, v12, v2}, Ls4/d;->b(I[BI)I

    move-result v2

    new-instance v11, Ljava/lang/String;

    sub-int/2addr v2, v14

    invoke-direct {v11, v12, v14, v2, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    new-instance v2, Ls4/g;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x1

    goto/16 :goto_169

    :cond_a9
    const/16 v15, 0x50

    const/16 p1, 0x1

    if-ne v2, v15, :cond_d5

    const/16 v7, 0x52

    if-ne v4, v7, :cond_d5

    if-ne v11, v9, :cond_d5

    const/16 v7, 0x56

    if-ne v12, v7, :cond_d5

    new-array v2, v13, [B

    invoke-virtual {v1, v6, v2, v13}, Lb5/m;->c(I[BI)V

    invoke-static {v6, v2}, Ls4/d;->c(I[B)I

    move-result v4

    new-instance v7, Ljava/lang/String;

    const-string v11, "ISO-8859-1"

    invoke-direct {v7, v2, v6, v4, v11}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    invoke-static {v2, v4, v13}, Ljava/util/Arrays;->copyOfRange([BII)[B

    new-instance v2, Ls4/e;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    goto/16 :goto_169

    :cond_d5
    const/16 v7, 0x47

    if-ne v2, v7, :cond_ee

    const/16 v7, 0x45

    if-ne v4, v7, :cond_ee

    const/16 v7, 0x4f

    if-ne v11, v7, :cond_ee

    const/16 v7, 0x42

    if-ne v12, v7, :cond_ee

    invoke-static {v13, v1}, Ls4/d;->f(ILb5/m;)Ls4/c;

    move-result-object v2

    goto/16 :goto_169

    :catch_eb
    move-exception v0

    goto/16 :goto_172

    :cond_ee
    const/16 v7, 0x41

    if-ne v2, v7, :cond_ff

    if-ne v4, v15, :cond_ff

    if-ne v11, v9, :cond_ff

    const/16 v7, 0x43

    if-ne v12, v7, :cond_ff

    invoke-static {v13, v1}, Ls4/d;->e(ILb5/m;)Ls4/a;

    move-result-object v2
    :try_end_fe
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_75 .. :try_end_fe} :catch_eb

    goto :goto_169

    :cond_ff
    const-string v7, "%c%c%c%c"

    if-ne v2, v14, :cond_140

    :try_start_103
    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-array v15, v10, [Ljava/lang/Object;

    aput-object v2, v15, v6

    aput-object v4, v15, p1

    aput-object v11, v15, v8

    aput-object v12, v15, v5

    invoke-static {v14, v7, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    invoke-virtual {v1}, Lb5/m;->n()I

    move-result v2

    invoke-static {v2}, Ls4/d;->a(I)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v7, v13, -0x1

    new-array v11, v7, [B

    invoke-virtual {v1, v6, v11, v7}, Lb5/m;->c(I[BI)V

    invoke-static {v6, v11, v2}, Ls4/d;->b(I[BI)I

    move-result v2

    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v11, v6, v2, v4}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    new-instance v2, Ls4/f;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    goto :goto_169

    :cond_140
    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-array v15, v10, [Ljava/lang/Object;

    aput-object v2, v15, v6

    aput-object v4, v15, p1

    aput-object v11, v15, v8

    aput-object v12, v15, v5

    invoke-static {v14, v7, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v2, v13, [B

    invoke-virtual {v1, v6, v2, v13}, Lb5/m;->c(I[BI)V

    new-instance v2, Ls4/b;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    :goto_169
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_16c
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_103 .. :try_end_16c} :catch_eb

    add-int/lit8 v13, v13, 0xa

    sub-int/2addr v3, v13

    const/4 v7, 0x1

    goto/16 :goto_4c

    :goto_172
    new-instance v1, Lc4/b0;

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_178
    :goto_178
    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0

    :cond_17f
    const/16 p1, 0x1

    new-instance v0, Lc4/b0;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v2, v5, v6

    aput-object v3, v5, p1

    aput-object v4, v5, v8

    const-string v2, "Unexpected ID3 file identifier, expected \"ID3\", actual \"%c%c%c\"."

    invoke-static {v1, v2, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
