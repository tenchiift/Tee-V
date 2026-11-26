###### Class a1.u (a1.u)
.class public final La1/u;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "androidx.datastore.core.SingleProcessDataStore$actor$3"
    f = "SingleProcessDataStore.kt"
    l = {
        0xef,
        0xf2
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:La1/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/r<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(La1/r;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La1/r<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "La1/u;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, La1/u;->c:La1/r;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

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

    new-instance v0, La1/u;

    iget-object v1, p0, La1/u;->c:La1/r;

    invoke-direct {v0, v1, p2}, La1/u;-><init>(La1/r;Lgc/d;)V

    iput-object p1, v0, La1/u;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, La1/r$a;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, La1/u;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, La1/u;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, La1/u;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, La1/u;->a:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_17

    if-eq v0, v2, :cond_13

    if-ne v0, v1, :cond_b

    goto :goto_13

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    :goto_13
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_7b

    :cond_17
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, La1/u;->b:Ljava/lang/Object;

    check-cast p1, La1/r$a;

    instance-of v0, p1, La1/r$a$a;

    iget-object v3, p0, La1/u;->c:La1/r;

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v0, :cond_6c

    check-cast p1, La1/r$a$a;

    iput v2, p0, La1/u;->a:I

    iget-object v0, v3, La1/r;->g:Lcd/s0;

    invoke-virtual {v0}, Lcd/s0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La1/j0;

    instance-of v1, v0, La1/c;

    if-eqz v1, :cond_37

    goto :goto_5f

    :cond_37
    instance-of v1, v0, La1/m;

    if-eqz v1, :cond_49

    iget-object p1, p1, La1/r$a$a;->a:La1/j0;

    if-ne v0, p1, :cond_5f

    invoke-virtual {v3, p0}, La1/r;->f(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_46

    goto :goto_61

    :cond_46
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_61

    :cond_49
    sget-object p1, La1/k0;->a:La1/k0;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5b

    invoke-virtual {v3, p0}, La1/r;->f(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_58

    goto :goto_61

    :cond_58
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_61

    :cond_5b
    instance-of p1, v0, La1/k;

    if-nez p1, :cond_64

    :cond_5f
    :goto_5f
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_61
    if-ne p1, v4, :cond_7b

    goto :goto_7a

    :cond_64
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Can\'t read in final state."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6c
    instance-of v0, p1, La1/r$a$b;

    if-eqz v0, :cond_7b

    check-cast p1, La1/r$a$b;

    iput v1, p0, La1/u;->a:I

    invoke-static {v3, p1, p0}, La1/r;->b(La1/r;La1/r$a$b;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_7b

    :goto_7a
    return-object v4

    :cond_7b
    :goto_7b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
