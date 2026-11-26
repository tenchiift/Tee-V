###### Class androidx.transition.u (androidx.transition.u)
.class public Landroidx/transition/u;
.super Landroidx/transition/t;


# static fields
.field public static h:Z = true


# virtual methods
.method public b(Landroid/view/View;IIII)V
    .registers 7
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    sget-boolean v0, Landroidx/transition/u;->h:Z

    if-eqz v0, :cond_b

    :try_start_4
    invoke-static {p1, p2, p3, p4, p5}, Landroidx/transition/u$a;->a(Landroid/view/View;IIII)V
    :try_end_7
    .catch Ljava/lang/NoSuchMethodError; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    const/4 p1, 0x0

    sput-boolean p1, Landroidx/transition/u;->h:Z

    :cond_b
    return-void
.end method

###### Class androidx.transition.u.a (androidx.transition.u$a)
.class public final Landroidx/transition/u$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/view/View;IIII)V
    .registers 5

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/view/View;->setLeftTopRightBottom(IIII)V

    return-void
.end method
