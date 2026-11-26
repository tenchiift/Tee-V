###### Class hc.b (hc.b)
.class public final Lhc/b;
.super Lic/g;


# instance fields
.field public a:I

.field public final synthetic b:Lpc/p;

.field public final synthetic c:Lgc/d;


# direct methods
.method public constructor <init>(Lgc/d;Lgc/d;Lpc/p;)V
    .registers 4

    iput-object p3, p0, Lhc/b;->b:Lpc/p;

    iput-object p2, p0, Lhc/b;->c:Lgc/d;

    invoke-direct {p0, p1}, Lic/g;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lhc/b;->a:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_16

    if-ne v0, v2, :cond_e

    iput v1, p0, Lhc/b;->a:I

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    return-object p1

    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This coroutine had already completed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_16
    iput v2, p0, Lhc/b;->a:I

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lhc/b;->b:Lpc/p;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/d0;->b(ILjava/lang/Object;)V

    iget-object v0, p0, Lhc/b;->c:Lgc/d;

    invoke-interface {p1, v0, p0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
