###### Class a1.j (a1.j)
.class public final La1/j;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(La1/n;Lb1/b;Ljava/util/List;Led/e;Lpc/a;I)La1/r;
    .registers 14

    and-int/lit8 v0, p5, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_c

    sget-object p2, Ldc/u;->a:Ldc/u;

    :cond_c
    if-nez p1, :cond_13

    new-instance p1, Lb1/a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    :cond_13
    move-object v6, p1

    new-instance p1, La1/e;

    invoke-direct {p1, p2, v1}, La1/e;-><init>(Ljava/util/List;Lgc/d;)V

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    new-instance v2, La1/r;

    move-object v4, p0

    move-object v7, p3

    move-object v3, p4

    invoke-direct/range {v2 .. v7}, La1/r;-><init>(Lpc/a;La1/n;Ljava/util/List;La1/b;Led/e;)V

    return-object v2
.end method
