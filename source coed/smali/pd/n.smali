###### Class pd.n (pd.n)
.class public final Lpd/n;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lqd/d;

.field public final synthetic b:Lld/h;


# direct methods
.method public constructor <init>(Lqd/d;Lld/h;)V
    .registers 3

    iput-object p1, p0, Lpd/n;->a:Lqd/d;

    iput-object p2, p0, Lpd/n;->b:Lld/h;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/net/NetworkInterface;

    iget-object v0, p0, Lpd/n;->a:Lqd/d;

    sget-object v1, Lpd/a;->e:Lpd/a;

    iget-object v2, p0, Lpd/n;->b:Lld/h;

    :try_start_8
    new-instance v3, Lpd/j;

    invoke-direct {v3, v0, v1, p1}, Lpd/j;-><init>(Lqd/d;Lpd/a;Ljava/net/NetworkInterface;)V

    iput-object v2, v3, Lpd/j;->b:Lld/h;
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_f} :catch_10

    return-object v3

    :catch_10
    invoke-static {}, Landroidx/lifecycle/s;->h()V

    const/4 p1, 0x0

    return-object p1
.end method
