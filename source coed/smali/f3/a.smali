###### Class f3.a (f3.a)
.class public final Lf3/a;
.super Ljava/lang/Object;

# interfaces
.implements Lf3/d;


# virtual methods
.method public final a(Ljava/lang/Object;Lh3/l;)Ljava/lang/Object;
    .registers 3

    check-cast p1, [B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    return-object p1
.end method
