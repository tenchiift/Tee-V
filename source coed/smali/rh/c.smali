###### Class rh.c (rh.c)
.class public final synthetic Lrh/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

.field public final synthetic b:Z


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/c;->a:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iput-boolean p2, p0, Lrh/c;->b:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->f:I

    iget-object v0, p0, Lrh/c;->a:Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;

    iget-boolean v1, p0, Lrh/c;->b:Z

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;->c(Z)Lcc/o;

    move-result-object v1

    if-nez v1, :cond_f

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :cond_f
    iget-object v1, v1, Lcc/o;->a:Ljava/lang/Object;

    check-cast v1, Lng/e;

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lrh/e;

    invoke-direct {v4, v0, v1}, Lrh/e;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ChannelInfoQuickSwitchView;Lng/e;)V

    const-wide/16 v0, 0x0

    cmp-long v5, v2, v0

    if-gtz v5, :cond_35

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_40

    :cond_35
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_40
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
