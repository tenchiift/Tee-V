###### Class androidx.appcompat.widget.c (androidx.appcompat.widget.c)
.class public final Landroidx/appcompat/widget/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Landroidx/appcompat/widget/f;

.field public c:I

.field public d:Landroidx/appcompat/widget/o0;

.field public e:Landroidx/appcompat/widget/o0;

.field public f:Landroidx/appcompat/widget/o0;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Landroidx/appcompat/widget/c;->c:I

    iput-object p1, p0, Landroidx/appcompat/widget/c;->a:Landroid/view/View;

    invoke-static {}, Landroidx/appcompat/widget/f;->a()Landroidx/appcompat/widget/f;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/widget/c;->b:Landroidx/appcompat/widget/f;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/widget/c;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_6a

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-le v2, v3, :cond_13

    iget-object v2, p0, Landroidx/appcompat/widget/c;->d:Landroidx/appcompat/widget/o0;

    if-eqz v2, :cond_53

    goto :goto_15

    :cond_13
    if-ne v2, v3, :cond_53

    :goto_15
    iget-object v2, p0, Landroidx/appcompat/widget/c;->f:Landroidx/appcompat/widget/o0;

    if-nez v2, :cond_20

    new-instance v2, Landroidx/appcompat/widget/o0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Landroidx/appcompat/widget/c;->f:Landroidx/appcompat/widget/o0;

    :cond_20
    iget-object v2, p0, Landroidx/appcompat/widget/c;->f:Landroidx/appcompat/widget/o0;

    const/4 v3, 0x0

    iput-object v3, v2, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    const/4 v4, 0x0

    iput-boolean v4, v2, Landroidx/appcompat/widget/o0;->d:Z

    iput-object v3, v2, Landroidx/appcompat/widget/o0;->b:Landroid/graphics/PorterDuff$Mode;

    iput-boolean v4, v2, Landroidx/appcompat/widget/o0;->c:Z

    sget-object v3, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Lt0/i0$d;->c(Landroid/view/View;)Landroid/content/res/ColorStateList;

    move-result-object v3

    const/4 v4, 0x1

    if-eqz v3, :cond_39

    iput-boolean v4, v2, Landroidx/appcompat/widget/o0;->d:Z

    iput-object v3, v2, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    :cond_39
    invoke-static {v0}, Lt0/i0$d;->d(Landroid/view/View;)Landroid/graphics/PorterDuff$Mode;

    move-result-object v3

    if-eqz v3, :cond_43

    iput-boolean v4, v2, Landroidx/appcompat/widget/o0;->c:Z

    iput-object v3, v2, Landroidx/appcompat/widget/o0;->b:Landroid/graphics/PorterDuff$Mode;

    :cond_43
    iget-boolean v3, v2, Landroidx/appcompat/widget/o0;->d:Z

    if-nez v3, :cond_4b

    iget-boolean v3, v2, Landroidx/appcompat/widget/o0;->c:Z

    if-eqz v3, :cond_53

    :cond_4b
    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-static {v1, v2, v0}, Landroidx/appcompat/widget/f;->e(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;[I)V

    return-void

    :cond_53
    iget-object v2, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    if-eqz v2, :cond_5f

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-static {v1, v2, v0}, Landroidx/appcompat/widget/f;->e(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;[I)V

    return-void

    :cond_5f
    iget-object v2, p0, Landroidx/appcompat/widget/c;->d:Landroidx/appcompat/widget/o0;

    if-eqz v2, :cond_6a

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-static {v1, v2, v0}, Landroidx/appcompat/widget/f;->e(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;[I)V

    :cond_6a
    return-void
.end method

.method public final b()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    if-eqz v0, :cond_7

    iget-object v0, v0, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public final c()Landroid/graphics/PorterDuff$Mode;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    if-eqz v0, :cond_7

    iget-object v0, v0, Landroidx/appcompat/widget/o0;->b:Landroid/graphics/PorterDuff$Mode;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public final d(Landroid/util/AttributeSet;I)V
    .registers 12

    iget-object v0, p0, Landroidx/appcompat/widget/c;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v4, Li/a;->z:[I

    invoke-static {v1, p1, v4, p2}, Landroidx/appcompat/widget/q0;->e(Landroid/content/Context;Landroid/util/AttributeSet;[II)Landroidx/appcompat/widget/q0;

    move-result-object v1

    iget-object v8, v1, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    iget-object v2, p0, Landroidx/appcompat/widget/c;->a:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v6, v1, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    move-object v5, p1

    move v7, p2

    invoke-static/range {v2 .. v7}, Lt0/i0;->p(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    const/4 p1, 0x0

    :try_start_1c
    invoke-virtual {v8, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    const/4 v2, -0x1

    if-eqz p2, :cond_46

    invoke-virtual {v8, p1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Landroidx/appcompat/widget/c;->c:I

    iget-object p2, p0, Landroidx/appcompat/widget/c;->b:Landroidx/appcompat/widget/f;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Landroidx/appcompat/widget/c;->c:I

    monitor-enter p2
    :try_end_32
    .catchall {:try_start_1c .. :try_end_32} :catchall_3f

    :try_start_32
    iget-object v5, p2, Landroidx/appcompat/widget/f;->a:Landroidx/appcompat/widget/h0;

    invoke-virtual {v5, v4, v3}, Landroidx/appcompat/widget/h0;->i(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object v3
    :try_end_38
    .catchall {:try_start_32 .. :try_end_38} :catchall_42

    :try_start_38
    monitor-exit p2

    if-eqz v3, :cond_46

    invoke-virtual {p0, v3}, Landroidx/appcompat/widget/c;->g(Landroid/content/res/ColorStateList;)V
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_3f

    goto :goto_46

    :catchall_3f
    move-exception v0

    move-object p1, v0

    goto :goto_96

    :catchall_42
    move-exception v0

    move-object p1, v0

    :try_start_44
    monitor-exit p2
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_42

    :try_start_45
    throw p1

    :cond_46
    :goto_46
    const/4 p2, 0x1

    invoke-virtual {v8, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_54

    invoke-virtual {v1, p2}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-static {v0, v3}, Lt0/i0;->s(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    :cond_54
    const/4 v3, 0x2

    invoke-virtual {v8, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_92

    invoke-virtual {v8, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroidx/appcompat/widget/b0;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0, v2}, Lt0/i0$d;->j(Landroid/view/View;Landroid/graphics/PorterDuff$Mode;)V

    const/16 v2, 0x15

    if-ne v3, v2, :cond_92

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {v0}, Lt0/i0$d;->c(Landroid/view/View;)Landroid/content/res/ColorStateList;

    move-result-object v3

    if-nez v3, :cond_7d

    invoke-static {v0}, Lt0/i0$d;->d(Landroid/view/View;)Landroid/graphics/PorterDuff$Mode;

    move-result-object v3

    if-eqz v3, :cond_7e

    :cond_7d
    const/4 p1, 0x1

    :cond_7e
    if-eqz v2, :cond_92

    if-eqz p1, :cond_92

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result p1

    if-eqz p1, :cond_8f

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_8f
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_92
    .catchall {:try_start_45 .. :try_end_92} :catchall_3f

    :cond_92
    invoke-virtual {v1}, Landroidx/appcompat/widget/q0;->f()V

    return-void

    :goto_96
    invoke-virtual {v1}, Landroidx/appcompat/widget/q0;->f()V

    throw p1
.end method

.method public final e()V
    .registers 2

    const/4 v0, -0x1

    iput v0, p0, Landroidx/appcompat/widget/c;->c:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/appcompat/widget/c;->g(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Landroidx/appcompat/widget/c;->a()V

    return-void
.end method

.method public final f(I)V
    .registers 5

    iput p1, p0, Landroidx/appcompat/widget/c;->c:I

    iget-object v0, p0, Landroidx/appcompat/widget/c;->b:Landroidx/appcompat/widget/f;

    if-eqz v0, :cond_18

    iget-object v1, p0, Landroidx/appcompat/widget/c;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    monitor-enter v0

    :try_start_d
    iget-object v2, v0, Landroidx/appcompat/widget/f;->a:Landroidx/appcompat/widget/h0;

    invoke-virtual {v2, p1, v1}, Landroidx/appcompat/widget/h0;->i(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_15

    monitor-exit v0

    goto :goto_19

    :catchall_15
    move-exception p1

    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_15

    throw p1

    :cond_18
    const/4 p1, 0x0

    :goto_19
    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/c;->g(Landroid/content/res/ColorStateList;)V

    invoke-virtual {p0}, Landroidx/appcompat/widget/c;->a()V

    return-void
.end method

.method public final g(Landroid/content/res/ColorStateList;)V
    .registers 3

    if-eqz p1, :cond_15

    iget-object v0, p0, Landroidx/appcompat/widget/c;->d:Landroidx/appcompat/widget/o0;

    if-nez v0, :cond_d

    new-instance v0, Landroidx/appcompat/widget/o0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/c;->d:Landroidx/appcompat/widget/o0;

    :cond_d
    iget-object v0, p0, Landroidx/appcompat/widget/c;->d:Landroidx/appcompat/widget/o0;

    iput-object p1, v0, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    const/4 p1, 0x1

    iput-boolean p1, v0, Landroidx/appcompat/widget/o0;->d:Z

    goto :goto_18

    :cond_15
    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/appcompat/widget/c;->d:Landroidx/appcompat/widget/o0;

    :goto_18
    invoke-virtual {p0}, Landroidx/appcompat/widget/c;->a()V

    return-void
.end method

.method public final h(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    if-nez v0, :cond_b

    new-instance v0, Landroidx/appcompat/widget/o0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    :cond_b
    iget-object v0, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    iput-object p1, v0, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    const/4 p1, 0x1

    iput-boolean p1, v0, Landroidx/appcompat/widget/o0;->d:Z

    invoke-virtual {p0}, Landroidx/appcompat/widget/c;->a()V

    return-void
.end method

.method public final i(Landroid/graphics/PorterDuff$Mode;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    if-nez v0, :cond_b

    new-instance v0, Landroidx/appcompat/widget/o0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    :cond_b
    iget-object v0, p0, Landroidx/appcompat/widget/c;->e:Landroidx/appcompat/widget/o0;

    iput-object p1, v0, Landroidx/appcompat/widget/o0;->b:Landroid/graphics/PorterDuff$Mode;

    const/4 p1, 0x1

    iput-boolean p1, v0, Landroidx/appcompat/widget/o0;->c:Z

    invoke-virtual {p0}, Landroidx/appcompat/widget/c;->a()V

    return-void
.end method
