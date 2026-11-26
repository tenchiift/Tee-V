###### Class c7.s (c7.s)
.class public final Lc7/s;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/w;


# virtual methods
.method public final a(Lc7/w$a;Lc7/w$c;)Lc7/w$b;
    .registers 5

    iget-object p2, p2, Lc7/w$c;->a:Ljava/io/IOException;

    instance-of v0, p2, Lc7/u$c;

    if-nez v0, :cond_7

    goto :goto_43

    :cond_7
    check-cast p2, Lc7/u$c;

    iget p2, p2, Lc7/u$c;->b:I

    const/16 v0, 0x193

    if-eq p2, v0, :cond_23

    const/16 v0, 0x194

    if-eq p2, v0, :cond_23

    const/16 v0, 0x19a

    if-eq p2, v0, :cond_23

    const/16 v0, 0x1a0

    if-eq p2, v0, :cond_23

    const/16 v0, 0x1f4

    if-eq p2, v0, :cond_23

    const/16 v0, 0x1f7

    if-ne p2, v0, :cond_43

    :cond_23
    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lc7/w$a;->a(I)Z

    move-result v0

    if-eqz v0, :cond_33

    new-instance p1, Lc7/w$b;

    const-wide/32 v0, 0x493e0

    invoke-direct {p1, p2, v0, v1}, Lc7/w$b;-><init>(IJ)V

    return-object p1

    :cond_33
    const/4 p2, 0x2

    invoke-virtual {p1, p2}, Lc7/w$a;->a(I)Z

    move-result p1

    if-eqz p1, :cond_43

    new-instance p1, Lc7/w$b;

    const-wide/32 v0, 0xea60

    invoke-direct {p1, p2, v0, v1}, Lc7/w$b;-><init>(IJ)V

    return-object p1

    :cond_43
    :goto_43
    const/4 p1, 0x0

    return-object p1
.end method

.method public final b(I)I
    .registers 3

    const/4 v0, 0x7

    if-ne p1, v0, :cond_5

    const/4 p1, 0x6

    return p1

    :cond_5
    const/4 p1, 0x3

    return p1
.end method

.method public final c(Lc7/w$c;)J
    .registers 4

    iget-object v0, p1, Lc7/w$c;->a:Ljava/io/IOException;

    instance-of v1, v0, Lc5/c1;

    if-nez v1, :cond_21

    instance-of v1, v0, Ljava/io/FileNotFoundException;

    if-nez v1, :cond_21

    instance-of v1, v0, Lc7/u$a;

    if-nez v1, :cond_21

    instance-of v0, v0, Lc7/x$g;

    if-eqz v0, :cond_13

    goto :goto_21

    :cond_13
    iget p1, p1, Lc7/w$c;->b:I

    add-int/lit8 p1, p1, -0x1

    mul-int/lit16 p1, p1, 0x3e8

    const/16 v0, 0x1388

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-long v0, p1

    return-wide v0

    :cond_21
    :goto_21
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method
