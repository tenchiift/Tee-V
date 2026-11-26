###### Class androidx.appcompat.widget.b0 (androidx.appcompat.widget.b0)
.class public final Landroidx/appcompat/widget/b0;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I

.field public static final b:[I

.field public static final c:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const v0, 0x10100a0

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Landroidx/appcompat/widget/b0;->a:[I

    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, Landroidx/appcompat/widget/b0;->b:[I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Landroidx/appcompat/widget/b0;->c:Landroid/graphics/Rect;

    return-void
.end method

.method public static a(Landroid/graphics/drawable/Drawable;)V
    .registers 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    sget-object v3, Landroidx/appcompat/widget/b0;->a:[I

    sget-object v4, Landroidx/appcompat/widget/b0;->b:[I

    if-ne v1, v2, :cond_2f

    const-string v2, "android.graphics.drawable.VectorDrawable"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    if-eqz v0, :cond_28

    array-length v1, v0

    if-nez v1, :cond_24

    goto :goto_28

    :cond_24
    invoke-virtual {p0, v4}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_2b

    :cond_28
    :goto_28
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :goto_2b
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    return-void

    :cond_2f
    const/16 v2, 0x1d

    if-lt v1, v2, :cond_53

    const/16 v2, 0x1f

    if-ge v1, v2, :cond_53

    const-string v1, "android.graphics.drawable.ColorStateListDrawable"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    if-eqz v0, :cond_4d

    array-length v1, v0

    if-nez v1, :cond_49

    goto :goto_4d

    :cond_49
    invoke-virtual {p0, v4}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    goto :goto_50

    :cond_4d
    :goto_4d
    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :goto_50
    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_53
    return-void
.end method

.method public static b(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Rect;
    .registers 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_20

    invoke-static {p0}, Landroidx/appcompat/widget/b0$b;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Insets;

    move-result-object p0

    new-instance v0, Landroid/graphics/Rect;

    invoke-static {p0}, Landroidx/appcompat/widget/x;->c(Landroid/graphics/Insets;)I

    move-result v1

    invoke-static {p0}, Landroidx/appcompat/widget/y;->b(Landroid/graphics/Insets;)I

    move-result v2

    invoke-static {p0}, Landroidx/appcompat/widget/z;->b(Landroid/graphics/Insets;)I

    move-result v3

    invoke-static {p0}, Landroidx/appcompat/widget/a0;->a(Landroid/graphics/Insets;)I

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0

    :cond_20
    instance-of v2, p0, Lm0/d;

    if-eqz v2, :cond_2a

    check-cast p0, Lm0/d;

    invoke-interface {p0}, Lm0/d;->a()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    :cond_2a
    if-ge v0, v1, :cond_57

    sget-boolean v0, Landroidx/appcompat/widget/b0$a;->a:Z

    if-eqz v0, :cond_59

    :try_start_30
    sget-object v0, Landroidx/appcompat/widget/b0$a;->b:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_59

    new-instance v0, Landroid/graphics/Rect;

    sget-object v1, Landroidx/appcompat/widget/b0$a;->c:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v1

    sget-object v2, Landroidx/appcompat/widget/b0$a;->d:Ljava/lang/reflect/Field;

    invoke-virtual {v2, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v2

    sget-object v3, Landroidx/appcompat/widget/b0$a;->e:Ljava/lang/reflect/Field;

    invoke-virtual {v3, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    sget-object v4, Landroidx/appcompat/widget/b0$a;->f:Ljava/lang/reflect/Field;

    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/Rect;-><init>(IIII)V
    :try_end_56
    .catch Ljava/lang/IllegalAccessException; {:try_start_30 .. :try_end_56} :catch_59
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_30 .. :try_end_56} :catch_59

    return-object v0

    :cond_57
    sget-boolean p0, Landroidx/appcompat/widget/b0$a;->a:Z

    :catch_59
    :cond_59
    sget-object p0, Landroidx/appcompat/widget/b0;->c:Landroid/graphics/Rect;

    return-object p0
.end method

.method public static c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    .registers 3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1a

    const/16 v0, 0x9

    if-eq p0, v0, :cond_17

    packed-switch p0, :pswitch_data_20

    return-object p1

    :pswitch_e
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :pswitch_11
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :pswitch_14
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_17
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_1a
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :cond_1d
    sget-object p0, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    return-object p0

    :pswitch_data_20
    .packed-switch 0xe
        :pswitch_14
        :pswitch_11
        :pswitch_e
    .end packed-switch
.end method

###### Class androidx.appcompat.widget.b0.a (androidx.appcompat.widget.b0$a)
.class public final Landroidx/appcompat/widget/b0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final a:Z

.field public static final b:Ljava/lang/reflect/Method;

.field public static final c:Ljava/lang/reflect/Field;

.field public static final d:Ljava/lang/reflect/Field;

.field public static final e:Ljava/lang/reflect/Field;

.field public static final f:Ljava/lang/reflect/Field;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_3
    const-string v3, "android.graphics.Insets"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-class v4, Landroid/graphics/drawable/Drawable;

    const-string v5, "getOpticalInsets"

    invoke-virtual {v4, v5, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4
    :try_end_11
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_11} :catch_4e
    .catch Ljava/lang/ClassNotFoundException; {:try_start_3 .. :try_end_11} :catch_4a
    .catch Ljava/lang/NoSuchFieldException; {:try_start_3 .. :try_end_11} :catch_46

    :try_start_11
    const-string v5, "left"

    invoke-virtual {v3, v5}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5
    :try_end_17
    .catch Ljava/lang/NoSuchMethodException; {:try_start_11 .. :try_end_17} :catch_42
    .catch Ljava/lang/ClassNotFoundException; {:try_start_11 .. :try_end_17} :catch_3e
    .catch Ljava/lang/NoSuchFieldException; {:try_start_11 .. :try_end_17} :catch_3a

    :try_start_17
    const-string v6, "top"

    invoke-virtual {v3, v6}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6
    :try_end_1d
    .catch Ljava/lang/NoSuchMethodException; {:try_start_17 .. :try_end_1d} :catch_37
    .catch Ljava/lang/ClassNotFoundException; {:try_start_17 .. :try_end_1d} :catch_34
    .catch Ljava/lang/NoSuchFieldException; {:try_start_17 .. :try_end_1d} :catch_30

    :try_start_1d
    const-string v7, "right"

    invoke-virtual {v3, v7}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7
    :try_end_23
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1d .. :try_end_23} :catch_2d
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1d .. :try_end_23} :catch_2d
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1d .. :try_end_23} :catch_2d

    :try_start_23
    const-string v8, "bottom"

    invoke-virtual {v3, v8}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3
    :try_end_29
    .catch Ljava/lang/NoSuchMethodException; {:try_start_23 .. :try_end_29} :catch_2b
    .catch Ljava/lang/ClassNotFoundException; {:try_start_23 .. :try_end_29} :catch_2b
    .catch Ljava/lang/NoSuchFieldException; {:try_start_23 .. :try_end_29} :catch_2b

    const/4 v8, 0x1

    goto :goto_54

    :catch_2b
    nop

    goto :goto_52

    :catch_2d
    nop

    move-object v7, v1

    goto :goto_52

    :catch_30
    nop

    move-object v6, v1

    :goto_32
    move-object v7, v6

    goto :goto_52

    :catch_34
    nop

    move-object v6, v1

    goto :goto_32

    :catch_37
    nop

    move-object v6, v1

    goto :goto_32

    :catch_3a
    nop

    move-object v5, v1

    :goto_3c
    move-object v6, v5

    goto :goto_32

    :catch_3e
    nop

    move-object v5, v1

    :goto_40
    move-object v6, v5

    goto :goto_32

    :catch_42
    nop

    move-object v5, v1

    :goto_44
    move-object v6, v5

    goto :goto_32

    :catch_46
    nop

    move-object v4, v1

    move-object v5, v4

    goto :goto_3c

    :catch_4a
    nop

    move-object v4, v1

    move-object v5, v4

    goto :goto_40

    :catch_4e
    nop

    move-object v4, v1

    move-object v5, v4

    goto :goto_44

    :goto_52
    move-object v3, v1

    const/4 v8, 0x0

    :goto_54
    if-eqz v8, :cond_63

    sput-object v4, Landroidx/appcompat/widget/b0$a;->b:Ljava/lang/reflect/Method;

    sput-object v5, Landroidx/appcompat/widget/b0$a;->c:Ljava/lang/reflect/Field;

    sput-object v6, Landroidx/appcompat/widget/b0$a;->d:Ljava/lang/reflect/Field;

    sput-object v7, Landroidx/appcompat/widget/b0$a;->e:Ljava/lang/reflect/Field;

    sput-object v3, Landroidx/appcompat/widget/b0$a;->f:Ljava/lang/reflect/Field;

    sput-boolean v0, Landroidx/appcompat/widget/b0$a;->a:Z

    goto :goto_6f

    :cond_63
    sput-object v1, Landroidx/appcompat/widget/b0$a;->b:Ljava/lang/reflect/Method;

    sput-object v1, Landroidx/appcompat/widget/b0$a;->c:Ljava/lang/reflect/Field;

    sput-object v1, Landroidx/appcompat/widget/b0$a;->d:Ljava/lang/reflect/Field;

    sput-object v1, Landroidx/appcompat/widget/b0$a;->e:Ljava/lang/reflect/Field;

    sput-object v1, Landroidx/appcompat/widget/b0$a;->f:Ljava/lang/reflect/Field;

    sput-boolean v2, Landroidx/appcompat/widget/b0$a;->a:Z

    :goto_6f
    return-void
.end method

###### Class androidx.appcompat.widget.b0.b (androidx.appcompat.widget.b0$b)
.class public final Landroidx/appcompat/widget/b0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public static a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Insets;
    .registers 1

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getOpticalInsets()Landroid/graphics/Insets;

    move-result-object p0

    return-object p0
.end method
