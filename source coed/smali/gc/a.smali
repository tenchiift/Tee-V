###### Class gc.a (gc.a)
.class public abstract Lgc/a;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f$b;


# instance fields
.field private final key:Lgc/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/f$c<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lgc/f$c;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f$c<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgc/a;->key:Lgc/f$c;

    return-void
.end method


# virtual methods
.method public fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;
    .registers 3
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

    invoke-interface {p2, p1, p0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public get(Lgc/f$c;)Lgc/f$b;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lgc/f$b;",
            ">(",
            "Lgc/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    invoke-static {p0, p1}, Lgc/f$b$a;->a(Lgc/f$b;Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    return-object p1
.end method

.method public getKey()Lgc/f$c;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgc/f$c<",
            "*>;"
        }
    .end annotation

    iget-object v0, p0, Lgc/a;->key:Lgc/f$c;

    return-object v0
.end method

.method public minusKey(Lgc/f$c;)Lgc/f;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f$c<",
            "*>;)",
            "Lgc/f;"
        }
    .end annotation

    invoke-static {p0, p1}, Lgc/f$b$a;->b(Lgc/f$b;Lgc/f$c;)Lgc/f;

    move-result-object p1

    return-object p1
.end method

.method public plus(Lgc/f;)Lgc/f;
    .registers 2

    invoke-static {p0, p1}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1
.end method
