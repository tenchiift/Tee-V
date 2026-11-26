###### Class studio.scillarium.ottnavigator.ui.views.StudioVideoView (studio.scillarium.ottnavigator.ui.views.StudioVideoView)
.class public Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;
.super Landroid/widget/FrameLayout;


# instance fields
.field public final a:Landroid/view/SurfaceView;

.field public final b:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/view/View;

.field public final e:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final f:Landroid/widget/TextView;

.field public final g:Landroid/widget/TextView;

.field public final h:Ltg/h;

.field public i:Lng/e;

.field public j:Lfg/c;

.field public k:Z


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/StudioActivity;)V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const v0, 0x7f0d01c0

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a1161

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/SurfaceView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->a:Landroid/view/SurfaceView;

    const v0, 0x7f0a130a

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->b:Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    const v0, 0x7f0a11d9

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->c:Landroid/widget/TextView;

    const v0, 0x7f0a11d8

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->d:Landroid/view/View;

    const v0, 0x7f0a0470

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->e:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a0477

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->f:Landroid/widget/TextView;

    const v0, 0x7f0a0351

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->g:Landroid/widget/TextView;

    sget-object v0, Lkg/g3;->A3:Lkg/g3;

    invoke-virtual {v0}, Lkg/g3;->p()I

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_66

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    xor-int/2addr v0, v2

    :cond_66
    const/4 v3, 0x3

    if-ne v0, v3, :cond_70

    invoke-static {}, Lhg/b;->b()Z

    move-result v4

    if-nez v4, :cond_70

    const/4 v0, 0x1

    :cond_70
    if-eq v0, v2, :cond_92

    if-eq v0, v3, :cond_8c

    const/4 v2, 0x5

    if-eq v0, v2, :cond_86

    const/4 v2, 0x6

    if-eq v0, v2, :cond_7f

    invoke-static {p1}, Ltg/h$a;->a(Landroid/content/Context;)Ltg/b;

    move-result-object p1

    goto :goto_96

    :cond_7f
    new-instance v0, Ltg/a;

    invoke-direct {v0, p1}, Ltg/h;-><init>(Landroid/content/Context;)V

    :goto_84
    move-object p1, v0

    goto :goto_96

    :cond_86
    new-instance v0, Ltg/e;

    invoke-direct {v0, p1}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_84

    :cond_8c
    new-instance v0, Ltg/f;

    invoke-direct {v0, p1}, Ltg/h;-><init>(Landroid/content/Context;)V

    goto :goto_84

    :cond_92
    invoke-static {p1}, Ltg/h$a;->a(Landroid/content/Context;)Ltg/b;

    move-result-object p1

    :goto_96
    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->h:Ltg/h;

    iput-boolean v1, p1, Ltg/h;->e:Z

    return-void
.end method


# virtual methods
.method public final a(Lng/e;Lfg/c;Lah/b5;)V
    .registers 14

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->i:Lng/e;

    if-eqz v0, :cond_d

    invoke-virtual {v0, p1}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    const/4 v0, 0x1

    const/4 v4, 0x1

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_f
    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->i:Lng/e;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->j:Lfg/c;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v8

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lrh/w;

    move-object v3, p0

    move-object v7, p1

    move-object v6, p2

    move-object v5, p3

    invoke-direct/range {v1 .. v7}, Lrh/w;-><init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;ZLpc/a;Lfg/c;Lng/e;)V

    const-wide/16 p1, 0x0

    cmp-long p3, v8, p1

    if-gtz p3, :cond_3f

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3f
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v1, v8, v9}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final getChannel()Lng/e;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->i:Lng/e;

    return-object v0
.end method

.method public final getChannelIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->e:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    return-object v0
.end method

.method public final getChannelTitle()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->f:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getEpg()Lfg/c;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->j:Lfg/c;

    return-object v0
.end method

.method public final getPlayer()Ltg/h;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->h:Ltg/h;

    return-object v0
.end method

.method public final getShowTitle()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->g:Landroid/widget/TextView;

    return-object v0
.end method

.method public final getTextHolder()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->d:Landroid/view/View;

    return-object v0
.end method

.method public final getTextIndex()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->c:Landroid/widget/TextView;

    return-object v0
.end method
