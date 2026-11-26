###### Class kotlin.jvm.internal.n (kotlin.jvm.internal.n)
.class public abstract Lkotlin/jvm/internal/n;
.super Lkotlin/jvm/internal/p;

# interfaces
.implements Lvc/g;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lkotlin/jvm/internal/p;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/p;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lkotlin/jvm/internal/p;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public computeReflected()Lvc/b;
    .registers 2

    sget-object v0, Lkotlin/jvm/internal/b0;->a:Lkotlin/jvm/internal/c0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public getDelegate()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lkotlin/jvm/internal/v;->getReflected()Lvc/h;

    move-result-object v0

    check-cast v0, Lvc/g;

    invoke-interface {v0}, Lvc/i;->getDelegate()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getGetter()Lvc/h$a;
    .registers 2

    invoke-virtual {p0}, Lkotlin/jvm/internal/n;->getGetter()Lvc/i$a;

    const/4 v0, 0x0

    return-object v0
.end method

.method public getGetter()Lvc/i$a;
    .registers 2

    invoke-virtual {p0}, Lkotlin/jvm/internal/v;->getReflected()Lvc/h;

    move-result-object v0

    check-cast v0, Lvc/g;

    invoke-interface {v0}, Lvc/i;->getGetter()Lvc/i$a;

    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic getSetter()Lvc/f;
    .registers 2

    invoke-virtual {p0}, Lkotlin/jvm/internal/n;->getSetter()Lvc/g$a;

    const/4 v0, 0x0

    return-object v0
.end method

.method public getSetter()Lvc/g$a;
    .registers 2

    invoke-virtual {p0}, Lkotlin/jvm/internal/v;->getReflected()Lvc/h;

    move-result-object v0

    check-cast v0, Lvc/g;

    invoke-interface {v0}, Lvc/g;->getSetter()Lvc/g$a;

    const/4 v0, 0x0

    return-object v0
.end method

.method public invoke()Ljava/lang/Object;
    .registers 2

    invoke-interface {p0}, Lvc/i;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
