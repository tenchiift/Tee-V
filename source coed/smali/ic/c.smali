###### Class ic.c (ic.c)
.class public abstract Lic/c;
.super Lic/a;


# instance fields
.field private final _context:Lgc/f;

.field private transient intercepted:Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_7

    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-direct {p0, p1, v0}, Lic/c;-><init>(Lgc/d;Lgc/f;)V

    return-void
.end method

.method public constructor <init>(Lgc/d;Lgc/f;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/f;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lic/a;-><init>(Lgc/d;)V

    iput-object p2, p0, Lic/c;->_context:Lgc/f;

    return-void
.end method


# virtual methods
.method public getContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Lic/c;->_context:Lgc/f;

    return-object v0
.end method

.method public final intercepted()Lgc/d;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgc/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lic/c;->intercepted:Lgc/d;

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Lic/c;->getContext()Lgc/f;

    move-result-object v0

    sget-object v1, Lgc/e$a;->a:Lgc/e$a;

    invoke-interface {v0, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v0

    check-cast v0, Lgc/e;

    if-eqz v0, :cond_17

    invoke-interface {v0, p0}, Lgc/e;->d(Lic/c;)Led/h;

    move-result-object v0

    goto :goto_18

    :cond_17
    move-object v0, p0

    :goto_18
    iput-object v0, p0, Lic/c;->intercepted:Lgc/d;

    :cond_1a
    return-object v0
.end method

.method public releaseIntercepted()V
    .registers 4

    iget-object v0, p0, Lic/c;->intercepted:Lgc/d;

    if-eqz v0, :cond_15

    if-eq v0, p0, :cond_15

    invoke-virtual {p0}, Lic/c;->getContext()Lgc/f;

    move-result-object v1

    sget-object v2, Lgc/e$a;->a:Lgc/e$a;

    invoke-interface {v1, v2}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    check-cast v1, Lgc/e;

    invoke-interface {v1, v0}, Lgc/e;->L(Lgc/d;)V

    :cond_15
    sget-object v0, Lic/b;->a:Lic/b;

    iput-object v0, p0, Lic/c;->intercepted:Lgc/d;

    return-void
.end method
