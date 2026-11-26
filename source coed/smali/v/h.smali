###### Class v.h (v.h)
.class public final Lv/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public synthetic a:Z

.field public synthetic b:[I

.field public synthetic c:[Ljava/lang/Object;

.field public synthetic d:I


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lv/h;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x4

    const/4 v0, 0x4

    :goto_5
    const/16 v1, 0x20

    const/16 v2, 0x28

    if-ge v0, v1, :cond_16

    const/4 v1, 0x1

    shl-int/2addr v1, v0

    add-int/lit8 v1, v1, -0xc

    if-gt v2, v1, :cond_13

    move v2, v1

    goto :goto_16

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_16
    :goto_16
    div-int/2addr v2, p1

    new-array p1, v2, [I

    iput-object p1, p0, Lv/h;->b:[I

    new-array p1, v2, [Ljava/lang/Object;

    iput-object p1, p0, Lv/h;->c:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(ILjava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    iget v0, p0, Lv/h;->d:I

    if-eqz v0, :cond_10

    iget-object v1, p0, Lv/h;->b:[I

    add-int/lit8 v2, v0, -0x1

    aget v1, v1, v2

    if-gt p1, v1, :cond_10

    invoke-virtual {p0, p1, p2}, Lv/h;->e(ILjava/lang/Object;)V

    return-void

    :cond_10
    iget-boolean v1, p0, Lv/h;->a:Z

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lv/h;->b:[I

    array-length v1, v1

    if-lt v0, v1, :cond_1c

    invoke-static {p0}, Lv/i;->a(Lv/h;)V

    :cond_1c
    iget v0, p0, Lv/h;->d:I

    iget-object v1, p0, Lv/h;->b:[I

    array-length v1, v1

    const/4 v2, 0x1

    if-lt v0, v1, :cond_4a

    add-int/lit8 v1, v0, 0x1

    const/4 v3, 0x4

    mul-int/lit8 v1, v1, 0x4

    const/4 v4, 0x4

    :goto_2a
    const/16 v5, 0x20

    if-ge v4, v5, :cond_39

    shl-int v5, v2, v4

    add-int/lit8 v5, v5, -0xc

    if-gt v1, v5, :cond_36

    move v1, v5

    goto :goto_39

    :cond_36
    add-int/lit8 v4, v4, 0x1

    goto :goto_2a

    :cond_39
    :goto_39
    div-int/2addr v1, v3

    iget-object v3, p0, Lv/h;->b:[I

    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    iput-object v3, p0, Lv/h;->b:[I

    iget-object v3, p0, Lv/h;->c:[Ljava/lang/Object;

    invoke-static {v3, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lv/h;->c:[Ljava/lang/Object;

    :cond_4a
    iget-object v1, p0, Lv/h;->b:[I

    aput p1, v1, v0

    iget-object p1, p0, Lv/h;->c:[Ljava/lang/Object;

    aput-object p2, p1, v0

    add-int/2addr v0, v2

    iput v0, p0, Lv/h;->d:I

    return-void
.end method

.method public final b()Lv/h;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lv/h<",
            "TE;>;"
        }
    .end annotation

    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/h;

    iget-object v1, p0, Lv/h;->b:[I

    invoke-virtual {v1}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    iput-object v1, v0, Lv/h;->b:[I

    iget-object v1, p0, Lv/h;->c:[Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    iput-object v1, v0, Lv/h;->c:[Ljava/lang/Object;

    return-object v0
.end method

.method public final c(I)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget-object v0, p0, Lv/h;->b:[I

    iget v1, p0, Lv/h;->d:I

    invoke-static {v0, v1, p1}, Lw/a;->a([III)I

    move-result p1

    if-ltz p1, :cond_14

    iget-object v0, p0, Lv/h;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    sget-object v0, Lv/i;->a:Ljava/lang/Object;

    if-ne p1, v0, :cond_13

    goto :goto_14

    :cond_13
    return-object p1

    :cond_14
    :goto_14
    const/4 p1, 0x0

    return-object p1
.end method

.method public final bridge synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lv/h;->b()Lv/h;

    move-result-object v0

    return-object v0
.end method

.method public final d(I)I
    .registers 3

    iget-boolean v0, p0, Lv/h;->a:Z

    if-eqz v0, :cond_7

    invoke-static {p0}, Lv/i;->a(Lv/h;)V

    :cond_7
    iget-object v0, p0, Lv/h;->b:[I

    aget p1, v0, p1

    return p1
.end method

.method public final e(ILjava/lang/Object;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    iget-object v0, p0, Lv/h;->b:[I

    iget v1, p0, Lv/h;->d:I

    invoke-static {v0, v1, p1}, Lw/a;->a([III)I

    move-result v0

    if-ltz v0, :cond_f

    iget-object p1, p0, Lv/h;->c:[Ljava/lang/Object;

    aput-object p2, p1, v0

    return-void

    :cond_f
    not-int v0, v0

    iget v1, p0, Lv/h;->d:I

    if-ge v0, v1, :cond_23

    iget-object v2, p0, Lv/h;->c:[Ljava/lang/Object;

    aget-object v3, v2, v0

    sget-object v4, Lv/i;->a:Ljava/lang/Object;

    if-ne v3, v4, :cond_23

    iget-object v1, p0, Lv/h;->b:[I

    aput p1, v1, v0

    aput-object p2, v2, v0

    return-void

    :cond_23
    iget-boolean v2, p0, Lv/h;->a:Z

    if-eqz v2, :cond_38

    iget-object v2, p0, Lv/h;->b:[I

    array-length v2, v2

    if-lt v1, v2, :cond_38

    invoke-static {p0}, Lv/i;->a(Lv/h;)V

    iget-object v0, p0, Lv/h;->b:[I

    iget v1, p0, Lv/h;->d:I

    invoke-static {v0, v1, p1}, Lw/a;->a([III)I

    move-result v0

    not-int v0, v0

    :cond_38
    iget v1, p0, Lv/h;->d:I

    iget-object v2, p0, Lv/h;->b:[I

    array-length v2, v2

    const/4 v3, 0x1

    if-lt v1, v2, :cond_65

    add-int/2addr v1, v3

    const/4 v2, 0x4

    mul-int/lit8 v1, v1, 0x4

    const/4 v4, 0x4

    :goto_45
    const/16 v5, 0x20

    if-ge v4, v5, :cond_54

    shl-int v5, v3, v4

    add-int/lit8 v5, v5, -0xc

    if-gt v1, v5, :cond_51

    move v1, v5

    goto :goto_54

    :cond_51
    add-int/lit8 v4, v4, 0x1

    goto :goto_45

    :cond_54
    :goto_54
    div-int/2addr v1, v2

    iget-object v2, p0, Lv/h;->b:[I

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    iput-object v2, p0, Lv/h;->b:[I

    iget-object v2, p0, Lv/h;->c:[Ljava/lang/Object;

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p0, Lv/h;->c:[Ljava/lang/Object;

    :cond_65
    iget v1, p0, Lv/h;->d:I

    sub-int v2, v1, v0

    if-eqz v2, :cond_79

    iget-object v2, p0, Lv/h;->b:[I

    add-int/lit8 v4, v0, 0x1

    invoke-static {v4, v0, v1, v2, v2}, La8/d;->a(III[I[I)V

    iget-object v1, p0, Lv/h;->c:[Ljava/lang/Object;

    iget v2, p0, Lv/h;->d:I

    invoke-static {v4, v0, v2, v1, v1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_79
    iget-object v1, p0, Lv/h;->b:[I

    aput p1, v1, v0

    iget-object p1, p0, Lv/h;->c:[Ljava/lang/Object;

    aput-object p2, p1, v0

    iget p1, p0, Lv/h;->d:I

    add-int/2addr p1, v3

    iput p1, p0, Lv/h;->d:I

    return-void
.end method

.method public final f()I
    .registers 2

    iget-boolean v0, p0, Lv/h;->a:Z

    if-eqz v0, :cond_7

    invoke-static {p0}, Lv/i;->a(Lv/h;)V

    :cond_7
    iget v0, p0, Lv/h;->d:I

    return v0
.end method

.method public final g(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget-boolean v0, p0, Lv/h;->a:Z

    if-eqz v0, :cond_7

    invoke-static {p0}, Lv/i;->a(Lv/h;)V

    :cond_7
    iget-object v0, p0, Lv/h;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Lv/h;->f()I

    move-result v0

    if-gtz v0, :cond_9

    const-string v0, "{}"

    return-object v0

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    iget v1, p0, Lv/h;->d:I

    mul-int/lit8 v1, v1, 0x1c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lv/h;->d:I

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v1, :cond_41

    if-lez v2, :cond_23

    const-string v3, ", "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_23
    invoke-virtual {p0, v2}, Lv/h;->d(I)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0x3d

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Lv/h;->g(I)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, p0, :cond_39

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_3e

    :cond_39
    const-string v3, "(this Map)"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_41
    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
