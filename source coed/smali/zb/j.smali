###### Class zb.j (zb.j)
.class public final Lzb/j;
.super Lzb/h;


# virtual methods
.method public final a()I
    .registers 2

    iget-object v0, p0, Lzb/h;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public final b(Lzb/a;)V
    .registers 7

    iget-object v0, p0, Lzb/h;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    add-int/lit8 v3, v2, 0x2

    if-ge v3, v1, :cond_1c

    add-int/lit8 v3, v2, 0x3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/16 v4, 0xa

    invoke-virtual {p1, v2, v4}, Lzb/a;->a(II)V

    move v2, v3

    goto :goto_7

    :cond_1c
    if-ge v2, v1, :cond_40

    sub-int/2addr v1, v2

    const/4 v4, 0x1

    if-ne v1, v4, :cond_31

    add-int/lit8 v1, v2, 0x1

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Lzb/a;->a(II)V

    return-void

    :cond_31
    const/4 v4, 0x2

    if-ne v1, v4, :cond_40

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x7

    invoke-virtual {p1, v0, v1}, Lzb/a;->a(II)V

    :cond_40
    return-void
.end method
