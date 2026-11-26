###### Class studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView (studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView)
.class public final Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;
.super Landroid/widget/FrameLayout;


# static fields
.field public static final synthetic u:I


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

.field public final b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

.field public final c:Landroid/view/View;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/view/View;

.field public final f:Landroid/view/View;

.field public final g:Landroid/view/View;

.field public final h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

.field public i:Landroid/media/AudioManager;

.field public j:Lnh/u;

.field public k:J

.field public l:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

.field public final m:Z

.field public final n:Z

.field public final o:Z

.field public p:Z

.field public final q:Lcc/n;

.field public final r:Lcc/n;

.field public final s:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final t:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 11

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    sget-object p2, Lkg/g3;->X1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->m:Z

    sget-object p2, Lkg/g3;->V1:Lkg/g3;

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->n:Z

    sget-object p2, Lkg/g3;->s1:Lkg/g3;

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->o:Z

    sget-object p2, Lkg/g3;->Z0:Lkg/g3;

    invoke-virtual {p2, v1}, Lkg/g3;->l(Z)Z

    move-result p2

    iput-boolean p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->p:Z

    new-instance p2, Lah/f0;

    const/16 v2, 0xf

    invoke-direct {p2, p0, v2}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lcc/n;

    invoke-direct {v2, p2}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->q:Lcc/n;

    new-instance p2, Lah/v2;

    const/16 v2, 0x9

    invoke-direct {p2, p0, v2}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    new-instance v2, Lcc/n;

    invoke-direct {v2, p2}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->r:Lcc/n;

    new-instance p2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->s:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance p2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->t:Ljava/util/concurrent/atomic/AtomicInteger;

    const p2, 0x7f0d018a

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a0ffd

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f0a0fff

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const p1, 0x7f0a04ec

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->c:Landroid/view/View;

    const p1, 0x7f0a05fb

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->d:Landroid/widget/TextView;

    sget-object p2, Lkg/g3;->q3:Lkg/g3;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lkg/g3;->p:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-virtual {p2, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    if-eqz v2, :cond_ad

    iget-object v0, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :cond_ad
    invoke-static {p1, v0}, Lrh/m;->b(Landroid/widget/TextView;I)V

    const p1, 0x7f0a0a65

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    const p1, 0x7f0a0ab9

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;

    sget-boolean p1, Lvh/m1;->a:Z

    const/16 p1, 0x20

    invoke-static {p1}, Lvh/m1;->m(I)I

    move-result p1

    invoke-virtual {v2, p1}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->setItemSizePx(I)V

    const/4 p1, 0x2

    invoke-static {p1}, Lvh/m1;->m(I)I

    move-result p1

    invoke-virtual {v2, p1}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->setItemPaddingPx(I)V

    const/4 v6, 0x0

    const/16 v7, 0x18

    const-string v3, "arch"

    const/16 v4, 0x2d9

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->e:Landroid/view/View;

    const-string v3, "pause"

    const/16 v4, 0x3e5

    invoke-static/range {v2 .. v7}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->f:Landroid/view/View;

    const-string v3, "lock"

    const/16 v4, 0x33f

    invoke-static/range {v2 .. v7}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->g:Landroid/view/View;

    invoke-virtual {p2, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    const-string p2, "tl"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_111

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const p2, 0x800035

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    :cond_111
    return-void
.end method

.method public static b(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .registers 7

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    if-eqz p0, :cond_1d

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x0

    :goto_1e
    new-instance v4, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;

    invoke-direct {v4, v3, p1, v0, p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;-><init>(Ljava/lang/ref/WeakReference;Ljava/util/concurrent/atomic/AtomicInteger;ILstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;)V

    const-wide/16 p0, 0x0

    cmp-long v0, v1, p0

    if-gtz v0, :cond_35

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_35
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public final a(Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;)V
    .registers 15

    if-nez p1, :cond_b

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->l:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->a()V

    :cond_b
    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->l:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    if-nez p1, :cond_10

    goto :goto_27

    :cond_10
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->k:J

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_e2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2c

    const/4 v0, 0x4

    if-eq p1, v0, :cond_28

    :goto_27
    return-void

    :cond_28
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->c()V

    return-void

    :cond_2c
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    const/4 v0, 0x0

    if-nez p1, :cond_32

    move-object p1, v0

    :cond_32
    invoke-virtual {p1}, Lnh/u;->h()Z

    move-result p1

    if-eqz p1, :cond_88

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_3d

    move-object p1, v0

    :cond_3d
    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    invoke-static {p1}, Lng/g;->a(Lng/f;)J

    move-result-wide v1

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_4a

    move-object p1, v0

    :cond_4a
    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_51

    goto :goto_52

    :cond_51
    move-object p1, v0

    :goto_52
    invoke-virtual {p1}, Log/i0;->h()J

    move-result-wide v3

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_5b

    move-object p1, v0

    :cond_5b
    iget-object p1, p1, Lnh/u;->y:Log/i0$b;

    if-eqz p1, :cond_63

    iget-wide v5, p1, Log/i0$b;->a:J

    :goto_61
    move-wide v11, v5

    goto :goto_66

    :cond_63
    const-wide/16 v5, 0x1

    goto :goto_61

    :goto_66
    add-long v7, v3, v1

    const-wide/16 v9, 0x0

    invoke-static/range {v7 .. v12}, Luc/j;->r(JJJ)J

    move-result-wide v1

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v3, :cond_75

    move-object v3, v0

    :cond_75
    invoke-virtual {p1, v3, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->f(Lnh/u;J)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_7d

    move-object p1, v0

    :cond_7d
    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz p1, :cond_84

    move-object v0, p1

    :cond_84
    invoke-virtual {v0, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g(J)V

    return-void

    :cond_88
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_8d

    move-object p1, v0

    :cond_8d
    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    invoke-static {p1}, Lng/g;->a(Lng/f;)J

    move-result-wide v1

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_9a

    move-object p1, v0

    :cond_9a
    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_a1

    goto :goto_a2

    :cond_a1
    move-object p1, v0

    :goto_a2
    invoke-virtual {p1}, Log/i0;->f()J

    move-result-wide v3

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_ac

    move-object v5, v0

    goto :goto_ad

    :cond_ac
    move-object v5, p1

    :goto_ad
    iget-wide v5, v5, Lnh/u;->f:J

    add-long/2addr v5, v3

    add-long/2addr v5, v1

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    if-nez p1, :cond_b7

    move-object v2, v0

    goto :goto_b8

    :cond_b7
    move-object v2, p1

    :goto_b8
    iget-object v2, v2, Lnh/u;->b:Lng/e;

    if-nez p1, :cond_bd

    move-object p1, v0

    :cond_bd
    iget-object p1, p1, Lnh/u;->d:Lng/h;

    if-eqz p1, :cond_c6

    invoke-virtual {p1}, Lng/h;->u()J

    move-result-wide v3

    goto :goto_cd

    :cond_c6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v3, v7

    :goto_cd
    add-long/2addr v3, v5

    const/4 p1, 0x1

    invoke-virtual {v1, v2, v3, v4, p1}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->e(Lng/e;JZ)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez p1, :cond_d7

    move-object p1, v0

    :cond_d7
    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz p1, :cond_de

    move-object v0, p1

    :cond_de
    invoke-virtual {v0, v5, v6}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g(J)V

    return-void

    :cond_e2
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->c()V

    return-void
.end method

.method public final c()V
    .registers 18
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->a()V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->l:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    if-nez v1, :cond_d

    const/4 v1, -0x1

    goto :goto_15

    :cond_d
    sget-object v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$c;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    :goto_15
    const/16 v2, 0x64

    const/4 v3, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v1, v4, :cond_300

    const/4 v6, 0x2

    if-eq v1, v6, :cond_2cf

    const/4 v2, 0x0

    if-eq v1, v3, :cond_124

    const/4 v7, 0x4

    if-eq v1, v7, :cond_3d

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2a

    goto/16 :goto_2ce

    :cond_2a
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130195

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    return-void

    :cond_3d
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_42

    move-object v1, v5

    :cond_42
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_49

    goto :goto_4a

    :cond_49
    move-object v1, v5

    :goto_4a
    invoke-virtual {v1}, Log/i0;->m()Log/i0$c;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eqz v1, :cond_2ce

    if-eq v1, v4, :cond_7f

    if-eq v1, v6, :cond_77

    if-ne v1, v3, :cond_71

    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->m:Z

    if-nez v1, :cond_2ce

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13041f

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    return-void

    :cond_71
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_77
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_7c

    move-object v1, v5

    :cond_7c
    iput-object v5, v1, Lnh/u;->q:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;

    return-void

    :cond_7f
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_84

    move-object v1, v5

    :cond_84
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_8b

    goto :goto_8c

    :cond_8b
    move-object v1, v5

    :goto_8c
    invoke-virtual {v1}, Log/i0;->e()I

    move-result v1

    iget-boolean v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->n:Z

    if-nez v3, :cond_aa

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f13041e

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7, v6}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    :cond_aa
    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v3, :cond_b0

    move-object v6, v5

    goto :goto_b1

    :cond_b0
    move-object v6, v3

    :goto_b1
    iget-object v6, v6, Lnh/u;->q:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;

    if-nez v6, :cond_ce

    if-nez v3, :cond_b8

    goto :goto_b9

    :cond_b8
    move-object v5, v3

    :goto_b9
    new-instance v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v3, v6

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-wide v3, v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;->a:J

    iput v1, v2, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;->b:I

    iput-object v2, v5, Lnh/u;->q:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;

    return-void

    :cond_ce
    iget v3, v6, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;->b:I

    if-eq v3, v1, :cond_e0

    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, v6, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;->a:J

    iput v1, v6, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;->b:I

    return-void

    :cond_e0
    sget-object v1, Lkg/g3;->d3:Lkg/g3;

    invoke-virtual {v1, v4}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v1, v3

    if-lez v1, :cond_2ce

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-wide v3, v6, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;->a:J

    int-to-long v6, v1

    const-wide/16 v8, 0x3e8

    mul-long v6, v6, v8

    add-long/2addr v6, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v3, v8

    cmp-long v8, v6, v3

    if-gez v8, :cond_2ce

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v3, :cond_104

    move-object v4, v5

    goto :goto_105

    :cond_104
    move-object v4, v3

    :goto_105
    iput-object v5, v4, Lnh/u;->q:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;

    if-nez v3, :cond_10a

    goto :goto_10b

    :cond_10a
    move-object v5, v3

    :goto_10b
    iget-object v3, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "buffering > "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " seconds"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Lstudio/scillarium/ottnavigator/PlayerActivity;->y(Ljava/lang/String;Z)V

    return-void

    :cond_124
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_12a

    move-object v3, v5

    goto :goto_12b

    :cond_12a
    move-object v3, v1

    :goto_12b
    iput-object v5, v3, Lnh/u;->q:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;

    if-nez v1, :cond_130

    move-object v1, v5

    :cond_130
    invoke-virtual {v1}, Lnh/u;->h()Z

    move-result v1

    const-string v3, ": "

    const-wide/16 v6, 0x0

    const v8, 0x7f1302d2

    if-eqz v1, :cond_1ec

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_142

    move-object v1, v5

    :cond_142
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    if-eqz v1, :cond_14c

    invoke-static {v1}, Lng/g;->a(Lng/f;)J

    move-result-wide v6

    :cond_14c
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_151

    move-object v1, v5

    :cond_151
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_158

    goto :goto_159

    :cond_158
    move-object v1, v5

    :goto_159
    invoke-virtual {v1}, Log/i0;->h()J

    move-result-wide v1

    iget-object v9, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v9, :cond_162

    move-object v9, v5

    :cond_162
    iget-object v9, v9, Lnh/u;->y:Log/i0$b;

    if-eqz v9, :cond_16a

    iget-wide v9, v9, Log/i0$b;->a:J

    :goto_168
    move-wide v15, v9

    goto :goto_16d

    :cond_16a
    const-wide/16 v9, 0x1

    goto :goto_168

    :goto_16d
    add-long v11, v1, v6

    const-wide/16 v13, 0x0

    invoke-static/range {v11 .. v16}, Luc/j;->r(JJJ)J

    move-result-wide v1

    sget-object v6, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v6, v4}, Lkg/g3;->t(Z)J

    move-result-wide v9

    long-to-int v7, v9

    if-gez v7, :cond_17f

    goto :goto_192

    :cond_17f
    invoke-virtual {v6, v4}, Lkg/g3;->t(Z)J

    move-result-wide v6

    long-to-int v4, v6

    if-lez v4, :cond_187

    goto :goto_1a2

    :cond_187
    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result v4

    if-eqz v4, :cond_1a2

    :goto_192
    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v5, v4}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    goto :goto_1d2

    :cond_1a2
    :goto_1a2
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v9, Lag/g0;->a:J

    add-long/2addr v6, v9

    sub-long/2addr v6, v15

    add-long/2addr v6, v1

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v7}, Lvh/j1;->e(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    :goto_1d2
    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v4, :cond_1d9

    move-object v4, v5

    :cond_1d9
    invoke-virtual {v3, v4, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->f(Lnh/u;J)V

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v3, :cond_1e1

    move-object v3, v5

    :cond_1e1
    iget-object v3, v3, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v3, :cond_1e8

    move-object v5, v3

    :cond_1e8
    invoke-virtual {v5, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g(J)V

    return-void

    :cond_1ec
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_1f2

    move-object v9, v5

    goto :goto_1f3

    :cond_1f2
    move-object v9, v1

    :goto_1f3
    iget-boolean v9, v9, Lnh/u;->o:Z

    if-nez v9, :cond_2ce

    if-nez v1, :cond_1fa

    move-object v1, v5

    :cond_1fa
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->G:Lng/f;

    invoke-static {v1}, Lng/g;->a(Lng/f;)J

    move-result-wide v9

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_207

    move-object v1, v5

    :cond_207
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v1, :cond_20e

    goto :goto_20f

    :cond_20e
    move-object v1, v5

    :goto_20f
    invoke-virtual {v1}, Log/i0;->f()J

    move-result-wide v11

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_218

    move-object v1, v5

    :cond_218
    iget-wide v13, v1, Lnh/u;->f:J

    add-long/2addr v13, v11

    add-long/2addr v13, v9

    sget-object v1, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v1, v4}, Lkg/g3;->t(Z)J

    move-result-wide v11

    long-to-int v12, v11

    if-gez v12, :cond_226

    goto :goto_239

    :cond_226
    invoke-virtual {v1, v4}, Lkg/g3;->t(Z)J

    move-result-wide v11

    long-to-int v1, v11

    if-lez v1, :cond_22e

    goto :goto_249

    :cond_22e
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->h()Z

    move-result v1

    if-eqz v1, :cond_249

    :goto_239
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5, v3}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    goto :goto_29b

    :cond_249
    :goto_249
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v8, 0x2d

    const/16 v11, 0x2b

    cmp-long v12, v13, v6

    if-ltz v12, :cond_260

    const/16 v12, 0x2b

    goto :goto_262

    :cond_260
    const/16 v12, 0x2d

    :goto_262
    invoke-static {v13, v14}, Ljava/lang/Math;->abs(J)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Lvh/j1;->h(J)Ljava/lang/String;

    move-result-object v15

    cmp-long v16, v9, v6

    if-lez v16, :cond_270

    const/16 v8, 0x2b

    :cond_270
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    invoke-static {v6, v7}, Lvh/j1;->h(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v5, v3}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    :goto_29b
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v3, :cond_2a3

    move-object v4, v5

    goto :goto_2a4

    :cond_2a3
    move-object v4, v3

    :goto_2a4
    iget-object v4, v4, Lnh/u;->b:Lng/e;

    if-nez v3, :cond_2a9

    move-object v3, v5

    :cond_2a9
    iget-object v3, v3, Lnh/u;->d:Lng/h;

    if-eqz v3, :cond_2b2

    invoke-virtual {v3}, Lng/h;->u()J

    move-result-wide v6

    goto :goto_2bb

    :cond_2b2
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    :goto_2bb
    add-long/2addr v6, v13

    invoke-virtual {v1, v4, v6, v7, v2}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->e(Lng/e;JZ)V

    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_2c4

    move-object v1, v5

    :cond_2c4
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/PlayerActivity;->v:Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;

    if-eqz v1, :cond_2cb

    move-object v5, v1

    :cond_2cb
    invoke-virtual {v5, v13, v14}, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->g(J)V

    :cond_2ce
    :goto_2ce
    return-void

    :cond_2cf
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v1, :cond_2d4

    move-object v1, v5

    :cond_2d4
    iget-object v1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v4, :cond_2e5

    goto :goto_2e6

    :cond_2e5
    move-object v5, v4

    :goto_2e6
    iget-object v4, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const v5, 0x7f1302d1

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    int-to-float v2, v2

    mul-float v1, v1, v2

    invoke-static {v1}, La4/b;->m(F)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1, v4}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    return-void

    :cond_300
    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->o:Z

    if-eqz v1, :cond_320

    new-instance v1, Lcc/j;

    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/p2;->g()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_33f

    :cond_320
    new-instance v1, Lcc/j;

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->i:Landroid/media/AudioManager;

    if-nez v2, :cond_327

    move-object v2, v5

    :cond_327
    invoke-virtual {v2, v3}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->i:Landroid/media/AudioManager;

    if-nez v4, :cond_334

    move-object v4, v5

    :cond_334
    invoke-virtual {v4, v3}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_33f
    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    iget-object v4, v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v4, :cond_356

    goto :goto_357

    :cond_356
    move-object v5, v4

    :goto_357
    iget-object v4, v5, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    const v5, 0x7f1302d3

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    int-to-double v5, v2

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double v5, v5, v7

    int-to-double v1, v1

    div-double/2addr v5, v1

    invoke-static {v5, v6}, La4/b;->l(D)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1, v4}, Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;->d(Ljava/lang/Integer;Ljava/lang/String;)V

    return-void
.end method

.method public final getCurrent_time_overlay()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->d:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getHudInfo()Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->h:Lstudio/scillarium/ottnavigator/ui/views/HudInfoView;

    return-object v0
.end method

.method public final getHudRequestedAt()J
    .registers 3

    iget-wide v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->k:J

    return-wide v0
.end method

.method public final getHudType()Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->l:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    return-object v0
.end method

.method public final getMarkerInPause$tv_release()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->f:Landroid/view/View;

    return-object v0
.end method

.method public final getMarkerLocked$tv_release()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->g:Landroid/view/View;

    return-object v0
.end method

.method public final getSeek_bar_brightness()Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->a:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    return-object v0
.end method

.method public final getSeek_bar_volume()Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    return-object v0
.end method

.method public final getShowArchiveMarker()Z
    .registers 2

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->p:Z

    return v0
.end method

.method public final setShowArchiveMarker(Z)V
    .registers 2

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->p:Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView.a (studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView$a)
.class public final Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:J

.field public b:I

###### Class studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView.b (studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView$b)
.class public final enum Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

.field public static final enum b:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

.field public static final enum c:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

.field public static final enum d:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

.field public static final enum e:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

.field public static final synthetic f:[Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;


# direct methods
.method static constructor <clinit>()V
    .registers 11

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    const-string v1, "Volume"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->a:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    new-instance v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    const-string v3, "Brightness"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->b:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    new-instance v3, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    const-string v5, "State"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->c:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    new-instance v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    const-string v7, "Seeking"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->d:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    new-instance v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    const-string v9, "Error"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->e:Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    const/4 v9, 0x5

    new-array v9, v9, [Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    aput-object v0, v9, v2

    aput-object v1, v9, v4

    aput-object v3, v9, v6

    aput-object v5, v9, v8

    aput-object v7, v9, v10

    sput-object v9, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->f:[Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;
    .registers 2

    const-class v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    return-object p0
.end method

.method public static values()[Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;
    .registers 1

    sget-object v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->f:[Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView.c (studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView$c)
.class public final synthetic Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "c"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    invoke-static {}, Log/i0$c;->values()[Log/i0$c;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_9
    aput v1, v0, v2
    :try_end_b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_b} :catch_b

    :catch_b
    const/4 v3, 0x2

    const/4 v4, 0x3

    :try_start_d
    aput v3, v0, v4
    :try_end_f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_f} :catch_f

    :catch_f
    :try_start_f
    aput v4, v0, v1
    :try_end_11
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f .. :try_end_11} :catch_11

    :catch_11
    const/4 v5, 0x4

    :try_start_12
    aput v5, v0, v3
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_14} :catch_14

    :catch_14
    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;->values()[Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$b;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_1b
    aput v1, v0, v2
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1b .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    aput v3, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    aput v4, v0, v4
    :try_end_21
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_21} :catch_21

    :catch_21
    :try_start_21
    aput v5, v0, v3
    :try_end_23
    .catch Ljava/lang/NoSuchFieldError; {:try_start_21 .. :try_end_23} :catch_23

    :catch_23
    const/4 v1, 0x5

    :try_start_24
    aput v1, v0, v5
    :try_end_26
    .catch Ljava/lang/NoSuchFieldError; {:try_start_24 .. :try_end_26} :catch_26

    :catch_26
    sput-object v0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$c;->a:[I

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView.d (studio.scillarium.ottnavigator.ui.views.PlayerLayerOverlayView$d)
.class public final Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final synthetic c:I

.field public final synthetic d:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ljava/util/concurrent/atomic/AtomicInteger;ILstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    iput p3, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;->c:I

    iput-object p4, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;->d:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;->d:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;

    :try_start_2
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_f

    goto :goto_2b

    :cond_f
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_2b

    :catch_16
    move-exception v0

    goto :goto_2c

    :cond_18
    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    iget v2, p0, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView$d;->c:I

    if-ne v1, v2, :cond_2b

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2b} :catch_16

    :cond_2b
    :goto_2b
    return-void

    :goto_2c
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
