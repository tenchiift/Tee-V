###### Class cd.d0 (cd.d0)
.class public final Lcd/d0;
.super Lic/i;

# interfaces
.implements Lpc/q;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ZipKt$combine$1$1"
    f = "Zip.kt"
    l = {
        0x1d,
        0x1d
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Lcd/e;

.field public synthetic c:[Ljava/lang/Object;

.field public final synthetic d:Lic/i;


# direct methods
.method public constructor <init>(Lpc/q;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/q<",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            "-",
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;+",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "Lcd/d0;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Lic/i;

    iput-object p1, p0, Lcd/d0;->d:Lic/i;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Lcd/e;

    check-cast p2, [Ljava/lang/Object;

    check-cast p3, Lgc/d;

    new-instance v0, Lcd/d0;

    iget-object v1, p0, Lcd/d0;->d:Lic/i;

    invoke-direct {v0, v1, p3}, Lcd/d0;-><init>(Lpc/q;Lgc/d;)V

    iput-object p1, v0, Lcd/d0;->b:Lcd/e;

    iput-object p2, v0, Lcd/d0;->c:[Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    invoke-virtual {v0, p1}, Lcd/d0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lcd/d0;->a:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    sget-object v3, Lhc/a;->a:Lhc/a;

    if-eqz v0, :cond_1e

    if-eq v0, v2, :cond_18

    if-ne v0, v1, :cond_10

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_43

    :cond_10
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_18
    iget-object v0, p0, Lcd/d0;->b:Lcd/e;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_37

    :cond_1e
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object v0, p0, Lcd/d0;->b:Lcd/e;

    iget-object p1, p0, Lcd/d0;->c:[Ljava/lang/Object;

    const/4 v4, 0x0

    aget-object v4, p1, v4

    aget-object p1, p1, v2

    iput-object v0, p0, Lcd/d0;->b:Lcd/e;

    iput v2, p0, Lcd/d0;->a:I

    iget-object v2, p0, Lcd/d0;->d:Lic/i;

    invoke-interface {v2, v4, p1, p0}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_37

    goto :goto_42

    :cond_37
    :goto_37
    const/4 v2, 0x0

    iput-object v2, p0, Lcd/d0;->b:Lcd/e;

    iput v1, p0, Lcd/d0;->a:I

    invoke-interface {v0, p1, p0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_43

    :goto_42
    return-object v3

    :cond_43
    :goto_43
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
