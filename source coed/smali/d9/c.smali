###### Class d9.c (d9.c)
.class public final Ld9/c;
.super Ljava/lang/Object;


# instance fields
.field public final A:Landroid/text/TextUtils$TruncateAt;

.field public B:Ljava/lang/CharSequence;

.field public C:Ljava/lang/CharSequence;

.field public D:Z

.field public final E:Z

.field public F:F

.field public G:F

.field public H:F

.field public I:F

.field public J:F

.field public K:I

.field public L:I

.field public M:[I

.field public N:Z

.field public final O:Landroid/text/TextPaint;

.field public final P:Landroid/text/TextPaint;

.field public Q:Landroid/animation/TimeInterpolator;

.field public R:Landroid/animation/TimeInterpolator;

.field public S:F

.field public T:F

.field public U:F

.field public V:Landroid/content/res/ColorStateList;

.field public W:F

.field public X:F

.field public Y:F

.field public Z:Landroid/text/StaticLayout;

.field public final a:Lcom/google/android/material/textfield/TextInputLayout;

.field public a0:F

.field public b:F

.field public b0:F

.field public final c:Landroid/graphics/Rect;

.field public c0:F

.field public final d:Landroid/graphics/Rect;

.field public d0:Ljava/lang/CharSequence;

.field public final e:Landroid/graphics/RectF;

.field public e0:I

.field public f:I

.field public f0:I

.field public g:I

.field public final g0:F

.field public h:F

.field public final h0:I

.field public i:F

.field public i0:I

.field public j:Landroid/content/res/ColorStateList;

.field public j0:I

.field public k:Landroid/content/res/ColorStateList;

.field public k0:Z

.field public l:I

.field public m:F

.field public n:F

.field public o:F

.field public p:F

.field public q:F

.field public r:F

.field public s:Landroid/graphics/Typeface;

.field public t:Landroid/graphics/Typeface;

.field public u:Landroid/graphics/Typeface;

.field public v:Landroid/graphics/Typeface;

.field public w:Landroid/graphics/Typeface;

.field public x:Landroid/graphics/Typeface;

.field public y:Landroid/graphics/Typeface;

.field public z:Li9/a;


# direct methods
.method public constructor <init>(Lcom/google/android/material/textfield/TextInputLayout;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    iput v0, p0, Ld9/c;->f:I

    iput v0, p0, Ld9/c;->g:I

    const/high16 v0, 0x41700000    # 15.0f

    iput v0, p0, Ld9/c;->h:F

    iput v0, p0, Ld9/c;->i:F

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    iput-object v0, p0, Ld9/c;->A:Landroid/text/TextUtils$TruncateAt;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ld9/c;->E:Z

    iput v0, p0, Ld9/c;->e0:I

    iput v0, p0, Ld9/c;->f0:I

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ld9/c;->g0:F

    sget v0, Ld9/f;->n:I

    iput v0, p0, Ld9/c;->h0:I

    const/4 v0, -0x1

    iput v0, p0, Ld9/c;->i0:I

    iput v0, p0, Ld9/c;->j0:I

    iput-object p1, p0, Ld9/c;->a:Lcom/google/android/material/textfield/TextInputLayout;

    new-instance v0, Landroid/text/TextPaint;

    const/16 v1, 0x81

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Ld9/c;->O:Landroid/text/TextPaint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v1, p0, Ld9/c;->P:Landroid/text/TextPaint;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ld9/c;->d:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ld9/c;->c:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ld9/c;->e:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p0, p1}, Ld9/c;->i(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public static a(IFI)I
    .registers 8

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p1

    add-float/2addr v2, v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, p1

    add-float/2addr v3, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float v4, v4, p1

    add-float/2addr v4, v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float p0, p0, v0

    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result p2

    int-to-float p2, p2

    mul-float p2, p2, p1

    add-float/2addr p2, p0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-static {p0, p1, v0, p2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static h(FFFLandroid/animation/TimeInterpolator;)F
    .registers 4

    if-eqz p3, :cond_6

    invoke-interface {p3, p2}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p2

    :cond_6
    invoke-static {p0, p1, p2}, Lo8/a;->a(FFF)F

    move-result p0

    return p0
.end method

.method public static k(Landroid/graphics/Rect;IIII)Z
    .registers 6

    iget v0, p0, Landroid/graphics/Rect;->left:I

    if-ne v0, p1, :cond_12

    iget p1, p0, Landroid/graphics/Rect;->top:I

    if-ne p1, p2, :cond_12

    iget p1, p0, Landroid/graphics/Rect;->right:I

    if-ne p1, p3, :cond_12

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    if-ne p0, p4, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final b()V
    .registers 10

    iget v0, p0, Ld9/c;->b:F

    iget-object v1, p0, Ld9/c;->c:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    iget-object v3, p0, Ld9/c;->d:Landroid/graphics/Rect;

    iget v4, v3, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    iget-object v5, p0, Ld9/c;->Q:Landroid/animation/TimeInterpolator;

    invoke-static {v2, v4, v0, v5}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v2

    iget-object v4, p0, Ld9/c;->e:Landroid/graphics/RectF;

    iput v2, v4, Landroid/graphics/RectF;->left:F

    iget v2, p0, Ld9/c;->m:F

    iget v5, p0, Ld9/c;->n:F

    iget-object v6, p0, Ld9/c;->Q:Landroid/animation/TimeInterpolator;

    invoke-static {v2, v5, v0, v6}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v2

    iput v2, v4, Landroid/graphics/RectF;->top:F

    iget v2, v1, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    iget v5, v3, Landroid/graphics/Rect;->right:I

    int-to-float v5, v5

    iget-object v6, p0, Ld9/c;->Q:Landroid/animation/TimeInterpolator;

    invoke-static {v2, v5, v0, v6}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v2

    iput v2, v4, Landroid/graphics/RectF;->right:F

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    iget v2, v3, Landroid/graphics/Rect;->bottom:I

    int-to-float v2, v2

    iget-object v3, p0, Ld9/c;->Q:Landroid/animation/TimeInterpolator;

    invoke-static {v1, v2, v0, v3}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v1

    iput v1, v4, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, Ld9/c;->o:F

    iget v2, p0, Ld9/c;->p:F

    iget-object v3, p0, Ld9/c;->Q:Landroid/animation/TimeInterpolator;

    invoke-static {v1, v2, v0, v3}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v1

    iput v1, p0, Ld9/c;->q:F

    iget v1, p0, Ld9/c;->m:F

    iget v2, p0, Ld9/c;->n:F

    iget-object v3, p0, Ld9/c;->Q:Landroid/animation/TimeInterpolator;

    invoke-static {v1, v2, v0, v3}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v1

    iput v1, p0, Ld9/c;->r:F

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Ld9/c;->d(FZ)V

    iget-object v2, p0, Ld9/c;->a:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v2}, Landroid/view/View;->postInvalidateOnAnimation()V

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v4, v3, v0

    sget-object v5, Lo8/a;->b:Ll1/b;

    const/4 v6, 0x0

    invoke-static {v6, v3, v4, v5}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v4

    sub-float v4, v3, v4

    iput v4, p0, Ld9/c;->b0:F

    invoke-virtual {v2}, Landroid/view/View;->postInvalidateOnAnimation()V

    invoke-static {v3, v6, v0, v5}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v3

    iput v3, p0, Ld9/c;->c0:F

    invoke-virtual {v2}, Landroid/view/View;->postInvalidateOnAnimation()V

    iget-object v3, p0, Ld9/c;->k:Landroid/content/res/ColorStateList;

    iget-object v4, p0, Ld9/c;->j:Landroid/content/res/ColorStateList;

    iget-object v7, p0, Ld9/c;->O:Landroid/text/TextPaint;

    if-eq v3, v4, :cond_94

    invoke-virtual {p0, v4}, Ld9/c;->g(Landroid/content/res/ColorStateList;)I

    move-result v3

    iget-object v4, p0, Ld9/c;->k:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, v4}, Ld9/c;->g(Landroid/content/res/ColorStateList;)I

    move-result v4

    invoke-static {v3, v0, v4}, Ld9/c;->a(IFI)I

    move-result v3

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_9b

    :cond_94
    invoke-virtual {p0, v3}, Ld9/c;->g(Landroid/content/res/ColorStateList;)I

    move-result v3

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    :goto_9b
    iget v3, p0, Ld9/c;->W:F

    iget v4, p0, Ld9/c;->X:F

    cmpl-float v8, v3, v4

    if-eqz v8, :cond_ab

    invoke-static {v4, v3, v0, v5}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v3

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    goto :goto_ae

    :cond_ab
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    :goto_ae
    iget v3, p0, Ld9/c;->S:F

    invoke-static {v6, v3, v0}, Lo8/a;->a(FFF)F

    move-result v3

    iput v3, p0, Ld9/c;->H:F

    iget v3, p0, Ld9/c;->T:F

    invoke-static {v6, v3, v0}, Lo8/a;->a(FFF)F

    move-result v3

    iput v3, p0, Ld9/c;->I:F

    iget v3, p0, Ld9/c;->U:F

    invoke-static {v6, v3, v0}, Lo8/a;->a(FFF)F

    move-result v3

    iput v3, p0, Ld9/c;->J:F

    iget-object v3, p0, Ld9/c;->V:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, v3}, Ld9/c;->g(Landroid/content/res/ColorStateList;)I

    move-result v3

    invoke-static {v1, v0, v3}, Ld9/c;->a(IFI)I

    move-result v0

    iput v0, p0, Ld9/c;->K:I

    iget v1, p0, Ld9/c;->H:F

    iget v3, p0, Ld9/c;->I:F

    iget v4, p0, Ld9/c;->J:F

    invoke-virtual {v7, v1, v3, v4, v0}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    invoke-virtual {v2}, Landroid/view/View;->postInvalidateOnAnimation()V

    return-void
