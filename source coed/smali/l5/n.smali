###### Class l5.n (l5.n)
.class public final Ll5/n;
.super Ljava/lang/Object;


# direct methods
.method public static a(Ll5/i;Z)Lcom/google/android/exoplayer2/metadata/Metadata;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    move-object p1, v0

    goto :goto_7

    :cond_5
    sget-object p1, Lc6/a;->b:Landroidx/appcompat/widget/z;

    :goto_7
    new-instance v1, Ld7/x;

    const/16 v2, 0xa

    invoke-direct {v1, v2}, Ld7/x;-><init>(I)V

    const/4 v3, 0x0

    move-object v4, v0

    const/4 v5, 0x0

    :goto_11
    :try_start_11
    iget-object v6, v1, Ld7/x;->a:[B

    invoke-interface {p0, v3, v6, v2}, Ll5/i;->f(I[BI)V
    :try_end_16
    .catch Ljava/io/EOFException; {:try_start_11 .. :try_end_16} :catch_48

    invoke-virtual {v1, v3}, Ld7/x;->A(I)V

    invoke-virtual {v1}, Ld7/x;->s()I

    move-result v6

    const v7, 0x494433

    if-eq v6, v7, :cond_23

    goto :goto_49

    :cond_23
    const/4 v6, 0x3

    invoke-virtual {v1, v6}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->p()I

    move-result v6

    add-int/lit8 v7, v6, 0xa

    if-nez v4, :cond_43

    new-array v4, v7, [B

    iget-object v8, v1, Ld7/x;->a:[B

    invoke-static {v8, v3, v4, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-interface {p0, v2, v4, v6}, Ll5/i;->f(I[BI)V

    new-instance v6, Lc6/a;

    invoke-direct {v6, p1}, Lc6/a;-><init>(Lc6/a$a;)V

    invoke-virtual {v6, v7, v4}, Lc6/a;->s(I[B)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object v4

    goto :goto_46

    :cond_43
    invoke-interface {p0, v6}, Ll5/i;->k(I)V

    :goto_46
    add-int/2addr v5, v7

    goto :goto_11

    :catch_48
    nop

    :goto_49
    invoke-interface {p0}, Ll5/i;->d()V

    invoke-interface {p0, v5}, Ll5/i;->k(I)V

    if-eqz v4, :cond_58

    iget-object p0, v4, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    array-length p0, p0

    if-nez p0, :cond_57

    goto :goto_58

    :cond_57
    return-object v4

    :cond_58
    :goto_58
    return-object v0
.end method

.method public static b(Ld7/x;)Ll5/p$a;
    .registers 12

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ld7/x;->B(I)V

    invoke-virtual {p0}, Ld7/x;->s()I

    move-result v0

    iget v1, p0, Ld7/x;->b:I

    int-to-long v1, v1

    int-to-long v3, v0

    add-long/2addr v1, v3

    div-int/lit8 v0, v0, 0x12

    new-array v3, v0, [J

    new-array v4, v0, [J

    const/4 v5, 0x0

    :goto_14
    if-ge v5, v0, :cond_38

    invoke-virtual {p0}, Ld7/x;->k()J

    move-result-wide v6

    const-wide/16 v8, -0x1

    cmp-long v10, v6, v8

    if-nez v10, :cond_29

    invoke-static {v3, v5}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v3

    invoke-static {v4, v5}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    goto :goto_38

    :cond_29
    aput-wide v6, v3, v5

    invoke-virtual {p0}, Ld7/x;->k()J

    move-result-wide v6

    aput-wide v6, v4, v5

    const/4 v6, 0x2

    invoke-virtual {p0, v6}, Ld7/x;->B(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_38
    :goto_38
    iget v0, p0, Ld7/x;->b:I

    int-to-long v5, v0

    sub-long/2addr v1, v5

    long-to-int v0, v1

    invoke-virtual {p0, v0}, Ld7/x;->B(I)V

    new-instance p0, Ll5/p$a;

    invoke-direct {p0, v3, v4}, Ll5/p$a;-><init>([J[J)V

    return-object p0
.end method
