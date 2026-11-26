###### Class studio.scillarium.ottnavigator.ui.views.ShowDescriptionViewVodGallery (studio.scillarium.ottnavigator.ui.views.ShowDescriptionViewVodGallery)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionViewVodGallery;
.super Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setPosterAllowedAlways(Z)V

    invoke-virtual {p0, v0}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setDescriptionManualScrollAllowed(Z)V

    return-void
.end method


# virtual methods
.method public final f()V
    .registers 1

    return-void
.end method

.method public final g()I
    .registers 2

    const v0, 0x7f0d01b9

    return v0
.end method

.method public setLargePreview(Z)V
    .registers 2

    return-void
.end method
