###### Class t0.n0 (t0.n0)
.class public final Lt0/n0;
.super Lic/h;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "androidx.core.view.ViewKt$allViews$1"
    f = "View.kt"
    l = {
        0x19a,
        0x19c
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lgc/d<",
            "-",
            "Lt0/n0;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lt0/n0;->c:Landroid/view/View;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/h;-><init>(ILgc/d;)V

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

    new-instance v0, Lt0/n0;

    iget-object v1, p0, Lt0/n0;->c:Landroid/view/View;

    invoke-direct {v0, v1, p2}, Lt0/n0;-><init>(Landroid/view/View;Lgc/d;)V

    iput-object p1, v0, Lt0/n0;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lwc/j;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lt0/n0;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lt0/n0;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lt0/n0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lt0/n0;->a:I

    iget-object v1, p0, Lt0/n0;->c:Landroid/view/View;

    const/4 v2, 0x1

    sget-object v3, Lhc/a;->a:Lhc/a;

    if-eqz v0, :cond_48

    const/4 v4, 0x2

    if-eq v0, v2, :cond_1a

    if-ne v0, v4, :cond_12

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_45

    :cond_12
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1a
    iget-object v0, p0, Lt0/n0;->b:Ljava/lang/Object;

    check-cast v0, Lwc/j;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    instance-of p1, v1, Landroid/view/ViewGroup;

    if-eqz p1, :cond_45

    check-cast v1, Landroid/view/ViewGroup;

    const/4 p1, 0x0

    iput-object p1, p0, Lt0/n0;->b:Ljava/lang/Object;

    iput v4, p0, Lt0/n0;->a:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lt0/a0;

    new-instance v2, Lt0/m0;

    invoke-direct {v2, v1}, Lt0/m0;-><init>(Landroid/view/ViewGroup;)V

    invoke-direct {p1, v2}, Lt0/a0;-><init>(Lt0/m0;)V

    invoke-virtual {v0, p1, p0}, Lwc/j;->b(Ljava/util/Iterator;Lt0/n0;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_40

    goto :goto_42

    :cond_40
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_42
    if-ne p1, v3, :cond_45

    return-object v3

    :cond_45
    :goto_45
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_48
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lt0/n0;->b:Ljava/lang/Object;

    check-cast p1, Lwc/j;

    iput-object p1, p0, Lt0/n0;->b:Ljava/lang/Object;

    iput v2, p0, Lt0/n0;->a:I

    invoke-virtual {p1, v1, p0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    return-object v3
.end method
