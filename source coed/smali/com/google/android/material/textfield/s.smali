###### Class com.google.android.material.textfield.s (com.google.android.material.textfield.s)
.class public final Lcom/google/android/material/textfield/s;
.super Ljava/lang/Object;


# instance fields
.field public A:Landroid/content/res/ColorStateList;

.field public B:Landroid/graphics/Typeface;

.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:Landroid/animation/TimeInterpolator;

.field public final e:Landroid/animation/TimeInterpolator;

.field public final f:Landroid/animation/TimeInterpolator;

.field public final g:Landroid/content/Context;

.field public final h:Lcom/google/android/material/textfield/TextInputLayout;

.field public i:Landroid/widget/LinearLayout;

.field public j:I

.field public k:Landroid/widget/FrameLayout;

.field public l:Landroid/animation/AnimatorSet;

.field public final m:F

.field public n:I

.field public o:I

.field public p:Ljava/lang/CharSequence;

.field public q:Z

.field public r:Landroidx/appcompat/widget/AppCompatTextView;

.field public s:Ljava/lang/CharSequence;

.field public t:I

.field public u:I

.field public v:Landroid/content/res/ColorStateList;

.field public w:Ljava/lang/CharSequence;

.field public x:Z

.field public y:Landroidx/appcompat/widget/AppCompatTextView;

.field public z:I


