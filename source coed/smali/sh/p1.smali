###### Class sh.p1 (sh.p1)
.class public final Lsh/p1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lfg/c;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lfg/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p1;->a:Landroid/app/Activity;

    iput-object p2, p0, Lsh/p1;->b:Lfg/c;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    new-instance v3, Lsh/n1;

    iget-object v2, p0, Lsh/p1;->a:Landroid/app/Activity;

    iget-object v4, p0, Lsh/p1;->b:Lfg/c;

    invoke-direct {v3, v2, v4}, Lsh/n1;-><init>(Landroid/app/Activity;Lfg/c;)V

    new-instance v5, Lsh/o1;

    invoke-direct {v5, v2}, Lsh/o1;-><init>(Landroid/app/Activity;)V

    new-instance v1, Ljava/util/ArrayList;

    sget-object v0, Lvh/e1;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    iget-object v0, v4, Lfg/c;->a:Ljava/lang/String;

    const/4 v6, 0x1

    invoke-static {v0, v6}, Lvh/e1;->d(Ljava/lang/String;Z)Ljava/util/Collection;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    new-instance v0, Lsh/p;

    invoke-direct/range {v0 .. v5}, Lsh/p;-><init>(Ljava/util/ArrayList;Landroid/app/Activity;Lpc/a;Lfg/c;Lpc/p;)V

    const-wide/16 v1, 0x0

    cmp-long v3, v6, v1

    if-gtz v3, :cond_3e

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_49

    :cond_3e
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_49
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
