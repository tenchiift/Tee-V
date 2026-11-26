###### Class com.google.android.material.badge.a (com.google.android.material.badge.a)
.class public final Lcom/google/android/material/badge/a;
.super Landroid/graphics/drawable/Drawable;

# interfaces
.implements Ld9/g$b;


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ll9/h;

.field public final c:Ld9/g;

.field public final d:Landroid/graphics/Rect;

.field public final e:Lcom/google/android/material/badge/BadgeState;

.field public f:F

.field public g:F

.field public final h:I

.field public i:F

.field public j:F

.field public k:F

.field public l:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field public m:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/FrameLayout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 12

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/material/badge/a;->a:Ljava/lang/ref/WeakReference;

    sget-object v1, Ld9/i;->b:[I

    const-string v2, "Theme.MaterialComponents"

    invoke-static {p1, v1, v2}, Ld9/i;->c(Landroid/content/Context;[ILjava/lang/String;)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Lcom/google/android/material/badge/a;->d:Landroid/graphics/Rect;

    new-instance v1, Ld9/g;

    invoke-direct {v1, p0}, Ld9/g;-><init>(Ld9/g$b;)V

    iput-object v1, p0, Lcom/google/android/material/badge/a;->c:Ld9/g;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    iget-object v3, v1, Ld9/g;->a:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    new-instance v2, Lcom/google/android/material/badge/BadgeState;

    invoke-direct {v2, p1}, Lcom/google/android/material/badge/BadgeState;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    new-instance v4, Ll9/h;

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v5

    iget-object v2, v2, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    if-eqz v5, :cond_3e

    iget-object v5, v2, Lcom/google/android/material/badge/BadgeState$State;->g:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_44

    :cond_3e
    iget-object v5, v2, Lcom/google/android/material/badge/BadgeState$State;->e:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :goto_44
    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v6

    if-eqz v6, :cond_51

    iget-object v6, v2, Lcom/google/android/material/badge/BadgeState$State;->h:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    goto :goto_57

    :cond_51
    iget-object v6, v2, Lcom/google/android/material/badge/BadgeState$State;->f:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_57
    invoke-static {p1, v5, v6}, Ll9/k;->a(Landroid/content/Context;II)Ll9/k$a;

    move-result-object p1

    invoke-virtual {p1}, Ll9/k$a;->a()Ll9/k;

    move-result-object p1

    invoke-direct {v4, p1}, Ll9/h;-><init>(Ll9/k;)V

    iput-object v4, p0, Lcom/google/android/material/badge/a;->b:Ll9/h;

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->i()V

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    if-nez p1, :cond_70

    goto :goto_95

    :cond_70
    new-instance v0, Li9/d;

    iget-object v5, v2, Lcom/google/android/material/badge/BadgeState$State;->d:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct {v0, p1, v5}, Li9/d;-><init>(Landroid/content/Context;I)V

    iget-object v5, v1, Ld9/g;->g:Li9/d;

    if-ne v5, v0, :cond_80

    goto :goto_95

    :cond_80
    invoke-virtual {v1, v0, p1}, Ld9/g;->c(Li9/d;Landroid/content/Context;)V

    iget-object p1, v2, Lcom/google/android/material/badge/BadgeState$State;->c:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->k()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :goto_95
    iget p1, v2, Lcom/google/android/material/badge/BadgeState$State;->l:I

    const/4 v0, -0x2

    const/4 v5, 0x1

    if-eq p1, v0, :cond_aa

    int-to-double v6, p1

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v8

    const-wide/high16 v8, 0x4024000000000000L    # 10.0

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-int p1, v6

    sub-int/2addr p1, v5

    iput p1, p0, Lcom/google/android/material/badge/a;->h:I

    goto :goto_ae

    :cond_aa
    iget p1, v2, Lcom/google/android/material/badge/BadgeState$State;->m:I

    iput p1, p0, Lcom/google/android/material/badge/a;->h:I

    :goto_ae
    iput-boolean v5, v1, Ld9/g;->e:Z

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->k()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iput-boolean v5, v1, Ld9/g;->e:Z

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->i()V

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->k()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->getAlpha()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iget-object p1, v2, Lcom/google/android/material/badge/BadgeState$State;->b:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    iget-object v0, v4, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_e1

    invoke-virtual {v4, p1}, Ll9/h;->o(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_e1
    iget-object p1, v2, Lcom/google/android/material/badge/BadgeState$State;->c:Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iget-object p1, p0, Lcom/google/android/material/badge/a;->l:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_10e

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_10e

    iget-object p1, p0, Lcom/google/android/material/badge/a;->l:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    iget-object v0, p0, Lcom/google/android/material/badge/a;->m:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_10a

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_10b

    :cond_10a
    const/4 v0, 0x0

    :goto_10b
    invoke-virtual {p0, p1, v0}, Lcom/google/android/material/badge/a;->j(Landroid/view/View;Landroid/widget/FrameLayout;)V

    :cond_10e
    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->k()V

    iget-object p1, v2, Lcom/google/android/material/badge/BadgeState$State;->t:Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final b(Landroid/view/View;Landroid/view/View;)V
    .registers 11

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->e()Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_17

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    move v7, v0

    move-object v0, p1

    move p1, v7

    goto :goto_19

    :cond_17
    const/4 p1, 0x0

    const/4 v2, 0x0

    :goto_19
    instance-of v3, v0, Landroid/view/View;

    if-eqz v3, :cond_42

    if-eq v0, p2, :cond_42

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v5, v4, Landroid/view/ViewGroup;

    if-eqz v5, :cond_42

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getClipChildren()Z

    move-result v4

    if-eqz v4, :cond_30

    goto :goto_42

    :cond_30
    move-object v3, v0

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getY()F

    move-result v4

    add-float/2addr p1, v4

    invoke-virtual {v3}, Landroid/view/View;->getX()F

    move-result v3

    add-float/2addr v2, v3

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    goto :goto_19

    :cond_42
    :goto_42
    if-nez v3, :cond_45

    goto :goto_9f

    :cond_45
    iget p2, p0, Lcom/google/android/material/badge/a;->g:F

    iget v3, p0, Lcom/google/android/material/badge/a;->k:F

    sub-float/2addr p2, v3

    add-float/2addr p2, p1

    iget v3, p0, Lcom/google/android/material/badge/a;->f:F

    iget v4, p0, Lcom/google/android/material/badge/a;->j:F

    sub-float/2addr v3, v4

    add-float/2addr v3, v2

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iget v5, p0, Lcom/google/android/material/badge/a;->g:F

    iget v6, p0, Lcom/google/android/material/badge/a;->k:F

    add-float/2addr v5, v6

    sub-float/2addr v5, v4

    add-float/2addr v5, p1

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lcom/google/android/material/badge/a;->f:F

    iget v4, p0, Lcom/google/android/material/badge/a;->j:F

    add-float/2addr v0, v4

    sub-float/2addr v0, p1

    add-float/2addr v0, v2

    cmpg-float p1, p2, v1

    if-gez p1, :cond_78

    iget p1, p0, Lcom/google/android/material/badge/a;->g:F

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    add-float/2addr p2, p1

    iput p2, p0, Lcom/google/android/material/badge/a;->g:F

    :cond_78
    cmpg-float p1, v3, v1

    if-gez p1, :cond_85

    iget p1, p0, Lcom/google/android/material/badge/a;->f:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result p2

    add-float/2addr p2, p1

    iput p2, p0, Lcom/google/android/material/badge/a;->f:F

    :cond_85
    cmpl-float p1, v5, v1

    if-lez p1, :cond_92

    iget p1, p0, Lcom/google/android/material/badge/a;->g:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result p2

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/google/android/material/badge/a;->g:F

    :cond_92
    cmpl-float p1, v0, v1

    if-lez p1, :cond_9f

    iget p1, p0, Lcom/google/android/material/badge/a;->f:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p2

    sub-float/2addr p1, p2

    iput p1, p0, Lcom/google/android/material/badge/a;->f:F

    :cond_9f
    :goto_9f
    return-void
.end method

.method public final c()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    iget-object v1, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v2, v1, Lcom/google/android/material/badge/BadgeState$State;->j:Ljava/lang/String;

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/google/android/material/badge/a;->a:Ljava/lang/ref/WeakReference;

    const/4 v7, -0x2

    if-eqz v2, :cond_40

    iget v0, v1, Lcom/google/android/material/badge/BadgeState$State;->l:I

    if-ne v0, v7, :cond_15

    goto :goto_3f

    :cond_15
    if-eqz v2, :cond_3f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v0, :cond_3f

    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    if-nez v1, :cond_26

    goto :goto_59

    :cond_26
    sub-int/2addr v0, v4

    invoke-virtual {v2, v5, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f1302f3

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v0, v2, v5

    const-string v0, "\u2026"

    aput-object v0, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3f
    :goto_3f
    return-object v2

    :cond_40
    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->h()Z

    move-result v1

    if-eqz v1, :cond_86

    iget v1, p0, Lcom/google/android/material/badge/a;->h:I

    if-eq v1, v7, :cond_76

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->f()I

    move-result v2

    if-gt v2, v1, :cond_51

    goto :goto_76

    :cond_51
    invoke-virtual {v6}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    if-nez v2, :cond_5c

    :goto_59
    const-string v0, ""

    return-object v0

    :cond_5c
    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState$State;->n:Ljava/util/Locale;

    const v6, 0x7f130367

    invoke-virtual {v2, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v5

    const-string v1, "+"

    aput-object v1, v3, v4

    invoke-static {v0, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_76
    :goto_76
    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState$State;->n:Ljava/util/Locale;

    invoke-static {v0}, Ljava/text/NumberFormat;->getInstance(Ljava/util/Locale;)Ljava/text/NumberFormat;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->f()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_86
    const/4 v0, 0x0

    return-object v0
.end method

.method public final d()Ljava/lang/CharSequence;
    .registers 7

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_68

    :cond_7
    iget-object v0, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    iget-object v1, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v2, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v3, v1, Lcom/google/android/material/badge/BadgeState$State;->j:Ljava/lang/String;

    if-eqz v3, :cond_1b

    iget-object v1, v1, Lcom/google/android/material/badge/BadgeState$State;->o:Ljava/lang/CharSequence;

    if-eqz v1, :cond_16

    return-object v1

    :cond_16
    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState$State;->j:Ljava/lang/String;

    return-object v0

    :cond_1b
    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->h()Z

    move-result v0

    if-eqz v0, :cond_6a

    iget v0, v2, Lcom/google/android/material/badge/BadgeState$State;->q:I

    if-eqz v0, :cond_68

    iget-object v0, p0, Lcom/google/android/material/badge/a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_30

    goto :goto_68

    :cond_30
    const/4 v1, -0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget v5, p0, Lcom/google/android/material/badge/a;->h:I

    if-eq v5, v1, :cond_4d

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->f()I

    move-result v1

    if-gt v1, v5, :cond_3e

    goto :goto_4d

    :cond_3e
    iget v1, v2, Lcom/google/android/material/badge/BadgeState$State;->r:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v3

    invoke-virtual {v0, v1, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4d
    :goto_4d
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, v2, Lcom/google/android/material/badge/BadgeState$State;->q:I

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->f()I

    move-result v2

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->f()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v5, v4, v3

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_68
    :goto_68
    const/4 v0, 0x0

    return-object v0

    :cond_6a
    iget-object v0, v2, Lcom/google/android/material/badge/BadgeState$State;->p:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .registers 8

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_53

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->getAlpha()I

    move-result v0

    if-eqz v0, :cond_53

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_53

    :cond_17
    iget-object v0, p0, Lcom/google/android/material/badge/a;->b:Ll9/h;

    invoke-virtual {v0, p1}, Ll9/h;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_53

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iget-object v2, p0, Lcom/google/android/material/badge/a;->c:Ld9/g;

    iget-object v3, v2, Ld9/g;->a:Landroid/text/TextPaint;

    const/4 v4, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v0, v4, v5, v1}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    iget v3, p0, Lcom/google/android/material/badge/a;->g:F

    invoke-virtual {v1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/google/android/material/badge/a;->f:F

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    if-gtz v1, :cond_49

    float-to-int v1, v3

    :goto_47
    int-to-float v1, v1

    goto :goto_4e

    :cond_49
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    goto :goto_47

    :goto_4e
    iget-object v2, v2, Ld9/g;->a:Landroid/text/TextPaint;

    invoke-virtual {p1, v0, v4, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_53
    :goto_53
    return-void
.end method

.method public final e()Landroid/widget/FrameLayout;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/badge/a;->m:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public final f()I
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget v0, v0, Lcom/google/android/material/badge/BadgeState$State;->k:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_a

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final g()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState$State;->j:Ljava/lang/String;

    if-eqz v0, :cond_9

    goto :goto_f

    :cond_9
    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->h()Z

    move-result v0

    if-eqz v0, :cond_11

    :goto_f
    const/4 v0, 0x1

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public final getAlpha()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget v0, v0, Lcom/google/android/material/badge/BadgeState$State;->i:I

    return v0
.end method

.method public final getIntrinsicHeight()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/badge/a;->d:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    return v0
.end method

.method public final getIntrinsicWidth()I
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/badge/a;->d:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    return v0
.end method

.method public final getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public final h()Z
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v1, v0, Lcom/google/android/material/badge/BadgeState$State;->j:Ljava/lang/String;

    if-eqz v1, :cond_9

    goto :goto_10

    :cond_9
    iget v0, v0, Lcom/google/android/material/badge/BadgeState$State;->k:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    :goto_10
    const/4 v0, 0x0

    return v0
.end method

.method public final i()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/material/badge/a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_b

    return-void

    :cond_b
    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v1

    iget-object v2, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    if-eqz v1, :cond_1c

    iget-object v1, v2, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v1, v1, Lcom/google/android/material/badge/BadgeState$State;->g:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_24

    :cond_1c
    iget-object v1, v2, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v1, v1, Lcom/google/android/material/badge/BadgeState$State;->e:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_24
    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v3

    if-eqz v3, :cond_33

    iget-object v2, v2, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v2, v2, Lcom/google/android/material/badge/BadgeState$State;->h:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_3b

    :cond_33
    iget-object v2, v2, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v2, v2, Lcom/google/android/material/badge/BadgeState$State;->f:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_3b
    invoke-static {v0, v1, v2}, Ll9/k;->a(Landroid/content/Context;II)Ll9/k$a;

    move-result-object v0

    invoke-virtual {v0}, Ll9/k$a;->a()Ll9/k;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/material/badge/a;->b:Ll9/h;

    invoke-virtual {v1, v0}, Ll9/h;->setShapeAppearanceModel(Ll9/k;)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final isStateful()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final j(Landroid/view/View;Landroid/widget/FrameLayout;)V
    .registers 4

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/material/badge/a;->l:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/material/badge/a;->m:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->k()V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final k()V
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/android/material/badge/a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    iget-object v3, v0, Lcom/google/android/material/badge/a;->l:Ljava/lang/ref/WeakReference;

    const/4 v4, 0x0

    if-eqz v3, :cond_16

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    goto :goto_17

    :cond_16
    move-object v3, v4

    :goto_17
    if-eqz v2, :cond_272

    if-nez v3, :cond_1d

    goto/16 :goto_272

    :cond_1d
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iget-object v5, v0, Lcom/google/android/material/badge/a;->d:Landroid/graphics/Rect;

    invoke-virtual {v2, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v3, v6}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    iget-object v7, v0, Lcom/google/android/material/badge/a;->m:Ljava/lang/ref/WeakReference;

    if-eqz v7, :cond_3a

    invoke-virtual {v7}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup;

    goto :goto_3b

    :cond_3a
    move-object v7, v4

    :goto_3b
    if-eqz v7, :cond_40

    invoke-virtual {v7, v3, v6}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    :cond_40
    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v7

    iget-object v8, v0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    if-eqz v7, :cond_4b

    iget v7, v8, Lcom/google/android/material/badge/BadgeState;->d:F

    goto :goto_4d

    :cond_4b
    iget v7, v8, Lcom/google/android/material/badge/BadgeState;->c:F

    :goto_4d
    iput v7, v0, Lcom/google/android/material/badge/a;->i:F

    const/high16 v9, -0x40800000    # -1.0f

    const/high16 v10, 0x40000000    # 2.0f

    cmpl-float v11, v7, v9

    if-eqz v11, :cond_5c

    iput v7, v0, Lcom/google/android/material/badge/a;->j:F

    iput v7, v0, Lcom/google/android/material/badge/a;->k:F

    goto :goto_84

    :cond_5c
    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v7

    if-eqz v7, :cond_66

    iget v7, v8, Lcom/google/android/material/badge/BadgeState;->g:F

    :goto_64
    div-float/2addr v7, v10

    goto :goto_69

    :cond_66
    iget v7, v8, Lcom/google/android/material/badge/BadgeState;->e:F

    goto :goto_64

    :goto_69
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    int-to-float v7, v7

    iput v7, v0, Lcom/google/android/material/badge/a;->j:F

    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v7

    if-eqz v7, :cond_7a

    iget v7, v8, Lcom/google/android/material/badge/BadgeState;->h:F

    :goto_78
    div-float/2addr v7, v10

    goto :goto_7d

    :cond_7a
    iget v7, v8, Lcom/google/android/material/badge/BadgeState;->f:F

    goto :goto_78

    :goto_7d
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    int-to-float v7, v7

    iput v7, v0, Lcom/google/android/material/badge/a;->k:F

    :goto_84
    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v7

    if-eqz v7, :cond_ce

    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->c()Ljava/lang/String;

    move-result-object v7

    iget v11, v0, Lcom/google/android/material/badge/a;->j:F

    iget-object v12, v0, Lcom/google/android/material/badge/a;->c:Ld9/g;

    invoke-virtual {v12, v7}, Ld9/g;->a(Ljava/lang/String;)F

    move-result v13

    div-float/2addr v13, v10

    iget-object v14, v8, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v14, v14, Lcom/google/android/material/badge/BadgeState$State;->u:Ljava/lang/Integer;

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    int-to-float v14, v14

    add-float/2addr v13, v14

    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v11

    iput v11, v0, Lcom/google/android/material/badge/a;->j:F

    iget v11, v0, Lcom/google/android/material/badge/a;->k:F

    iget-boolean v13, v12, Ld9/g;->e:Z

    if-nez v13, :cond_b0

    iget v7, v12, Ld9/g;->d:F

    goto :goto_b5

    :cond_b0
    invoke-virtual {v12, v7}, Ld9/g;->b(Ljava/lang/String;)V

    iget v7, v12, Ld9/g;->d:F

    :goto_b5
    div-float/2addr v7, v10

    iget-object v12, v8, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v12, v12, Lcom/google/android/material/badge/BadgeState$State;->v:Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v7, v12

    invoke-static {v11, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    iput v7, v0, Lcom/google/android/material/badge/a;->k:F

    iget v11, v0, Lcom/google/android/material/badge/a;->j:F

    invoke-static {v11, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    iput v7, v0, Lcom/google/android/material/badge/a;->j:F

    :cond_ce
    iget-object v7, v8, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget-object v11, v8, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iget v12, v8, Lcom/google/android/material/badge/BadgeState;->k:I

    iget-object v13, v7, Lcom/google/android/material/badge/BadgeState$State;->x:Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v14

    if-eqz v14, :cond_112

    iget-object v13, v7, Lcom/google/android/material/badge/BadgeState$State;->z:Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    if-eqz v1, :cond_112

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float/2addr v1, v14

    const/4 v15, 0x0

    const/high16 v16, -0x40800000    # -1.0f

    const v9, 0x3e99999a    # 0.3f

    invoke-static {v15, v14, v9, v14, v1}, Lo8/a;->b(FFFFF)F

    move-result v1

    iget-object v9, v7, Lcom/google/android/material/badge/BadgeState$State;->C:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    sub-int v9, v13, v9

    invoke-static {v13, v1, v9}, Lo8/a;->c(IFI)I

    move-result v13

    goto :goto_114

    :cond_112
    const/high16 v16, -0x40800000    # -1.0f

    :goto_114
    if-nez v12, :cond_11d

    iget v1, v0, Lcom/google/android/material/badge/a;->k:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr v13, v1

    :cond_11d
    iget-object v1, v7, Lcom/google/android/material/badge/BadgeState$State;->B:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/2addr v1, v13

    iget-object v9, v11, Lcom/google/android/material/badge/BadgeState$State;->s:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const v13, 0x800053

    if-eq v9, v13, :cond_13b

    const v14, 0x800055

    if-eq v9, v14, :cond_13b

    iget v9, v6, Landroid/graphics/Rect;->top:I

    add-int/2addr v9, v1

    int-to-float v1, v9

    iput v1, v0, Lcom/google/android/material/badge/a;->g:F

    goto :goto_141

    :cond_13b
    iget v9, v6, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v9, v1

    int-to-float v1, v9

    iput v1, v0, Lcom/google/android/material/badge/a;->g:F

    :goto_141
    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v1

    if-eqz v1, :cond_14e

    iget-object v1, v7, Lcom/google/android/material/badge/BadgeState$State;->y:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_154

    :cond_14e
    iget-object v1, v11, Lcom/google/android/material/badge/BadgeState$State;->w:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_154
    const/4 v9, 0x1

    if-ne v12, v9, :cond_163

    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->g()Z

    move-result v9

    if-eqz v9, :cond_160

    iget v9, v8, Lcom/google/android/material/badge/BadgeState;->j:I

    goto :goto_162

    :cond_160
    iget v9, v8, Lcom/google/android/material/badge/BadgeState;->i:I

    :goto_162
    add-int/2addr v1, v9

    :cond_163
    iget-object v9, v7, Lcom/google/android/material/badge/BadgeState$State;->A:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v9, v1

    iget-object v1, v11, Lcom/google/android/material/badge/BadgeState$State;->s:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const v11, 0x800033

    if-eq v1, v11, :cond_1b7

    if-eq v1, v13, :cond_1b7

    iget v1, v8, Lcom/google/android/material/badge/BadgeState;->l:I

    if-nez v1, :cond_193

    invoke-virtual {v3}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    if-nez v1, :cond_18a

    iget v1, v6, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    iget v6, v0, Lcom/google/android/material/badge/a;->j:F

    add-float/2addr v1, v6

    int-to-float v6, v9

    :goto_188
    sub-float/2addr v1, v6

    goto :goto_1b4

    :cond_18a
    iget v1, v6, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v6, v0, Lcom/google/android/material/badge/a;->j:F

    sub-float/2addr v1, v6

    int-to-float v6, v9

    add-float/2addr v1, v6

    goto :goto_1b4

    :cond_193
    invoke-virtual {v3}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    if-nez v1, :cond_1a7

    iget v1, v6, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    iget v6, v0, Lcom/google/android/material/badge/a;->j:F

    sub-float/2addr v1, v6

    iget v6, v0, Lcom/google/android/material/badge/a;->k:F

    mul-float v6, v6, v10

    int-to-float v8, v9

    sub-float/2addr v6, v8

    add-float/2addr v1, v6

    goto :goto_1b4

    :cond_1a7
    iget v1, v6, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v6, v0, Lcom/google/android/material/badge/a;->j:F

    add-float/2addr v1, v6

    iget v6, v0, Lcom/google/android/material/badge/a;->k:F

    mul-float v6, v6, v10

    int-to-float v8, v9

    sub-float/2addr v6, v8

    goto :goto_188

    :goto_1b4
    iput v1, v0, Lcom/google/android/material/badge/a;->f:F

    goto :goto_1f6

    :cond_1b7
    iget v1, v8, Lcom/google/android/material/badge/BadgeState;->l:I

    if-nez v1, :cond_1dd

    invoke-virtual {v3}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    if-nez v1, :cond_1cf

    iget v1, v6, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v6, v0, Lcom/google/android/material/badge/a;->j:F

    add-float/2addr v1, v6

    iget v6, v0, Lcom/google/android/material/badge/a;->k:F

    mul-float v6, v6, v10

    int-to-float v8, v9

    sub-float/2addr v6, v8

    :goto_1cd
    sub-float/2addr v1, v6

    goto :goto_1f4

    :cond_1cf
    iget v1, v6, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    iget v6, v0, Lcom/google/android/material/badge/a;->j:F

    sub-float/2addr v1, v6

    iget v6, v0, Lcom/google/android/material/badge/a;->k:F

    mul-float v6, v6, v10

    int-to-float v8, v9

    sub-float/2addr v6, v8

    add-float/2addr v1, v6

    goto :goto_1f4

    :cond_1dd
    invoke-virtual {v3}, Landroid/view/View;->getLayoutDirection()I

    move-result v1

    if-nez v1, :cond_1ec

    iget v1, v6, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v6, v0, Lcom/google/android/material/badge/a;->j:F

    sub-float/2addr v1, v6

    int-to-float v6, v9

    add-float/2addr v1, v6

    goto :goto_1f4

    :cond_1ec
    iget v1, v6, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    iget v6, v0, Lcom/google/android/material/badge/a;->j:F

    add-float/2addr v1, v6

    int-to-float v6, v9

    goto :goto_1cd

    :goto_1f4
    iput v1, v0, Lcom/google/android/material/badge/a;->f:F

    :goto_1f6
    iget-object v1, v7, Lcom/google/android/material/badge/BadgeState$State;->D:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_21e

    invoke-virtual {v0}, Lcom/google/android/material/badge/a;->e()Landroid/widget/FrameLayout;

    move-result-object v1

    if-nez v1, :cond_208

    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    :cond_208
    instance-of v4, v1, Landroid/view/View;

    if-eqz v4, :cond_221

    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v4, v4, Landroid/view/View;

    if-eqz v4, :cond_221

    invoke-interface {v1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v3, v1}, Lcom/google/android/material/badge/a;->b(Landroid/view/View;Landroid/view/View;)V

    goto :goto_221

    :cond_21e
    invoke-virtual {v0, v3, v4}, Lcom/google/android/material/badge/a;->b(Landroid/view/View;Landroid/view/View;)V

    :cond_221
    :goto_221
    iget v1, v0, Lcom/google/android/material/badge/a;->f:F

    iget v3, v0, Lcom/google/android/material/badge/a;->g:F

    iget v4, v0, Lcom/google/android/material/badge/a;->j:F

    iget v6, v0, Lcom/google/android/material/badge/a;->k:F

    sub-float v7, v1, v4

    float-to-int v7, v7

    sub-float v8, v3, v6

    float-to-int v8, v8

    add-float/2addr v1, v4

    float-to-int v1, v1

    add-float/2addr v3, v6

    float-to-int v3, v3

    invoke-virtual {v5, v7, v8, v1, v3}, Landroid/graphics/Rect;->set(IIII)V

    iget v1, v0, Lcom/google/android/material/badge/a;->i:F

    iget-object v3, v0, Lcom/google/android/material/badge/a;->b:Ll9/h;

    cmpl-float v4, v1, v16

    if-eqz v4, :cond_269

    iget-object v4, v3, Ll9/h;->b:Ll9/h$c;

    iget-object v4, v4, Ll9/h$c;->a:Ll9/k;

    invoke-virtual {v4}, Ll9/k;->g()Ll9/k$a;

    move-result-object v4

    new-instance v6, Ll9/a;

    invoke-direct {v6, v1}, Ll9/a;-><init>(F)V

    iput-object v6, v4, Ll9/k$a;->e:Ll9/d;

    new-instance v6, Ll9/a;

    invoke-direct {v6, v1}, Ll9/a;-><init>(F)V

    iput-object v6, v4, Ll9/k$a;->f:Ll9/d;

    new-instance v6, Ll9/a;

    invoke-direct {v6, v1}, Ll9/a;-><init>(F)V

    iput-object v6, v4, Ll9/k$a;->g:Ll9/d;

    new-instance v6, Ll9/a;

    invoke-direct {v6, v1}, Ll9/a;-><init>(F)V

    iput-object v6, v4, Ll9/k$a;->h:Ll9/d;

    invoke-virtual {v4}, Ll9/k$a;->a()Ll9/k;

    move-result-object v1

    invoke-virtual {v3, v1}, Ll9/h;->setShapeAppearanceModel(Ll9/k;)V

    :cond_269
    invoke-virtual {v2, v5}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_272

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_272
    :goto_272
    return-void
.end method

.method public final onStateChange([I)Z
    .registers 2

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onStateChange([I)Z

    move-result p1

    return p1
.end method

.method public final setAlpha(I)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/badge/a;->e:Lcom/google/android/material/badge/BadgeState;

    iget-object v1, v0, Lcom/google/android/material/badge/BadgeState;->a:Lcom/google/android/material/badge/BadgeState$State;

    iput p1, v1, Lcom/google/android/material/badge/BadgeState$State;->i:I

    iget-object v0, v0, Lcom/google/android/material/badge/BadgeState;->b:Lcom/google/android/material/badge/BadgeState$State;

    iput p1, v0, Lcom/google/android/material/badge/BadgeState$State;->i:I

    iget-object p1, p0, Lcom/google/android/material/badge/a;->c:Ld9/g;

    iget-object p1, p1, Ld9/g;->a:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/google/android/material/badge/a;->getAlpha()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    return-void
.end method
