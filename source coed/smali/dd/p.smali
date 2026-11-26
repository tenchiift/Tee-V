###### Class dd.p (dd.p)
.class public final Ldd/p;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Ldd/n;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldd/n<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ldd/n;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ldd/n<",
            "*>;)V"
        }
    .end annotation

    iput-object p1, p0, Ldd/p;->a:Ldd/n;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lgc/f$b;

    invoke-interface {p2}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v0

    iget-object v1, p0, Ldd/p;->a:Ldd/n;

    iget-object v1, v1, Ldd/n;->b:Lgc/f;

    invoke-interface {v1, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    sget-object v2, Lzc/j1$a;->a:Lzc/j1$a;

    if-eq v0, v2, :cond_24

    if-eq p2, v1, :cond_1d

    const/high16 p1, -0x80000000

    goto :goto_1f

    :cond_1d
    add-int/lit8 p1, p1, 0x1

    :goto_1f
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_24
    check-cast v1, Lzc/j1;

    check-cast p2, Lzc/j1;

    :goto_28
    if-nez p2, :cond_2c

    const/4 p2, 0x0

    goto :goto_33

    :cond_2c
    if-ne p2, v1, :cond_2f

    goto :goto_33

    :cond_2f
    instance-of v0, p2, Led/w;

    if-nez v0, :cond_64

    :goto_33
    if-ne p2, v1, :cond_3f

    if-nez v1, :cond_38

    goto :goto_3a

    :cond_38
    add-int/lit8 p1, p1, 0x1

    :goto_3a
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_3f
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Flow invariant is violated:\n\t\tEmission from another coroutine is detected.\n\t\tChild of "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", expected child of "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ".\n\t\tFlowCollector is not thread-safe and concurrent emissions are prohibited.\n\t\tTo mitigate this restriction please use \'channelFlow\' builder instead of \'flow\'"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_64
    invoke-interface {p2}, Lzc/j1;->getParent()Lzc/j1;

    move-result-object p2

    goto :goto_28
.end method
