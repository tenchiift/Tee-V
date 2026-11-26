###### Class j3.a (j3.a)
.class public final Lj3/a;
.super Ljava/lang/Object;

# interfaces
.implements Lj3/c;
.implements Landroidx/lifecycle/d;
.implements Lj3/b;


# instance fields
.field public a:Z

.field public final b:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj3/a;->b:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj3/a;->a:Z

    invoke-virtual {p0}, Lj3/a;->k()V

    return-void
.end method

.method public final synthetic c()V
    .registers 1

    return-void
.end method

.method public final d(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj3/a;->l(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final e(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj3/a;->l(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lj3/a;

    if-eqz v1, :cond_15

    check-cast p1, Lj3/a;

    iget-object p1, p1, Lj3/a;->b:Landroid/widget/ImageView;

    iget-object v1, p0, Lj3/a;->b:Landroid/widget/ImageView;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    return v0

    :cond_15
    const/4 p1, 0x0

    return p1
.end method

.method public final f()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lj3/a;->b:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final h(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj3/a;->l(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lj3/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final synthetic i()V
    .registers 1

    return-void
.end method

.method public final j()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lj3/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method public final k()V
    .registers 3

    iget-object v0, p0, Lj3/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v1, v0, Landroid/graphics/drawable/Animatable;

    if-eqz v1, :cond_d

    check-cast v0, Landroid/graphics/drawable/Animatable;

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    if-nez v0, :cond_11

    return-void

    :cond_11
    iget-boolean v1, p0, Lj3/a;->a:Z

    if-eqz v1, :cond_19

    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->start()V

    return-void

    :cond_19
    invoke-interface {v0}, Landroid/graphics/drawable/Animatable;->stop()V

    return-void
.end method

.method public final l(Landroid/graphics/drawable/Drawable;)V
    .registers 5

    iget-object v0, p0, Lj3/a;->b:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/Animatable;

    if-eqz v2, :cond_d

    check-cast v1, Landroid/graphics/drawable/Animatable;

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    if-eqz v1, :cond_13

    invoke-interface {v1}, Landroid/graphics/drawable/Animatable;->stop()V

    :cond_13
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lj3/a;->k()V

    return-void
.end method

.method public final onStart()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj3/a;->a:Z

    invoke-virtual {p0}, Lj3/a;->k()V

    return-void
.end method
