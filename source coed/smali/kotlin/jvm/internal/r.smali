###### Class kotlin.jvm.internal.r (kotlin.jvm.internal.r)
.class public abstract Lkotlin/jvm/internal/r;
.super Lkotlin/jvm/internal/v;

# interfaces
.implements Lvc/i;


# virtual methods
.method public final computeReflected()Lvc/b;
    .registers 2

    sget-object v0, Lkotlin/jvm/internal/b0;->a:Lkotlin/jvm/internal/c0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method public final invoke()Ljava/lang/Object;
    .registers 2

    move-object v0, p0

    check-cast v0, Led/n$b;

    invoke-virtual {v0}, Led/n$b;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
