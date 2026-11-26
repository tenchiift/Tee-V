###### Class a5.o (a5.o)
.class public final La5/o;
.super La5/n;


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(ILjava/util/Map;)V
    .registers 3

    const-string p2, "Response code: "

    invoke-static {p1, p2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput p1, p0, La5/o;->a:I

    return-void
.end method
