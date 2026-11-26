###### Class cd.c0 (cd.c0)
.class public final Lcd/c0;
.super Ljava/lang/Object;

# interfaces
.implements Lcd/d;


# instance fields
.field public final synthetic a:Lcd/d;

.field public final synthetic b:Lcd/s0;

.field public final synthetic c:Lic/i;


# direct methods
.method public constructor <init>(Lcd/d;Lcd/s0;Lpc/q;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcd/c0;->a:Lcd/d;

    iput-object p2, p0, Lcd/c0;->b:Lcd/s0;

    check-cast p3, Lic/i;

    iput-object p3, p0, Lcd/c0;->c:Lic/i;

    return-void
.end method


# virtual methods
.method public final collect(Lcd/e;Lgc/d;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcd/e<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v2, v0, [Lcd/d;

    const/4 v0, 0x0

    iget-object v1, p0, Lcd/c0;->a:Lcd/d;

    aput-object v1, v2, v0

    const/4 v0, 0x1

    iget-object v1, p0, Lcd/c0;->b:Lcd/s0;

    aput-object v1, v2, v0

    new-instance v4, Lcd/d0;

    iget-object v0, p0, Lcd/c0;->c:Lic/i;

    const/4 v1, 0x0

    invoke-direct {v4, v0, v1}, Lcd/d0;-><init>(Lpc/q;Lgc/d;)V

    new-instance v1, Ldd/h;

    const/4 v6, 0x0

    sget-object v3, Lcd/e0;->a:Lcd/e0;

    move-object v5, p1

    invoke-direct/range {v1 .. v6}, Ldd/h;-><init>([Lcd/d;Lpc/a;Lcd/d0;Lcd/e;Lgc/d;)V

    new-instance p1, Ldd/j;

    invoke-interface {p2}, Lgc/d;->getContext()Lgc/f;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Led/w;-><init>(Lgc/d;Lgc/f;)V

    invoke-static {p1, p1, v1}, Lzc/g0;->d(Led/w;Led/w;Lpc/p;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, Lhc/a;->a:Lhc/a;

    if-ne p1, p2, :cond_30

    goto :goto_32

    :cond_30
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_32
    if-ne p1, p2, :cond_35

    return-object p1

    :cond_35
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
