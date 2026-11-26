###### Class androidx.transition.b (androidx.transition.b)
.class public final Landroidx/transition/b;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/lang/reflect/Method;

.field public static b:Z

###### Class androidx.transition.b.a (androidx.transition.b$a)
.class public final Landroidx/transition/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/graphics/Canvas;)V
    .registers 1

    invoke-virtual {p0}, Landroid/graphics/Canvas;->disableZ()V

    return-void
.end method

.method public static b(Landroid/graphics/Canvas;)V
    .registers 1

    invoke-virtual {p0}, Landroid/graphics/Canvas;->enableZ()V

    return-void
.end method
