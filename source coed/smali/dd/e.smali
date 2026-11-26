###### Class dd.e (dd.e)
.class public final Ldd/e;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.internal.ChannelFlow$collect$2"
    f = "ChannelFlow.kt"
    l = {
        0x77
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcd/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/e<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lcd/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/c;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcd/e;Lcd/c;Lgc/d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "Ljava/lang/Object;",
            ">;",
            "Lcd/c;",
            "Lgc/d<",
            "-",
            "Ldd/e;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ldd/e;->c:Lcd/e;

    iput-object p2, p0, Ldd/e;->d:Lcd/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lic/i;-><init>(ILgc/d;)V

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

    new-instance v0, Ldd/e;

    iget-object v1, p0, Ldd/e;->c:Lcd/e;

    iget-object v2, p0, Ldd/e;->d:Lcd/c;

    invoke-direct {v0, v1, v2, p2}, Ldd/e;-><init>(Lcd/e;Lcd/c;Lgc/d;)V

    iput-object p1, v0, Ldd/e;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ldd/e;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ldd/e;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ldd/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Ldd/e;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    if-ne v0, v1, :cond_b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_51

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Ldd/e;->b:Ljava/lang/Object;

    check-cast p1, Lzc/c0;

    iget-object v0, p0, Ldd/e;->d:Lcd/c;

    iget-object v2, v0, Lcd/c;->a:Lgc/f;

    iget v3, v0, Lcd/c;->b:I

    const/4 v4, -0x3

    if-ne v3, v4, :cond_24

    const/4 v3, -0x2

    :cond_24
    iget-object v4, v0, Lcd/c;->c:Lbd/a;

    new-instance v5, Ldd/f;

    const/4 v6, 0x0

    invoke-direct {v5, v0, v6}, Ldd/f;-><init>(Lcd/c;Lgc/d;)V

    const/4 v0, 0x4

    invoke-static {v3, v0, v4}, Lbd/j;->a(IILbd/a;)Lbd/b;

    move-result-object v0

    invoke-static {p1, v2}, Lzc/w;->b(Lzc/c0;Lgc/f;)Lgc/f;

    move-result-object p1

    new-instance v2, Lbd/t;

    invoke-direct {v2, p1, v0}, Lbd/h;-><init>(Lgc/f;Lbd/b;)V

    sget-object p1, Lzc/e0;->c:Lzc/e0;

    invoke-virtual {v2, p1, v2, v5}, Lzc/a;->l0(Lzc/e0;Lzc/a;Lpc/p;)V

    iput v1, p0, Ldd/e;->a:I

    iget-object p1, p0, Ldd/e;->c:Lcd/e;

    invoke-static {p1, v2, v1, p0}, Lag/h0;->n(Lcd/e;Lbd/t;ZLic/c;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_4c

    goto :goto_4e

    :cond_4c
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_4e
    if-ne p1, v0, :cond_51

    return-object v0

    :cond_51
    :goto_51
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
