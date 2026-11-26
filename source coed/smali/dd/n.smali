###### Class dd.n (dd.n)
.class public final Ldd/n;
.super Lic/c;

# interfaces
.implements Lcd/e;


# instance fields
.field public final a:Lcd/e;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcd/e<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final b:Lgc/f;

.field public final c:I

.field public d:Lgc/f;

.field public e:Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcd/e;Lgc/f;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "-TT;>;",
            "Lgc/f;",
            ")V"
        }
    .end annotation

    sget-object v0, Ldd/k;->a:Ldd/k;

    sget-object v1, Lgc/g;->a:Lgc/g;

    invoke-direct {p0, v0, v1}, Lic/c;-><init>(Lgc/d;Lgc/f;)V

    iput-object p1, p0, Ldd/n;->a:Lcd/e;

    iput-object p2, p0, Ldd/n;->b:Lgc/f;

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v0, Ldd/n$a;->a:Ldd/n$a;

    invoke-interface {p2, p1, v0}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iput p1, p0, Ldd/n;->c:I

    return-void
.end method


# virtual methods
.method public final b(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;TT;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    invoke-static {v0}, La1/h;->i(Lgc/f;)V

    iget-object v1, p0, Ldd/n;->d:Lgc/f;

    if-eq v1, v0, :cond_7e

    instance-of v2, v1, Ldd/i;

    if-nez v2, :cond_51

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Ldd/p;

    invoke-direct {v2, p0}, Ldd/p;-><init>(Ldd/n;)V

    invoke-interface {v0, v1, v2}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget v2, p0, Ldd/n;->c:I

    if-ne v1, v2, :cond_2a

    iput-object v0, p0, Ldd/n;->d:Lgc/f;

    goto :goto_7e

    :cond_2a
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Flow invariant is violated:\n\t\tFlow was collected in "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ldd/n;->b:Lgc/f;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",\n\t\tbut emission happened in "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ".\n\t\tPlease refer to \'flow\' documentation or use \'flowOn\' instead"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_51
    check-cast v1, Ldd/i;

    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\n            Flow exception transparency is violated:\n                Previous \'emit\' call has thrown exception "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Ldd/i;->a:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", but then emission attempt of value \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "\' has been detected.\n                Emissions from \'catch\' blocks are prohibited in order to avoid unspecified behaviour, \'Flow.catch\' operator can be used instead.\n                For a more detailed explanation, please refer to Flow documentation.\n            "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lxc/h;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7e
    :goto_7e
    iput-object p1, p0, Ldd/n;->e:Lgc/d;

    sget-object p1, Ldd/o;->a:Lpc/q;

    iget-object v0, p0, Ldd/n;->a:Lcd/e;

    invoke-interface {p1, v0, p2, p0}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_93

    const/4 p2, 0x0

    iput-object p2, p0, Ldd/n;->e:Lgc/d;

    :cond_93
    return-object p1
.end method

.method public final emit(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p2, p1}, Ldd/n;->b(Lgc/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_0 .. :try_end_4} :catchall_c

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_9

    return-object p1

    :cond_9
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_c
    move-exception p1

    new-instance v0, Ldd/i;

    invoke-interface {p2}, Lgc/d;->getContext()Lgc/f;

    move-result-object p2

    invoke-direct {v0, p2, p1}, Ldd/i;-><init>(Lgc/f;Ljava/lang/Throwable;)V

    iput-object v0, p0, Ldd/n;->d:Lgc/f;

    throw p1
.end method

.method public final getCallerFrame()Lic/d;
    .registers 3

    iget-object v0, p0, Ldd/n;->e:Lgc/d;

    instance-of v1, v0, Lic/d;

    if-eqz v1, :cond_9

    check-cast v0, Lic/d;

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getContext()Lgc/f;
    .registers 2

    iget-object v0, p0, Ldd/n;->d:Lgc/f;

    if-nez v0, :cond_6

    sget-object v0, Lgc/g;->a:Lgc/g;

    :cond_6
    return-object v0
.end method

.method public final getStackTraceElement()Ljava/lang/StackTraceElement;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {p1}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_11

    new-instance v1, Ldd/i;

    invoke-virtual {p0}, Ldd/n;->getContext()Lgc/f;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ldd/i;-><init>(Lgc/f;Ljava/lang/Throwable;)V

    iput-object v1, p0, Ldd/n;->d:Lgc/f;

    :cond_11
    iget-object v0, p0, Ldd/n;->e:Lgc/d;

    if-eqz v0, :cond_18

    invoke-interface {v0, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    :cond_18
    sget-object p1, Lhc/a;->a:Lhc/a;

    return-object p1
.end method

###### Class dd.n.a (dd.n$a)
.class public final Ldd/n$a;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/p<",
        "Ljava/lang/Integer;",
        "Lgc/f$b;",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Ldd/n$a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ldd/n$a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Ldd/n$a;->a:Ldd/n$a;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lgc/f$b;

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
