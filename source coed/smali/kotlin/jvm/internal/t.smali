###### Class kotlin.jvm.internal.t (kotlin.jvm.internal.t)
.class public abstract Lkotlin/jvm/internal/t;
.super Lkotlin/jvm/internal/v;

# interfaces
.implements Lvc/j;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lkotlin/jvm/internal/v;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/v;-><init>(Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lkotlin/jvm/internal/v;-><init>(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public computeReflected()Lvc/b;
    .registers 2

    sget-object v0, Lkotlin/jvm/internal/b0;->a:Lkotlin/jvm/internal/c0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public getDelegate(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-virtual {p0}, Lkotlin/jvm/internal/v;->getReflected()Lvc/h;

    move-result-object v0

    check-cast v0, Lvc/j;

    invoke-interface {v0, p1}, Lvc/j;->getDelegate(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic getGetter()Lvc/h$a;
    .registers 2

    invoke-virtual {p0}, Lkotlin/jvm/internal/t;->getGetter()Lvc/j$a;

    const/4 v0, 0x0

    return-object v0
.end method

.method public getGetter()Lvc/j$a;
    .registers 2

    invoke-virtual {p0}, Lkotlin/jvm/internal/v;->getReflected()Lvc/h;

    move-result-object v0

    check-cast v0, Lvc/j;

    invoke-interface {v0}, Lvc/j;->getGetter()Lvc/j$a;

    const/4 v0, 0x0

    return-object v0
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    invoke-interface {p0, p1}, Lvc/j;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
