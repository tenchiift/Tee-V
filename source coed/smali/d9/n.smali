###### Class d9.n (d9.n)
.class public final Ld9/n;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/view/WindowManager;)Landroid/graphics/Rect;
    .registers 1

    invoke-interface {p0}, Landroid/view/WindowManager;->getCurrentWindowMetrics()Landroid/view/WindowMetrics;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowMetrics;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    return-object p0
.end method
