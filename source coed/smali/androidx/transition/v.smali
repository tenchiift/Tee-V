###### Class androidx.transition.v (androidx.transition.v)
.class public Landroidx/transition/v;
.super Landroidx/transition/u;


# static fields
.field public static i:Z = true


# virtual methods
.method public d(Landroid/view/View;I)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ne v0, v1, :cond_a

    invoke-super {p0, p1, p2}, Landroidx/transition/s;->d(Landroid/view/View;I)V

    return-void

    :cond_a
    sget-boolean v0, Landroidx/transition/v;->i:Z

    if-eqz v0, :cond_15

    :try_start_e
    invoke-static {p1, p2}, Landroidx/transition/v$a;->a(Landroid/view/View;I)V
    :try_end_11
    .catch Ljava/lang/NoSuchMethodError; {:try_start_e .. :try_end_11} :catch_12

    return-void

    :catch_12
    const/4 p1, 0x0

    sput-boolean p1, Landroidx/transition/v;->i:Z

    :cond_15
    return-void
.end method

###### Class androidx.transition.v.a (androidx.transition.v$a)
.class public final Landroidx/transition/v$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/view/View;I)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/View;->setTransitionVisibility(I)V

    return-void
.end method
