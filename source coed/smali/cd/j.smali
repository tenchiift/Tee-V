###### Class cd.j (cd.j)
.class public final Lcd/j;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;


# instance fields
.field public final synthetic a:Lcd/k;

.field public final synthetic b:Lpc/q;


# direct methods
.method public constructor <init>(Lcd/k;Lpc/q;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/j;->a:Lcd/k;

    iput-object p2, p0, Lcd/j;->b:Lpc/q;

    return-void
.end method


# virtual methods
.method public final collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 11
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

    instance-of v0, p2, Lcd/j$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/j$a;

    iget v1, v0, Lcd/j$a;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/j$a;->b:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/j$a;

    invoke-direct {v0, p0, p2}, Lcd/j$a;-><init>(Lcd/j;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/j$a;->a:Ljava/lang/Object;

    iget v1, v0, Lcd/j$a;->b:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    sget-object v6, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_50

    if-eq v1, v4, :cond_44

    if-eq v1, v3, :cond_3c

    if-ne v1, v2, :cond_34

    iget-object p1, v0, Lcd/j$a;->d:Ljava/lang/Object;

    check-cast p1, Ldd/n;

    :try_start_2e
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_32

    goto :goto_7c

    :catchall_32
    move-exception p2

    goto :goto_86

    :cond_34
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3c
    iget-object p1, v0, Lcd/j$a;->d:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_a0

    :cond_44
    iget-object p1, v0, Lcd/j$a;->e:Lcd/e;

    iget-object v1, v0, Lcd/j$a;->d:Ljava/lang/Object;

    check-cast v1, Lcd/j;

    :try_start_4a
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_4e

    goto :goto_63

    :catchall_4e
    move-exception p1

    goto :goto_8c

    :cond_50
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    :try_start_53
    iget-object p2, p0, Lcd/j;->a:Lcd/k;

    iput-object p0, v0, Lcd/j$a;->d:Ljava/lang/Object;

    iput-object p1, v0, Lcd/j$a;->e:Lcd/e;

    iput v4, v0, Lcd/j$a;->b:I

    invoke-virtual {p2, p1, v0}, Lcd/k;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p2
    :try_end_5f
    .catchall {:try_start_53 .. :try_end_5f} :catchall_8a

    if-ne p2, v6, :cond_62

    goto :goto_9f

    :cond_62
    move-object v1, p0

    :goto_63
    new-instance p2, Ldd/n;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v3

    invoke-direct {p2, p1, v3}, Ldd/n;-><init>(Lcd/e;Lgc/f;)V

    :try_start_6c
    iget-object p1, v1, Lcd/j;->b:Lpc/q;

    iput-object p2, v0, Lcd/j$a;->d:Ljava/lang/Object;

    iput-object v5, v0, Lcd/j$a;->e:Lcd/e;

    iput v2, v0, Lcd/j$a;->b:I

    invoke-interface {p1, p2, v5, v0}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_78
    .catchall {:try_start_6c .. :try_end_78} :catchall_82

    if-ne p1, v6, :cond_7b

    goto :goto_9f

    :cond_7b
    move-object p1, p2

    :goto_7c
    invoke-virtual {p1}, Lic/c;->releaseIntercepted()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_82
    move-exception p1

    move-object v7, p2

    move-object p2, p1

    move-object p1, v7

    :goto_86
    invoke-virtual {p1}, Lic/c;->releaseIntercepted()V

    throw p2

    :catchall_8a
    move-exception p1

    move-object v1, p0

    :goto_8c
    new-instance p2, Lcd/y0;

    invoke-direct {p2, p1}, Lcd/y0;-><init>(Ljava/lang/Throwable;)V

    iget-object v1, v1, Lcd/j;->b:Lpc/q;

    iput-object p1, v0, Lcd/j$a;->d:Ljava/lang/Object;

    iput-object v5, v0, Lcd/j$a;->e:Lcd/e;

    iput v3, v0, Lcd/j$a;->b:I

    invoke-static {p2, v1, p1, v0}, Lah/a;->b(Lcd/y0;Lpc/q;Ljava/lang/Throwable;Lic/c;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v6, :cond_a0

    :goto_9f
    return-object v6

    :cond_a0
    :goto_a0
    throw p1
.end method

###### Class cd.j.a (cd.j$a)
.class public final Lcd/j$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__EmittersKt$onCompletion$$inlined$unsafeFlow$1"
    f = "Emitters.kt"
    l = {
        0x71,
        0x78,
        0x7f
    }
    m = "collect"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public b:I

.field public final synthetic c:Lcd/j;

.field public d:Ljava/lang/Object;

.field public e:Lcd/e;


# direct methods
.method public constructor <init>(Lcd/j;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcd/j$a;->c:Lcd/j;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/j$a;->a:Ljava/lang/Object;

    iget p1, p0, Lcd/j$a;->b:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/j$a;->b:I

    iget-object p1, p0, Lcd/j$a;->c:Lcd/j;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/j;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
