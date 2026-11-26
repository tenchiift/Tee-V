###### Class yd.c (yd.c)
.class public abstract Lyd/c;
.super Ljava/io/IOException;

###### Class yd.c.a (yd.c$a)
.class public final Lyd/c$a;
.super Lyd/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

###### Class yd.c.b (yd.c$b)
.class public final Lyd/c$b;
.super Lyd/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public constructor <init>(Lce/a;Lce/a;)V
    .registers 5

    iget p1, p1, Lce/a;->a:I

    iget p2, p2, Lce/a;->a:I

    const-string v0, "The response\'s ID doesn\'t matches the request ID. Request: "

    const-string v1, ". Response: "

    invoke-static {p1, v0, p2, v1}, Landroidx/appcompat/widget/p;->a(ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    return-void
.end method

###### Class yd.c.C0397c (yd.c$c)
.class public final Lyd/c$c;
.super Lyd/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

###### Class yd.c.d (yd.c$d)
.class public final Lyd/c$d;
.super Lyd/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation
