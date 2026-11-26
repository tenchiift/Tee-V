###### Class cd.s (cd.s)
.class public final Lcd/s;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__LimitKt$transformWhile$1"
    f = "Limit.kt"
    l = {
        0x95
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcd/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lic/i;


# direct methods
.method public constructor <init>(Lcd/d;Lpc/q;Lgc/d;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/d<",
            "Ljava/lang/Object;",
            ">;",
            "Lpc/q<",
            "-",
            "Lcd/e<",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/lang/Object;",
            "-",
            "Lgc/d<",
            "-",
            "Ljava/lang/Boolean;",
            ">;+",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "Lcd/s;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcd/s;->c:Lcd/d;

    check-cast p2, Lic/i;

    iput-object p2, p0, Lcd/s;->d:Lic/i;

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

    new-instance v0, Lcd/s;

    iget-object v1, p0, Lcd/s;->c:Lcd/d;

    iget-object v2, p0, Lcd/s;->d:Lic/i;

    invoke-direct {v0, v1, v2, p2}, Lcd/s;-><init>(Lcd/d;Lpc/q;Lgc/d;)V

    iput-object p1, v0, Lcd/s;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcd/e;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Lcd/s;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Lcd/s;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Lcd/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lcd/s;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_19

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Lcd/s;->b:Ljava/lang/Object;

    check-cast v0, Lcd/s$a;

    :try_start_b
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_e
    .catch Ldd/a; {:try_start_b .. :try_end_e} :catch_f

    goto :goto_3c

    :catch_f
    move-exception p1

    goto :goto_38

    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_19
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lcd/s;->b:Ljava/lang/Object;

    check-cast p1, Lcd/e;

    iget-object v0, p0, Lcd/s;->c:Lcd/d;

    new-instance v2, Lcd/s$a;

    iget-object v3, p0, Lcd/s;->d:Lic/i;

    invoke-direct {v2, v3, p1}, Lcd/s$a;-><init>(Lpc/q;Lcd/e;)V

    :try_start_29
    iput-object v2, p0, Lcd/s;->b:Ljava/lang/Object;

    iput v1, p0, Lcd/s;->a:I

    invoke-interface {v0, v2, p0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1
    :try_end_31
    .catch Ldd/a; {:try_start_29 .. :try_end_31} :catch_36

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_3c

    return-object v0

    :catch_36
    move-exception p1

    move-object v0, v2

    :goto_38
    iget-object v1, p1, Ldd/a;->a:Ljava/lang/Object;

    if-ne v1, v0, :cond_3f

    :cond_3c
    :goto_3c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_3f
    throw p1
.end method

###### Class cd.s.a (cd.s$a)
.class public final Lcd/s$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcd/e<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lic/i;

.field public final synthetic b:Lcd/e;


# direct methods
.method public constructor <init>(Lpc/q;Lcd/e;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p1, Lic/i;

    iput-object p1, p0, Lcd/s$a;->a:Lic/i;

    iput-object p2, p0, Lcd/s$a;->b:Lcd/e;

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

    instance-of v0, p2, Lcd/s$a$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/s$a$a;

    iget v1, v0, Lcd/s$a$a;->c:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/s$a$a;->c:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/s$a$a;

    invoke-direct {v0, p0, p2}, Lcd/s$a$a;-><init>(Lcd/s$a;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/s$a$a;->b:Ljava/lang/Object;

    iget v1, v0, Lcd/s$a$a;->c:I

    const/4 v2, 0x1

    if-eqz v1, :cond_2f

    if-ne v1, v2, :cond_27

    iget-object p1, v0, Lcd/s$a$a;->a:Lcd/s$a;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_44

    :cond_27
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2f
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object p0, v0, Lcd/s$a$a;->a:Lcd/s$a;

    iput v2, v0, Lcd/s$a$a;->c:I

    iget-object p2, p0, Lcd/s$a;->a:Lic/i;

    iget-object v1, p0, Lcd/s$a;->b:Lcd/e;

    invoke-interface {p2, v1, p1, v0}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    sget-object p1, Lhc/a;->a:Lhc/a;

    if-ne p2, p1, :cond_43

    return-object p1

    :cond_43
    move-object p1, p0

    :goto_44
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_4f

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_4f
    new-instance p2, Ldd/a;

    invoke-direct {p2, p1}, Ldd/a;-><init>(Ljava/lang/Object;)V

    throw p2
.end method

###### Class cd.s.a.C0058a (cd.s$a$a)
.class public final Lcd/s$a$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__LimitKt$transformWhile$1$invokeSuspend$$inlined$collectWhile$1"
    f = "Limit.kt"
    l = {
        0x8b
    }
    m = "emit"
.end annotation


# instance fields
.field public a:Lcd/s$a;

.field public synthetic b:Ljava/lang/Object;

.field public c:I

.field public final synthetic d:Lcd/s$a;


# direct methods
.method public constructor <init>(Lcd/s$a;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcd/s$a$a;->d:Lcd/s$a;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/s$a$a;->b:Ljava/lang/Object;

    iget p1, p0, Lcd/s$a$a;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/s$a$a;->c:I

    iget-object p1, p0, Lcd/s$a$a;->d:Lcd/s$a;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/s$a;->emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
