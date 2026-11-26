###### Class androidx.appcompat.widget.q0 (androidx.appcompat.widget.q0)
.class public final Landroidx/appcompat/widget/q0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/content/res/TypedArray;

.field public c:Landroid/util/TypedValue;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/q0;->a:Landroid/content/Context;

    iput-object p2, p0, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    return-void
.end method

.method public static e(Landroid/content/Context;Landroid/util/AttributeSet;[II)Landroidx/appcompat/widget/q0;
    .registers 6

    new-instance v0, Landroidx/appcompat/widget/q0;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Landroidx/appcompat/widget/q0;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    return-object v0
.end method


# virtual methods
.method public final a(I)Landroid/content/res/ColorStateList;
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_18

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    if-eqz v1, :cond_18

    iget-object v2, p0, Landroidx/appcompat/widget/q0;->a:Landroid/content/Context;

    invoke-static {v1, v2}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object v1

    if-eqz v1, :cond_18

    return-object v1

    :cond_18
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method

.method public final b(I)Landroid/graphics/drawable/Drawable;
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    if-eqz v1, :cond_16

    iget-object p1, p0, Landroidx/appcompat/widget/q0;->a:Landroid/content/Context;

    invoke-static {v1, p1}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1

    :cond_16
    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public final c(I)Landroid/graphics/drawable/Drawable;
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    invoke-virtual {v0, p1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p1

    if-eqz p1, :cond_24

    invoke-static {}, Landroidx/appcompat/widget/f;->a()Landroidx/appcompat/widget/f;

    move-result-object v0

    iget-object v1, p0, Landroidx/appcompat/widget/q0;->a:Landroid/content/Context;

    monitor-enter v0

    :try_start_18
    iget-object v2, v0, Landroidx/appcompat/widget/f;->a:Landroidx/appcompat/widget/h0;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3, p1}, Landroidx/appcompat/widget/h0;->g(Landroid/content/Context;ZI)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_21

    monitor-exit v0

    return-object p1

    :catchall_21
    move-exception p1

    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw p1

    :cond_24
    const/4 p1, 0x0

    return-object p1
.end method

.method public final d(IILandroidx/appcompat/widget/s$a;)Landroid/graphics/Typeface;
    .registers 13

    iget-object v0, p0, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-nez v3, :cond_a

    goto :goto_21

    :cond_a
    iget-object p1, p0, Landroidx/appcompat/widget/q0;->c:Landroid/util/TypedValue;

    if-nez p1, :cond_15

    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/q0;->c:Landroid/util/TypedValue;

    :cond_15
    iget-object v4, p0, Landroidx/appcompat/widget/q0;->c:Landroid/util/TypedValue;

    sget-object p1, Lk0/h;->a:Ljava/lang/ThreadLocal;

    iget-object v2, p0, Landroidx/appcompat/widget/q0;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->isRestricted()Z

    move-result p1

    if-eqz p1, :cond_23

    :goto_21
    const/4 p1, 0x0

    return-object p1

    :cond_23
    const/4 v7, 0x1

    const/4 v8, 0x0

    move v5, p2

    move-object v6, p3

    invoke-static/range {v2 .. v8}, Lk0/h;->c(Landroid/content/Context;ILandroid/util/TypedValue;ILk0/h$d;ZZ)Landroid/graphics/Typeface;

    move-result-object p1

    return-object p1
.end method

.method public final f()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method
