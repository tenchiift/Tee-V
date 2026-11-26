###### Class oe.k (oe.k)
.class public final Loe/k;
.super Loe/h;


# virtual methods
.method public final getCause()Ljava/lang/Throwable;
    .registers 2

    invoke-super {p0}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    check-cast v0, Ljava/nio/charset/CharacterCodingException;

    return-object v0
.end method
