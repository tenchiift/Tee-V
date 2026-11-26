###### Class y2.j (y2.j)
.class public final Ly2/j;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "coil.RealImageLoader$executeMain$result$1"
    f = "RealImageLoader.kt"
    l = {
        0xc4
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Lh3/g;

.field public final synthetic c:Ly2/f;

.field public final synthetic d:Li3/g;

.field public final synthetic e:Ly2/c;

.field public final synthetic f:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Lh3/g;Ly2/f;Li3/g;Ly2/c;Landroid/graphics/Bitmap;Lgc/d;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lh3/g;",
            "Ly2/f;",
            "Li3/g;",
            "Ly2/c;",
            "Landroid/graphics/Bitmap;",
            "Lgc/d<",
            "-",
            "Ly2/j;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ly2/j;->b:Lh3/g;

    iput-object p2, p0, Ly2/j;->c:Ly2/f;

    iput-object p3, p0, Ly2/j;->d:Li3/g;

    iput-object p4, p0, Ly2/j;->e:Ly2/c;

    iput-object p5, p0, Ly2/j;->f:Landroid/graphics/Bitmap;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, Ly2/j;

    iget-object v4, p0, Ly2/j;->e:Ly2/c;

    iget-object v5, p0, Ly2/j;->f:Landroid/graphics/Bitmap;

    iget-object v1, p0, Ly2/j;->b:Lh3/g;

    iget-object v2, p0, Ly2/j;->c:Ly2/f;

    iget-object v3, p0, Ly2/j;->d:Li3/g;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Ly2/j;-><init>(Lh3/g;Ly2/f;Li3/g;Ly2/c;Landroid/graphics/Bitmap;Lgc/d;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ly2/j;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ly2/j;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ly2/j;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Ly2/j;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    if-ne v0, v1, :cond_b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance v2, Ld3/k;

    iget-object p1, p0, Ly2/j;->c:Ly2/f;

    iget-object v4, p1, Ly2/f;->j:Ljava/util/ArrayList;

    iget-object p1, p0, Ly2/j;->f:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_22

    const/4 v9, 0x1

    goto :goto_24

    :cond_22
    const/4 p1, 0x0

    const/4 v9, 0x0

    :goto_24
    iget-object v3, p0, Ly2/j;->b:Lh3/g;

    const/4 v5, 0x0

    iget-object v7, p0, Ly2/j;->d:Li3/g;

    iget-object v8, p0, Ly2/j;->e:Ly2/c;

    move-object v6, v3

    invoke-direct/range {v2 .. v9}, Ld3/k;-><init>(Lh3/g;Ljava/util/List;ILh3/g;Li3/g;Ly2/c;Z)V

    iput v1, p0, Ly2/j;->a:I

    invoke-virtual {v2, v3, p0}, Ld3/k;->c(Lh3/g;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_3a

    return-object v0

    :cond_3a
    return-object p1
.end method
