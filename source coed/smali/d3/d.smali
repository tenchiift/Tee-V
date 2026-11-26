###### Class d3.d (d3.d)
.class public final Ld3/d;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "coil.intercept.EngineInterceptor$execute$executeResult$1"
    f = "EngineInterceptor.kt"
    l = {
        0x83
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Ld3/a;

.field public final synthetic c:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Lc3/g;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ly2/b;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic e:Lh3/g;

.field public final synthetic f:Ljava/lang/Object;

.field public final synthetic g:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Lh3/l;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic h:Ly2/c;


# direct methods
.method public constructor <init>(Ld3/a;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lh3/g;Ljava/lang/Object;Lkotlin/jvm/internal/a0;Ly2/c;Lgc/d;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld3/a;",
            "Lkotlin/jvm/internal/a0<",
            "Lc3/g;",
            ">;",
            "Lkotlin/jvm/internal/a0<",
            "Ly2/b;",
            ">;",
            "Lh3/g;",
            "Ljava/lang/Object;",
            "Lkotlin/jvm/internal/a0<",
            "Lh3/l;",
            ">;",
            "Ly2/c;",
            "Lgc/d<",
            "-",
            "Ld3/d;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ld3/d;->b:Ld3/a;

    iput-object p2, p0, Ld3/d;->c:Lkotlin/jvm/internal/a0;

    iput-object p3, p0, Ld3/d;->d:Lkotlin/jvm/internal/a0;

    iput-object p4, p0, Ld3/d;->e:Lh3/g;

    iput-object p5, p0, Ld3/d;->f:Ljava/lang/Object;

    iput-object p6, p0, Ld3/d;->g:Lkotlin/jvm/internal/a0;

    iput-object p7, p0, Ld3/d;->h:Ly2/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 12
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

    new-instance v0, Ld3/d;

    iget-object v6, p0, Ld3/d;->g:Lkotlin/jvm/internal/a0;

    iget-object v7, p0, Ld3/d;->h:Ly2/c;

    iget-object v1, p0, Ld3/d;->b:Ld3/a;

    iget-object v2, p0, Ld3/d;->c:Lkotlin/jvm/internal/a0;

    iget-object v3, p0, Ld3/d;->d:Lkotlin/jvm/internal/a0;

    iget-object v4, p0, Ld3/d;->e:Lh3/g;

    iget-object v5, p0, Ld3/d;->f:Ljava/lang/Object;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Ld3/d;-><init>(Ld3/a;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lh3/g;Ljava/lang/Object;Lkotlin/jvm/internal/a0;Ly2/c;Lgc/d;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ld3/d;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ld3/d;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ld3/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    iget v0, p0, Ld3/d;->a:I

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

    iget-object p1, p0, Ld3/d;->c:Lkotlin/jvm/internal/a0;

    iget-object p1, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Lc3/m;

    iget-object p1, p0, Ld3/d;->d:Lkotlin/jvm/internal/a0;

    iget-object p1, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Ly2/b;

    iget-object p1, p0, Ld3/d;->g:Lkotlin/jvm/internal/a0;

    iget-object p1, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v7, p1

    check-cast v7, Lh3/l;

    iput v1, p0, Ld3/d;->a:I

    iget-object v2, p0, Ld3/d;->b:Ld3/a;

    iget-object v5, p0, Ld3/d;->e:Lh3/g;

    iget-object v6, p0, Ld3/d;->f:Ljava/lang/Object;

    iget-object v8, p0, Ld3/d;->h:Ly2/c;

    move-object v9, p0

    invoke-static/range {v2 .. v9}, Ld3/a;->b(Ld3/a;Lc3/m;Ly2/b;Lh3/g;Ljava/lang/Object;Lh3/l;Ly2/c;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_3f

    return-object v0

    :cond_3f
    return-object p1
.end method
