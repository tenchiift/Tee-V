###### Class androidx.appcompat.widget.n0 (androidx.appcompat.widget.n0)
.class public final Landroidx/appcompat/widget/n0;
.super Landroid/content/ContextWrapper;


# static fields
.field public static final a:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 2

    instance-of v0, p0, Landroidx/appcompat/widget/n0;

    if-nez v0, :cond_11

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    instance-of v0, v0, Landroidx/appcompat/widget/p0;

    if-nez v0, :cond_11

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    sget p0, Landroidx/appcompat/widget/b1;->a:I

    :cond_11
    return-void
.end method
