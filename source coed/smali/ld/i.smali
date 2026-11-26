###### Class ld.i (ld.i)
.class public final Lld/i;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:La1/s;

.field public final synthetic b:Lkd/q;


# direct methods
.method public constructor <init>(La1/s;Lkd/q;)V
    .registers 3

    iput-object p1, p0, Lld/i;->a:La1/s;

    iput-object p2, p0, Lld/i;->b:Lkd/q;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lld/i;->a:La1/s;

    iget-object v0, v0, La1/s;->b:Ljava/lang/Object;

    check-cast v0, Lld/m;

    iget-object v1, p0, Lld/i;->b:Lkd/q;

    invoke-virtual {v0, v1}, Lld/m;->f(Lkd/q;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
