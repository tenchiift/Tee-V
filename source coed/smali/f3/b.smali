###### Class f3.b (f3.b)
.class public final Lf3/b;
.super Ljava/lang/Object;

# interfaces
.implements Lf3/d;


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Landroid/net/Uri;

    invoke-static {p1}, Lm3/j;->d(Landroid/net/Uri;)Z

    move-result p2

    if-nez p2, :cond_52

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p2

    const-string v0, "file"

    if-eqz p2, :cond_16

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_52

    :cond_16
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1e

    const-string p2, ""

    :cond_1e
    const/16 v1, 0x2f

    invoke-static {p2, v1}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result p2

    if-eqz p2, :cond_52

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_52

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_48

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_52

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p2

    :cond_48
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p2

    :cond_52
    const/4 p1, 0x0

    return-object p1
.end method
