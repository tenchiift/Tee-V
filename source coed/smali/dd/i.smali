###### Class dd.i (dd.i)
.class public final Ldd/i;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f;


# instance fields
.field public final a:Ljava/lang/Throwable;

.field public final synthetic b:Lgc/f;


# direct methods
.method public constructor <init>(Lgc/f;Ljava/lang/Throwable;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ldd/i;->a:Ljava/lang/Throwable;

    iput-object p1, p0, Ldd/i;->b:Lgc/f;

    return-void
.end method


# virtual methods
.method public final fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Lpc/p<",
            "-TR;-",
            "Lgc/f$b;",
            "+TR;>;)TR;"
        }
    .end annotation

    iget-object v0, p0, Ldd/i;->b:Lgc/f;

    invoke-interface {v0, p1, p2}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final get(Lgc/f$c;)Lgc/f$b;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lgc/f$b;",
            ">(",
            "Lgc/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    iget-object v0, p0, Ldd/i;->b:Lgc/f;

    invoke-interface {v0, p1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    return-object p1
.end method

.method public final minusKey(Lgc/f$c;)Lgc/f;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f$c<",
            "*>;)",
            "Lgc/f;"
        }
    .end annotation

    iget-object v0, p0, Ldd/i;->b:Lgc/f;

    invoke-interface {v0, p1}, Lgc/f;->minusKey(Lgc/f$c;)Lgc/f;

    move-result-object p1

    return-object p1
.end method

.method public final plus(Lgc/f;)Lgc/f;
    .registers 3

    iget-object v0, p0, Ldd/i;->b:Lgc/f;

    invoke-interface {v0, p1}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1
.end method
