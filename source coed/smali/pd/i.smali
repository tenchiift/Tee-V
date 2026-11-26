###### Class pd.i (pd.i)
.class public final Lpd/i;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lqd/d;

.field public final synthetic b:La1/s;


# direct methods
.method public constructor <init>(Lqd/d;La1/s;)V
    .registers 3

    iput-object p1, p0, Lpd/i;->a:Lqd/d;

    iput-object p2, p0, Lpd/i;->b:La1/s;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/net/NetworkInterface;

    iget-object v0, p0, Lpd/i;->a:Lqd/d;

    sget-object v1, Lpd/a;->f:Lpd/a;

    iget-object v2, p0, Lpd/i;->b:La1/s;

    :try_start_8
    new-instance v3, Lpd/d;

    invoke-direct {v3, v0, v1, p1}, Lpd/d;-><init>(Lqd/d;Lpd/a;Ljava/net/NetworkInterface;)V

    iput-object v2, v3, Lpd/d;->a:La1/s;
    :try_end_f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_8 .. :try_end_f} :catch_10

    return-object v3

    :catch_10
    invoke-static {}, Landroidx/lifecycle/s;->h()V

    const/4 p1, 0x0

    return-object p1
.end method
