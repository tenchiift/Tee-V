###### Class vh.e (vh.e)
.class public final Lvh/e;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(JLpc/a;)V
    .registers 10

    sget-object v0, Lkg/f3;->B:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_a

    goto :goto_54

    :cond_a
    invoke-interface {p2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    if-eqz p2, :cond_54

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    sget-object v2, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v3, 0x2

    new-array v4, v3, [F

    fill-array-data v4, :array_56

    invoke-static {p2, v2, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    sget-object v4, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v5, v3, [F

    fill-array-data v5, :array_5e

    invoke-static {p2, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v4

    sget-object v5, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v6, v3, [F

    fill-array-data v6, :array_66

    invoke-static {p2, v5, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    const/4 v5, 0x3

    new-array v5, v5, [Landroid/animation/Animator;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    aput-object v4, v5, v1

    aput-object p2, v5, v3

    invoke-virtual {v0, v5}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    invoke-virtual {v0, p0, p1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    new-instance p0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {p0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, p0}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    :cond_54
    :goto_54
    return-void

    nop

    :array_56
    .array-data 4
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
    .end array-data

    :array_5e
    .array-data 4
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
    .end array-data

    :array_66
    .array-data 4
        0x3e4ccccd    # 0.2f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static b(Lpc/a;)V
    .registers 3

    const/16 v0, 0xc8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1, p0}, Lvh/e;->a(JLpc/a;)V

    return-void
.end method

.method public static c(Landroid/view/View;JZZI)V
    .registers 13

    and-int/lit8 p5, p5, 0x20

    const/4 v0, 0x0

    if-eqz p5, :cond_7

    const/4 v4, 0x0

    goto :goto_8

    :cond_7
    move v4, p4

    :goto_8
    if-eqz p0, :cond_26

    sget-object p4, Lkg/f3;->B:Lcg/z;

    invoke-virtual {p4}, Lcg/z;->d()I

    move-result p4

    const/4 p5, 0x1

    if-ge p4, p5, :cond_14

    goto :goto_26

    :cond_14
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p4

    new-instance v1, Lvh/c;

    move-object v2, p0

    move-wide v5, p1

    move v3, p3

    invoke-direct/range {v1 .. v6}, Lvh/c;-><init>(Landroid/view/View;ZZJ)V

    invoke-virtual {p4, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_26
    :goto_26
    return-void
.end method

.method public static d(Landroidx/recyclerview/widget/RecyclerView;IIII)V
    .registers 9

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    if-ne p1, p2, :cond_9

    if-ne p3, p4, :cond_9

    return-void

    :cond_9
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    const/4 v2, 0x0

    if-eq p1, p2, :cond_35

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-eqz p1, :cond_18

    goto :goto_19

    :cond_18
    move-object v3, v2

    :goto_19
    if-eqz v3, :cond_20

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_22

    :cond_20
    div-int/lit8 p1, p2, 0xa

    :goto_22
    filled-new-array {p1, p2}, [I

    move-result-object p1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object p1

    new-instance p2, Lvh/a;

    invoke-direct {p2, p0}, Lvh/a;-><init>(Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object p2, Lcc/r;->a:Lcc/r;

    goto :goto_36

    :cond_35
    move-object p1, v2

    :goto_36
    if-eq p3, p4, :cond_4a

    filled-new-array {p3, p4}, [I

    move-result-object p2

    invoke-static {p2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    new-instance p2, Lvh/b;

    invoke-direct {p2, p0}, Lvh/b;-><init>(Landroid/view/View;)V

    invoke-virtual {v2, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    sget-object p0, Lcc/r;->a:Lcc/r;

    :cond_4a
    const/4 p0, 0x2

    new-array p0, p0, [Landroid/animation/ValueAnimator;

    aput-object p1, p0, v0

    const/4 p1, 0x1

    aput-object v2, p0, p1

    invoke-static {p0}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    const-wide/16 p0, 0x55

    invoke-virtual {v1, p0, p1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    new-instance p0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {p0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v1, p0}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public static e(Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/net/Uri;Lag/a0;Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$c;Lstudio/scillarium/ottnavigator/ui/views/HudInfoView$d;I)V
    .registers 19

    and-int/lit8 v0, p6, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v8, v1

    goto :goto_8

    :cond_7
    move-object v8, p3

    :goto_8
    and-int/lit8 p3, p6, 0x10

    if-eqz p3, :cond_e

    move-object v5, v1

    goto :goto_10

    :cond_e
    move-object/from16 v5, p4

    :goto_10
    and-int/lit8 p3, p6, 0x20

    if-eqz p3, :cond_16

    move-object v10, v1

    goto :goto_18

    :cond_16
    move-object/from16 v10, p5

    :goto_18
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    instance-of v0, p3, Ljava/lang/Integer;

    if-eqz v0, :cond_23

    check-cast p3, Ljava/lang/Integer;

    goto :goto_24

    :cond_23
    move-object p3, v1

    :goto_24
    const/4 v0, 0x0

    if-eqz p3, :cond_2c

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    goto :goto_2d

    :cond_2c
    const/4 p3, 0x0

    :goto_2d
    rem-int/lit8 v2, p3, 0x2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_38

    new-instance v2, Lcc/j;

    invoke-direct {v2, p0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3d

    :cond_38
    new-instance v2, Lcc/j;

    invoke-direct {v2, p1, p0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_3d
    iget-object v4, v2, Lcc/j;->a:Ljava/lang/Object;

    move-object v9, v4

    check-cast v9, Landroid/widget/ImageView;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Landroid/widget/ImageView;

    add-int/2addr p3, v3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p0, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p0

    instance-of p3, p0, Ljava/lang/Integer;

    if-eqz p3, :cond_59

    check-cast p0, Ljava/lang/Integer;

    goto :goto_5a

    :cond_59
    move-object p0, v1

    :goto_5a
    if-eqz p0, :cond_60

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_60
    add-int/lit8 v7, v0, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    sget-object p0, Lzc/r0;->a:Lgd/c;

    sget-object p0, Led/r;->a:Lad/g;

    invoke-static {p0}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object p0

    move-object v3, v2

    new-instance v2, Lvh/d;

    const/4 v11, 0x0

    move-object v6, p1

    move-object v4, p2

    invoke-direct/range {v2 .. v11}, Lvh/d;-><init>(Landroid/widget/ImageView;Landroid/net/Uri;Lpc/l;Landroid/widget/ImageView;ILag/a0;Landroid/widget/ImageView;Lpc/l;Lgc/d;)V

    const/4 p1, 0x3

    invoke-static {p0, v1, v2, p1}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    return-void
.end method

###### Class vh.a (vh.a)
.class public final synthetic Lvh/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/a;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    iget-object v0, p0, Lvh/a;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

###### Class vh.b (vh.b)
.class public final synthetic Lvh/b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic a:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/b;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .registers 4

    iget-object v0, p0, Lvh/b;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void
.end method
