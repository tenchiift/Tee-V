###### Class cd.k (cd.k)
.class public final Lcd/k;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;


# instance fields
.field public final synthetic a:Lic/i;

.field public final synthetic b:Lcd/d;


# direct methods
.method public constructor <init>(Lcd/d;Lpc/p;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    check-cast p2, Lic/i;

    iput-object p2, p0, Lcd/k;->a:Lic/i;

    iput-object p1, p0, Lcd/k;->b:Lcd/d;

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

    instance-of v0, p2, Lcd/k$a;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, Lcd/k$a;

    iget v1, v0, Lcd/k$a;->b:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lcd/k$a;->b:I

    goto :goto_18

    :cond_13
    new-instance v0, Lcd/k$a;

    invoke-direct {v0, p0, p2}, Lcd/k$a;-><init>(Lcd/k;Lgc/d;)V

    :goto_18
    iget-object p2, v0, Lcd/k$a;->a:Ljava/lang/Object;

    iget v1, v0, Lcd/k$a;->b:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_3e

    if-eq v1, v3, :cond_32

    if-ne v1, v2, :cond_2a

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_73

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    iget-object p1, v0, Lcd/k$a;->f:Ldd/n;

    iget-object v1, v0, Lcd/k$a;->e:Lcd/e;

    iget-object v3, v0, Lcd/k$a;->d:Lcd/k;

    :try_start_38
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_3b
    .catchall {:try_start_38 .. :try_end_3b} :catchall_3c

    goto :goto_5e

    :catchall_3c
    move-exception p2

    goto :goto_7a

    :cond_3e
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance p2, Ldd/n;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v1

    invoke-direct {p2, p1, v1}, Ldd/n;-><init>(Lcd/e;Lgc/f;)V

    :try_start_4a
    iget-object v1, p0, Lcd/k;->a:Lic/i;

    iput-object p0, v0, Lcd/k$a;->d:Lcd/k;

    iput-object p1, v0, Lcd/k$a;->e:Lcd/e;

    iput-object p2, v0, Lcd/k$a;->f:Ldd/n;

    iput v3, v0, Lcd/k$a;->b:I

    invoke-interface {v1, p2, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_58
    .catchall {:try_start_4a .. :try_end_58} :catchall_76

    if-ne v1, v4, :cond_5b

    goto :goto_72

    :cond_5b
    move-object v3, p0

    move-object v1, p1

    move-object p1, p2

    :goto_5e
    invoke-virtual {p1}, Lic/c;->releaseIntercepted()V

    iget-object p1, v3, Lcd/k;->b:Lcd/d;

    const/4 p2, 0x0

    iput-object p2, v0, Lcd/k$a;->d:Lcd/k;

    iput-object p2, v0, Lcd/k$a;->e:Lcd/e;

    iput-object p2, v0, Lcd/k$a;->f:Ldd/n;

    iput v2, v0, Lcd/k$a;->b:I

    invoke-interface {p1, v1, v0}, Lcd/d;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v4, :cond_73

    :goto_72
    return-object v4

    :cond_73
    :goto_73
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_76
    move-exception p1

    move-object v5, p2

    move-object p2, p1

    move-object p1, v5

    :goto_7a
    invoke-virtual {p1}, Lic/c;->releaseIntercepted()V

    throw p2
.end method

###### Class cd.k.a (cd.k$a)
.class public final Lcd/k$a;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "kotlinx.coroutines.flow.FlowKt__EmittersKt$onStart$$inlined$unsafeFlow$1"
    f = "Emitters.kt"
    l = {
        0x73,
        0x77
    }
    m = "collect"
.end annotation


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public b:I

.field public final synthetic c:Lcd/k;

.field public d:Lcd/k;

.field public e:Lcd/e;

.field public f:Ldd/n;


# direct methods
.method public constructor <init>(Lcd/k;Lgc/d;)V
    .registers 3

    iput-object p1, p0, Lcd/k$a;->c:Lcd/k;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lcd/k$a;->a:Ljava/lang/Object;

    iget p1, p0, Lcd/k$a;->b:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcd/k$a;->b:I

    iget-object p1, p0, Lcd/k$a;->c:Lcd/k;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcd/k;->collect(Lcd/e;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
