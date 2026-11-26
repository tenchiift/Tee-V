###### Class cd.u (cd.u)
.class public final Lcd/u;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# instance fields
.field public final synthetic a:Lpc/p;

.field public final synthetic b:Lkotlin/jvm/internal/a0;


# direct methods
.method public constructor <init>(Lpc/p;Lkotlin/jvm/internal/a0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/u;->a:Lpc/p;

    iput-object p2, p0, Lcd/u;->b:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/u$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/u$a;

    iget v1, v0, Lcd/u$a;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/u$a;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/u$a;

    invoke-direct {v0, p0, p2}, Lcd/u$a;-><init>(Lcd/u;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/u$a;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/u$a;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p1, v0, Lcd/u$a;->e:Ljava/lang/Object;

    iget-object v0, v0, Lcd/u$a;->a:Lcd/u;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_46

    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object p0, v0, Lcd/u$a;->a:Lcd/u;

    iput-object p1, v0, Lcd/u$a;->e:Ljava/lang/Object;

    iput v2, v0, Lcd/u$a;->c:I

    iget-object p2, p0, Lcd/u;->a:Lpc/p;

    invoke-interface {p2, p1, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p2, v0, :cond_45

    return-object v0

    :cond_45
    move-object v0, p0

    :goto_46
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_51

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_51
    iget-object p2, v0, Lcd/u;->b:Lkotlin/jvm/internal/a0;

    iput-object p1, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance p1, Ldd/a;

    invoke-direct {p1, v0}, Ldd/a;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

###### Class cd.u.a (cd.u$a)
.class public final Lcd/u$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__ReduceKt$first$$inlined$collectWhile$2"
    f = "Reduce.kt"
    l = {
        0x8b
    }
    m = "emit"
.end annotation


# instance fields
.field public a:Lcd/u;

.field public synthetic b:Ljava/lang/Object;

.field public c:I

.field public final synthetic d:Lcd/u;

.field public e:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcd/u;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcd/u$a;->d:Lcd/u;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/u$a;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/u$a;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/u$a;->c:I

    iget-object p1, p0, Lcd/u$a;->d:Lcd/u;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/u;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
