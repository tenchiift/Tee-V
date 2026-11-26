###### Class c5.r (c5.r)
.class public final synthetic Lc5/r;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lq/a;
.implements Lcom/applovin/impl/sdk/d$b;
.implements Lcom/applovin/impl/u4$b;
.implements Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lc5/r;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/sdk/d$a;)V
    .registers 3

    iget-object v0, p0, Lc5/r;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/e;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/e;->d(Lcom/applovin/impl/sdk/e;Lcom/applovin/impl/sdk/d$a;)V

    return-void
.end method

.method public a(ZLjava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lc5/r;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/y1;

    check-cast p2, Ljava/lang/Void;

    check-cast p3, Ljava/lang/Void;

    invoke-static {v0, p1, p2, p3}, Lcom/applovin/impl/y1;->i(Lcom/applovin/impl/y1;ZLjava/lang/Void;Ljava/lang/Void;)V

    return-void
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lc5/r;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->F(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lc5/r;->a:Ljava/lang/Object;

    check-cast v0, Lc5/e1;

    check-cast p1, Lc5/g1$b;

    iget-object v0, v0, Lc5/e1;->j:Ljava/util/List;

    invoke-interface {p1, v0}, Lc5/g1$b;->j(Ljava/util/List;)V

    return-void
.end method

.method public onProgress(I)V
    .registers 6

    iget-object v0, p0, Lc5/r;->a:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    sget v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->u:I

    const/16 v1, 0xff

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v2, 0x14

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-static {v2, v3}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->b(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;Ljava/util/concurrent/atomic/AtomicInteger;)V

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v2, :cond_1e

    const/4 v2, 0x0

    :cond_1e
    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    int-to-float p1, p1

    int-to-float v1, v1

    div-float/2addr p1, v1

    iput p1, v3, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    sput-object p1, Llh/q;->c:Ljava/lang/Float;

    invoke-virtual {v2}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    sget-object p1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->b:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    invoke-virtual {v0, p1}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V

    return-void
.end method
