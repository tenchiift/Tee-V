###### Class androidx.appcompat.widget.h (androidx.appcompat.widget.h)
.class public final Landroidx/appcompat/widget/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/widget/TextView;

.field public final b:Lg1/f;


# direct methods
.method public constructor <init>(Landroid/widget/TextView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/h;->a:Landroid/widget/TextView;

    new-instance v0, Lg1/f;

    invoke-direct {v0, p1}, Lg1/f;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Landroidx/appcompat/widget/h;->b:Lg1/f;

    return-void
.end method


# virtual methods
.method public final a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/h;->b:Lg1/f;

    iget-object v0, v0, Lg1/f;->a:Lg1/f$b;

    invoke-virtual {v0, p1}, Lg1/f$b;->a([Landroid/text/InputFilter;)[Landroid/text/InputFilter;

    move-result-object p1

    return-object p1
.end method

.method public final b(Landroid/util/AttributeSet;I)V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/widget/h;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Li/a;->i:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 p2, 0xe

    :try_start_f
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1d

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_1b

    goto :goto_1d

    :catchall_1b
    move-exception p2

    goto :goto_24

    :cond_1d
    :goto_1d
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0, v1}, Landroidx/appcompat/widget/h;->d(Z)V

    return-void

    :goto_24
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw p2
.end method

.method public final c(Z)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/h;->b:Lg1/f;

    iget-object v0, v0, Lg1/f;->a:Lg1/f$b;

    invoke-virtual {v0, p1}, Lg1/f$b;->c(Z)V

    return-void
.end method

.method public final d(Z)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/h;->b:Lg1/f;

    iget-object v0, v0, Lg1/f;->a:Lg1/f$b;

    invoke-virtual {v0, p1}, Lg1/f$b;->d(Z)V

    return-void
.end method
