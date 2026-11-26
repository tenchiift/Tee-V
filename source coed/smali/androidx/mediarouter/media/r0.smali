###### Class androidx.mediarouter.media.r0 (androidx.mediarouter.media.r0)
.class public final synthetic Landroidx/mediarouter/media/r0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lq/a;
.implements Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/mediarouter/media/t0;Landroidx/mediarouter/media/q0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/r0;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Landroidx/mediarouter/media/r0;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/r0;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->D(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/r0;->a:Ljava/lang/Object;

    check-cast v0, Lc5/e1;

    check-cast p1, Lc5/g1$b;

    iget-boolean v1, v0, Lc5/e1;->g:Z

    invoke-interface {p1, v1}, Lc5/g1$b;->h(Z)V

    iget-boolean v0, v0, Lc5/e1;->g:Z

    invoke-interface {p1, v0}, Lc5/g1$b;->J(Z)V

    return-void
.end method

.method public onProgress(I)V
    .registers 7

    iget-object v0, p0, Landroidx/mediarouter/media/r0;->a:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->o:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_3b

    const/16 v1, 0x64

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "121"

    invoke-static {v1, p1}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_30

    move-object p1, v3

    :cond_30
    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_37

    move-object v3, p1

    :cond_37
    invoke-virtual {v3}, Log/i0;->s()V

    goto :goto_56

    :cond_3b
    :try_start_3b
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->i:Landroid/media/AudioManager;

    if-nez v1, :cond_40

    move-object v1, v3

    :cond_40
    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->i:Landroid/media/AudioManager;

    if-nez v1, :cond_52

    goto :goto_53

    :cond_52
    move-object v3, v1

    :goto_53
    invoke-virtual {v3, v4, p1, v2}, Landroid/media/AudioManager;->setStreamVolume(III)V
    :try_end_56
    .catch Ljava/lang/SecurityException; {:try_start_3b .. :try_end_56} :catch_56

    :catch_56
    :goto_56
    iget-object p1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->s:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {p1, v1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->b(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;Ljava/util/concurrent/atomic/AtomicInteger;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->a:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    return-void
.end method
