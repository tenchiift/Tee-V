###### Class ad.e (ad.e)
.class public final Lad/e;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lad/f;

.field public final synthetic b:Lad/d;


# direct methods
.method public constructor <init>(Lad/f;Lad/d;)V
    .registers 3

    iput-object p1, p0, Lad/e;->a:Lad/f;

    iput-object p2, p0, Lad/e;->b:Lad/d;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/Throwable;

    iget-object p1, p0, Lad/e;->a:Lad/f;

    iget-object p1, p1, Lad/f;->a:Landroid/os/Handler;

    iget-object v0, p0, Lad/e;->b:Lad/d;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
