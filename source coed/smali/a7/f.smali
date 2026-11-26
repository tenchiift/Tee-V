###### Class a7.f (a7.f)
.class public final synthetic La7/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, La7/g$a;

    check-cast p2, La7/g$a;

    iget-object p1, p1, La7/g$a;->a:La7/g$b;

    iget p1, p1, La7/g$b;->b:I

    iget-object p2, p2, La7/g$a;->a:La7/g$b;

    iget p2, p2, La7/g$b;->b:I

    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method