.end method

.method public final c(Ljava/lang/CharSequence;)Z
    .registers 4

    iget-object v0, p0, Ld9/c;->a:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    iget-boolean v0, p0, Ld9/c;->E:Z

    if-eqz v0, :cond_1f

    if-eqz v1, :cond_14

    sget-object v0, Lr0/c;->d:Lr0/c$d;

    goto :goto_16

    :cond_14
    sget-object v0, Lr0/c;->c:Lr0/c$d;

    :goto_16
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lr0/c$c;->b(Ljava/lang/CharSequence;I)Z

    move-result p1

    return p1

    :cond_1f
    return v1
.end method

.method public final d(FZ)V
    .registers 18

    move/from16 v0, p1

    iget-object v1, p0, Ld9/c;->B:Ljava/lang/CharSequence;

    if-nez v1, :cond_8

    goto/16 :goto_10d

    :cond_8
    iget-object v1, p0, Ld9/c;->d:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Ld9/c;->c:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v4, v0, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3727c5ac    # 1.0E-5f

    const/4 v6, 0x0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_61

    invoke-virtual {p0}, Ld9/c;->p()Z

    move-result v4

    if-eqz v4, :cond_2f

    iget v4, p0, Ld9/c;->i:F

    goto :goto_31

    :cond_2f
    iget v4, p0, Ld9/c;->h:F

    :goto_31
    invoke-virtual {p0}, Ld9/c;->p()Z

    move-result v5

    if-eqz v5, :cond_3a

    iget v5, p0, Ld9/c;->W:F

    goto :goto_3c

    :cond_3a
    iget v5, p0, Ld9/c;->X:F

    :goto_3c
    invoke-virtual {p0}, Ld9/c;->p()Z

    move-result v7

    if-eqz v7, :cond_45

    const/high16 v7, 0x3f800000    # 1.0f

    goto :goto_52

    :cond_45
    iget v7, p0, Ld9/c;->h:F

    iget v8, p0, Ld9/c;->i:F

    iget-object v9, p0, Ld9/c;->R:Landroid/animation/TimeInterpolator;

    invoke-static {v7, v8, v0, v9}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v7

    iget v8, p0, Ld9/c;->h:F

    div-float/2addr v7, v8

    :goto_52
    iput v7, p0, Ld9/c;->F:F

    invoke-virtual {p0}, Ld9/c;->p()Z

    move-result v7

    if-eqz v7, :cond_5b

    goto :goto_5c

    :cond_5b
    move v1, v2

    :goto_5c
    iget-object v2, p0, Ld9/c;->s:Landroid/graphics/Typeface;

    move-object v8, v2

    move v2, v1

    goto :goto_9c

    :cond_61
    iget v4, p0, Ld9/c;->h:F

    iget v7, p0, Ld9/c;->X:F

    iget-object v8, p0, Ld9/c;->v:Landroid/graphics/Typeface;

    sub-float v9, v0, v6

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpg-float v5, v9, v5

    if-gez v5, :cond_74

    iput v3, p0, Ld9/c;->F:F

    goto :goto_83

    :cond_74
    iget v5, p0, Ld9/c;->h:F

    iget v9, p0, Ld9/c;->i:F

    iget-object v10, p0, Ld9/c;->R:Landroid/animation/TimeInterpolator;

    invoke-static {v5, v9, v0, v10}, Ld9/c;->h(FFFLandroid/animation/TimeInterpolator;)F

    move-result v5

    iget v9, p0, Ld9/c;->h:F

    div-float/2addr v5, v9

    iput v5, p0, Ld9/c;->F:F

    :goto_83
    iget v5, p0, Ld9/c;->i:F

    iget v9, p0, Ld9/c;->h:F

    div-float/2addr v5, v9

    mul-float v9, v2, v5

    if-nez p2, :cond_9b

    cmpl-float v9, v9, v1

    if-lez v9, :cond_9b

    invoke-virtual {p0}, Ld9/c;->p()Z

    move-result v9

    if-eqz v9, :cond_9b

    div-float/2addr v1, v5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    :cond_9b
    move v5, v7

    :goto_9c
    const/high16 v1, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_a5

    iget v0, p0, Ld9/c;->e0:I

    goto :goto_a7

    :cond_a5
    iget v0, p0, Ld9/c;->f0:I

    :goto_a7
    iget-object v11, p0, Ld9/c;->O:Landroid/text/TextPaint;

    const/4 v1, 0x1

    const/4 v7, 0x0

    cmpl-float v6, v2, v6

    if-lez v6, :cond_106

    iget v6, p0, Ld9/c;->G:F

    cmpl-float v6, v6, v4

    if-eqz v6, :cond_b7

    const/4 v6, 0x1

    goto :goto_b8

    :cond_b7
    const/4 v6, 0x0

    :goto_b8
    iget v9, p0, Ld9/c;->Y:F

    cmpl-float v9, v9, v5

    if-eqz v9, :cond_c0

    const/4 v9, 0x1

    goto :goto_c1

    :cond_c0
    const/4 v9, 0x0

    :goto_c1
    iget-object v10, p0, Ld9/c;->y:Landroid/graphics/Typeface;

    if-eq v10, v8, :cond_c7

    const/4 v10, 0x1

    goto :goto_c8

    :cond_c7
    const/4 v10, 0x0

    :goto_c8
    iget-object v12, p0, Ld9/c;->Z:Landroid/text/StaticLayout;

    if-eqz v12, :cond_d7

    invoke-virtual {v12}, Landroid/text/Layout;->getWidth()I

    move-result v12

    int-to-float v12, v12

    cmpl-float v12, v2, v12

    if-eqz v12, :cond_d7

    const/4 v12, 0x1

    goto :goto_d8

    :cond_d7
    const/4 v12, 0x0

    :goto_d8
    iget v13, p0, Ld9/c;->L:I

    if-eq v13, v0, :cond_de

    const/4 v13, 0x1

    goto :goto_df

    :cond_de
    const/4 v13, 0x0

    :goto_df
    if-nez v6, :cond_f0

    if-nez v9, :cond_f0

    if-nez v12, :cond_f0

    if-nez v10, :cond_f0

    if-nez v13, :cond_f0

    iget-boolean v6, p0, Ld9/c;->N:Z

    if-eqz v6, :cond_ee

    goto :goto_f0

    :cond_ee
    const/4 v6, 0x0

    goto :goto_f1

    :cond_f0
    :goto_f0
    const/4 v6, 0x1

    :goto_f1
    iput v4, p0, Ld9/c;->G:F

    iput v5, p0, Ld9/c;->Y:F

    iput-object v8, p0, Ld9/c;->y:Landroid/graphics/Typeface;

    iput-boolean v7, p0, Ld9/c;->N:Z

    iput v0, p0, Ld9/c;->L:I

    iget v4, p0, Ld9/c;->F:F

    cmpl-float v4, v4, v3

    if-eqz v4, :cond_102

    const/4 v7, 0x1

    :cond_102
    invoke-virtual {v11, v7}, Landroid/graphics/Paint;->setLinearText(Z)V

    move v7, v6

    :cond_106
    iget-object v4, p0, Ld9/c;->C:Ljava/lang/CharSequence;

    if-eqz v4, :cond_10e

    if-eqz v7, :cond_10d

    goto :goto_10e

    :cond_10d
    :goto_10d
    return-void

    :cond_10e
    :goto_10e
    iget v4, p0, Ld9/c;->G:F

    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v4, p0, Ld9/c;->y:Landroid/graphics/Typeface;

    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v4, p0, Ld9/c;->Y:F

    invoke-virtual {v11, v4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    iget-object v4, p0, Ld9/c;->B:Ljava/lang/CharSequence;

    invoke-virtual {p0, v4}, Ld9/c;->c(Ljava/lang/CharSequence;)Z

    move-result v4

    iput-boolean v4, p0, Ld9/c;->D:Z

    iget v5, p0, Ld9/c;->e0:I

    if-gt v5, v1, :cond_12d

    iget v5, p0, Ld9/c;->f0:I

    if-le v5, v1, :cond_12f

    :cond_12d
    if-eqz v4, :cond_131

    :cond_12f
    const/4 v10, 0x1

    goto :goto_132

    :cond_131
    move v10, v0

    :goto_132
    iget-object v12, p0, Ld9/c;->B:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Ld9/c;->p()Z

    move-result v0

    if-eqz v0, :cond_13b

    goto :goto_13d

    :cond_13b
    iget v3, p0, Ld9/c;->F:F

    :goto_13d
    mul-float v13, v2, v3

    iget-boolean v14, p0, Ld9/c;->D:Z

    move-object v9, p0

    invoke-virtual/range {v9 .. v14}, Ld9/c;->e(ILandroid/text/TextPaint;Ljava/lang/CharSequence;FZ)Landroid/text/StaticLayout;

    move-result-object v0

    iput-object v0, p0, Ld9/c;->Z:Landroid/text/StaticLayout;

    invoke-virtual {v0}, Landroid/text/Layout;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Ld9/c;->C:Ljava/lang/CharSequence;

    return-void
.end method

.method public final e(ILandroid/text/TextPaint;Ljava/lang/CharSequence;FZ)Landroid/text/StaticLayout;
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p1, v1, :cond_9

    :try_start_4
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_2e

    :catch_7
    move-exception p1

    goto :goto_53

    :cond_9
    iget v2, p0, Ld9/c;->f:I

    iget-boolean v3, p0, Ld9/c;->D:Z

    invoke-static {v2, v3}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result v2

    and-int/lit8 v2, v2, 0x7

    if-eq v2, v1, :cond_2c

    const/4 v1, 0x5

    if-eq v2, v1, :cond_22

    iget-boolean v1, p0, Ld9/c;->D:Z

    if-eqz v1, :cond_1f

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_2e

    :cond_1f
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_2e

    :cond_22
    iget-boolean v1, p0, Ld9/c;->D:Z

    if-eqz v1, :cond_29

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_2e

    :cond_29
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_2e

    :cond_2c
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    :goto_2e
    float-to-int p4, p4

    new-instance v2, Ld9/f;

    invoke-direct {v2, p3, p2, p4}, Ld9/f;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;I)V

    iget-object p2, p0, Ld9/c;->A:Landroid/text/TextUtils$TruncateAt;

    iput-object p2, v2, Ld9/f;->l:Landroid/text/TextUtils$TruncateAt;

    iput-boolean p5, v2, Ld9/f;->k:Z

    iput-object v1, v2, Ld9/f;->e:Landroid/text/Layout$Alignment;

    const/4 p2, 0x0

    iput-boolean p2, v2, Ld9/f;->j:Z

    iput p1, v2, Ld9/f;->f:I

    iget p1, p0, Ld9/c;->g0:F

    const/4 p2, 0x0

    iput p2, v2, Ld9/f;->g:F

    iput p1, v2, Ld9/f;->h:F

    iget p1, p0, Ld9/c;->h0:I

    iput p1, v2, Ld9/f;->i:I

    iput-object v0, v2, Ld9/f;->m:Lc5/b0;

    invoke-virtual {v2}, Ld9/f;->a()Landroid/text/StaticLayout;

    move-result-object v0
    :try_end_52
    .catch Ld9/f$a; {:try_start_4 .. :try_end_52} :catch_7

    goto :goto_60

    :goto_53
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const-string p3, "CollapsingTextHelper"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_60
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public final f()F
    .registers 3

    iget v0, p0, Ld9/c;->i0:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    int-to-float v0, v0

    return v0

    :cond_7
    iget v0, p0, Ld9/c;->i:F

    iget-object v1, p0, Ld9/c;->P:Landroid/text/TextPaint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Ld9/c;->s:Landroid/graphics/Typeface;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v0, p0, Ld9/c;->W:F

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v0

    neg-float v0, v0

    return v0
