###### Class androidx.transition.GhostViewPort (androidx.transition.GhostViewPort)
.class Landroidx/transition/GhostViewPort;
.super Landroid/view/ViewGroup;


# virtual methods
.method public final onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/view/ViewGroup;->onAttachedToWindow()V

    const/4 v0, 0x0

    throw v0
.end method

.method public final onDetachedFromWindow()V
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    const-class v0, Landroid/graphics/Canvas;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/4 v3, 0x0

    if-ge v1, v2, :cond_43

    const/16 v2, 0x1c

    if-eq v1, v2, :cond_3b

    sget-boolean v1, Landroidx/transition/b;->b:Z

    if-nez v1, :cond_28

    const/4 v1, 0x1

    :try_start_12
    const-string v2, "insertReorderBarrier"

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, Landroidx/transition/b;->a:Ljava/lang/reflect/Method;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v2, "insertInorderBarrier"

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_26
    .catch Ljava/lang/NoSuchMethodException; {:try_start_12 .. :try_end_26} :catch_26

    :catch_26
    sput-boolean v1, Landroidx/transition/b;->b:Z

    :cond_28
    :try_start_28
    sget-object v0, Landroidx/transition/b;->a:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_46

    invoke-virtual {v0, p1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catch Ljava/lang/IllegalAccessException; {:try_start_28 .. :try_end_2f} :catch_46
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_28 .. :try_end_2f} :catch_30

    goto :goto_46

    :catch_30
    move-exception p1

    new-instance v0, Ljava/lang/RuntimeException;

    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_3b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This method doesn\'t work on Pie!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_43
    invoke-static {p1}, Landroidx/transition/b$a;->b(Landroid/graphics/Canvas;)V

    :catch_46
    :cond_46
    :goto_46
    invoke-virtual {p1, v3}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    const/4 p1, 0x0

    invoke-static {v3, p1}, Landroidx/transition/r;->b(Landroid/view/View;I)V

    throw v3
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    return-void
.end method

.method public final setVisibility(I)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setVisibility(I)V

    const/4 p1, 0x0

    throw p1
.end method
