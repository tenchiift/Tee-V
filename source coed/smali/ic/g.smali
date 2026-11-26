###### Class ic.g (ic.g)
.class public abstract Lic/g;
.super Lic/a;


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

    invoke-direct {p0, p1}, Lic/a;-><init>(Lgc/d;)V

    if-eqz p1, :cond_16

    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    sget-object v0, Lgc/g;->a:Lgc/g;

    if-ne p1, v0, :cond_e

    goto :goto_16

    :cond_e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Coroutines with restricted suspension must have EmptyCoroutineContext"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_16
    :goto_16
    return-void
.end method


# virtual methods
.method public getContext()Lgc/f;
    .registers 2

    sget-object v0, Lgc/g;->a:Lgc/g;

    return-object v0
.end method
