###### Class hh.h (hh.h)
.class public final Lhh/h;
.super Ljava/lang/Object;

# interfaces
.implements Ld3/i;


# virtual methods
.method public final a(Ld3/k;Lgc/d;)Ljava/lang/Object;
    .registers 8

    iget-object v0, p1, Ld3/k;->d:Lh3/g;

    iget-object v1, v0, Lh3/g;->b:Ljava/lang/Object;

    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_28

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    const-string v3, "file://"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_28

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    const-string v3, "/imgepg/"

    invoke-static {v2, v3, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_28

    new-instance v2, Lah/d0;

    const/4 v3, 0x2

    invoke-direct {v2, v1, v3}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    :cond_28
    check-cast p2, Lic/c;

    invoke-virtual {p1, v0, p2}, Ld3/k;->c(Lh3/g;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
