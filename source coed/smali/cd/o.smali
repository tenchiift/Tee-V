###### Class cd.o (cd.o)
.class public final Lcd/o;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/w;

.field public final synthetic b:Lcd/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/e<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final synthetic c:La1/v$a;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/w;Lcd/e;La1/v$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/o;->a:Lkotlin/jvm/internal/w;

    iput-object p2, p0, Lcd/o;->b:Lcd/e;

    iput-object p3, p0, Lcd/o;->c:La1/v$a;

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 9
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

    instance-of v0, p2, Lcd/o$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/o$a;

    iget v1, v0, Lcd/o$a;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/o$a;->e:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/o$a;

    invoke-direct {v0, p0, p2}, Lcd/o$a;-><init>(Lcd/o;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/o$a;->c:Ljava/lang/Object;

    iget v1, v0, Lcd/o$a;->e:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sget-object v5, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_41

    if-eq v1, v4, :cond_3d

    if-eq v1, v3, :cond_35

    if-ne v1, v2, :cond_2d

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_84

    :cond_2d
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_35
    iget-object p1, v0, Lcd/o$a;->b:Ljava/lang/Object;

    iget-object v1, v0, Lcd/o$a;->a:Lcd/o;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_68

    :cond_3d
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_55

    :cond_41
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p2, p0, Lcd/o;->a:Lkotlin/jvm/internal/w;

    iget-boolean p2, p2, Lkotlin/jvm/internal/w;->a:Z

    if-eqz p2, :cond_58

    iput v4, v0, Lcd/o$a;->e:I

    iget-object p2, p0, Lcd/o;->b:Lcd/e;

    invoke-interface {p2, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v5, :cond_55

    goto :goto_83

    :cond_55
    :goto_55
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_58
    iput-object p0, v0, Lcd/o$a;->a:Lcd/o;

    iput-object p1, v0, Lcd/o$a;->b:Ljava/lang/Object;

    iput v3, v0, Lcd/o$a;->e:I

    iget-object p2, p0, Lcd/o;->c:La1/v$a;

    invoke-virtual {p2, p1, v0}, La1/v$a;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v5, :cond_67

    goto :goto_83

    :cond_67
    move-object v1, p0

    :goto_68
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez p2, :cond_87

    iget-object p2, v1, Lcd/o;->a:Lkotlin/jvm/internal/w;

    iput-boolean v4, p2, Lkotlin/jvm/internal/w;->a:Z

    iget-object p2, v1, Lcd/o;->b:Lcd/e;

    const/4 v1, 0x0

    iput-object v1, v0, Lcd/o$a;->a:Lcd/o;

    iput-object v1, v0, Lcd/o$a;->b:Ljava/lang/Object;

    iput v2, v0, Lcd/o$a;->e:I

    invoke-interface {p2, p1, v0}, Lcd/e;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v5, :cond_84

    :goto_83
    return-object v5

    :cond_84
    :goto_84
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_87
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class cd.o.a (cd.o$a)
.class public final Lcd/o$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__LimitKt$dropWhile$1$1"
    f = "Limit.kt"
    l = {
        0x21,
        0x22,
        0x24
    }
    m = "emit"
.end annotation


# instance fields
.field public a:Lcd/o;

.field public b:Ljava/lang/Object;

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lcd/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/o<",
            "TT;>;"
        }
    .end annotation
.end field

.field public e:I


# direct methods
.method public constructor <init>(Lcd/o;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/o<",
            "-TT;>;",
            "Lgc/d<",
            "-",
            "Lcd/o$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcd/o$a;->d:Lcd/o;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/o$a;->c:Ljava/lang/Object;

    iget p1, p0, Lcd/o$a;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/o$a;->e:I

    iget-object p1, p0, Lcd/o$a;->d:Lcd/o;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/o;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
