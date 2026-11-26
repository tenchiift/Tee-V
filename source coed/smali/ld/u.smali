###### Class ld.u (ld.u)
.class public final Lld/u;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lkd/d;

.field public final synthetic b:Lkd/p;

.field public final synthetic c:Ljava/util/List;


# direct methods
.method public constructor <init>(Lkd/d;Lkd/p;JLjava/util/List;)V
    .registers 6

    iput-object p1, p0, Lld/u;->a:Lkd/d;

    iput-object p2, p0, Lld/u;->b:Lkd/p;

    iput-object p5, p0, Lld/u;->c:Ljava/util/List;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lld/u;->a:Lkd/d;

    invoke-interface {v0}, Lkd/d;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
