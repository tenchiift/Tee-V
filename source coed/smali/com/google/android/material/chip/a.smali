###### Class com.google.android.material.chip.a (com.google.android.material.chip.a)
.class public final Lcom/google/android/material/chip/a;
.super Ll9/h;

# interfaces
.implements Landroid/graphics/drawable/Drawable$Callback;
.implements Ld9/g$b;


# static fields
.field public static final P0:[I

.field public static final Q0:Landroid/graphics/drawable/ShapeDrawable;


# instance fields
.field public A0:I

.field public B0:Z

.field public C0:I

.field public D0:I

.field public E0:Landroid/graphics/ColorFilter;

.field public F0:Landroid/graphics/PorterDuffColorFilter;

.field public G0:Landroid/content/res/ColorStateList;

.field public H:Landroid/content/res/ColorStateList;

.field public H0:Landroid/graphics/PorterDuff$Mode;

.field public I:Landroid/content/res/ColorStateList;

.field public I0:[I

.field public J:F

.field public J0:Landroid/content/res/ColorStateList;

.field public K:F

.field public K0:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/google/android/material/chip/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public L:Landroid/content/res/ColorStateList;

.field public L0:Landroid/text/TextUtils$TruncateAt;

.field public M:F

.field public M0:Z

.field public N:Landroid/content/res/ColorStateList;

.field public N0:I

.field public O:Ljava/lang/CharSequence;

.field public O0:Z

.field public P:Z

.field public Q:Landroid/graphics/drawable/Drawable;

.field public R:Landroid/content/res/ColorStateList;

.field public S:F

.field public T:Z

.field public U:Z

.field public V:Landroid/graphics/drawable/Drawable;

.field public W:Landroid/graphics/drawable/RippleDrawable;

.field public X:Landroid/content/res/ColorStateList;

.field public Y:F

.field public Z:Landroid/text/SpannableStringBuilder;

.field public a0:Z

.field public b0:Z

.field public c0:Landroid/graphics/drawable/Drawable;

.field public d0:Landroid/content/res/ColorStateList;

.field public e0:Lo8/b;

.field public f0:Lo8/b;

.field public g0:F

.field public h0:F

.field public i0:F

.field public j0:F

.field public k0:F

.field public l0:F

.field public m0:F

.field public n0:F

.field public final o0:Landroid/content/Context;

.field public final p0:Landroid/graphics/Paint;

.field public final q0:Landroid/graphics/Paint$FontMetrics;

.field public final r0:Landroid/graphics/RectF;

.field public final s0:Landroid/graphics/PointF;

.field public final t0:Landroid/graphics/Path;

.field public final u0:Ld9/g;

.field public v0:I

.field public w0:I

.field public x0:I

.field public y0:I

.field public z0:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const v0, 0x101009e

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Lcom/google/android/material/chip/a;->P0:[I

    new-instance v0, Landroid/graphics/drawable/ShapeDrawable;

    new-instance v1, Landroid/graphics/drawable/shapes/OvalShape;

    invoke-direct {v1}, Landroid/graphics/drawable/shapes/OvalShape;-><init>()V

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    sput-object v0, Lcom/google/android/material/chip/a;->Q0:Landroid/graphics/drawable/ShapeDrawable;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    const v0, 0x7f04011a

    const v1, 0x7f140630

    invoke-direct {p0, p1, p2, v0, v1}, Ll9/h;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/high16 p2, -0x40800000    # -1.0f

    iput p2, p0, Lcom/google/android/material/chip/a;->K:F

    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/google/android/material/chip/a;->p0:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/Paint$FontMetrics;

    invoke-direct {p2}, Landroid/graphics/Paint$FontMetrics;-><init>()V

    iput-object p2, p0, Lcom/google/android/material/chip/a;->q0:Landroid/graphics/Paint$FontMetrics;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/google/android/material/chip/a;->r0:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/google/android/material/chip/a;->s0:Landroid/graphics/PointF;

    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    iput-object p2, p0, Lcom/google/android/material/chip/a;->t0:Landroid/graphics/Path;

    const/16 p2, 0xff

    iput p2, p0, Lcom/google/android/material/chip/a;->D0:I

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    iput-object p2, p0, Lcom/google/android/material/chip/a;->H0:Landroid/graphics/PorterDuff$Mode;

    new-instance p2, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {p2, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p2, p0, Lcom/google/android/material/chip/a;->K0:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0, p1}, Ll9/h;->l(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/google/android/material/chip/a;->o0:Landroid/content/Context;

    new-instance p2, Ld9/g;

    invoke-direct {p2, p0}, Ld9/g;-><init>(Ld9/g$b;)V

    iput-object p2, p0, Lcom/google/android/material/chip/a;->u0:Ld9/g;

    const-string v1, ""

    iput-object v1, p0, Lcom/google/android/material/chip/a;->O:Ljava/lang/CharSequence;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iget-object p2, p2, Ld9/g;->a:Landroid/text/TextPaint;

    iput p1, p2, Landroid/text/TextPaint;->density:F

    sget-object p1, Lcom/google/android/material/chip/a;->P0:[I

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->S([I)Z

    iput-boolean v0, p0, Lcom/google/android/material/chip/a;->M0:Z

    sget-object p1, Lcom/google/android/material/chip/a;->Q0:Landroid/graphics/drawable/ShapeDrawable;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    return-void
.end method

.method public static A(Landroid/graphics/drawable/Drawable;)Z
    .registers 1

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static b0(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    if-eqz p0, :cond_6

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    :cond_6
    return-void
.end method

.method public static z(Landroid/content/res/ColorStateList;)Z
    .registers 1

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final B()V
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/chip/a;->K0:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/chip/a$a;

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/google/android/material/chip/a$a;->a()V

    :cond_d
    return-void
.end method

.method public final C([I[I)Z
    .registers 12

    invoke-super {p0, p1}, Ll9/h;->onStateChange([I)Z

    move-result v0

    iget-object v1, p0, Lcom/google/android/material/chip/a;->H:Landroid/content/res/ColorStateList;

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    iget v3, p0, Lcom/google/android/material/chip/a;->v0:I

    invoke-virtual {v1, p1, v3}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    invoke-virtual {p0, v1}, Ll9/h;->d(I)I

    move-result v1

    iget v3, p0, Lcom/google/android/material/chip/a;->v0:I

    const/4 v4, 0x1

    if-eq v3, v1, :cond_1d

    iput v1, p0, Lcom/google/android/material/chip/a;->v0:I

    const/4 v0, 0x1

    :cond_1d
    iget-object v3, p0, Lcom/google/android/material/chip/a;->I:Landroid/content/res/ColorStateList;

    if-eqz v3, :cond_28

    iget v5, p0, Lcom/google/android/material/chip/a;->w0:I

    invoke-virtual {v3, p1, v5}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v3

    goto :goto_29

    :cond_28
    const/4 v3, 0x0

    :goto_29
    invoke-virtual {p0, v3}, Ll9/h;->d(I)I

    move-result v3

    iget v5, p0, Lcom/google/android/material/chip/a;->w0:I

    if-eq v5, v3, :cond_34

    iput v3, p0, Lcom/google/android/material/chip/a;->w0:I

    const/4 v0, 0x1

    :cond_34
    invoke-static {v3, v1}, Ll0/a;->g(II)I

    move-result v1

    iget v3, p0, Lcom/google/android/material/chip/a;->x0:I

    if-eq v3, v1, :cond_3e

    const/4 v3, 0x1

    goto :goto_3f

    :cond_3e
    const/4 v3, 0x0

    :goto_3f
    iget-object v5, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v5, v5, Ll9/h$c;->d:Landroid/content/res/ColorStateList;

    if-nez v5, :cond_47

    const/4 v5, 0x1

    goto :goto_48

    :cond_47
    const/4 v5, 0x0

    :goto_48
    or-int/2addr v3, v5

    if-eqz v3, :cond_55

    iput v1, p0, Lcom/google/android/material/chip/a;->x0:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v0

    invoke-virtual {p0, v0}, Ll9/h;->o(Landroid/content/res/ColorStateList;)V

    const/4 v0, 0x1

    :cond_55
    iget-object v1, p0, Lcom/google/android/material/chip/a;->L:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_60

    iget v3, p0, Lcom/google/android/material/chip/a;->y0:I

    invoke-virtual {v1, p1, v3}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    goto :goto_61

    :cond_60
    const/4 v1, 0x0

    :goto_61
    iget v3, p0, Lcom/google/android/material/chip/a;->y0:I

    if-eq v3, v1, :cond_68

    iput v1, p0, Lcom/google/android/material/chip/a;->y0:I

    const/4 v0, 0x1

    :cond_68
    iget-object v1, p0, Lcom/google/android/material/chip/a;->J0:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_a0

    sget-object v1, Lj9/a;->a:[I

    array-length v1, p1

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_72
    if-ge v3, v1, :cond_93

    aget v7, p1, v3

    const v8, 0x101009e

    if-ne v7, v8, :cond_7d

    const/4 v5, 0x1

    goto :goto_90

    :cond_7d
    const v8, 0x101009c

    if-ne v7, v8, :cond_84

    :goto_82
    const/4 v6, 0x1

    goto :goto_90

    :cond_84
    const v8, 0x10100a7

    if-ne v7, v8, :cond_8a

    goto :goto_82

    :cond_8a
    const v8, 0x1010367

    if-ne v7, v8, :cond_90

    goto :goto_82

    :cond_90
    :goto_90
    add-int/lit8 v3, v3, 0x1

    goto :goto_72

    :cond_93
    if-eqz v5, :cond_a0

    if-eqz v6, :cond_a0

    iget-object v1, p0, Lcom/google/android/material/chip/a;->J0:Landroid/content/res/ColorStateList;

    iget v3, p0, Lcom/google/android/material/chip/a;->z0:I

    invoke-virtual {v1, p1, v3}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    goto :goto_a1

    :cond_a0
    const/4 v1, 0x0

    :goto_a1
    iget v3, p0, Lcom/google/android/material/chip/a;->z0:I

    if-eq v3, v1, :cond_a7

    iput v1, p0, Lcom/google/android/material/chip/a;->z0:I

    :cond_a7
    iget-object v1, p0, Lcom/google/android/material/chip/a;->u0:Ld9/g;

    iget-object v1, v1, Ld9/g;->g:Li9/d;

    if-eqz v1, :cond_b8

    iget-object v1, v1, Li9/d;->k:Landroid/content/res/ColorStateList;

    if-eqz v1, :cond_b8

    iget v3, p0, Lcom/google/android/material/chip/a;->A0:I

    invoke-virtual {v1, p1, v3}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    goto :goto_b9

    :cond_b8
    const/4 v1, 0x0

    :goto_b9
    iget v3, p0, Lcom/google/android/material/chip/a;->A0:I

    if-eq v3, v1, :cond_c0

    iput v1, p0, Lcom/google/android/material/chip/a;->A0:I

    const/4 v0, 0x1

    :cond_c0
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v1

    if-nez v1, :cond_c7

    goto :goto_db

    :cond_c7
    array-length v3, v1

    const/4 v5, 0x0

    :goto_c9
    if-ge v5, v3, :cond_db

    aget v6, v1, v5

    const v7, 0x10100a0

    if-ne v6, v7, :cond_d8

    iget-boolean v1, p0, Lcom/google/android/material/chip/a;->a0:Z

    if-eqz v1, :cond_db

    const/4 v1, 0x1

    goto :goto_dc

    :cond_d8
    add-int/lit8 v5, v5, 0x1

    goto :goto_c9

    :cond_db
    :goto_db
    const/4 v1, 0x0

    :goto_dc
    iget-boolean v3, p0, Lcom/google/android/material/chip/a;->B0:Z

    if-eq v3, v1, :cond_f6

    iget-object v3, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    if-eqz v3, :cond_f6

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v0

    iput-boolean v1, p0, Lcom/google/android/material/chip/a;->B0:Z

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v1

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_f5

    const/4 v0, 0x1

    const/4 v1, 0x1

    goto :goto_f7

    :cond_f5
    const/4 v0, 0x1

    :cond_f6
    const/4 v1, 0x0

    :goto_f7
    iget-object v3, p0, Lcom/google/android/material/chip/a;->G0:Landroid/content/res/ColorStateList;

    if-eqz v3, :cond_102

    iget v5, p0, Lcom/google/android/material/chip/a;->C0:I

    invoke-virtual {v3, p1, v5}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v3

    goto :goto_103

    :cond_102
    const/4 v3, 0x0

    :goto_103
    iget v5, p0, Lcom/google/android/material/chip/a;->C0:I

    if-eq v5, v3, :cond_124

    iput v3, p0, Lcom/google/android/material/chip/a;->C0:I

    iget-object v0, p0, Lcom/google/android/material/chip/a;->G0:Landroid/content/res/ColorStateList;

    iget-object v3, p0, Lcom/google/android/material/chip/a;->H0:Landroid/graphics/PorterDuff$Mode;

    if-eqz v0, :cond_120

    if-nez v3, :cond_112

    goto :goto_120

    :cond_112
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v5

    invoke-virtual {v0, v5, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    new-instance v5, Landroid/graphics/PorterDuffColorFilter;

    invoke-direct {v5, v0, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_121

    :cond_120
    :goto_120
    const/4 v5, 0x0

    :goto_121
    iput-object v5, p0, Lcom/google/android/material/chip/a;->F0:Landroid/graphics/PorterDuffColorFilter;

    goto :goto_125

    :cond_124
    move v4, v0

    :goto_125
    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->A(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-eqz v0, :cond_134

    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result v0

    or-int/2addr v4, v0

    :cond_134
    iget-object v0, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->A(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-eqz v0, :cond_143

    iget-object v0, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result v0

    or-int/2addr v4, v0

    :cond_143
    iget-object v0, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->A(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-eqz v0, :cond_160

    array-length v0, p1

    array-length v3, p2

    add-int/2addr v0, v3

    new-array v0, v0, [I

    array-length v3, p1

    invoke-static {p1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, p1

    array-length v3, p2

    invoke-static {p2, v2, v0, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object p1, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result p1

    or-int/2addr v4, p1

    :cond_160
    iget-object p1, p0, Lcom/google/android/material/chip/a;->W:Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p1}, Lcom/google/android/material/chip/a;->A(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_16f

    iget-object p1, p0, Lcom/google/android/material/chip/a;->W:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result p1

    or-int/2addr v4, p1

    :cond_16f
    if-eqz v4, :cond_174

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_174
    if-eqz v1, :cond_179

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_179
    return v4
.end method

.method public final D(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->a0:Z

    if-eq v0, p1, :cond_21

    iput-boolean p1, p0, Lcom/google/android/material/chip/a;->a0:Z

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v0

    if-nez p1, :cond_13

    iget-boolean p1, p0, Lcom/google/android/material/chip/a;->B0:Z

    if-eqz p1, :cond_13

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/google/android/material/chip/a;->B0:Z

    :cond_13
    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result p1

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    cmpl-float p1, v0, p1

    if-eqz p1, :cond_21

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_21
    return-void
.end method

.method public final E(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    if-eq v0, p1, :cond_22

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v0

    iput-object p1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result p1

    iget-object v1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-static {v1}, Lcom/google/android/material/chip/a;->b0(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v1}, Lcom/google/android/material/chip/a;->u(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    cmpl-float p1, v0, p1

    if-eqz p1, :cond_22

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_22
    return-void
.end method

.method public final F(Landroid/content/res/ColorStateList;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/chip/a;->d0:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_1c

    iput-object p1, p0, Lcom/google/android/material/chip/a;->d0:Landroid/content/res/ColorStateList;

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->b0:Z

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_15

    iget-boolean v1, p0, Lcom/google/android/material/chip/a;->a0:Z

    if-eqz v1, :cond_15

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_15
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->onStateChange([I)Z

    :cond_1c
    return-void
.end method

.method public final G(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->b0:Z

    if-eq v0, p1, :cond_23

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Y()Z

    move-result v0

    iput-boolean p1, p0, Lcom/google/android/material/chip/a;->b0:Z

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Y()Z

    move-result p1

    if-eq v0, p1, :cond_23

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->u(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1d

    :cond_18
    iget-object p1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-static {p1}, Lcom/google/android/material/chip/a;->b0(Landroid/graphics/drawable/Drawable;)V

    :goto_1d
    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_23
    return-void
.end method

.method public final H(F)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget v0, p0, Lcom/google/android/material/chip/a;->K:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_33

    iput p1, p0, Lcom/google/android/material/chip/a;->K:F

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->a:Ll9/k;

    invoke-virtual {v0}, Ll9/k;->g()Ll9/k$a;

    move-result-object v0

    new-instance v1, Ll9/a;

    invoke-direct {v1, p1}, Ll9/a;-><init>(F)V

    iput-object v1, v0, Ll9/k$a;->e:Ll9/d;

    new-instance v1, Ll9/a;

    invoke-direct {v1, p1}, Ll9/a;-><init>(F)V

    iput-object v1, v0, Ll9/k$a;->f:Ll9/d;

    new-instance v1, Ll9/a;

    invoke-direct {v1, p1}, Ll9/a;-><init>(F)V

    iput-object v1, v0, Ll9/k$a;->g:Ll9/d;

    new-instance v1, Ll9/a;

    invoke-direct {v1, p1}, Ll9/a;-><init>(F)V

    iput-object v1, v0, Ll9/k$a;->h:Ll9/d;

    invoke-virtual {v0}, Ll9/k$a;->a()Ll9/k;

    move-result-object p1

    invoke-virtual {p0, p1}, Ll9/h;->setShapeAppearanceModel(Ll9/k;)V

    :cond_33
    return-void
.end method

.method public final I(Landroid/graphics/drawable/Drawable;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    instance-of v2, v0, Lm0/d;

    if-eqz v2, :cond_11

    check-cast v0, Lm0/d;

    invoke-interface {v0}, Lm0/d;->a()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_11

    :cond_10
    move-object v0, v1

    :cond_11
    :goto_11
    if-eq v0, p1, :cond_3f

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v2

    if-eqz p1, :cond_21

    invoke-static {p1}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_21
    iput-object v1, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result p1

    invoke-static {v0}, Lcom/google/android/material/chip/a;->b0(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Lcom/google/android/material/chip/a;->u(Landroid/graphics/drawable/Drawable;)V

    :cond_35
    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    cmpl-float p1, v2, p1

    if-eqz p1, :cond_3f

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_3f
    return-void
.end method

.method public final J(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/chip/a;->S:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v0

    iput p1, p0, Lcom/google/android/material/chip/a;->S:F

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result p1

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    cmpl-float p1, v0, p1

    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_1a
    return-void
.end method

.method public final K(Landroid/content/res/ColorStateList;)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/material/chip/a;->T:Z

    iget-object v0, p0, Lcom/google/android/material/chip/a;->R:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_1b

    iput-object p1, p0, Lcom/google/android/material/chip/a;->R:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_14
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->onStateChange([I)Z

    :cond_1b
    return-void
.end method

.method public final L(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->P:Z

    if-eq v0, p1, :cond_23

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v0

    iput-boolean p1, p0, Lcom/google/android/material/chip/a;->P:Z

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result p1

    if-eq v0, p1, :cond_23

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->u(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1d

    :cond_18
    iget-object p1, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-static {p1}, Lcom/google/android/material/chip/a;->b0(Landroid/graphics/drawable/Drawable;)V

    :goto_1d
    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_23
    return-void
.end method

.method public final M(Landroid/content/res/ColorStateList;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/material/chip/a;->L:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_20

    iput-object p1, p0, Lcom/google/android/material/chip/a;->L:Landroid/content/res/ColorStateList;

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->O0:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v1, v0, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    if-eq v1, p1, :cond_19

    iput-object p1, v0, Ll9/h$c;->e:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->onStateChange([I)Z

    :cond_19
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->onStateChange([I)Z

    :cond_20
    return-void
.end method

.method public final N(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/chip/a;->M:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_1b

    iput p1, p0, Lcom/google/android/material/chip/a;->M:F

    iget-object v0, p0, Lcom/google/android/material/chip/a;->p0:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->O0:Z

    if-eqz v0, :cond_18

    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iput p1, v0, Ll9/h$c;->k:F

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_18
    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_1b
    return-void
.end method

.method public final O(Landroid/graphics/drawable/Drawable;)V
    .registers 7

    iget-object v0, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    instance-of v2, v0, Lm0/d;

    if-eqz v2, :cond_11

    check-cast v0, Lm0/d;

    invoke-interface {v0}, Lm0/d;->a()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_11

    :cond_10
    move-object v0, v1

    :cond_11
    :goto_11
    if-eq v0, p1, :cond_50

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->x()F

    move-result v2

    if-eqz p1, :cond_21

    invoke-static {p1}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_21
    iput-object v1, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    iget-object v1, p0, Lcom/google/android/material/chip/a;->N:Landroid/content/res/ColorStateList;

    invoke-static {v1}, Lj9/a;->c(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;

    move-result-object v1

    iget-object v3, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    sget-object v4, Lcom/google/android/material/chip/a;->Q0:Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {p1, v1, v3, v4}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iput-object p1, p0, Lcom/google/android/material/chip/a;->W:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->x()F

    move-result p1

    invoke-static {v0}, Lcom/google/android/material/chip/a;->b0(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Lcom/google/android/material/chip/a;->u(Landroid/graphics/drawable/Drawable;)V

    :cond_46
    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    cmpl-float p1, v2, p1

    if-eqz p1, :cond_50

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_50
    return-void
.end method

.method public final P(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/chip/a;->m0:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_14

    iput p1, p0, Lcom/google/android/material/chip/a;->m0:F

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_14
    return-void
.end method

.method public final Q(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/chip/a;->Y:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_14

    iput p1, p0, Lcom/google/android/material/chip/a;->Y:F

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_14
    return-void
.end method

.method public final R(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/chip/a;->l0:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_14

    iput p1, p0, Lcom/google/android/material/chip/a;->l0:F

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_14
    return-void
.end method

.method public final S([I)Z
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/chip/a;->I0:[I

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-nez v0, :cond_19

    iput-object p1, p0, Lcom/google/android/material/chip/a;->I0:[I

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/google/android/material/chip/a;->C([I[I)Z

    move-result p1

    return p1

    :cond_19
    const/4 p1, 0x0

    return p1
.end method

.method public final T(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/chip/a;->X:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_18

    iput-object p1, p0, Lcom/google/android/material/chip/a;->X:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_11
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->onStateChange([I)Z

    :cond_18
    return-void
.end method

.method public final U(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->U:Z

    if-eq v0, p1, :cond_23

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v0

    iput-boolean p1, p0, Lcom/google/android/material/chip/a;->U:Z

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result p1

    if-eq v0, p1, :cond_23

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->u(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1d

    :cond_18
    iget-object p1, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-static {p1}, Lcom/google/android/material/chip/a;->b0(Landroid/graphics/drawable/Drawable;)V

    :goto_1d
    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_23
    return-void
.end method

.method public final V(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/chip/a;->i0:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v0

    iput p1, p0, Lcom/google/android/material/chip/a;->i0:F

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result p1

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    cmpl-float p1, v0, p1

    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_1a
    return-void
.end method

.method public final W(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/chip/a;->h0:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v0

    iput p1, p0, Lcom/google/android/material/chip/a;->h0:F

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result p1

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    cmpl-float p1, v0, p1

    if-eqz p1, :cond_1a

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    :cond_1a
    return-void
.end method

.method public final X(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/chip/a;->N:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_10

    iput-object p1, p0, Lcom/google/android/material/chip/a;->N:Landroid/content/res/ColorStateList;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/material/chip/a;->J0:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->onStateChange([I)Z

    :cond_10
    return-void
.end method

.method public final Y()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->b0:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->B0:Z

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public final Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->P:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final a()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->B()V

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    return-void
.end method

.method public final a0()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->U:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .registers 24

    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v8

    invoke-virtual {v8}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10

    iget v6, v0, Lcom/google/android/material/chip/a;->D0:I

    if-nez v6, :cond_13

    :cond_10
    move-object v13, v0

    goto/16 :goto_2df

    :cond_13
    const/16 v9, 0xff

    const/4 v10, 0x0

    if-ge v6, v9, :cond_3b

    iget v1, v8, Landroid/graphics/Rect;->left:I

    int-to-float v2, v1

    iget v1, v8, Landroid/graphics/Rect;->top:I

    int-to-float v3, v1

    iget v1, v8, Landroid/graphics/Rect;->right:I

    int-to-float v4, v1

    iget v1, v8, Landroid/graphics/Rect;->bottom:I

    int-to-float v5, v1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x15

    if-le v1, v7, :cond_31

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v2

    goto :goto_39

    :cond_31
    const/16 v7, 0x1f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFII)I

    move-result v2

    :goto_39
    move v7, v2

    goto :goto_3e

    :cond_3b
    move-object/from16 v1, p1

    const/4 v7, 0x0

    :goto_3e
    iget-boolean v2, v0, Lcom/google/android/material/chip/a;->O0:Z

    move v3, v2

    iget-object v2, v0, Lcom/google/android/material/chip/a;->p0:Landroid/graphics/Paint;

    iget-object v11, v0, Lcom/google/android/material/chip/a;->r0:Landroid/graphics/RectF;

    if-nez v3, :cond_5f

    iget v3, v0, Lcom/google/android/material/chip/a;->v0:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v11, v8}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Lcom/google/android/material/chip/a;->y()F

    move-result v3

    invoke-virtual {v0}, Lcom/google/android/material/chip/a;->y()F

    move-result v4

    invoke-virtual {v1, v11, v3, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_5f
    iget-boolean v3, v0, Lcom/google/android/material/chip/a;->O0:Z

    if-nez v3, :cond_85

    iget v3, v0, Lcom/google/android/material/chip/a;->w0:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v0, Lcom/google/android/material/chip/a;->E0:Landroid/graphics/ColorFilter;

    if-eqz v3, :cond_72

    goto :goto_74

    :cond_72
    iget-object v3, v0, Lcom/google/android/material/chip/a;->F0:Landroid/graphics/PorterDuffColorFilter;

    :goto_74
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {v11, v8}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    invoke-virtual {v0}, Lcom/google/android/material/chip/a;->y()F

    move-result v3

    invoke-virtual {v0}, Lcom/google/android/material/chip/a;->y()F

    move-result v4

    invoke-virtual {v1, v11, v3, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_85
    iget-boolean v3, v0, Lcom/google/android/material/chip/a;->O0:Z

    if-eqz v3, :cond_8c

    invoke-super/range {p0 .. p1}, Ll9/h;->draw(Landroid/graphics/Canvas;)V

    :cond_8c
    iget v3, v0, Lcom/google/android/material/chip/a;->M:F

    const/4 v12, 0x0

    const/high16 v13, 0x40000000    # 2.0f

    cmpl-float v3, v3, v12

    if-lez v3, :cond_d0

    iget-boolean v3, v0, Lcom/google/android/material/chip/a;->O0:Z

    if-nez v3, :cond_d0

    iget v3, v0, Lcom/google/android/material/chip/a;->y0:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-boolean v3, v0, Lcom/google/android/material/chip/a;->O0:Z

    if-nez v3, :cond_b1

    iget-object v3, v0, Lcom/google/android/material/chip/a;->E0:Landroid/graphics/ColorFilter;

    if-eqz v3, :cond_ac

    goto :goto_ae

    :cond_ac
    iget-object v3, v0, Lcom/google/android/material/chip/a;->F0:Landroid/graphics/PorterDuffColorFilter;

    :goto_ae
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    :cond_b1
    iget v3, v8, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v4, v0, Lcom/google/android/material/chip/a;->M:F

    div-float/2addr v4, v13

    add-float/2addr v3, v4

    iget v5, v8, Landroid/graphics/Rect;->top:I

    int-to-float v5, v5

    add-float/2addr v5, v4

    iget v6, v8, Landroid/graphics/Rect;->right:I

    int-to-float v6, v6

    sub-float/2addr v6, v4

    iget v14, v8, Landroid/graphics/Rect;->bottom:I

    int-to-float v14, v14

    sub-float/2addr v14, v4

    invoke-virtual {v11, v3, v5, v6, v14}, Landroid/graphics/RectF;->set(FFFF)V

    iget v3, v0, Lcom/google/android/material/chip/a;->K:F

    iget v4, v0, Lcom/google/android/material/chip/a;->M:F

    div-float/2addr v4, v13

    sub-float/2addr v3, v4

    invoke-virtual {v1, v11, v3, v3, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_d0
    iget v3, v0, Lcom/google/android/material/chip/a;->z0:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v11, v8}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    iget-boolean v3, v0, Lcom/google/android/material/chip/a;->O0:Z

    if-nez v3, :cond_f0

    invoke-virtual {v0}, Lcom/google/android/material/chip/a;->y()F

    move-result v3

    invoke-virtual {v0}, Lcom/google/android/material/chip/a;->y()F

    move-result v4

    invoke-virtual {v1, v11, v3, v4, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v21, 0x40000000    # 2.0f

    :goto_ee
    move-object v13, v0

    goto :goto_122

    :cond_f0
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v8}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget-object v4, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v15, v4, Ll9/h$c;->a:Ll9/k;

    iget-object v5, v0, Ll9/h;->C:[F

    iget v4, v4, Ll9/h$c;->j:F

    iget-object v6, v0, Ll9/h;->r:Ll9/h$b;

    iget-object v14, v0, Ll9/h;->s:Ll9/l;

    const/high16 v21, 0x40000000    # 2.0f

    iget-object v13, v0, Lcom/google/android/material/chip/a;->t0:Landroid/graphics/Path;

    move-object/from16 v18, v3

    move/from16 v17, v4

    move-object/from16 v16, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v13

    invoke-virtual/range {v14 .. v20}, Ll9/l;->a(Ll9/k;[FFLandroid/graphics/RectF;Ll9/h$b;Landroid/graphics/Path;)V

    move-object/from16 v3, v20

    invoke-virtual {v0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v6

    iget-object v4, v0, Ll9/h;->b:Ll9/h$c;

    iget-object v4, v4, Ll9/h$c;->a:Ll9/k;

    iget-object v5, v0, Ll9/h;->C:[F

    invoke-virtual/range {v0 .. v6}, Ll9/h;->f(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Path;Ll9/k;[FLandroid/graphics/RectF;)V

    goto :goto_ee

    :goto_122
    invoke-virtual {v13}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v0

    if-eqz v0, :cond_14b

    invoke-virtual {v13, v8, v11}, Lcom/google/android/material/chip/a;->v(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    iget v0, v11, Landroid/graphics/RectF;->left:F

    iget v2, v11, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v3, v10, v10, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    neg-float v0, v0

    neg-float v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_14b
    invoke-virtual {v13}, Lcom/google/android/material/chip/a;->Y()Z

    move-result v0

    if-eqz v0, :cond_174

    invoke-virtual {v13, v8, v11}, Lcom/google/android/material/chip/a;->v(Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    iget v0, v11, Landroid/graphics/RectF;->left:F

    iget v2, v11, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v3, v10, v10, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    neg-float v0, v0

    neg-float v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_174
    iget-boolean v0, v13, Lcom/google/android/material/chip/a;->M0:Z

    if-eqz v0, :cond_269

    iget-object v0, v13, Lcom/google/android/material/chip/a;->O:Ljava/lang/CharSequence;

    if-eqz v0, :cond_269

    iget-object v0, v13, Lcom/google/android/material/chip/a;->s0:Landroid/graphics/PointF;

    invoke-virtual {v0, v12, v12}, Landroid/graphics/PointF;->set(FF)V

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    iget-object v3, v13, Lcom/google/android/material/chip/a;->O:Ljava/lang/CharSequence;

    iget-object v4, v13, Lcom/google/android/material/chip/a;->u0:Ld9/g;

    if-eqz v3, :cond_1be

    iget v3, v13, Lcom/google/android/material/chip/a;->g0:F

    invoke-virtual {v13}, Lcom/google/android/material/chip/a;->w()F

    move-result v5

    add-float/2addr v5, v3

    iget v3, v13, Lcom/google/android/material/chip/a;->j0:F

    add-float/2addr v5, v3

    invoke-static {v13}, Lm0/a;->b(Landroid/graphics/drawable/Drawable;)I

    move-result v3

    if-nez v3, :cond_1a0

    iget v3, v8, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v5

    iput v3, v0, Landroid/graphics/PointF;->x:F

    goto :goto_1a8

    :cond_1a0
    iget v2, v8, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float/2addr v2, v5

    iput v2, v0, Landroid/graphics/PointF;->x:F

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    :goto_1a8
    invoke-virtual {v8}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    int-to-float v3, v3

    iget-object v5, v4, Ld9/g;->a:Landroid/text/TextPaint;

    iget-object v6, v13, Lcom/google/android/material/chip/a;->q0:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->getFontMetrics(Landroid/graphics/Paint$FontMetrics;)F

    iget v5, v6, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v6, v6, Landroid/graphics/Paint$FontMetrics;->ascent:F

    add-float/2addr v5, v6

    div-float v5, v5, v21

    sub-float/2addr v3, v5

    iput v3, v0, Landroid/graphics/PointF;->y:F

    :cond_1be
    invoke-virtual {v11}, Landroid/graphics/RectF;->setEmpty()V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->O:Ljava/lang/CharSequence;

    if-eqz v3, :cond_202

    iget v3, v13, Lcom/google/android/material/chip/a;->g0:F

    invoke-virtual {v13}, Lcom/google/android/material/chip/a;->w()F

    move-result v5

    add-float/2addr v5, v3

    iget v3, v13, Lcom/google/android/material/chip/a;->j0:F

    add-float/2addr v5, v3

    iget v3, v13, Lcom/google/android/material/chip/a;->n0:F

    invoke-virtual {v13}, Lcom/google/android/material/chip/a;->x()F

    move-result v6

    add-float/2addr v6, v3

    iget v3, v13, Lcom/google/android/material/chip/a;->k0:F

    add-float/2addr v6, v3

    invoke-static {v13}, Lm0/a;->b(Landroid/graphics/drawable/Drawable;)I

    move-result v3

    if-nez v3, :cond_1ec

    iget v3, v8, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v5

    iput v3, v11, Landroid/graphics/RectF;->left:F

    iget v3, v8, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    sub-float/2addr v3, v6

    iput v3, v11, Landroid/graphics/RectF;->right:F

    goto :goto_1f8

    :cond_1ec
    iget v3, v8, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    add-float/2addr v3, v6

    iput v3, v11, Landroid/graphics/RectF;->left:F

    iget v3, v8, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    sub-float/2addr v3, v5

    iput v3, v11, Landroid/graphics/RectF;->right:F

    :goto_1f8
    iget v3, v8, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iput v3, v11, Landroid/graphics/RectF;->top:F

    iget v3, v8, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    iput v3, v11, Landroid/graphics/RectF;->bottom:F

    :cond_202
    iget-object v3, v4, Ld9/g;->g:Li9/d;

    iget-object v6, v4, Ld9/g;->a:Landroid/text/TextPaint;

    if-eqz v3, :cond_217

    invoke-virtual {v13}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v3

    iput-object v3, v6, Landroid/text/TextPaint;->drawableState:[I

    iget-object v3, v4, Ld9/g;->g:Li9/d;

    iget-object v5, v4, Ld9/g;->b:Ld9/g$a;

    iget-object v12, v13, Lcom/google/android/material/chip/a;->o0:Landroid/content/Context;

    invoke-virtual {v3, v12, v6, v5}, Li9/d;->d(Landroid/content/Context;Landroid/text/TextPaint;Lk7/c;)V

    :cond_217
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v2, v13, Lcom/google/android/material/chip/a;->O:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ld9/g;->a(Ljava/lang/String;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    if-le v2, v3, :cond_235

    const/4 v2, 0x1

    const/4 v12, 0x1

    goto :goto_236

    :cond_235
    const/4 v12, 0x0

    :goto_236
    if-eqz v12, :cond_241

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    invoke-virtual {v1, v11}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    move v14, v2

    goto :goto_242

    :cond_241
    const/4 v14, 0x0

    :goto_242
    iget-object v2, v13, Lcom/google/android/material/chip/a;->O:Ljava/lang/CharSequence;

    if-eqz v12, :cond_254

    iget-object v3, v13, Lcom/google/android/material/chip/a;->L0:Landroid/text/TextUtils$TruncateAt;

    if-eqz v3, :cond_254

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget-object v4, v13, Lcom/google/android/material/chip/a;->L0:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v2, v6, v3, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    :cond_254
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    iget v4, v0, Landroid/graphics/PointF;->x:F

    iget v5, v0, Landroid/graphics/PointF;->y:F

    move-object v1, v2

    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    move-object v1, v0

    if-eqz v12, :cond_269

    invoke-virtual {v1, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_269
    invoke-virtual {v13}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v0

    if-eqz v0, :cond_2d8

    invoke-virtual {v11}, Landroid/graphics/RectF;->setEmpty()V

    invoke-virtual {v13}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v0

    if-eqz v0, :cond_2a8

    iget v0, v13, Lcom/google/android/material/chip/a;->n0:F

    iget v2, v13, Lcom/google/android/material/chip/a;->m0:F

    add-float/2addr v0, v2

    invoke-static {v13}, Lm0/a;->b(Landroid/graphics/drawable/Drawable;)I

    move-result v2

    if-nez v2, :cond_28f

    iget v2, v8, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    sub-float/2addr v2, v0

    iput v2, v11, Landroid/graphics/RectF;->right:F

    iget v0, v13, Lcom/google/android/material/chip/a;->Y:F

    sub-float/2addr v2, v0

    iput v2, v11, Landroid/graphics/RectF;->left:F

    goto :goto_29a

    :cond_28f
    iget v2, v8, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float/2addr v2, v0

    iput v2, v11, Landroid/graphics/RectF;->left:F

    iget v0, v13, Lcom/google/android/material/chip/a;->Y:F

    add-float/2addr v2, v0

    iput v2, v11, Landroid/graphics/RectF;->right:F

    :goto_29a
    invoke-virtual {v8}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    iget v2, v13, Lcom/google/android/material/chip/a;->Y:F

    div-float v3, v2, v21

    sub-float/2addr v0, v3

    iput v0, v11, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v2

    iput v0, v11, Landroid/graphics/RectF;->bottom:F

    :cond_2a8
    iget v0, v11, Landroid/graphics/RectF;->left:F

    iget v2, v11, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v4

    float-to-int v4, v4

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v5

    float-to-int v5, v5

    invoke-virtual {v3, v10, v10, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->W:Landroid/graphics/drawable/RippleDrawable;

    iget-object v4, v13, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->W:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V

    iget-object v3, v13, Lcom/google/android/material/chip/a;->W:Landroid/graphics/drawable/RippleDrawable;

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    neg-float v0, v0

    neg-float v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_2d8
    iget v0, v13, Lcom/google/android/material/chip/a;->D0:I

    if-ge v0, v9, :cond_2df

    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_2df
    :goto_2df
    return-void
.end method

.method public final getAlpha()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/chip/a;->D0:I

    return v0
.end method

.method public final getColorFilter()Landroid/graphics/ColorFilter;
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/chip/a;->E0:Landroid/graphics/ColorFilter;

    return-object v0
.end method

.method public final getIntrinsicHeight()I
    .registers 2

    iget v0, p0, Lcom/google/android/material/chip/a;->J:F

    float-to-int v0, v0

    return v0
.end method

.method public final getIntrinsicWidth()I
    .registers 4

    iget v0, p0, Lcom/google/android/material/chip/a;->g0:F

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->w()F

    move-result v1

    add-float/2addr v1, v0

    iget v0, p0, Lcom/google/android/material/chip/a;->j0:F

    add-float/2addr v1, v0

    iget-object v0, p0, Lcom/google/android/material/chip/a;->O:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/material/chip/a;->u0:Ld9/g;

    invoke-virtual {v2, v0}, Ld9/g;->a(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, v1

    iget v1, p0, Lcom/google/android/material/chip/a;->k0:F

    add-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->x()F

    move-result v1

    add-float/2addr v1, v0

    iget v0, p0, Lcom/google/android/material/chip/a;->n0:F

    add-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v1, p0, Lcom/google/android/material/chip/a;->N0:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    return v0
.end method

.method public final getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public final getOutline(Landroid/graphics/Outline;)V
    .registers 10

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->O0:Z

    if-eqz v0, :cond_8

    invoke-super {p0, p1}, Ll9/h;->getOutline(Landroid/graphics/Outline;)V

    return-void

    :cond_8
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_19

    iget v1, p0, Lcom/google/android/material/chip/a;->K:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Outline;->setRoundRect(Landroid/graphics/Rect;F)V

    move-object v2, p1

    goto :goto_28

    :cond_19
    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->getIntrinsicWidth()I

    move-result v5

    iget v0, p0, Lcom/google/android/material/chip/a;->J:F

    float-to-int v6, v0

    iget v7, p0, Lcom/google/android/material/chip/a;->K:F

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    :goto_28
    iget p1, p0, Lcom/google/android/material/chip/a;->D0:I

    int-to-float p1, p1

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    invoke-virtual {v2, p1}, Landroid/graphics/Outline;->setAlpha(F)V

    return-void
.end method

.method public final invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-interface {p1, p0}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_9
    return-void
.end method

.method public final isStateful()Z
    .registers 2

    iget-object v0, p0, Lcom/google/android/material/chip/a;->H:Landroid/content/res/ColorStateList;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->z(Landroid/content/res/ColorStateList;)Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/google/android/material/chip/a;->I:Landroid/content/res/ColorStateList;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->z(Landroid/content/res/ColorStateList;)Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/google/android/material/chip/a;->L:Landroid/content/res/ColorStateList;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->z(Landroid/content/res/ColorStateList;)Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/google/android/material/chip/a;->u0:Ld9/g;

    iget-object v0, v0, Ld9/g;->g:Li9/d;

    if-eqz v0, :cond_29

    iget-object v0, v0, Li9/d;->k:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_29

    goto :goto_51

    :cond_29
    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->b0:Z

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->a0:Z

    if-eqz v0, :cond_36

    goto :goto_51

    :cond_36
    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->A(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->A(Landroid/graphics/drawable/Drawable;)Z

    move-result v0

    if-nez v0, :cond_51

    iget-object v0, p0, Lcom/google/android/material/chip/a;->G0:Landroid/content/res/ColorStateList;

    invoke-static {v0}, Lcom/google/android/material/chip/a;->z(Landroid/content/res/ColorStateList;)Z

    move-result v0

    if-eqz v0, :cond_4f

    goto :goto_51

    :cond_4f
    const/4 v0, 0x0

    return v0

    :cond_51
    :goto_51
    const/4 v0, 0x1

    return v0
.end method

.method public final onLayoutDirectionChanged(I)Z
    .registers 4

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onLayoutDirectionChanged(I)Z

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v1

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, p1}, Lm0/a;->c(Landroid/graphics/drawable/Drawable;I)Z

    move-result v1

    or-int/2addr v0, v1

    :cond_11
    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Y()Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, p1}, Lm0/a;->c(Landroid/graphics/drawable/Drawable;I)Z

    move-result v1

    or-int/2addr v0, v1

    :cond_1e
    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, p1}, Lm0/a;->c(Landroid/graphics/drawable/Drawable;I)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_2b
    if-eqz v0, :cond_30

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_30
    const/4 p1, 0x1

    return p1
.end method

.method public final onLevelChange(I)Z
    .registers 4

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onLevelChange(I)Z

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v1

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    move-result v1

    or-int/2addr v0, v1

    :cond_11
    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Y()Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    move-result v1

    or-int/2addr v0, v1

    :cond_1e
    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_2b
    if-eqz v0, :cond_30

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_30
    return v0
.end method

.method public final onStateChange([I)Z
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->O0:Z

    if-eqz v0, :cond_7

    invoke-super {p0, p1}, Ll9/h;->onStateChange([I)Z

    :cond_7
    iget-object v0, p0, Lcom/google/android/material/chip/a;->I0:[I

    invoke-virtual {p0, p1, v0}, Lcom/google/android/material/chip/a;->C([I[I)Z

    move-result p1

    return p1
.end method

.method public final scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .registers 5

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-interface {p1, p0, p2, p3, p4}, Landroid/graphics/drawable/Drawable$Callback;->scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V

    :cond_9
    return-void
.end method

.method public final setAlpha(I)V
    .registers 3

    iget v0, p0, Lcom/google/android/material/chip/a;->D0:I

    if-eq v0, p1, :cond_9

    iput p1, p0, Lcom/google/android/material/chip/a;->D0:I

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_9
    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/chip/a;->E0:Landroid/graphics/ColorFilter;

    if-eq v0, p1, :cond_9

    iput-object p1, p0, Lcom/google/android/material/chip/a;->E0:Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_9
    return-void
.end method

.method public final setTintList(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/material/chip/a;->G0:Landroid/content/res/ColorStateList;

    if-eq v0, p1, :cond_d

    iput-object p1, p0, Lcom/google/android/material/chip/a;->G0:Landroid/content/res/ColorStateList;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/chip/a;->onStateChange([I)Z

    :cond_d
    return-void
.end method

.method public final setTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/material/chip/a;->H0:Landroid/graphics/PorterDuff$Mode;

    if-eq v0, p1, :cond_22

    iput-object p1, p0, Lcom/google/android/material/chip/a;->H0:Landroid/graphics/PorterDuff$Mode;

    iget-object v0, p0, Lcom/google/android/material/chip/a;->G0:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_1c

    if-nez p1, :cond_d

    goto :goto_1c

    :cond_d
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v0

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    invoke-direct {v1, v0, p1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_1d

    :cond_1c
    :goto_1c
    const/4 v1, 0x0

    :goto_1d
    iput-object v1, p0, Lcom/google/android/material/chip/a;->F0:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_22
    return-void
.end method

.method public final setVisible(ZZ)Z
    .registers 5

    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result v0

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v1

    if-eqz v1, :cond_11

    iget-object v1, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result v1

    or-int/2addr v0, v1

    :cond_11
    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Y()Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result v1

    or-int/2addr v0, v1

    :cond_1e
    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_2b
    if-eqz v0, :cond_30

    invoke-virtual {p0}, Ll9/h;->invalidateSelf()V

    :cond_30
    return v0
.end method

.method public final u(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    if-nez p1, :cond_3

    goto :goto_4b

    :cond_3
    invoke-virtual {p1, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    invoke-static {p0}, Lm0/a;->b(Landroid/graphics/drawable/Drawable;)I

    move-result v0

    invoke-static {p1, v0}, Lm0/a;->c(Landroid/graphics/drawable/Drawable;I)Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getLevel()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isVisible()Z

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    iget-object v0, p0, Lcom/google/android/material/chip/a;->V:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_31

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/google/android/material/chip/a;->I0:[I

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_2b
    iget-object v0, p0, Lcom/google/android/material/chip/a;->X:Landroid/content/res/ColorStateList;

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_31
    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    if-ne p1, v0, :cond_3e

    iget-boolean v1, p0, Lcom/google/android/material/chip/a;->T:Z

    if-eqz v1, :cond_3e

    iget-object v1, p0, Lcom/google/android/material/chip/a;->R:Landroid/content/res/ColorStateList;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    :cond_3e
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_4b
    :goto_4b
    return-void
.end method

.method public final unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .registers 3

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getCallback()Landroid/graphics/drawable/Drawable$Callback;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-interface {p1, p0, p2}, Landroid/graphics/drawable/Drawable$Callback;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V

    :cond_9
    return-void
.end method

.method public final v(Landroid/graphics/Rect;Landroid/graphics/RectF;)V
    .registers 8

    invoke-virtual {p2}, Landroid/graphics/RectF;->setEmpty()V

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Y()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_11

    :cond_10
    return-void

    :cond_11
    :goto_11
    iget v0, p0, Lcom/google/android/material/chip/a;->g0:F

    iget v1, p0, Lcom/google/android/material/chip/a;->h0:F

    add-float/2addr v0, v1

    iget-boolean v1, p0, Lcom/google/android/material/chip/a;->B0:Z

    if-eqz v1, :cond_1d

    iget-object v1, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    goto :goto_1f

    :cond_1d
    iget-object v1, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    :goto_1f
    iget v2, p0, Lcom/google/android/material/chip/a;->S:F

    const/4 v3, 0x0

    cmpg-float v4, v2, v3

    if-gtz v4, :cond_2d

    if-eqz v1, :cond_2d

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v2, v1

    :cond_2d
    invoke-static {p0}, Lm0/a;->b(Landroid/graphics/drawable/Drawable;)I

    move-result v1

    if-nez v1, :cond_3d

    iget v1, p1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    add-float/2addr v1, v0

    iput v1, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v2

    iput v1, p2, Landroid/graphics/RectF;->right:F

    goto :goto_46

    :cond_3d
    iget v1, p1, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    sub-float/2addr v1, v0

    iput v1, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v1, v2

    iput v1, p2, Landroid/graphics/RectF;->left:F

    :goto_46
    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->B0:Z

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    goto :goto_4f

    :cond_4d
    iget-object v0, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    :goto_4f
    iget v1, p0, Lcom/google/android/material/chip/a;->S:F

    cmpg-float v2, v1, v3

    if-gtz v2, :cond_73

    if-eqz v0, :cond_73

    iget-object v1, p0, Lcom/google/android/material/chip/a;->o0:Landroid/content/Context;

    const/16 v2, 0x18

    invoke-static {v2, v1}, Ld9/m;->a(ILandroid/content/Context;)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v2, v2, v1

    if-gtz v2, :cond_73

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v1, v0

    :cond_73
    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float v0, v1, v0

    sub-float/2addr p1, v0

    iput p1, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr p1, v1

    iput p1, p2, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method public final w()F
    .registers 5

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Z()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->Y()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_f

    :cond_e
    return v1

    :cond_f
    :goto_f
    iget v0, p0, Lcom/google/android/material/chip/a;->h0:F

    iget-boolean v2, p0, Lcom/google/android/material/chip/a;->B0:Z

    if-eqz v2, :cond_18

    iget-object v2, p0, Lcom/google/android/material/chip/a;->c0:Landroid/graphics/drawable/Drawable;

    goto :goto_1a

    :cond_18
    iget-object v2, p0, Lcom/google/android/material/chip/a;->Q:Landroid/graphics/drawable/Drawable;

    :goto_1a
    iget v3, p0, Lcom/google/android/material/chip/a;->S:F

    cmpg-float v1, v3, v1

    if-gtz v1, :cond_27

    if-eqz v2, :cond_27

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    int-to-float v3, v1

    :cond_27
    add-float/2addr v3, v0

    iget v0, p0, Lcom/google/android/material/chip/a;->i0:F

    add-float/2addr v3, v0

    return v3
.end method

.method public final x()F
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/material/chip/a;->a0()Z

    move-result v0

    if-eqz v0, :cond_f

    iget v0, p0, Lcom/google/android/material/chip/a;->l0:F

    iget v1, p0, Lcom/google/android/material/chip/a;->Y:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/google/android/material/chip/a;->m0:F

    add-float/2addr v0, v1

    return v0

    :cond_f
    const/4 v0, 0x0

    return v0
.end method

.method public final y()F
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/material/chip/a;->O0:Z

    if-eqz v0, :cond_1b

    iget-object v0, p0, Ll9/h;->C:[F

    if-eqz v0, :cond_c

    const/4 v1, 0x3

    aget v0, v0, v1

    return v0

    :cond_c
    iget-object v0, p0, Ll9/h;->b:Ll9/h$c;

    iget-object v0, v0, Ll9/h$c;->a:Ll9/k;

    iget-object v0, v0, Ll9/k;->e:Ll9/d;

    invoke-virtual {p0}, Ll9/h;->h()Landroid/graphics/RectF;

    move-result-object v1

    invoke-interface {v0, v1}, Ll9/d;->a(Landroid/graphics/RectF;)F

    move-result v0

    return v0

    :cond_1b
    iget v0, p0, Lcom/google/android/material/chip/a;->K:F

    return v0
.end method

###### Class com.google.android.material.chip.a.InterfaceC0093a (com.google.android.material.chip.a$a)
.class public interface abstract Lcom/google/android/material/chip/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method
