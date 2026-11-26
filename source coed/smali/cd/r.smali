###### Class cd.r (cd.r)
.class public final Lcd/r;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/y;

.field public final synthetic b:Lcd/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/e<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/y;Lcd/e;Ljava/lang/Object;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/r;->a:Lkotlin/jvm/internal/y;

    iput-object p2, p0, Lcd/r;->b:Lcd/e;

    iput-object p3, p0, Lcd/r;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/r$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/r$a;

    iget v1, v0, Lcd/r$a;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/r$a;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/r$a;

    invoke-direct {v0, p0, p2}, Lcd/r$a;-><init>(Lcd/r;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/r$a;->a:Ljava/lang/Object;

    iget v1, v0, Lcd/r$a;->c:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_36

    if-eq v1, v3, :cond_32

    if-ne v1, v2, :cond_2a

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_4f

    :cond_36
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p2, p0, Lcd/r;->a:Lkotlin/jvm/internal/y;

    iget v1, p2, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr v1, v3

    iput v1, p2, Lkotlin/jvm/internal/y;->a:I

    iget-object p2, p0, Lcd/r;->b:Lcd/e;

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-ge v1, v3, :cond_52

    iput v3, v0, Lcd/r$a;->c:I

    invoke-interface {p2, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_4f

    return-object v4

    :cond_4f
    :goto_4f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_52
    iput v2, v0, Lcd/r$a;->c:I

    iget-object v1, p0, Lcd/r;->c:Ljava/lang/Object;

    invoke-static {p2, p1, v1, v0}, La4/b;->d(Lcd/e;Ljava/lang/Object;Ljava/lang/Object;Lic/c;)V

    return-object v4
.end method

###### Class cd.r.a (cd.r$a)
.class public final Lcd/r$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__LimitKt$take$2$1"
    f = "Limit.kt"
    l = {
        0x3a,
        0x3c
    }
    m = "emit"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lcd/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/r<",
            "TT;>;"
        }
    .end annotation
.end field

.field public c:I


# direct methods
.method public constructor <init>(Lcd/r;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/r<",
            "-TT;>;",
            "Lgc/d<",
            "-",
            "Lcd/r$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcd/r$a;->b:Lcd/r;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/r$a;->a:Ljava/lang/Object;

    iget p1, p0, Lcd/r$a;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/r$a;->c:I

    iget-object p1, p0, Lcd/r$a;->b:Lcd/r;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/r;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
