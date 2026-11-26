###### Class f3.c (f3.c)
.class public final Lf3/c;
.super Ljava/lang/Object;

# interfaces
.implements Lf3/d;


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lokhttp3/HttpUrl;

    invoke-virtual {p1}, Lokhttp3/HttpUrl;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
