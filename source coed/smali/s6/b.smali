###### Class s6.b (s6.b)
.class public final synthetic Ls6/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ls6/c$a;

    check-cast p2, Ls6/c$a;

    iget p2, p2, Ls6/c$a;->b:I

    iget p1, p1, Ls6/c$a;->b:I

    invoke-static {p2, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method
