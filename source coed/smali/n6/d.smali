###### Class n6.d (n6.d)
.class public final synthetic Ln6/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ln6/e$a;

    check-cast p2, Ln6/e$a;

    iget-object p1, p1, Ln6/e$a;->a:Ln6/c;

    iget p1, p1, Ln6/c;->c:I

    iget-object p2, p2, Ln6/e$a;->a:Ln6/c;

    iget p2, p2, Ln6/c;->c:I

    invoke-static {p1, p2}, Ln6/e;->b(II)I

    move-result p1

    return p1
.end method
