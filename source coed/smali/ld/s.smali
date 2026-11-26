###### Class ld.s (ld.s)
.class public final Lld/s;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lkd/e;

.field public final synthetic b:Lkd/p;

.field public final synthetic c:Lkd/r;


# direct methods
.method public constructor <init>(Lkd/e;Lkd/p;JLkd/r;Ljava/lang/String;)V
    .registers 7

    iput-object p1, p0, Lld/s;->a:Lkd/e;

    iput-object p2, p0, Lld/s;->b:Lkd/p;

    iput-object p5, p0, Lld/s;->c:Lkd/r;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lld/s;->a:Lkd/e;

    invoke-interface {v0}, Lkd/e;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
