###### Class jg.z1 (jg.z1)
.class public final Ljg/z1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget v0, p1, Lfg/c;->j:I

    mul-int/lit16 v0, v0, 0x2710

    iget v1, p1, Lfg/c;->k:I

    mul-int/lit8 v1, v1, 0x64

    add-int/2addr v1, v0

    iget p1, p1, Lfg/c;->m:I

    add-int/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Ljh/j;

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    iget v0, p2, Lfg/c;->j:I

    mul-int/lit16 v0, v0, 0x2710

    iget v1, p2, Lfg/c;->k:I

    mul-int/lit8 v1, v1, 0x64

    add-int/2addr v1, v0

    iget p2, p2, Lfg/c;->m:I

    add-int/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method
