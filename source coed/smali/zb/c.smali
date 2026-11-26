###### Class zb.c (zb.c)
.class public final Lzb/c;
.super Lzb/h;


# direct methods
.method public static c(C)I
    .registers 5

    const/16 v0, 0x3a

    const/16 v1, 0x30

    if-gt v1, p0, :cond_a

    if-ge p0, v0, :cond_a

    sub-int/2addr p0, v1

    return p0

    :cond_a
    const/16 v1, 0x41

    if-gt v1, p0, :cond_15

    const/16 v1, 0x5b

    if-ge p0, v1, :cond_15

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_15
    const/16 v1, 0x20

    const/16 v2, 0x24

    if-ne p0, v1, :cond_1c

    return v2

    :cond_1c
    const/16 v1, 0x25

    if-ne p0, v2, :cond_21

    return v1

    :cond_21
    if-ne p0, v1, :cond_26

    const/16 p0, 0x26

    return p0

    :cond_26
    const/16 v1, 0x2a

    if-ne p0, v1, :cond_2d

    const/16 p0, 0x27

    return p0

    :cond_2d
    const/16 v2, 0x2b

    if-ne p0, v2, :cond_34

    const/16 p0, 0x28

    return p0

    :cond_34
    const/16 v3, 0x2d

    if-ne p0, v3, :cond_3b

    const/16 p0, 0x29

    return p0

    :cond_3b
    const/16 v3, 0x2e

    if-ne p0, v3, :cond_40

    return v1

    :cond_40
    const/16 v1, 0x2f

    if-ne p0, v1, :cond_45

    return v2

    :cond_45
    if-ne p0, v0, :cond_4a

    const/16 p0, 0x2c

    return p0

    :cond_4a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Illegal character: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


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
    add-int/lit8 v3, v2, 0x1

    if-ge v3, v1, :cond_26

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lzb/c;->c(C)I

    move-result v4

    mul-int/lit8 v4, v4, 0x2d

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Lzb/c;->c(C)I

    move-result v3

    add-int/2addr v3, v4

    const/16 v4, 0xb

    invoke-virtual {p1, v3, v4}, Lzb/a;->a(II)V

    add-int/lit8 v2, v2, 0x2

    goto :goto_7

    :cond_26
    if-ge v2, v1, :cond_34

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Lzb/c;->c(C)I

    move-result v0

    const/4 v1, 0x6

    invoke-virtual {p1, v0, v1}, Lzb/a;->a(II)V

    :cond_34
    return-void
.end method
