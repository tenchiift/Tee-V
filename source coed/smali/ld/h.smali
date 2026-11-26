###### Class ld.h (ld.h)
.class public final Lld/h;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lld/m;


# direct methods
.method public constructor <init>(Lld/m;)V
    .registers 2

    iput-object p1, p0, Lld/h;->a:Lld/m;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Lkd/q;

    iget-object v0, p0, Lld/h;->a:Lld/m;

    iget-object v0, v0, Lld/m;->m:Lqd/d;

    iget-object v0, v0, Lqd/d;->b:Ljava/lang/Object;

    check-cast v0, Lag/l;

    new-instance v1, Lld/g;

    invoke-direct {v1, p0, p1}, Lld/g;-><init>(Lld/h;Lkd/q;)V

    invoke-virtual {v0, v1}, Lag/l;->b(Lpc/a;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
