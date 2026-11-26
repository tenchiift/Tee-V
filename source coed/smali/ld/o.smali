###### Class ld.o (ld.o)
.class public final Lld/o;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lld/m;

.field public final synthetic b:Lld/v;


# direct methods
.method public constructor <init>(Lld/m;Lld/v;)V
    .registers 3

    iput-object p1, p0, Lld/o;->a:Lld/m;

    iput-object p2, p0, Lld/o;->b:Lld/v;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lld/o;->a:Lld/m;

    iget-object v0, v0, Lld/m;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkd/c;

    iget-object v2, p0, Lld/o;->b:Lld/v;

    invoke-interface {v1, v2}, Lkd/c;->a(Lld/v;)V

    goto :goto_8

    :cond_1a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
