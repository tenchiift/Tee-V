###### Class androidx.transition.q (androidx.transition.q)
.class public final Landroidx/transition/q;
.super Ljava/lang/Object;


# static fields
.field public static a:Z = true


# direct methods
.method public static a(Landroid/view/ViewGroup;Z)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_a

    invoke-static {p0, p1}, Landroidx/transition/q$a;->b(Landroid/view/ViewGroup;Z)V

    return-void

    :cond_a
    sget-boolean v0, Landroidx/transition/q;->a:Z

    if-eqz v0, :cond_15

    :try_start_e
    invoke-static {p0, p1}, Landroidx/transition/q$a;->b(Landroid/view/ViewGroup;Z)V
    :try_end_11
    .catch Ljava/lang/NoSuchMethodError; {:try_start_e .. :try_end_11} :catch_12

    return-void

    :catch_12
    const/4 p0, 0x0

    sput-boolean p0, Landroidx/transition/q;->a:Z

    :cond_15
    return-void
.end method

###### Class androidx.transition.q.a (androidx.transition.q$a)
.class public final Landroidx/transition/q$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/view/ViewGroup;I)I
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildDrawingOrder(I)I

    move-result p0

    return p0
.end method

.method public static b(Landroid/view/ViewGroup;Z)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->suppressLayout(Z)V

    return-void
.end method
