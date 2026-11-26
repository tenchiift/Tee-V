###### Class y2.g (y2.g)
.class public final Ly2/g;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "coil.RealImageLoader$execute$2"
    f = "RealImageLoader.kt"
    l = {
        0x8a
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lh3/g;

.field public final synthetic d:Ly2/f;


# direct methods
.method public constructor <init>(Lgc/d;Lh3/g;Ly2/f;)V
    .registers 4

    iput-object p2, p0, Ly2/g;->c:Lh3/g;

    iput-object p3, p0, Ly2/g;->d:Ly2/f;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 6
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

    new-instance v0, Ly2/g;

    iget-object v1, p0, Ly2/g;->c:Lh3/g;

    iget-object v2, p0, Ly2/g;->d:Ly2/f;

    invoke-direct {v0, p2, v1, v2}, Ly2/g;-><init>(Lgc/d;Lh3/g;Ly2/f;)V

    iput-object p1, v0, Ly2/g;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ly2/g;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ly2/g;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ly2/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Ly2/g;->a:I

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

    iget-object p1, p0, Ly2/g;->b:Ljava/lang/Object;

    check-cast p1, Lzc/c0;

    sget-object v0, Lzc/r0;->a:Lgd/c;

    sget-object v0, Led/r;->a:Lad/g;

    invoke-virtual {v0}, Lad/g;->T()Lad/g;

    move-result-object v0

    new-instance v2, Ly2/g$a;

    iget-object v3, p0, Ly2/g;->d:Ly2/f;

    const/4 v4, 0x0

    iget-object v5, p0, Ly2/g;->c:Lh3/g;

    invoke-direct {v2, v4, v5, v3}, Ly2/g$a;-><init>(Lgc/d;Lh3/g;Ly2/f;)V

    const/4 v3, 0x2

    invoke-static {p1, v0, v2, v3}, Lzc/f;->a(Lzc/c0;Lad/g;Lpc/p;I)Lzc/k0;

    move-result-object p1

    iget-object v0, v5, Lh3/g;->c:Lj3/b;

    check-cast v0, Lj3/c;

    invoke-interface {v0}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {v0}, Lm3/j;->c(Landroid/view/View;)Lh3/t;

    move-result-object v0

    invoke-virtual {v0, p1}, Lh3/t;->b(Lzc/k0;)Lh3/r;

    iput v1, p0, Ly2/g;->a:I

    invoke-virtual {p1, p0}, Lzc/p1;->B(Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_4b

    return-object v0

    :cond_4b
    return-object p1
.end method

###### Class y2.g.a (y2.g$a)
.class public final Ly2/g$a;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lh3/h;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "coil.RealImageLoader$execute$2$job$1"
    f = "RealImageLoader.kt"
    l = {
        0x85
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Ly2/f;

.field public final synthetic c:Lh3/g;


# direct methods
.method public constructor <init>(Lgc/d;Lh3/g;Ly2/f;)V
    .registers 4

    iput-object p3, p0, Ly2/g$a;->b:Ly2/f;

    iput-object p2, p0, Ly2/g$a;->c:Lh3/g;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 5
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

    new-instance p1, Ly2/g$a;

    iget-object v0, p0, Ly2/g$a;->b:Ly2/f;

    iget-object v1, p0, Ly2/g$a;->c:Lh3/g;

    invoke-direct {p1, p2, v1, v0}, Ly2/g$a;-><init>(Lgc/d;Lh3/g;Ly2/f;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ly2/g$a;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ly2/g$a;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ly2/g$a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Ly2/g$a;->a:I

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

    iput v1, p0, Ly2/g$a;->a:I

    iget-object p1, p0, Ly2/g$a;->b:Ly2/f;

    iget-object v0, p0, Ly2/g$a;->c:Lh3/g;

    invoke-static {p1, v0, v1, p0}, Ly2/f;->e(Ly2/f;Lh3/g;ILic/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_25

    return-object v0

    :cond_25
    return-object p1
.end method
