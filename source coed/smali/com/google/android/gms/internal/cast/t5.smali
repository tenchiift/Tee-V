###### Class com.google.android.gms.internal.cast.t5 (com.google.android.gms.internal.cast.t5)
.class public Lcom/google/android/gms/internal/cast/t5;
.super Lcom/google/android/gms/internal/cast/u5;


# instance fields
.field public final c:[B


# direct methods
.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Lcom/google/android/gms/internal/cast/u5;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    return-void
.end method


# virtual methods
.method public final A()Z
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v0

    sget-object v1, Lcom/google/android/gms/internal/cast/r8;->a:Lcom/google/android/gms/internal/cast/c1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    invoke-static {v0, v1}, Lcom/google/android/gms/internal/cast/c1;->a(I[B)Z

    move-result v0

    return v0
.end method

.method public a(I)B
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    aget-byte p1, v0, p1

    return p1
.end method

.method public b(I)B
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    aget-byte p1, v0, p1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    if-ne p1, p0, :cond_3

    goto :goto_52

    :cond_3
    instance-of v0, p1, Lcom/google/android/gms/internal/cast/u5;

    const/4 v1, 0x0

    if-nez v0, :cond_9

    goto :goto_4c

    :cond_9
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v0

    move-object v2, p1

    check-cast v2, Lcom/google/android/gms/internal/cast/u5;

    invoke-virtual {v2}, Lcom/google/android/gms/internal/cast/u5;->u()I

    move-result v2

    if-eq v0, v2, :cond_17

    goto :goto_4c

    :cond_17
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v0

    if-nez v0, :cond_1e

    goto :goto_52

    :cond_1e
    instance-of v0, p1, Lcom/google/android/gms/internal/cast/t5;

    if-eqz v0, :cond_99

    check-cast p1, Lcom/google/android/gms/internal/cast/t5;

    iget v0, p0, Lcom/google/android/gms/internal/cast/u5;->a:I

    iget v2, p1, Lcom/google/android/gms/internal/cast/u5;->a:I

    if-eqz v0, :cond_2e

    if-eqz v2, :cond_2e

    if-ne v0, v2, :cond_4c

    :cond_2e
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v0

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v2

    if-gt v0, v2, :cond_79

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v2

    if-gt v0, v2, :cond_54

    iget-object p1, p1, Lcom/google/android/gms/internal/cast/t5;->c:[B

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_42
    if-ge v2, v0, :cond_52

    iget-object v4, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    aget-byte v4, v4, v2

    aget-byte v5, p1, v3

    if-eq v4, v5, :cond_4d

    :cond_4c
    :goto_4c
    return v1

    :cond_4d
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_42

    :cond_52
    :goto_52
    const/4 p1, 0x1

    return p1

    :cond_54
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x3b

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Ran off end of other: 0, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_79
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x28

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "Length too large: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_99
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public u()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    array-length v0, v0

    return v0
.end method

.method public final v(II)I
    .registers 5

    sget-object v0, Lcom/google/android/gms/internal/cast/p6;->a:Ljava/nio/charset/Charset;

    const/4 v0, 0x0

    :goto_3
    if-ge v0, p2, :cond_f

    mul-int/lit8 p1, p1, 0x1f

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    aget-byte v1, v1, v0

    add-int/2addr p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_f
    return p1
.end method

.method public final x()Lcom/google/android/gms/internal/cast/t5;
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v0

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/u5;->B(I)V

    new-instance v0, Lcom/google/android/gms/internal/cast/r5;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    invoke-direct {v0, v1}, Lcom/google/android/gms/internal/cast/r5;-><init>([B)V

    return-object v0
.end method

.method public final y(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v2

    iget-object v3, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    invoke-direct {v0, v3, v1, v2, p1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0
.end method

.method public final z(Lcom/google/android/gms/internal/cast/x5;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/t5;->u()I

    move-result v0

    check-cast p1, Lcom/google/android/gms/internal/cast/v5;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/t5;->c:[B

    invoke-virtual {p1, v0, v1}, Lcom/google/android/gms/internal/cast/v5;->h(I[B)V

    return-void
.end method
