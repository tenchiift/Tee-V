###### Class com.google.android.gms.internal.cast.y (com.google.android.gms.internal.cast.y)
.class public final Lcom/google/android/gms/internal/cast/y;
.super Lm7/a;

# interfaces
.implements Lk7/d$d;


# instance fields
.field public final b:Landroid/widget/TextView;

.field public final c:Landroid/widget/ImageView;

.field public final d:Lbg/g;


# direct methods
.method public constructor <init>(Landroid/view/View;Lbg/g;)V
    .registers 7

    invoke-direct {p0}, Lm7/a;-><init>()V

    const v0, 0x7f0a0bad

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/google/android/gms/internal/cast/y;->b:Landroid/widget/TextView;

    const v0, 0x7f0a0bac

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/y;->c:Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/y;->d:Lbg/g;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f0400d9

    const v1, 0x7f14012a

    const/4 v2, 0x0

    sget-object v3, Lj7/e;->a:[I

    invoke-virtual {p2, v2, v3, v0, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    const/16 v0, 0xd

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/y;->f()V

    return-void
.end method


# virtual methods
.method public final a(J)V
    .registers 3

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/y;->f()V

    return-void
.end method

.method public final b()V
    .registers 1

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/y;->f()V

    return-void
.end method

.method public final d(Lj7/c;)V
    .registers 4

    invoke-super {p0, p1}, Lm7/a;->d(Lj7/c;)V

    iget-object p1, p0, Lm7/a;->a:Lk7/d;

    if-eqz p1, :cond_c

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, p0, v0, v1}, Lk7/d;->b(Lk7/d$d;J)V

    :cond_c
    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/y;->f()V

    return-void
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p0}, Lk7/d;->q(Lk7/d$d;)V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lm7/a;->a:Lk7/d;

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/y;->f()V

    return-void
.end method

.method public final f()V
    .registers 9

    iget-object v0, p0, Lm7/a;->a:Lk7/d;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/y;->c:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/y;->b:Landroid/widget/TextView;

    const/16 v3, 0x8

    if-eqz v0, :cond_44

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-virtual {v0}, Lk7/d;->l()Z

    move-result v4

    if-nez v4, :cond_17

    goto :goto_44

    :cond_17
    invoke-virtual {v0}, Lk7/d;->y()Z

    move-result v4

    if-nez v4, :cond_22

    invoke-virtual {v0}, Lk7/d;->o()Z

    move-result v0

    goto :goto_32

    :cond_22
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/y;->d:Lbg/g;

    invoke-virtual {v0}, Lbg/g;->a()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v0}, Lbg/g;->g()J

    move-result-wide v6

    add-long/2addr v6, v4

    invoke-virtual {v0, v6, v7}, Lbg/g;->n(J)Z

    move-result v0

    :goto_32
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x1

    if-eq v2, v0, :cond_3a

    goto :goto_3b

    :cond_3a
    const/4 v3, 0x0

    :goto_3b
    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    sget-object v0, Lcom/google/android/gms/internal/cast/c2;->A:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {v0}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    return-void

    :cond_44
    :goto_44
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
