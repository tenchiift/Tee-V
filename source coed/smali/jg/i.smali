###### Class jg.i (jg.i)
.class public final synthetic Ljg/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/c;I)V
    .registers 3

    iput p2, p0, Ljg/i;->a:I

    iput-object p1, p0, Ljg/i;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Ljg/i;->a:I

    iget-object v1, p0, Ljg/i;->b:Lstudio/scillarium/ottnavigator/c;

    packed-switch v0, :pswitch_data_4e

    check-cast p1, Ljava/util/List;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    invoke-virtual {v1}, Landroidx/fragment/app/c;->n()Lj1/t;

    move-result-object v0

    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v0, Ljg/d0;

    invoke-direct {v0, v4, v1, p1}, Ljg/d0;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/c;Ljava/util/List;)V

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-gtz p1, :cond_37

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_42

    :cond_37
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_42
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_45
    check-cast p1, Landroid/app/Activity;

    const/4 p1, 0x1

    invoke-static {v1, p1}, Lstudio/scillarium/ottnavigator/c;->b0(Lstudio/scillarium/ottnavigator/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_45
    .end packed-switch
.end method
