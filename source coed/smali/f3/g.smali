###### Class f3.g (f3.g)
.class public final Lf3/g;
.super Ljava/lang/Object;

# interfaces
.implements Lf3/d;


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method
