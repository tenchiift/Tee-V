###### Class y2.h (y2.h)
.class public final Ly2/h;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "coil.RealImageLoader$execute$3"
    f = "RealImageLoader.kt"
    l = {
        0x8f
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

    iput-object p3, p0, Ly2/h;->b:Ly2/f;

    iput-object p2, p0, Ly2/h;->c:Lh3/g;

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

    new-instance p1, Ly2/h;

    iget-object v0, p0, Ly2/h;->b:Ly2/f;

    iget-object v1, p0, Ly2/h;->c:Lh3/g;

    invoke-direct {p1, p2, v1, v0}, Ly2/h;-><init>(Lgc/d;Lh3/g;Ly2/f;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ly2/h;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ly2/h;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ly2/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Ly2/h;->a:I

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

    iput v1, p0, Ly2/h;->a:I

    iget-object p1, p0, Ly2/h;->b:Ly2/f;

    iget-object v0, p0, Ly2/h;->c:Lh3/g;

    invoke-static {p1, v0, v1, p0}, Ly2/f;->e(Ly2/f;Lh3/g;ILic/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_25

    return-object v0

    :cond_25
    return-object p1
.end method
