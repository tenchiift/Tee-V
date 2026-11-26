###### Class zc.j2 (zc.j2)
.class public final Lzc/j2;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f$b;
.implements Lgc/f$c;


# static fields
.field public static final a:Lzc/j2;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lzc/j2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lzc/j2;->a:Lzc/j2;

    return-void
.end method


# virtual methods
.method public final fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;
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

.method public final get(Lgc/f$c;)Lgc/f$b;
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

.method public final getKey()Lgc/f$c;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgc/f$c<",
            "*>;"
        }
    .end annotation

    return-object p0
.end method

.method public final minusKey(Lgc/f$c;)Lgc/f;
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

.method public final plus(Lgc/f;)Lgc/f;
    .registers 2

    invoke-static {p0, p1}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object p1

    return-object p1
.end method
