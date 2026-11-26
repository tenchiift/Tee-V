###### Class dd.f (dd.f)
.class public final Ldd/f;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.internal.ChannelFlow$collectToFun$1"
    f = "ChannelFlow.kt"
    l = {
        0x38
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcd/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/c;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcd/c;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/c;",
            "Lgc/d<",
            "-",
            "Ldd/f;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Ldd/f;->c:Lcd/c;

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

    new-instance v0, Ldd/f;

    iget-object v1, p0, Ldd/f;->c:Lcd/c;

    invoke-direct {v0, v1, p2}, Ldd/f;-><init>(Lcd/c;Lgc/d;)V

    iput-object p1, v0, Ldd/f;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lbd/u;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ldd/f;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ldd/f;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ldd/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Ldd/f;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    if-ne v0, v1, :cond_b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_27

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Ldd/f;->b:Ljava/lang/Object;

    check-cast p1, Lbd/u;

    iput v1, p0, Ldd/f;->a:I

    iget-object v0, p0, Ldd/f;->c:Lcd/c;

    invoke-virtual {v0, p1, p0}, Lcd/c;->a(Lbd/u;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_27

    return-object v0

    :cond_27
    :goto_27
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
