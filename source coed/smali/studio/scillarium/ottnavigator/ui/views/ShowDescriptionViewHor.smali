###### Class studio.scillarium.ottnavigator.ui.views.ShowDescriptionViewHor (studio.scillarium.ottnavigator.ui.views.ShowDescriptionViewHor)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;
.super Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;


# instance fields
.field public V:I

.field public W:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0xdc

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->V:I

    const/16 p1, 0x78

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->W:I

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setPosterAllowedAlways(Z)V

    return-void
.end method


# virtual methods
.method public final f()V
    .registers 8

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getVideoPreviewAllowed()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_76

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getShowVideoPreview()Ljava/lang/Boolean;

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getMediaVideoSizeInitialized()Z

    move-result v0

    if-nez v0, :cond_76

    invoke-virtual {p0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMediaVideoSizeInitialized(Z)V

    const v0, 0x7f0a0c29

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    sget-boolean v3, Lvh/m1;->a:Z

    iget v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->V:I

    invoke-static {v3}, Lvh/m1;->m(I)I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getCodecForPreview()I

    move-result v2

    if-eq v2, v1, :cond_52

    const/4 v3, 0x3

    if-eq v2, v3, :cond_52

    new-instance v2, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x6

    invoke-direct {v2, v3, v4, v5}, Lstudio/scillarium/ottnavigator/ui/views/SafeVideoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_5b

    :cond_52
    new-instance v2, Landroid/view/SurfaceView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    :goto_5b
    invoke-virtual {v2, v1}, Landroid/view/SurfaceView;->setZOrderMediaOverlay(Z)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/SurfaceView;->setAlpha(F)V

    invoke-virtual {p0, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setVideoPreview(Landroid/view/View;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->W:I

    invoke-static {v4}, Lvh/m1;->m(I)I

    move-result v4

    const/16 v5, 0x11

    const/4 v6, -0x1

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_76
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getMediaSizeInitialized()Z

    move-result v0

    if-nez v0, :cond_9d

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getPoster()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_9a

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_9a

    sget-boolean v2, Lvh/m1;->a:Z

    iget v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->V:I

    invoke-static {v2}, Lvh/m1;->m(I)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->W:I

    invoke-static {v2}, Lvh/m1;->m(I)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_9a
    invoke-virtual {p0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setMediaSizeInitialized(Z)V

    :cond_9d
    invoke-super {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->f()V

    return-void
.end method

.method public final g()I
    .registers 2

    const v0, 0x7f0d01b6

    return v0
.end method

.method public setLargePreview(Z)V
    .registers 3

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->set_largePreview(Z)V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->get_largePreview()Z

    move-result p1

    if-eqz p1, :cond_c

    const/16 p1, 0x160

    goto :goto_e

    :cond_c
    const/16 p1, 0xdc

    :goto_e
    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->V:I

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->get_largePreview()Z

    move-result p1

    if-eqz p1, :cond_19

    const/16 p1, 0xc0

    goto :goto_1b

    :cond_19
    const/16 p1, 0x78

    :goto_1b
    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->W:I

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getHolder()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_31

    sget-boolean v0, Lvh/m1;->a:Z

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->W:I

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_31
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->getPoster()Landroid/widget/ImageView;

    move-result-object p1

    if-eqz p1, :cond_4f

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    if-eqz p1, :cond_4f

    sget-boolean v0, Lvh/m1;->a:Z

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->V:I

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewHor;->W:I

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_4f
    return-void
.end method