# direct methods
.method public constructor <init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/material/textfield/s;->g:Landroid/content/Context;

    iput-object p1, p0, Lcom/google/android/material/textfield/s;->h:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0700ca

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/google/android/material/textfield/s;->m:F

    const/16 p1, 0xd9

    const v1, 0x7f040464

    invoke-static {v0, v1, p1}, Lf9/c;->c(Landroid/content/Context;II)I

    move-result p1

    iput p1, p0, Lcom/google/android/material/textfield/s;->a:I

    const p1, 0x7f040460

    const/16 v2, 0xa7

    invoke-static {v0, p1, v2}, Lf9/c;->c(Landroid/content/Context;II)I

    move-result p1

    iput p1, p0, Lcom/google/android/material/textfield/s;->b:I

    invoke-static {v0, v1, v2}, Lf9/c;->c(Landroid/content/Context;II)I

    move-result p1

    iput p1, p0, Lcom/google/android/material/textfield/s;->c:I

    sget-object p1, Lo8/a;->d:Ll1/c;

    const v1, 0x7f040469

    invoke-static {v0, v1, p1}, Lf9/c;->d(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/textfield/s;->d:Landroid/animation/TimeInterpolator;

    sget-object p1, Lo8/a;->a:Landroid/view/animation/LinearInterpolator;

    invoke-static {v0, v1, p1}, Lf9/c;->d(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/material/textfield/s;->e:Landroid/animation/TimeInterpolator;

    const v1, 0x7f04046c

    invoke-static {v0, v1, p1}, Lf9/c;->d(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/textfield/s;->f:Landroid/animation/TimeInterpolator;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/appcompat/widget/AppCompatTextView;I)V
    .registers 9

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    const/4 v1, -0x2

    const/4 v2, 0x0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->k:Landroid/widget/FrameLayout;

    if-nez v0, :cond_3c

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/google/android/material/textfield/s;->g:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    const/4 v4, -0x1

    iget-object v5, p0, Lcom/google/android/material/textfield/s;->h:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v5, v0, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/material/textfield/s;->k:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v3, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/google/android/material/textfield/s;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v4, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v5}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Lcom/google/android/material/textfield/s;->b()V

    :cond_3c
    const/4 v0, 0x1

    if-eqz p2, :cond_4d

    if-ne p2, v0, :cond_42

    goto :goto_4d

    :cond_42
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_57

    :cond_4d
    :goto_4d
    iget-object p2, p0, Lcom/google/android/material/textfield/s;->k:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/google/android/material/textfield/s;->k:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_57
    iget-object p1, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget p1, p0, Lcom/google/android/material/textfield/s;->j:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/google/android/material/textfield/s;->j:I

    return-void
.end method

.method public final b()V
    .registers 9

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_53

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->h:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v1

    if-eqz v1, :cond_53

    invoke-virtual {v0}, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/material/textfield/s;->g:Landroid/content/Context;

    invoke-static {v1}, Li9/c;->f(Landroid/content/Context;)Z

    move-result v2

    iget-object v3, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingStart()I

    move-result v4

    const v5, 0x7f07044d

    if-eqz v2, :cond_29

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v4

    :cond_29
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f07044c

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    if-eqz v2, :cond_41

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f07044e

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    :cond_41
    invoke-virtual {v0}, Landroid/view/View;->getPaddingEnd()I

    move-result v0

    if-eqz v2, :cond_4f

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    :cond_4f
    const/4 v1, 0x0

    invoke-virtual {v3, v4, v6, v0, v1}, Landroid/view/View;->setPaddingRelative(IIII)V

    :cond_53
    return-void
.end method

.method public final c()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->l:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_7
    return-void
.end method

.method public final d(Ljava/util/ArrayList;ZLandroidx/appcompat/widget/AppCompatTextView;III)V
    .registers 14

    if-eqz p3, :cond_68

    if-nez p2, :cond_5

    goto :goto_68

    :cond_5
    if-eq p4, p6, :cond_9

    if-ne p4, p5, :cond_68

    :cond_9
    const/4 p2, 0x0

    const/4 v0, 0x1

    if-ne p6, p4, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    const/4 v2, 0x0

    if-eqz v1, :cond_16

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_17

    :cond_16
    const/4 v3, 0x0

    :goto_17
    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v5, v0, [F

    aput v3, v5, p2

    invoke-static {p3, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    iget v4, p0, Lcom/google/android/material/textfield/s;->c:I

    if-eqz v1, :cond_29

    iget v5, p0, Lcom/google/android/material/textfield/s;->b:I

    int-to-long v5, v5

    goto :goto_2a

    :cond_29
    int-to-long v5, v4

    :goto_2a
    invoke-virtual {v3, v5, v6}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    if-eqz v1, :cond_32

    iget-object v1, p0, Lcom/google/android/material/textfield/s;->e:Landroid/animation/TimeInterpolator;

    goto :goto_34

    :cond_32
    iget-object v1, p0, Lcom/google/android/material/textfield/s;->f:Landroid/animation/TimeInterpolator;

    :goto_34
    invoke-virtual {v3, v1}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    if-ne p4, p6, :cond_3f

    if-eqz p5, :cond_3f

    int-to-long v5, v4

    invoke-virtual {v3, v5, v6}, Landroid/animation/Animator;->setStartDelay(J)V

    :cond_3f
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-ne p6, p4, :cond_68

    if-eqz p5, :cond_68

    sget-object p4, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    iget p5, p0, Lcom/google/android/material/textfield/s;->m:F

    neg-float p5, p5

    const/4 p6, 0x2

    new-array p6, p6, [F

    aput p5, p6, p2

    aput v2, p6, v0

    invoke-static {p3, p4, p6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p2

    iget p3, p0, Lcom/google/android/material/textfield/s;->a:I

    int-to-long p3, p3

    invoke-virtual {p2, p3, p4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    iget-object p3, p0, Lcom/google/android/material/textfield/s;->d:Landroid/animation/TimeInterpolator;

    invoke-virtual {p2, p3}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-long p3, v4

    invoke-virtual {p2, p3, p4}, Landroid/animation/Animator;->setStartDelay(J)V

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_68
    :goto_68
    return-void
.end method

.method public final e(I)Landroid/widget/TextView;
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    iget-object p1, p0, Lcom/google/android/material/textfield/s;->y:Landroidx/appcompat/widget/AppCompatTextView;

    return-object p1

    :cond_b
    iget-object p1, p0, Lcom/google/android/material/textfield/s;->r:Landroidx/appcompat/widget/AppCompatTextView;

    return-object p1
.end method

.method public final f()V
    .registers 5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/material/textfield/s;->p:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/google/android/material/textfield/s;->c()V

    iget v0, p0, Lcom/google/android/material/textfield/s;->n:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1e

    iget-boolean v0, p0, Lcom/google/android/material/textfield/s;->x:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->w:Ljava/lang/CharSequence;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    const/4 v0, 0x2

    iput v0, p0, Lcom/google/android/material/textfield/s;->o:I

    goto :goto_1e

    :cond_1b
    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/material/textfield/s;->o:I

    :cond_1e
    :goto_1e
    iget v0, p0, Lcom/google/android/material/textfield/s;->n:I

    iget v1, p0, Lcom/google/android/material/textfield/s;->o:I

    iget-object v2, p0, Lcom/google/android/material/textfield/s;->r:Landroidx/appcompat/widget/AppCompatTextView;

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lcom/google/android/material/textfield/s;->h(Landroidx/appcompat/widget/AppCompatTextView;Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/google/android/material/textfield/s;->i(IIZ)V

    return-void
.end method

.method public final g(Landroidx/appcompat/widget/AppCompatTextView;I)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    goto :goto_23

    :cond_5
    const/4 v1, 0x1

    if-eqz p2, :cond_a

    if-ne p2, v1, :cond_12

    :cond_a
    iget-object p2, p0, Lcom/google/android/material/textfield/s;->k:Landroid/widget/FrameLayout;

    if-eqz p2, :cond_12

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_15

    :cond_12
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :goto_15
    iget p1, p0, Lcom/google/android/material/textfield/s;->j:I

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/google/android/material/textfield/s;->j:I

    iget-object p2, p0, Lcom/google/android/material/textfield/s;->i:Landroid/widget/LinearLayout;

    if-nez p1, :cond_23

    const/16 p1, 0x8

    invoke-virtual {p2, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_23
    :goto_23
    return-void
.end method

.method public final h(Landroidx/appcompat/widget/AppCompatTextView;Ljava/lang/CharSequence;)Z
    .registers 5

    iget-object v0, p0, Lcom/google/android/material/textfield/s;->h:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v0}, Landroid/view/View;->isLaidOut()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-virtual {v0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, p0, Lcom/google/android/material/textfield/s;->o:I

    iget v1, p0, Lcom/google/android/material/textfield/s;->n:I

    if-ne v0, v1, :cond_20

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Landroidx/appcompat/widget/AppCompatTextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_22

    :cond_20
    const/4 p1, 0x1

    return p1

    :cond_22
    const/4 p1, 0x0

    return p1
.end method

.method public final i(IIZ)V
    .registers 21

    move-object/from16 v0, p0

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p3

    if-ne v5, v6, :cond_b

    return-void

    :cond_b
    const/4 v8, 0x0

    if-eqz v7, :cond_7d

    new-instance v9, Landroid/animation/AnimatorSet;

    invoke-direct {v9}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v9, v0, Lcom/google/android/material/textfield/s;->l:Landroid/animation/AnimatorSet;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-boolean v2, v0, Lcom/google/android/material/textfield/s;->x:Z

    iget-object v3, v0, Lcom/google/android/material/textfield/s;->y:Landroidx/appcompat/widget/AppCompatTextView;

    const/4 v4, 0x2

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/material/textfield/s;->d(Ljava/util/ArrayList;ZLandroidx/appcompat/widget/AppCompatTextView;III)V

    iget-boolean v2, v0, Lcom/google/android/material/textfield/s;->q:Z

    iget-object v3, v0, Lcom/google/android/material/textfield/s;->r:Landroidx/appcompat/widget/AppCompatTextView;

    const/4 v4, 0x1

    move/from16 v5, p1

    move/from16 v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/google/android/material/textfield/s;->d(Ljava/util/ArrayList;ZLandroidx/appcompat/widget/AppCompatTextView;III)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x0

    :goto_36
    if-ge v10, v2, :cond_4e

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/animation/Animator;

    invoke-virtual {v11}, Landroid/animation/Animator;->getStartDelay()J

    move-result-wide v12

    invoke-virtual {v11}, Landroid/animation/Animator;->getDuration()J

    move-result-wide v14

    add-long/2addr v14, v12

    invoke-static {v3, v4, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    add-int/lit8 v10, v10, 0x1

    goto :goto_36

    :cond_4e
    filled-new-array {v5, v5}, [I

    move-result-object v2

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    invoke-virtual {v1, v5, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v9, v1}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    invoke-virtual/range {p0 .. p1}, Lcom/google/android/material/textfield/s;->e(I)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v6}, Lcom/google/android/material/textfield/s;->e(I)Landroid/widget/TextView;

    move-result-object v5

    new-instance v0, Lcom/google/android/material/textfield/s$a;

    move-object/from16 v1, p0

    move/from16 v4, p1

    move v2, v6

    invoke-direct/range {v0 .. v5}, Lcom/google/android/material/textfield/s$a;-><init>(Lcom/google/android/material/textfield/s;ILandroid/widget/TextView;ILandroid/widget/TextView;)V

    move-object/from16 v16, v1

    move-object v1, v0

    move-object/from16 v0, v16

    invoke-virtual {v9, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v9}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_a5

    :cond_7d
    if-ne v5, v6, :cond_80

    goto :goto_a5

    :cond_80
    if-eqz v6, :cond_90

    invoke-virtual {v0, v6}, Lcom/google/android/material/textfield/s;->e(I)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_90

    invoke-virtual {v1, v8}, Landroid/view/View;->setVisibility(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    :cond_90
    if-eqz v5, :cond_a3

    invoke-virtual/range {p0 .. p1}, Lcom/google/android/material/textfield/s;->e(I)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v1, :cond_a3

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x1

    if-ne v5, v2, :cond_a3

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_a3
    iput v6, v0, Lcom/google/android/material/textfield/s;->n:I

    :goto_a5
    iget-object v1, v0, Lcom/google/android/material/textfield/s;->h:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputLayout;->t()V

    invoke-virtual {v1, v7, v8}, Lcom/google/android/material/textfield/TextInputLayout;->w(ZZ)V

    invoke-virtual {v1}, Lcom/google/android/material/textfield/TextInputLayout;->z()V

    return-void
.end method

###### Class com.google.android.material.textfield.s.a (com.google.android.material.textfield.s$a)
.class public final Lcom/google/android/material/textfield/s$a;
.super Landroid/animation/AnimatorListenerAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/widget/TextView;

.field public final synthetic c:I

.field public final synthetic d:Landroid/widget/TextView;

.field public final synthetic e:Lcom/google/android/material/textfield/s;


# direct methods
.method public constructor <init>(Lcom/google/android/material/textfield/s;ILandroid/widget/TextView;ILandroid/widget/TextView;)V
    .registers 6

    iput-object p1, p0, Lcom/google/android/material/textfield/s$a;->e:Lcom/google/android/material/textfield/s;

    iput p2, p0, Lcom/google/android/material/textfield/s$a;->a:I

    iput-object p3, p0, Lcom/google/android/material/textfield/s$a;->b:Landroid/widget/TextView;

    iput p4, p0, Lcom/google/android/material/textfield/s$a;->c:I

    iput-object p5, p0, Lcom/google/android/material/textfield/s$a;->d:Landroid/widget/TextView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .registers 5

    iget p1, p0, Lcom/google/android/material/textfield/s$a;->a:I

    iget-object v0, p0, Lcom/google/android/material/textfield/s$a;->e:Lcom/google/android/material/textfield/s;

    iput p1, v0, Lcom/google/android/material/textfield/s;->n:I

    const/4 p1, 0x0

    iput-object p1, v0, Lcom/google/android/material/textfield/s;->l:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/google/android/material/textfield/s$a;->b:Landroid/widget/TextView;

    if-eqz v1, :cond_1d

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget v1, p0, Lcom/google/android/material/textfield/s$a;->c:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1d

    iget-object v0, v0, Lcom/google/android/material/textfield/s;->r:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v0, :cond_1d

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1d
    iget-object p1, p0, Lcom/google/android/material/textfield/s$a;->d:Landroid/widget/TextView;

    if-eqz p1, :cond_2a

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_2a
    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    iget-object p1, p0, Lcom/google/android/material/textfield/s$a;->d:Landroid/widget/TextView;

    if-eqz p1, :cond_c

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_c
    return-void
.end method
