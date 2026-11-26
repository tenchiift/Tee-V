###### Class ld.g (ld.g)
.class public final Lld/g;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lld/h;

.field public final synthetic b:Lkd/q;


# direct methods
.method public constructor <init>(Lld/h;Lkd/q;)V
    .registers 3

    iput-object p1, p0, Lld/g;->a:Lld/h;

    iput-object p2, p0, Lld/g;->b:Lkd/q;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lld/g;->a:Lld/h;

    iget-object v0, v0, Lld/h;->a:Lld/m;

    iget-object v1, p0, Lld/g;->b:Lkd/q;

    invoke-virtual {v0, v1}, Lld/m;->f(Lkd/q;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
