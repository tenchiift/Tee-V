###### Class androidx.transition.t (androidx.transition.t)
.class public Landroidx/transition/t;
.super Landroidx/transition/s;


# static fields
.field public static f:Z = true

.field public static g:Z = true


# virtual methods
.method public e(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    sget-boolean v0, Landroidx/transition/t;->f:Z

    if-eqz v0, :cond_b

    :try_start_4
    invoke-static {p1, p2}, Landroidx/transition/t$a;->b(Landroid/view/View;Landroid/graphics/Matrix;)V
    :try_end_7
    .catch Ljava/lang/NoSuchMethodError; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const/4 p1, 0x0

    sput-boolean p1, Landroidx/transition/t;->f:Z

    :cond_b
    return-void
.end method

.method public f(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    sget-boolean v0, Landroidx/transition/t;->g:Z

    if-eqz v0, :cond_b

    :try_start_4
    invoke-static {p1, p2}, Landroidx/transition/t$a;->c(Landroid/view/View;Landroid/graphics/Matrix;)V
    :try_end_7
    .catch Ljava/lang/NoSuchMethodError; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const/4 p1, 0x0

    sput-boolean p1, Landroidx/transition/t;->g:Z

    :cond_b
    return-void
.end method

###### Class androidx.transition.t.a (androidx.transition.t$a)
.class public final Landroidx/transition/t$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/View;->setAnimationMatrix(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public static b(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/View;->transformMatrixToGlobal(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public static c(Landroid/view/View;Landroid/graphics/Matrix;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/View;->transformMatrixToLocal(Landroid/graphics/Matrix;)V

    return-void
.end method
