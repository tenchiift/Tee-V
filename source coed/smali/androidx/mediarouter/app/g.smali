###### Class androidx.mediarouter.app.g (androidx.mediarouter.app.g)
.class public final Landroidx/mediarouter/app/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# instance fields
.field public final synthetic a:Ljava/util/Map;

.field public final synthetic b:Ljava/util/Map;

.field public final synthetic c:Landroidx/mediarouter/app/f;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/app/f;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/g;->c:Landroidx/mediarouter/app/f;

    iput-object p2, p0, Landroidx/mediarouter/app/g;->a:Ljava/util/Map;

    iput-object p3, p0, Landroidx/mediarouter/app/g;->b:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final onGlobalLayout()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/mediarouter/app/g;->c:Landroidx/mediarouter/app/f;

    iget-object v2, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/ViewTreeObserver;->removeGlobalOnLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v2, v1, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    if-eqz v2, :cond_123

    iget-object v3, v1, Landroidx/mediarouter/app/f;->H:Ljava/util/HashSet;

    if-nez v3, :cond_17

    goto/16 :goto_123

    :cond_17
    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v2

    iget-object v3, v1, Landroidx/mediarouter/app/f;->H:Ljava/util/HashSet;

    invoke-virtual {v3}, Ljava/util/HashSet;->size()I

    move-result v3

    sub-int/2addr v2, v3

    new-instance v3, Landroidx/mediarouter/app/h;

    invoke-direct {v3, v1}, Landroidx/mediarouter/app/h;-><init>(Landroidx/mediarouter/app/f;)V

    iget-object v4, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v4}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2f
    iget-object v7, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    iget-object v8, v0, Landroidx/mediarouter/app/g;->a:Ljava/util/Map;

    iget-object v9, v0, Landroidx/mediarouter/app/g;->b:Ljava/util/Map;

    const/4 v10, 0x0

    if-ge v5, v7, :cond_b9

    iget-object v7, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    invoke-virtual {v7, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    add-int v11, v4, v5

    iget-object v12, v1, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    invoke-virtual {v12, v11}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/mediarouter/media/w$g;

    invoke-interface {v8, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/view/View;->getTop()I

    move-result v13

    if-eqz v12, :cond_5b

    iget v12, v12, Landroid/graphics/Rect;->top:I

    goto :goto_60

    :cond_5b
    iget v12, v1, Landroidx/mediarouter/app/f;->N:I

    mul-int v12, v12, v2

    add-int/2addr v12, v13

    :goto_60
    new-instance v14, Landroid/view/animation/AnimationSet;

    const/4 v15, 0x1

    invoke-direct {v14, v15}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    iget-object v15, v1, Landroidx/mediarouter/app/f;->G:Ljava/util/HashSet;

    if-eqz v15, :cond_82

    invoke-virtual {v15, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_82

    new-instance v12, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v12, v10, v10}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    iget v15, v1, Landroidx/mediarouter/app/f;->h0:I

    move-object/from16 v16, v11

    int-to-long v10, v15

    invoke-virtual {v12, v10, v11}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v14, v12}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    move v12, v13

    goto :goto_84

    :cond_82
    move-object/from16 v16, v11

    :goto_84
    new-instance v10, Landroid/view/animation/TranslateAnimation;

    sub-int/2addr v12, v13

    int-to-float v11, v12

    const/4 v12, 0x0

    invoke-direct {v10, v12, v12, v11, v12}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    iget v11, v1, Landroidx/mediarouter/app/f;->g0:I

    int-to-long v11, v11

    invoke-virtual {v10, v11, v12}, Landroid/view/animation/Animation;->setDuration(J)V

    invoke-virtual {v14, v10}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    const/4 v10, 0x1

    invoke-virtual {v14, v10}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    invoke-virtual {v14, v10}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    iget-object v11, v1, Landroidx/mediarouter/app/f;->j0:Landroid/view/animation/Interpolator;

    invoke-virtual {v14, v11}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    if-nez v6, :cond_a7

    invoke-virtual {v14, v3}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    const/4 v6, 0x1

    :cond_a7
    invoke-virtual {v7}, Landroid/view/View;->clearAnimation()V

    invoke-virtual {v7, v14}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    move-object/from16 v11, v16

    invoke-interface {v8, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v9, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2f

    :cond_b9
    invoke-interface {v9}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_c1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_123

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/w$g;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-interface {v8, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Rect;

    iget-object v7, v1, Landroidx/mediarouter/app/f;->H:Ljava/util/HashSet;

    invoke-virtual {v7, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f9

    new-instance v5, Landroidx/mediarouter/app/OverlayListView$a;

    invoke-direct {v5, v4, v6}, Landroidx/mediarouter/app/OverlayListView$a;-><init>(Landroid/graphics/drawable/BitmapDrawable;Landroid/graphics/Rect;)V

    const/4 v12, 0x0

    iput v12, v5, Landroidx/mediarouter/app/OverlayListView$a;->h:F

    iget v4, v1, Landroidx/mediarouter/app/f;->i0:I

    int-to-long v6, v4

    iput-wide v6, v5, Landroidx/mediarouter/app/OverlayListView$a;->e:J

    iget-object v4, v1, Landroidx/mediarouter/app/f;->j0:Landroid/view/animation/Interpolator;

    iput-object v4, v5, Landroidx/mediarouter/app/OverlayListView$a;->d:Landroid/view/animation/Interpolator;

    goto :goto_11b

    :cond_f9
    const/4 v12, 0x0

    iget v7, v1, Landroidx/mediarouter/app/f;->N:I

    mul-int v7, v7, v2

    new-instance v9, Landroidx/mediarouter/app/OverlayListView$a;

    invoke-direct {v9, v4, v6}, Landroidx/mediarouter/app/OverlayListView$a;-><init>(Landroid/graphics/drawable/BitmapDrawable;Landroid/graphics/Rect;)V

    iput v7, v9, Landroidx/mediarouter/app/OverlayListView$a;->g:I

    iget v4, v1, Landroidx/mediarouter/app/f;->g0:I

    int-to-long v6, v4

    iput-wide v6, v9, Landroidx/mediarouter/app/OverlayListView$a;->e:J

    iget-object v4, v1, Landroidx/mediarouter/app/f;->j0:Landroid/view/animation/Interpolator;

    iput-object v4, v9, Landroidx/mediarouter/app/OverlayListView$a;->d:Landroid/view/animation/Interpolator;

    new-instance v4, Landroidx/mediarouter/app/c;

    invoke-direct {v4, v1, v5}, Landroidx/mediarouter/app/c;-><init>(Landroidx/mediarouter/app/f;Landroidx/mediarouter/media/w$g;)V

    iput-object v4, v9, Landroidx/mediarouter/app/OverlayListView$a;->l:Landroidx/mediarouter/app/c;

    iget-object v4, v1, Landroidx/mediarouter/app/f;->I:Ljava/util/HashSet;

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-object v5, v9

    :goto_11b
    iget-object v4, v1, Landroidx/mediarouter/app/f;->D:Landroidx/mediarouter/app/OverlayListView;

    iget-object v4, v4, Landroidx/mediarouter/app/OverlayListView;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c1

    :cond_123
    :goto_123
    return-void
.end method
