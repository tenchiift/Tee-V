###### Class a1.v (a1.v)
.class public final La1/v;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "androidx.datastore.core.SingleProcessDataStore$data$1"
    f = "SingleProcessDataStore.kt"
    l = {
        0x75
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
            "La1/v;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, La1/v;->c:La1/r;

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

    new-instance v0, La1/v;

    iget-object v1, p0, La1/v;->c:La1/r;

    invoke-direct {v0, v1, p2}, La1/v;-><init>(La1/r;Lgc/d;)V

    iput-object p1, v0, La1/v;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lcd/e;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, La1/v;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, La1/v;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, La1/v;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, La1/v;->c:La1/r;

    iget-object v1, v0, La1/r;->g:Lcd/s0;

    iget v2, p0, La1/v;->a:I

    const/4 v3, 0x1

    if-eqz v2, :cond_19

    if-ne v2, v3, :cond_11

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_11
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_19
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, La1/v;->b:Ljava/lang/Object;

    check-cast p1, Lcd/e;

    invoke-virtual {v1}, Lcd/s0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La1/j0;

    instance-of v4, v2, La1/c;

    if-nez v4, :cond_34

    iget-object v0, v0, La1/r;->i:La1/q;

    new-instance v4, La1/r$a$a;

    invoke-direct {v4, v2}, La1/r$a$a;-><init>(La1/j0;)V

    invoke-virtual {v0, v4}, La1/q;->a(La1/r$a;)V

    :cond_34
    new-instance v0, La1/v$a;

    const/4 v4, 0x0

    invoke-direct {v0, v2, v4}, La1/v$a;-><init>(La1/j0;Lgc/d;)V

    iput v3, p0, La1/v;->a:I

    instance-of v2, p1, Lcd/y0;

    if-nez v2, :cond_55

    new-instance v2, La1/w;

    invoke-direct {v2, p1}, La1/w;-><init>(Lcd/e;)V

    new-instance p1, Lkotlin/jvm/internal/w;

    invoke-direct {p1}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v3, Lcd/o;

    invoke-direct {v3, p1, v2, v0}, Lcd/o;-><init>(Lkotlin/jvm/internal/w;Lcd/e;La1/v$a;)V

    invoke-virtual {v1, v3, p0}, Lcd/s0;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1

    :cond_55
    check-cast p1, Lcd/y0;

    iget-object p1, p1, Lcd/y0;->a:Ljava/lang/Throwable;

    throw p1
.end method

###### Class a1.v.a (a1.v$a)
.class public final La1/v$a;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "La1/j0<",
        "Ljava/lang/Object;",
        ">;",
        "Lgc/d<",
        "-",
        "Ljava/lang/Boolean;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "androidx.datastore.core.SingleProcessDataStore$data$1$1"
    f = "SingleProcessDataStore.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:La1/j0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/j0<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(La1/j0;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La1/j0<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "La1/v$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, La1/v$a;->b:La1/j0;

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

    new-instance v0, La1/v$a;

    iget-object v1, p0, La1/v$a;->b:La1/j0;

    invoke-direct {v0, v1, p2}, La1/v$a;-><init>(La1/j0;Lgc/d;)V

    iput-object p1, v0, La1/v$a;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, La1/j0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, La1/v$a;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, La1/v$a;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, La1/v$a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, La1/v$a;->a:Ljava/lang/Object;

    check-cast p1, La1/j0;

    iget-object v0, p0, La1/v$a;->b:La1/j0;

    instance-of v1, v0, La1/c;

    const/4 v2, 0x0

    if-nez v1, :cond_16

    instance-of v1, v0, La1/k;

    if-eqz v1, :cond_13

    goto :goto_16

    :cond_13
    if-ne p1, v0, :cond_16

    const/4 v2, 0x1

    :cond_16
    :goto_16
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
