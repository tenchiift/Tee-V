###### Class studio.scillarium.ottnavigator.ui.views.ListWDesc (studio.scillarium.ottnavigator.ui.views.ListWDesc)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;
.super Landroid/widget/FrameLayout;


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final b:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final c:Landroid/view/View;

.field public final d:Landroidx/recyclerview/widget/RecyclerView;

.field public final e:Landroid/view/View;

.field public final f:Landroid/view/View;

.field public final g:Landroid/view/View;

.field public final h:Landroid/view/View;

.field public final i:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 15

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p2, 0x7f0d0106

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p2, 0x7f0a0ae7

    invoke-virtual {p0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->a:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const v1, 0x7f0a0ae8

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->b:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const v2, 0x7f0a0ba9

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->c:Landroid/view/View;

    const v3, 0x7f0a093f

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->d:Landroidx/recyclerview/widget/RecyclerView;

    const v3, 0x7f0a0ee2

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->e:Landroid/view/View;

    const v3, 0x7f0a0ba5

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->f:Landroid/view/View;

    const v3, 0x7f0a0ba6

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->g:Landroid/view/View;

    const v3, 0x7f0a0ba7

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->h:Landroid/view/View;

    const v3, 0x7f0a0ba8

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->i:Landroid/widget/TextView;

    sget-boolean v3, Lvh/m1;->a:Z

    invoke-static {p1}, Lvh/m1;->l(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v3

    if-eqz v3, :cond_76

    const/16 v3, 0x37

    goto :goto_81

    :cond_76
    if-eqz p1, :cond_7b

    const/16 v3, 0x64

    goto :goto_81

    :cond_7b
    sget-object v3, Lkg/f3;->K:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->d()I

    move-result v3

    :goto_81
    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v4

    const/4 v5, -0x1

    if-eqz v4, :cond_8a

    :goto_88
    const/4 v4, -0x1

    goto :goto_93

    :cond_8a
    if-eqz p1, :cond_8d

    goto :goto_88

    :cond_8d
    sget-object v4, Lkg/f3;->J:Lcg/z;

    invoke-virtual {v4}, Lcg/z;->d()I

    move-result v4

    :goto_93
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/high16 v11, 0x42c80000    # 100.0f

    if-eq v4, v5, :cond_c5

    if-eqz v4, :cond_b9

    if-eq v4, v10, :cond_b0

    goto :goto_cd

    :cond_b0
    int-to-float v3, v3

    sub-float/2addr v11, v3

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v3, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    goto :goto_cd

    :cond_b9
    int-to-float v3, v3

    sub-float/2addr v11, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v11, v4

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v3, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    goto :goto_cd

    :cond_c5
    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    int-to-float v3, v3

    sub-float/2addr v11, v3

    iput v11, v8, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    iput v3, v6, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    :goto_cd
    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result v3

    const/4 v4, 0x4

    if-nez v3, :cond_e5

    sget-object v3, Lkg/g3;->q1:Lkg/g3;

    invoke-virtual {v3, v10}, Lkg/g3;->l(Z)Z

    move-result v3

    if-eqz v3, :cond_de

    if-eqz p1, :cond_e5

    :cond_de
    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_10d

    :cond_e5
    iget p1, v7, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/high16 v3, 0x41f00000    # 30.0f

    cmpg-float p1, p1, v3

    if-gez p1, :cond_fa

    iget p1, v8, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    cmpg-float p1, p1, v3

    if-gez p1, :cond_fa

    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_10d

    :cond_fa
    iget p1, v8, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    cmpl-float p1, p1, v3

    if-ltz p1, :cond_107

    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_10d

    :cond_107
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_10d
    invoke-virtual {v2, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p2, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public final getGrid()Landroidx/recyclerview/widget/RecyclerView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->d:Landroidx/recyclerview/widget/RecyclerView;

    return-object v0
.end method

.method public final getListHeading()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->f:Landroid/view/View;

    return-object v0
.end method

.method public final getListHeadingLeft()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->g:Landroid/view/View;

    return-object v0
.end method

.method public final getListHeadingRight()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->h:Landroid/view/View;

    return-object v0
.end method

.method public final getListHeadingText()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;->i:Landroid/widget/TextView;

    return-object v0
.end method