.end method

.method public final g(Landroid/content/res/ColorStateList;)I
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    iget-object v1, p0, Ld9/c;->M:[I

    if-eqz v1, :cond_d

    invoke-virtual {p1, v1, v0}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    return p1

    :cond_d
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    return p1
.end method

.method public final i(Landroid/content/res/Configuration;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_30

    iget-object v0, p0, Ld9/c;->u:Landroid/graphics/Typeface;

    if-eqz v0, :cond_10

    invoke-static {p1, v0}, Li9/f;->a(Landroid/content/res/Configuration;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ld9/c;->t:Landroid/graphics/Typeface;

    :cond_10
    iget-object v0, p0, Ld9/c;->x:Landroid/graphics/Typeface;

    if-eqz v0, :cond_1a

    invoke-static {p1, v0}, Li9/f;->a(Landroid/content/res/Configuration;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ld9/c;->w:Landroid/graphics/Typeface;

    :cond_1a
    iget-object p1, p0, Ld9/c;->t:Landroid/graphics/Typeface;

    if-eqz p1, :cond_1f

    goto :goto_21

    :cond_1f
    iget-object p1, p0, Ld9/c;->u:Landroid/graphics/Typeface;

    :goto_21
    iput-object p1, p0, Ld9/c;->s:Landroid/graphics/Typeface;

    iget-object p1, p0, Ld9/c;->w:Landroid/graphics/Typeface;

    if-eqz p1, :cond_28

    goto :goto_2a

    :cond_28
    iget-object p1, p0, Ld9/c;->x:Landroid/graphics/Typeface;

    :goto_2a
    iput-object p1, p0, Ld9/c;->v:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ld9/c;->j(Z)V

    :cond_30
    return-void
.end method

.method public final j(Z)V
    .registers 16

    iget-object v0, p0, Ld9/c;->a:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_e

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-gtz v1, :cond_10

    :cond_e
    if-eqz p1, :cond_19c

    :cond_10
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1, p1}, Ld9/c;->d(FZ)V

    iget-object v1, p0, Ld9/c;->C:Ljava/lang/CharSequence;

    iget-object v2, p0, Ld9/c;->O:Landroid/text/TextPaint;

    if-eqz v1, :cond_39

    iget-object v1, p0, Ld9/c;->Z:Landroid/text/StaticLayout;

    if-eqz v1, :cond_39

    invoke-virtual {p0}, Ld9/c;->p()Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, p0, Ld9/c;->C:Ljava/lang/CharSequence;

    iget-object v3, p0, Ld9/c;->Z:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/Layout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Ld9/c;->A:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v2, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v1

    goto :goto_37

    :cond_35
    iget-object v1, p0, Ld9/c;->C:Ljava/lang/CharSequence;

    :goto_37
    iput-object v1, p0, Ld9/c;->d0:Ljava/lang/CharSequence;

    :cond_39
    iget-object v1, p0, Ld9/c;->d0:Ljava/lang/CharSequence;

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_4a

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-virtual {v2, v1, v3, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v1

    iput v1, p0, Ld9/c;->a0:F

    goto :goto_4c

    :cond_4a
    iput v4, p0, Ld9/c;->a0:F

    :goto_4c
    iget v1, p0, Ld9/c;->g:I

    iget-boolean v5, p0, Ld9/c;->D:Z

    invoke-static {v1, v5}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result v1

    and-int/lit8 v5, v1, 0x70

    const/16 v6, 0x50

    const/16 v7, 0x30

    const/high16 v8, 0x40000000    # 2.0f

    iget-object v9, p0, Ld9/c;->d:Landroid/graphics/Rect;

    if-eq v5, v7, :cond_80

    if-eq v5, v6, :cond_75

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v10

    sub-float/2addr v5, v10

    div-float/2addr v5, v8

    invoke-virtual {v9}, Landroid/graphics/Rect;->centerY()I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v10, v5

    iput v10, p0, Ld9/c;->n:F

    goto :goto_85

    :cond_75
    iget v5, v9, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v5

    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v10

    add-float/2addr v10, v5

    iput v10, p0, Ld9/c;->n:F

    goto :goto_85

    :cond_80
    iget v5, v9, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    iput v5, p0, Ld9/c;->n:F

    :goto_85
    const v5, 0x800007

    and-int/2addr v1, v5

    const/4 v10, 0x5

    const/4 v11, 0x1

    if-eq v1, v11, :cond_9e

    if-eq v1, v10, :cond_95

    iget v1, v9, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iput v1, p0, Ld9/c;->p:F

    goto :goto_a9

    :cond_95
    iget v1, v9, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    iget v12, p0, Ld9/c;->a0:F

    sub-float/2addr v1, v12

    iput v1, p0, Ld9/c;->p:F

    goto :goto_a9

    :cond_9e
    invoke-virtual {v9}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v1, v1

    iget v12, p0, Ld9/c;->a0:F

    div-float/2addr v12, v8

    sub-float/2addr v1, v12

    iput v1, p0, Ld9/c;->p:F

    :goto_a9
    iget v1, p0, Ld9/c;->a0:F

    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v12

    int-to-float v12, v12

    cmpg-float v1, v1, v12

    if-gtz v1, :cond_cf

    iget v1, p0, Ld9/c;->p:F

    iget v12, v9, Landroid/graphics/Rect;->left:I

    int-to-float v12, v12

    sub-float/2addr v12, v1

    invoke-static {v4, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    add-float/2addr v12, v1

    iput v12, p0, Ld9/c;->p:F

    iget v1, v9, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    iget v13, p0, Ld9/c;->a0:F

    add-float/2addr v13, v12

    sub-float/2addr v1, v13

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    add-float/2addr v1, v12

    iput v1, p0, Ld9/c;->p:F

    :cond_cf
    iget v1, p0, Ld9/c;->i:F

    iget-object v12, p0, Ld9/c;->P:Landroid/text/TextPaint;

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, p0, Ld9/c;->s:Landroid/graphics/Typeface;

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v1, p0, Ld9/c;->W:F

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    invoke-virtual {v12}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    neg-float v1, v1

    invoke-virtual {v12}, Landroid/graphics/Paint;->descent()F

    move-result v12

    add-float/2addr v12, v1

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    cmpg-float v1, v12, v1

    if-gtz v1, :cond_110

    iget v1, p0, Ld9/c;->n:F

    iget v12, v9, Landroid/graphics/Rect;->top:I

    int-to-float v12, v12

    sub-float/2addr v12, v1

    invoke-static {v4, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    add-float/2addr v12, v1

    iput v12, p0, Ld9/c;->n:F

    iget v1, v9, Landroid/graphics/Rect;->bottom:I

    int-to-float v1, v1

    invoke-virtual {p0}, Ld9/c;->f()F

    move-result v9

    add-float/2addr v9, v12

    sub-float/2addr v1, v9

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    add-float/2addr v1, v12

    iput v1, p0, Ld9/c;->n:F

    :cond_110
    invoke-virtual {p0, v4, p1}, Ld9/c;->d(FZ)V

    iget-object p1, p0, Ld9/c;->Z:Landroid/text/StaticLayout;

    if-eqz p1, :cond_11d

    invoke-virtual {p1}, Landroid/text/Layout;->getHeight()I

    move-result p1

    int-to-float p1, p1

    goto :goto_11e

    :cond_11d
    const/4 p1, 0x0

    :goto_11e
    iget-object v1, p0, Ld9/c;->Z:Landroid/text/StaticLayout;

    if-eqz v1, :cond_12c

    iget v9, p0, Ld9/c;->e0:I

    if-le v9, v11, :cond_12c

    invoke-virtual {v1}, Landroid/text/Layout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    goto :goto_13a

    :cond_12c
    iget-object v1, p0, Ld9/c;->C:Ljava/lang/CharSequence;

    if-eqz v1, :cond_139

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v9

    invoke-virtual {v2, v1, v3, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v1

    goto :goto_13a

    :cond_139
    const/4 v1, 0x0

    :goto_13a
    iget-object v9, p0, Ld9/c;->Z:Landroid/text/StaticLayout;

    if-eqz v9, :cond_143

    invoke-virtual {v9}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v9

    goto :goto_144

    :cond_143
    const/4 v9, 0x0

    :goto_144
    iput v9, p0, Ld9/c;->l:I

    iget v9, p0, Ld9/c;->f:I

    iget-boolean v12, p0, Ld9/c;->D:Z

    invoke-static {v9, v12}, Landroid/view/Gravity;->getAbsoluteGravity(II)I

    move-result v9

    and-int/lit8 v12, v9, 0x70

    iget-object v13, p0, Ld9/c;->c:Landroid/graphics/Rect;

    if-eq v12, v7, :cond_170

    if-eq v12, v6, :cond_160

    div-float/2addr p1, v8

    invoke-virtual {v13}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, p1

    iput v2, p0, Ld9/c;->m:F

    goto :goto_175

    :cond_160
    iget v6, v13, Landroid/graphics/Rect;->bottom:I

    int-to-float v6, v6

    sub-float/2addr v6, p1

    iget-boolean p1, p0, Ld9/c;->k0:Z

    if-eqz p1, :cond_16c

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v4

    :cond_16c
    add-float/2addr v6, v4

    iput v6, p0, Ld9/c;->m:F

    goto :goto_175

    :cond_170
    iget p1, v13, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    iput p1, p0, Ld9/c;->m:F

    :goto_175
    and-int p1, v9, v5

    if-eq p1, v11, :cond_188

    if-eq p1, v10, :cond_181

    iget p1, v13, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    iput p1, p0, Ld9/c;->o:F

    goto :goto_191

    :cond_181
    iget p1, v13, Landroid/graphics/Rect;->right:I

    int-to-float p1, p1

    sub-float/2addr p1, v1

    iput p1, p0, Ld9/c;->o:F

    goto :goto_191

    :cond_188
    invoke-virtual {v13}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr v1, v8

    sub-float/2addr p1, v1

    iput p1, p0, Ld9/c;->o:F

    :goto_191
    iget p1, p0, Ld9/c;->b:F

    invoke-virtual {p0, p1, v3}, Ld9/c;->d(FZ)V

    invoke-virtual {v0}, Landroid/view/View;->postInvalidateOnAnimation()V

    invoke-virtual {p0}, Ld9/c;->b()V

    :cond_19c
    return-void
.end method

.method public final l(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Ld9/c;->k:Landroid/content/res/ColorStateList;

    if-ne v0, p1, :cond_a

    iget-object v0, p0, Ld9/c;->j:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_9

    goto :goto_a

    :cond_9
    return-void

    :cond_a
    :goto_a
    iput-object p1, p0, Ld9/c;->k:Landroid/content/res/ColorStateList;

    iput-object p1, p0, Ld9/c;->j:Landroid/content/res/ColorStateList;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ld9/c;->j(Z)V

    return-void
.end method

.method public final m(Landroid/graphics/Typeface;)Z
    .registers 4

    iget-object v0, p0, Ld9/c;->z:Li9/a;

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    iput-boolean v1, v0, Li9/a;->c:Z

    :cond_7
    iget-object v0, p0, Ld9/c;->u:Landroid/graphics/Typeface;

    if-eq v0, p1, :cond_28

    iput-object p1, p0, Ld9/c;->u:Landroid/graphics/Typeface;

    iget-object v0, p0, Ld9/c;->a:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-static {v0, p1}, Li9/f;->a(Landroid/content/res/Configuration;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ld9/c;->t:Landroid/graphics/Typeface;

    if-nez p1, :cond_25

    iget-object p1, p0, Ld9/c;->u:Landroid/graphics/Typeface;

    :cond_25
    iput-object p1, p0, Ld9/c;->s:Landroid/graphics/Typeface;

    return v1

    :cond_28
    const/4 p1, 0x0

    return p1
.end method

.method public final n(Landroid/graphics/Typeface;)Z
    .registers 3

    iget-object v0, p0, Ld9/c;->x:Landroid/graphics/Typeface;

    if-eq v0, p1, :cond_22

    iput-object p1, p0, Ld9/c;->x:Landroid/graphics/Typeface;

    iget-object v0, p0, Ld9/c;->a:Lcom/google/android/material/textfield/TextInputLayout;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-static {v0, p1}, Li9/f;->a(Landroid/content/res/Configuration;Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ld9/c;->w:Landroid/graphics/Typeface;

    if-nez p1, :cond_1e

    iget-object p1, p0, Ld9/c;->x:Landroid/graphics/Typeface;

    :cond_1e
    iput-object p1, p0, Ld9/c;->v:Landroid/graphics/Typeface;

    const/4 p1, 0x1

    return p1

    :cond_22
    const/4 p1, 0x0

    return p1
.end method

.method public final o(F)V
    .registers 4

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v0, v1}, Landroidx/appcompat/widget/i;->g(FFF)F

    move-result p1

    iget v0, p0, Ld9/c;->b:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_12

    iput p1, p0, Ld9/c;->b:F

    invoke-virtual {p0}, Ld9/c;->b()V

    :cond_12
    return-void
.end method

.method public final p()Z
    .registers 3

    iget v0, p0, Ld9/c;->f0:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x0

    return v0
.end method
