###### Class a1.o (a1.o)
.class public final La1/o;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:La1/s;

.field public final synthetic b:La1/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/q<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Ljava/lang/Object;",
            "Ljava/lang/Throwable;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(La1/s;La1/q;Lpc/p;)V
    .registers 4

    iput-object p1, p0, La1/o;->a:La1/s;

    iput-object p2, p0, La1/o;->b:La1/q;

    iput-object p3, p0, La1/o;->c:Lpc/p;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/Throwable;

    iget-object v0, p0, La1/o;->a:La1/s;

    invoke-virtual {v0, p1}, La1/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, La1/o;->b:La1/q;

    iget-object v0, v0, La1/q;->c:Lbd/b;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lbd/b;->l(Ljava/lang/Throwable;Z)Z

    :cond_f
    invoke-virtual {v0}, Lbd/b;->f()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lbd/k$b;

    const/4 v3, 0x0

    if-nez v2, :cond_19

    goto :goto_1a

    :cond_19
    move-object v1, v3

    :goto_1a
    if-nez v1, :cond_1d

    goto :goto_24

    :cond_1d
    iget-object v2, p0, La1/o;->c:Lpc/p;

    invoke-interface {v2, v1, p1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcc/r;->a:Lcc/r;

    :goto_24
    if-nez v3, :cond_f

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
