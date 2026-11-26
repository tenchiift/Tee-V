###### Class com.huawei.openalliance.ad.utils.bg (com.huawei.openalliance.ad.utils.bg)
.class public Lcom/huawei/openalliance/ad/utils/bg;
.super Ljava/lang/Object;


# static fields
.field private static final Code:I = 0x12c


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/view/ViewGroup;)V
    .registers 5

    if-eqz p0, :cond_3b

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_3b

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v0, :cond_21

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_1e

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1e

    const/4 v0, 0x1

    goto :goto_22

    :cond_1e
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_21
    const/4 v0, 0x0

    :goto_22
    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_2e

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_2e
    if-nez v0, :cond_3b

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-eq v0, v1, :cond_3b

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_3b
    return-void
.end method

.method public static Code(Landroid/view/View;I)Z
    .registers 4

    const/16 v0, 0x12c

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/View;III)Z

    move-result p0

    return p0
.end method

.method public static Code(Landroid/view/View;III)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_42

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-ne v1, p1, :cond_a

    goto :goto_42

    :cond_a
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x1

    if-nez p1, :cond_11

    const/4 v0, 0x1

    :cond_11
    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    const/4 v3, 0x0

    goto :goto_1a

    :cond_18
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_1a
    if-eqz v0, :cond_1d

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    invoke-virtual {p0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    :cond_27
    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v3, p1}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    int-to-long p1, p2

    invoke-virtual {v0, p1, p2}, Landroid/view/animation/Animation;->setDuration(J)V

    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p1}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    if-lez p3, :cond_3e

    int-to-long p1, p3

    invoke-virtual {v0, p1, p2}, Landroid/view/animation/Animation;->setStartOffset(J)V

    :cond_3e
    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return v1

    :cond_42
    :goto_42
    return v0
.end method

.method public static Code(Landroid/view/View;Z)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    const/4 p1, 0x0

    goto :goto_7

    :cond_5
    const/16 p1, 0x8

    :goto_7
    if-eqz p0, :cond_14

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eq v1, p1, :cond_14

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    const/4 p0, 0x1

    return p0

    :cond_14
    return v0
.end method
