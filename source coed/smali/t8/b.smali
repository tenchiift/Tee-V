###### Class t8.b (t8.b)
.class public final Lt8/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/google/android/material/button/MaterialButton;

.field public b:Ll9/k;

.field public c:Ll9/q;

.field public d:Ld1/f;

.field public e:Ll9/h$d;

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:Landroid/graphics/PorterDuff$Mode;

.field public m:Landroid/content/res/ColorStateList;

.field public n:Landroid/content/res/ColorStateList;

.field public o:Landroid/content/res/ColorStateList;

.field public p:Ll9/h;

.field public q:Z

.field public r:Z

.field public s:Z

.field public t:Z

.field public u:Z

.field public v:Landroid/graphics/drawable/RippleDrawable;

.field public w:I


# direct methods
.method public constructor <init>(Lcom/google/android/material/button/MaterialButton;Ll9/k;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lt8/b;->q:Z

    iput-boolean v0, p0, Lt8/b;->r:Z

    iput-boolean v0, p0, Lt8/b;->s:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lt8/b;->u:Z

    iput-object p1, p0, Lt8/b;->a:Lcom/google/android/material/button/MaterialButton;

    iput-object p2, p0, Lt8/b;->b:Ll9/k;

    return-void
.end method


# virtual methods
.method public final a(Z)Ll9/h;
    .registers 4

    iget-object v0, p0, Lt8/b;->v:Landroid/graphics/drawable/RippleDrawable;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v0

    if-lez v0, :cond_22

    iget-object v0, p0, Lt8/b;->v:Landroid/graphics/drawable/RippleDrawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/InsetDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/InsetDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Ll9/h;

    return-object p1

    :cond_22
    const/4 p1, 0x0

    return-object p1
.end method

.method public final b(II)V
    .registers 11

    iget-object v0, p0, Lt8/b;->a:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingStart()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingEnd()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    iget v5, p0, Lt8/b;->h:I

    iget v6, p0, Lt8/b;->i:I

    iput p2, p0, Lt8/b;->i:I

    iput p1, p0, Lt8/b;->h:I

    iget-boolean v7, p0, Lt8/b;->r:Z

    if-nez v7, :cond_21

    invoke-virtual {p0}, Lt8/b;->c()V

    :cond_21
    add-int/2addr v2, p1

    sub-int/2addr v2, v5

    add-int/2addr v4, p2

    sub-int/2addr v4, v6

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/View;->setPaddingRelative(IIII)V

    return-void
.end method

.method public final c()V
    .registers 13

    new-instance v0, Ll9/h;

    iget-object v1, p0, Lt8/b;->b:Ll9/k;

    invoke-direct {v0, v1}, Ll9/h;-><init>(Ll9/k;)V

    iget-object v1, p0, Lt8/b;->c:Ll9/q;

    if-eqz v1, :cond_e

    invoke-virtual {v0, v1}, Ll9/h;->p(Ll9/q;)V

    :cond_e
    iget-object v1, p0, Lt8/b;->d:Ld1/f;

    if-eqz v1, :cond_15

    invoke-virtual {v0, v1}, Ll9/h;->m(Ld1/f;)V

    :cond_15
    iget-object v1, p0, Lt8/b;->e:Ll9/h$d;

    if-eqz v1, :cond_1b

    iput-object v1, v0, Ll9/h;->E:Ll9/h$d;

    :cond_1b
    iget-object v1, p0, Lt8/b;->a:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Ll9/h;->l(Landroid/content/Context;)V

    iget-object v2, p0, Lt8/b;->m:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v2}, Ll9/h;->setTintList(Landroid/content/res/ColorStateList;)V

    iget-object v2, p0, Lt8/b;->l:Landroid/graphics/PorterDuff$Mode;

    if-eqz v2, :cond_30

    invoke-virtual {v0, v2}, Ll9/h;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    :cond_30
    iget v2, p0, Lt8/b;->k:I

    int-to-float v2, v2

    iget-object v3, p0, Lt8/b;->n:Landroid/content/res/ColorStateList;

    iget-object v4, v0, Ll9/h;->b:Ll9/h$c;

    iput v2, v4, Ll9/h$c;->k:F

    invoke-virtual {v0}, Ll9/h;->invalidateSelf()V

    iget-object v2, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v4, v2, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    if-eq v4, v3, :cond_4b

    iput-object v3, v2, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v2

    invoke-virtual {v0, v2}, Ll9/h;->onStateChange([I)Z

    :cond_4b
    new-instance v2, Ll9/h;

    iget-object v3, p0, Lt8/b;->b:Ll9/k;

    invoke-direct {v2, v3}, Ll9/h;-><init>(Ll9/k;)V

    iget-object v3, p0, Lt8/b;->c:Ll9/q;

    if-eqz v3, :cond_59

    invoke-virtual {v2, v3}, Ll9/h;->p(Ll9/q;)V

    :cond_59
    iget-object v3, p0, Lt8/b;->d:Ld1/f;

    if-eqz v3, :cond_60

    invoke-virtual {v2, v3}, Ll9/h;->m(Ld1/f;)V

    :cond_60
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ll9/h;->setTint(I)V

    iget v4, p0, Lt8/b;->k:I

    int-to-float v4, v4

    iget-boolean v5, p0, Lt8/b;->q:Z

    if-eqz v5, :cond_73

    const v5, 0x7f040174

    invoke-static {v5, v1}, Lah/a;->d(ILandroid/view/View;)I

    move-result v5

    goto :goto_74

    :cond_73
    const/4 v5, 0x0

    :goto_74
    iget-object v6, v2, Ll9/h;->b:Ll9/h$c;

    iput v4, v6, Ll9/h$c;->k:F

    invoke-virtual {v2}, Ll9/h;->invalidateSelf()V

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    iget-object v5, v2, Ll9/h;->b:Ll9/h$c;

    iget-object v6, v5, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    if-eq v6, v4, :cond_8e

    iput-object v4, v5, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v4

    invoke-virtual {v2, v4}, Ll9/h;->onStateChange([I)Z

    :cond_8e
    new-instance v4, Ll9/h;

    iget-object v5, p0, Lt8/b;->b:Ll9/k;

    invoke-direct {v4, v5}, Ll9/h;-><init>(Ll9/k;)V

    iput-object v4, p0, Lt8/b;->p:Ll9/h;

    iget-object v5, p0, Lt8/b;->c:Ll9/q;

    if-eqz v5, :cond_9e

    invoke-virtual {v4, v5}, Ll9/h;->p(Ll9/q;)V

    :cond_9e
    iget-object v4, p0, Lt8/b;->d:Ld1/f;

    if-eqz v4, :cond_a7

    iget-object v5, p0, Lt8/b;->p:Ll9/h;

    invoke-virtual {v5, v4}, Ll9/h;->m(Ld1/f;)V

    :cond_a7
    iget-object v4, p0, Lt8/b;->p:Ll9/h;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Ll9/h;->setTint(I)V

    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget-object v5, p0, Lt8/b;->o:Landroid/content/res/ColorStateList;

    invoke-static {v5}, Lj9/a;->c(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;

    move-result-object v5

    new-instance v7, Landroid/graphics/drawable/LayerDrawable;

    const/4 v6, 0x2

    new-array v6, v6, [Landroid/graphics/drawable/Drawable;

    aput-object v2, v6, v3

    const/4 v2, 0x1

    aput-object v0, v6, v2

    invoke-direct {v7, v6}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    new-instance v6, Landroid/graphics/drawable/InsetDrawable;

    iget v8, p0, Lt8/b;->f:I

    iget v9, p0, Lt8/b;->h:I

    iget v10, p0, Lt8/b;->g:I

    iget v11, p0, Lt8/b;->i:I

    invoke-direct/range {v6 .. v11}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    iget-object v0, p0, Lt8/b;->p:Ll9/h;

    invoke-direct {v4, v5, v6, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iput-object v4, p0, Lt8/b;->v:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {v1, v4}, Lcom/google/android/material/button/MaterialButton;->setInternalBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v3}, Lt8/b;->a(Z)Ll9/h;

    move-result-object v0

    if-eqz v0, :cond_ec

    iget v2, p0, Lt8/b;->w:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Ll9/h;->n(F)V

    invoke-virtual {v1}, Landroid/view/View;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_ec
    return-void
.end method

.method public final d()V
    .registers 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_23

    iget-boolean v0, p0, Lt8/b;->r:Z

    if-nez v0, :cond_23

    iget-object v0, p0, Lt8/b;->a:Lcom/google/android/material/button/MaterialButton;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingStart()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingEnd()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    invoke-virtual {p0}, Lt8/b;->c()V

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/View;->setPaddingRelative(IIII)V

    return-void

    :cond_23
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lt8/b;->a(Z)Ll9/h;

    move-result-object v0

    if-eqz v0, :cond_3e

    iget-object v1, p0, Lt8/b;->c:Ll9/q;

    if-eqz v1, :cond_32

    invoke-virtual {v0, v1}, Ll9/h;->p(Ll9/q;)V

    goto :goto_37

    :cond_32
    iget-object v1, p0, Lt8/b;->b:Ll9/k;

    invoke-virtual {v0, v1}, Ll9/h;->setShapeAppearanceModel(Ll9/k;)V

    :goto_37
    iget-object v1, p0, Lt8/b;->d:Ld1/f;

    if-eqz v1, :cond_3e

    invoke-virtual {v0, v1}, Ll9/h;->m(Ld1/f;)V

    :cond_3e
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lt8/b;->a(Z)Ll9/h;

    move-result-object v1

    if-eqz v1, :cond_59

    iget-object v2, p0, Lt8/b;->c:Ll9/q;

    if-eqz v2, :cond_4d

    invoke-virtual {v1, v2}, Ll9/h;->p(Ll9/q;)V

    goto :goto_52

    :cond_4d
    iget-object v2, p0, Lt8/b;->b:Ll9/k;

    invoke-virtual {v1, v2}, Ll9/h;->setShapeAppearanceModel(Ll9/k;)V

    :goto_52
    iget-object v2, p0, Lt8/b;->d:Ld1/f;

    if-eqz v2, :cond_59

    invoke-virtual {v1, v2}, Ll9/h;->m(Ld1/f;)V

    :cond_59
    iget-object v1, p0, Lt8/b;->v:Landroid/graphics/drawable/RippleDrawable;

    if-eqz v1, :cond_7e

    invoke-virtual {v1}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v1

    if-le v1, v0, :cond_7e

    iget-object v1, p0, Lt8/b;->v:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I

    move-result v1

    const/4 v2, 0x2

    if-le v1, v2, :cond_75

    iget-object v0, p0, Lt8/b;->v:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Ll9/o;

    goto :goto_7f

    :cond_75
    iget-object v1, p0, Lt8/b;->v:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Ll9/o;

    goto :goto_7f

    :cond_7e
    const/4 v0, 0x0

    :goto_7f
    if-eqz v0, :cond_9a

    iget-object v1, p0, Lt8/b;->b:Ll9/k;

    invoke-interface {v0, v1}, Ll9/o;->setShapeAppearanceModel(Ll9/k;)V

    instance-of v1, v0, Ll9/h;

    if-eqz v1, :cond_9a

    check-cast v0, Ll9/h;

    iget-object v1, p0, Lt8/b;->c:Ll9/q;

    if-eqz v1, :cond_93

    invoke-virtual {v0, v1}, Ll9/h;->p(Ll9/q;)V

    :cond_93
    iget-object v1, p0, Lt8/b;->d:Ld1/f;

    if-eqz v1, :cond_9a

    invoke-virtual {v0, v1}, Ll9/h;->m(Ld1/f;)V

    :cond_9a
    return-void
.end method

.method public final e()V
    .registers 7

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lt8/b;->a(Z)Ll9/h;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lt8/b;->a(Z)Ll9/h;

    move-result-object v2

    if-eqz v1, :cond_53

    iget v3, p0, Lt8/b;->k:I

    int-to-float v3, v3

    iget-object v4, p0, Lt8/b;->n:Landroid/content/res/ColorStateList;

    iget-object v5, v1, Ll9/h;->b:Ll9/h$c;

    iput v3, v5, Ll9/h$c;->k:F

    invoke-virtual {v1}, Ll9/h;->invalidateSelf()V

    iget-object v3, v1, Ll9/h;->b:Ll9/h$c;

    iget-object v5, v3, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    if-eq v5, v4, :cond_27

    iput-object v4, v3, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v3

    invoke-virtual {v1, v3}, Ll9/h;->onStateChange([I)Z

    :cond_27
    if-eqz v2, :cond_53

    iget v1, p0, Lt8/b;->k:I

    int-to-float v1, v1

    iget-boolean v3, p0, Lt8/b;->q:Z

    if-eqz v3, :cond_39

    iget-object v0, p0, Lt8/b;->a:Lcom/google/android/material/button/MaterialButton;

    const v3, 0x7f040174

    invoke-static {v3, v0}, Lah/a;->d(ILandroid/view/View;)I

    move-result v0

    :cond_39
    iget-object v3, v2, Ll9/h;->b:Ll9/h$c;

    iput v1, v3, Ll9/h$c;->k:F

    invoke-virtual {v2}, Ll9/h;->invalidateSelf()V

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    iget-object v1, v2, Ll9/h;->b:Ll9/h$c;

    iget-object v3, v1, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    if-eq v3, v0, :cond_53

    iput-object v0, v1, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    invoke-virtual {v2, v0}, Ll9/h;->onStateChange([I)Z

    :cond_53
    return-void
.end method
