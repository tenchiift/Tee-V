###### Class d7.z (d7.z)
.class public final synthetic Ld7/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ld7/a0$a;

    check-cast p2, Ld7/a0$a;

    iget p1, p1, Ld7/a0$a;->c:F

    iget p2, p2, Ld7/a0$a;->c:F

    invoke-static {p1, p2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    return p1
.end method
