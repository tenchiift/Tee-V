###### Class gc.g (gc.g)
.class public final Lgc/g;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f;
.implements Ljava/io/Serializable;


# static fields
.field public static final a:Lgc/g;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lgc/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lgc/g;->a:Lgc/g;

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

    const/4 p1, 0x0

    return-object p1
.end method

.method public final hashCode()I
    .registers 2

    const/4 v0, 0x0

    return v0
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

    return-object p0
.end method

.method public final plus(Lgc/f;)Lgc/f;
    .registers 2

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "EmptyCoroutineContext"

    return-object v0
.end method
