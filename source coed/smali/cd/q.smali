###### Class cd.q (cd.q)
.class public final Lcd/q;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;


# instance fields
.field public final synthetic a:Lcd/d;


# direct methods
.method public constructor <init>(Lcd/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/q;->a:Lcd/d;

    return-void
.end method


# virtual methods
.method public final collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcd/q$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/q$a;

    iget v1, v0, Lcd/q$a;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/q$a;->b:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/q$a;

    invoke-direct {v0, p0, p2}, Lcd/q$a;-><init>(Lcd/q;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/q$a;->a:Ljava/lang/Object;

    iget v1, v0, Lcd/q$a;->b:I

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    if-ne v1, v2, :cond_29

    iget-object p1, v0, Lcd/q$a;->d:Ljava/lang/Object;

    :try_start_23
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_26
    .catch Ldd/a; {:try_start_23 .. :try_end_26} :catch_27

    goto :goto_5a

    :catch_27
    move-exception p2

    goto :goto_56

    :cond_29
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_31
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p2, Ljava/lang/Object;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lkotlin/jvm/internal/y;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    :try_start_3e
    iget-object v3, p0, Lcd/q;->a:Lcd/d;

    new-instance v4, Lcd/r;

    invoke-direct {v4, v1, p1, p2}, Lcd/r;-><init>(Lkotlin/jvm/internal/y;Lcd/e;Ljava/lang/Object;)V

    iput-object p2, v0, Lcd/q$a;->d:Ljava/lang/Object;

    iput v2, v0, Lcd/q$a;->b:I

    invoke-interface {v3, v4, v0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4d
    .catch Ldd/a; {:try_start_3e .. :try_end_4d} :catch_52

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_5a

    return-object p2

    :catch_52
    move-exception p1

    move-object v5, p2

    move-object p2, p1

    move-object p1, v5

    :goto_56
    iget-object v0, p2, Ldd/a;->a:Ljava/lang/Object;

    if-ne v0, p1, :cond_5d

    :cond_5a
    :goto_5a
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_5d
    throw p2
.end method

###### Class cd.q.a (cd.q$a)
.class public final Lcd/q$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__LimitKt$take$$inlined$unsafeFlow$1"
    f = "Limit.kt"
    l = {
        0x73
    }
    m = "collect"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public b:I

.field public final synthetic c:Lcd/q;

.field public d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcd/q;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcd/q$a;->c:Lcd/q;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/q$a;->a:Ljava/lang/Object;

    iget p1, p0, Lcd/q$a;->b:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/q$a;->b:I

    iget-object p1, p0, Lcd/q$a;->c:Lcd/q;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/q;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
