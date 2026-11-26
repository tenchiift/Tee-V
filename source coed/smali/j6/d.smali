###### Class j6.d (j6.d)
.class public final Lj6/d;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lk6/j;Ljava/lang/String;Lk6/i;I)Lc7/l;
    .registers 15

    sget-object v4, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iget-object v0, p2, Lk6/i;->c:Ljava/lang/String;

    invoke-static {p1, v0}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-wide v5, p2, Lk6/i;->a:J

    iget-wide v7, p2, Lk6/i;->b:J

    invoke-virtual {p0}, Lk6/j;->g()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_14

    :goto_12
    move-object v9, p1

    goto :goto_2a

    :cond_14
    iget-object p0, p0, Lk6/j;->b:Lq9/r;

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lk6/b;

    iget-object p0, p0, Lk6/b;->a:Ljava/lang/String;

    iget-object p1, p2, Lk6/i;->c:Ljava/lang/String;

    invoke-static {p0, p1}, Ld7/h0;->d(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_12

    :goto_2a
    const-string p0, "The uri must be set."

    invoke-static {v1, p0}, Ld7/a;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lc7/l;

    const/4 v2, 0x1

    const/4 v3, 0x0

    move v10, p3

    invoke-direct/range {v0 .. v10}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    return-object v0
.end method
