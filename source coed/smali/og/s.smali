###### Class og.s (og.s)
.class public final synthetic Log/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    check-cast p1, Lng/e;

    check-cast p2, Lng/h;

    check-cast p3, Ljava/lang/String;

    const-wide v0, 0x5c2300000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    if-eqz p2, :cond_79

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v0

    invoke-virtual {p2}, Lng/h;->v()J

    move-result-wide v2

    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    cmp-long p2, v0, v4

    if-gtz p2, :cond_79

    cmp-long p2, v4, v2

    if-gtz p2, :cond_79

    if-eqz p3, :cond_79

    const-wide v0, 0x5c3000000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p3, p2, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    if-nez p2, :cond_4c

    const-wide v1, 0x5c3a00000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_79

    :cond_4c
    const/16 p1, 0x2f

    invoke-static {p1, p3, p3}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3, p3}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x3f

    invoke-static {p1, v0}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p3, p3}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/16 v0, 0x2d

    invoke-static {v0, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2e

    invoke-static {p1, v0}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    const-string v0, "/timeshift_abs-"

    const-string v1, ".m3u8?"

    invoke-static {p2, v0, p1, v1, p3}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_79
    return-object p3
.end method
