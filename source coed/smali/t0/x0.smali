###### Class t0.x0 (t0.x0)
.class public final Lt0/x0;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lt0/x0;


# instance fields
.field public final a:Lt0/x0$o;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_b

    sget-object v0, Lt0/x0$n;->s:Lt0/x0;

    sput-object v0, Lt0/x0;->b:Lt0/x0;

    return-void

    :cond_b
    const/16 v1, 0x1e

    if-lt v0, v1, :cond_14

    sget-object v0, Lt0/x0$l;->r:Lt0/x0;

    sput-object v0, Lt0/x0;->b:Lt0/x0;

    return-void

    :cond_14
    sget-object v0, Lt0/x0$o;->b:Lt0/x0;

    sput-object v0, Lt0/x0;->b:Lt0/x0;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lt0/x0$o;

    invoke-direct {v0, p0}, Lt0/x0$o;-><init>(Lt0/x0;)V

    iput-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    return-void
.end method

.method public constructor <init>(Landroid/view/WindowInsets;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_11

    new-instance v0, Lt0/x0$n;

    invoke-direct {v0, p0, p1}, Lt0/x0$n;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    return-void

    :cond_11
    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1d

    new-instance v0, Lt0/x0$m;

    invoke-direct {v0, p0, p1}, Lt0/x0$m;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    return-void

    :cond_1d
    const/16 v1, 0x1e

    if-lt v0, v1, :cond_29

    new-instance v0, Lt0/x0$l;

    invoke-direct {v0, p0, p1}, Lt0/x0$l;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    return-void

    :cond_29
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_35

    new-instance v0, Lt0/x0$k;

    invoke-direct {v0, p0, p1}, Lt0/x0$k;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    return-void

    :cond_35
    const/16 v1, 0x1c

    if-lt v0, v1, :cond_41

    new-instance v0, Lt0/x0$j;

    invoke-direct {v0, p0, p1}, Lt0/x0$j;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    return-void

    :cond_41
    new-instance v0, Lt0/x0$i;

    invoke-direct {v0, p0, p1}, Lt0/x0$i;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    iput-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    return-void
.end method

.method public static e(Ll0/b;IIII)Ll0/b;
    .registers 10

    iget v0, p0, Ll0/b;->a:I

    sub-int/2addr v0, p1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v2, p0, Ll0/b;->b:I

    sub-int/2addr v2, p2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Ll0/b;->c:I

    sub-int/2addr v3, p3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v4, p0, Ll0/b;->d:I

    sub-int/2addr v4, p4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-ne v0, p1, :cond_26

    if-ne v2, p2, :cond_26

    if-ne v3, p3, :cond_26

    if-ne v1, p4, :cond_26

    return-object p0

    :cond_26
    invoke-static {v0, v2, v3, v1}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p0

    return-object p0
.end method

.method public static g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;
    .registers 4

    new-instance v0, Lt0/x0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v0, p1}, Lt0/x0;-><init>(Landroid/view/WindowInsets;)V

    if-eqz p0, :cond_27

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_27

    invoke-static {p0}, Lt0/i0;->i(Landroid/view/View;)Lt0/x0;

    move-result-object p1

    iget-object v1, v0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v1, p1}, Lt0/x0$o;->q(Lt0/x0;)V

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v1, p1}, Lt0/x0$o;->d(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getWindowSystemUiVisibility()I

    move-result p0

    invoke-virtual {v1, p0}, Lt0/x0$o;->s(I)V

    :cond_27
    return-object v0
.end method


# virtual methods
.method public final a()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v0

    iget v0, v0, Ll0/b;->d:I

    return v0
.end method

.method public final b()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v0

    iget v0, v0, Ll0/b;->a:I

    return v0
.end method

.method public final c()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v0

    iget v0, v0, Ll0/b;->c:I

    return v0
.end method

.method public final d()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iget-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v0

    iget v0, v0, Ll0/b;->b:I

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lt0/x0;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    check-cast p1, Lt0/x0;

    iget-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    iget-object p1, p1, Lt0/x0;->a:Lt0/x0$o;

    invoke-static {v0, p1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final f()Landroid/view/WindowInsets;
    .registers 3

    iget-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    instance-of v1, v0, Lt0/x0$h;

    if-eqz v1, :cond_b

    check-cast v0, Lt0/x0$h;

    iget-object v0, v0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lt0/x0;->a:Lt0/x0$o;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lt0/x0$o;->hashCode()I

    move-result v0

    return v0
.end method

###### Class t0.x0.a (t0.x0$a)
.class public final Lt0/x0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lt0/x0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final a:Ljava/lang/reflect/Field;

.field public static final b:Ljava/lang/reflect/Field;

.field public static final c:Ljava/lang/reflect/Field;

.field public static final d:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    :try_start_0
    const-class v0, Landroid/view/View;

    const-string v1, "mAttachInfo"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lt0/x0$a;->a:Ljava/lang/reflect/Field;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v0, "android.view.View$AttachInfo"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v2, "mStableInsets"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    sput-object v2, Lt0/x0$a;->b:Ljava/lang/reflect/Field;

    invoke-virtual {v2, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v2, "mContentInsets"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lt0/x0$a;->c:Ljava/lang/reflect/Field;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    sput-boolean v1, Lt0/x0$a;->d:Z
    :try_end_2c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_2c} :catch_2d

    return-void

    :catch_2d
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to get visible insets from AttachInfo "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WindowInsetsCompat"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

###### Class t0.x0.b (t0.x0$b)
.class public final Lt0/x0$b;
.super Lt0/x0$g;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field public static e:Ljava/lang/reflect/Field;

.field public static f:Z

.field public static g:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "Landroid/view/WindowInsets;",
            ">;"
        }
    .end annotation
.end field

.field public static h:Z


# instance fields
.field public c:Landroid/view/WindowInsets;

.field public d:Ll0/b;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lt0/x0$g;-><init>()V

    invoke-static {}, Lt0/x0$b;->i()Landroid/view/WindowInsets;

    move-result-object v0

    iput-object v0, p0, Lt0/x0$b;->c:Landroid/view/WindowInsets;

    return-void
.end method

.method public constructor <init>(Lt0/x0;)V
    .registers 2

    invoke-direct {p0, p1}, Lt0/x0$g;-><init>(Lt0/x0;)V

    invoke-virtual {p1}, Lt0/x0;->f()Landroid/view/WindowInsets;

    move-result-object p1

    iput-object p1, p0, Lt0/x0$b;->c:Landroid/view/WindowInsets;

    return-void
.end method

.method private static i()Landroid/view/WindowInsets;
    .registers 7

    sget-boolean v0, Lt0/x0$b;->f:Z

    const/4 v1, 0x1

    const-class v2, Landroid/view/WindowInsets;

    const-string v3, "WindowInsetsCompat"

    if-nez v0, :cond_1a

    :try_start_9
    const-string v0, "CONSUMED"

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Lt0/x0$b;->e:Ljava/lang/reflect/Field;
    :try_end_11
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_9 .. :try_end_11} :catch_12

    goto :goto_18

    :catch_12
    move-exception v0

    const-string v4, "Could not retrieve WindowInsets.CONSUMED field"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_18
    sput-boolean v1, Lt0/x0$b;->f:Z

    :cond_1a
    sget-object v0, Lt0/x0$b;->e:Ljava/lang/reflect/Field;

    const/4 v4, 0x0

    if-eqz v0, :cond_33

    :try_start_1f
    invoke-virtual {v0, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowInsets;

    if-eqz v0, :cond_33

    new-instance v5, Landroid/view/WindowInsets;

    invoke-direct {v5, v0}, Landroid/view/WindowInsets;-><init>(Landroid/view/WindowInsets;)V
    :try_end_2c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1f .. :try_end_2c} :catch_2d

    return-object v5

    :catch_2d
    move-exception v0

    const-string v5, "Could not get value from WindowInsets.CONSUMED field"

    invoke-static {v3, v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_33
    sget-boolean v0, Lt0/x0$b;->h:Z

    const/4 v5, 0x0

    if-nez v0, :cond_4d

    :try_start_38
    new-array v0, v1, [Ljava/lang/Class;

    const-class v6, Landroid/graphics/Rect;

    aput-object v6, v0, v5

    invoke-virtual {v2, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Lt0/x0$b;->g:Ljava/lang/reflect/Constructor;
    :try_end_44
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_38 .. :try_end_44} :catch_45

    goto :goto_4b

    :catch_45
    move-exception v0

    const-string v2, "Could not retrieve WindowInsets(Rect) constructor"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4b
    sput-boolean v1, Lt0/x0$b;->h:Z

    :cond_4d
    sget-object v0, Lt0/x0$b;->g:Ljava/lang/reflect/Constructor;

    if-eqz v0, :cond_67

    :try_start_51
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowInsets;
    :try_end_60
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_51 .. :try_end_60} :catch_61

    return-object v0

    :catch_61
    move-exception v0

    const-string v1, "Could not invoke WindowInsets(Rect) constructor"

    invoke-static {v3, v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_67
    return-object v4
.end method


# virtual methods
.method public b()Lt0/x0;
    .registers 4

    invoke-virtual {p0}, Lt0/x0$g;->a()V

    iget-object v0, p0, Lt0/x0$b;->c:Landroid/view/WindowInsets;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v0

    iget-object v1, p0, Lt0/x0$g;->b:[Ll0/b;

    iget-object v2, v0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v2, v1}, Lt0/x0$o;->p([Ll0/b;)V

    iget-object v1, p0, Lt0/x0$b;->d:Ll0/b;

    invoke-virtual {v2, v1}, Lt0/x0$o;->r(Ll0/b;)V

    return-object v0
.end method

.method public e(Ll0/b;)V
    .registers 2

    iput-object p1, p0, Lt0/x0$b;->d:Ll0/b;

    return-void
.end method

.method public g(Ll0/b;)V
    .registers 6

    iget-object v0, p0, Lt0/x0$b;->c:Landroid/view/WindowInsets;

    if-eqz v0, :cond_12

    iget v1, p1, Ll0/b;->a:I

    iget v2, p1, Ll0/b;->b:I

    iget v3, p1, Ll0/b;->c:I

    iget p1, p1, Ll0/b;->d:I

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/view/WindowInsets;->replaceSystemWindowInsets(IIII)Landroid/view/WindowInsets;

    move-result-object p1

    iput-object p1, p0, Lt0/x0$b;->c:Landroid/view/WindowInsets;

    :cond_12
    return-void
.end method

###### Class t0.x0.c (t0.x0$c)
.class public Lt0/x0$c;
.super Lt0/x0$g;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final c:Landroid/view/WindowInsets$Builder;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lt0/x0$g;-><init>()V

    invoke-static {}, Lt0/y0;->a()Landroid/view/WindowInsets$Builder;

    move-result-object v0

    iput-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public constructor <init>(Lt0/x0;)V
    .registers 2

    invoke-direct {p0, p1}, Lt0/x0$g;-><init>(Lt0/x0;)V

    invoke-virtual {p1}, Lt0/x0;->f()Landroid/view/WindowInsets;

    move-result-object p1

    if-eqz p1, :cond_e

    invoke-static {p1}, Lt0/z0;->a(Landroid/view/WindowInsets;)Landroid/view/WindowInsets$Builder;

    move-result-object p1

    goto :goto_12

    :cond_e
    invoke-static {}, Lt0/y0;->a()Landroid/view/WindowInsets$Builder;

    move-result-object p1

    :goto_12
    iput-object p1, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    return-void
.end method


# virtual methods
.method public b()Lt0/x0;
    .registers 4

    invoke-virtual {p0}, Lt0/x0$g;->a()V

    iget-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {v0}, Landroid/view/WindowInsets$Builder;->build()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v0

    iget-object v1, p0, Lt0/x0$g;->b:[Ll0/b;

    iget-object v2, v0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v2, v1}, Lt0/x0$o;->p([Ll0/b;)V

    return-object v0
.end method

.method public d(Ll0/b;)V
    .registers 3

    iget-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets$Builder;->setMandatorySystemGestureInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public e(Ll0/b;)V
    .registers 3

    iget-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets$Builder;->setStableInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public f(Ll0/b;)V
    .registers 3

    iget-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets$Builder;->setSystemGestureInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public g(Ll0/b;)V
    .registers 3

    iget-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets$Builder;->setSystemWindowInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method

.method public h(Ll0/b;)V
    .registers 3

    iget-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    invoke-virtual {p1}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets$Builder;->setTappableElementInsets(Landroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method

###### Class t0.x0.d (t0.x0$d)
.class public Lt0/x0$d;
.super Lt0/x0$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lt0/x0$c;-><init>()V

    return-void
.end method

.method public constructor <init>(Lt0/x0;)V
    .registers 2

    invoke-direct {p0, p1}, Lt0/x0$c;-><init>(Lt0/x0;)V

    return-void
.end method


# virtual methods
.method public c(ILl0/b;)V
    .registers 4

    iget-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    invoke-static {p1}, Lt0/x0$q;->a(I)I

    move-result p1

    invoke-virtual {p2}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/view/WindowInsets$Builder;->setInsets(ILandroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method

###### Class t0.x0.e (t0.x0$e)
.class public Lt0/x0$e;
.super Lt0/x0$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lt0/x0$d;-><init>()V

    return-void
.end method

.method public constructor <init>(Lt0/x0;)V
    .registers 2

    invoke-direct {p0, p1}, Lt0/x0$d;-><init>(Lt0/x0;)V

    return-void
.end method

###### Class t0.x0.f (t0.x0$f)
.class public final Lt0/x0$f;
.super Lt0/x0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lt0/x0$e;-><init>()V

    return-void
.end method

.method public constructor <init>(Lt0/x0;)V
    .registers 2

    invoke-direct {p0, p1}, Lt0/x0$e;-><init>(Lt0/x0;)V

    return-void
.end method


# virtual methods
.method public c(ILl0/b;)V
    .registers 4

    iget-object v0, p0, Lt0/x0$c;->c:Landroid/view/WindowInsets$Builder;

    invoke-static {p1}, Lt0/x0$r;->a(I)I

    move-result p1

    invoke-virtual {p2}, Ll0/b;->e()Landroid/graphics/Insets;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/view/WindowInsets$Builder;->setInsets(ILandroid/graphics/Insets;)Landroid/view/WindowInsets$Builder;

    return-void
.end method

###### Class t0.x0.g (t0.x0$g)
.class public Lt0/x0$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field public final a:Lt0/x0;

.field public b:[Ll0/b;


# direct methods
.method public constructor <init>()V
    .registers 2

    new-instance v0, Lt0/x0;

    invoke-direct {v0}, Lt0/x0;-><init>()V

    invoke-direct {p0, v0}, Lt0/x0$g;-><init>(Lt0/x0;)V

    return-void
.end method

.method public constructor <init>(Lt0/x0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/x0$g;->a:Lt0/x0;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-object v0, p0, Lt0/x0$g;->b:[Ll0/b;

    if-eqz v0, :cond_51

    const/4 v1, 0x0

    aget-object v1, v0, v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    iget-object v3, p0, Lt0/x0$g;->a:Lt0/x0;

    if-nez v0, :cond_15

    const/4 v0, 0x2

    iget-object v4, v3, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v4, v0}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v0

    :cond_15
    if-nez v1, :cond_1d

    iget-object v1, v3, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v1, v2}, Lt0/x0$o;->f(I)Ll0/b;

    move-result-object v1

    :cond_1d
    invoke-static {v1, v0}, Ll0/b;->a(Ll0/b;Ll0/b;)Ll0/b;

    move-result-object v0

    invoke-virtual {p0, v0}, Lt0/x0$g;->g(Ll0/b;)V

    iget-object v0, p0, Lt0/x0$g;->b:[Ll0/b;

    const/16 v1, 0x10

    invoke-static {v1}, Lt0/x0$p;->a(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_33

    invoke-virtual {p0, v0}, Lt0/x0$g;->f(Ll0/b;)V

    :cond_33
    iget-object v0, p0, Lt0/x0$g;->b:[Ll0/b;

    const/16 v1, 0x20

    invoke-static {v1}, Lt0/x0$p;->a(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_42

    invoke-virtual {p0, v0}, Lt0/x0$g;->d(Ll0/b;)V

    :cond_42
    iget-object v0, p0, Lt0/x0$g;->b:[Ll0/b;

    const/16 v1, 0x40

    invoke-static {v1}, Lt0/x0$p;->a(I)I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_51

    invoke-virtual {p0, v0}, Lt0/x0$g;->h(Ll0/b;)V

    :cond_51
    return-void
.end method

.method public b()Lt0/x0;
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public c(ILl0/b;)V
    .registers 6

    iget-object v0, p0, Lt0/x0$g;->b:[Ll0/b;

    if-nez v0, :cond_a

    const/16 v0, 0xa

    new-array v0, v0, [Ll0/b;

    iput-object v0, p0, Lt0/x0$g;->b:[Ll0/b;

    :cond_a
    const/4 v0, 0x1

    :goto_b
    const/16 v1, 0x200

    if-gt v0, v1, :cond_1f

    and-int v1, p1, v0

    if-nez v1, :cond_14

    goto :goto_1c

    :cond_14
    iget-object v1, p0, Lt0/x0$g;->b:[Ll0/b;

    invoke-static {v0}, Lt0/x0$p;->a(I)I

    move-result v2

    aput-object p2, v1, v2

    :goto_1c
    shl-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_1f
    return-void
.end method

.method public d(Ll0/b;)V
    .registers 2

    return-void
.end method

.method public e(Ll0/b;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public f(Ll0/b;)V
    .registers 2

    return-void
.end method

.method public g(Ll0/b;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public h(Ll0/b;)V
    .registers 2

    return-void
.end method

###### Class t0.x0.h (t0.x0$h)
.class public Lt0/x0$h;
.super Lt0/x0$o;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# static fields
.field public static i:Z

.field public static j:Ljava/lang/reflect/Method;

.field public static k:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field public static l:Ljava/lang/reflect/Field;

.field public static m:Ljava/lang/reflect/Field;


# instance fields
.field public final c:Landroid/view/WindowInsets;

.field public d:[Ll0/b;

.field public e:Ll0/b;

.field public f:Lt0/x0;

.field public g:Ll0/b;

.field public h:I


# direct methods
.method public constructor <init>(Lt0/x0;Landroid/view/WindowInsets;)V
    .registers 3

    invoke-direct {p0, p1}, Lt0/x0$o;-><init>(Lt0/x0;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lt0/x0$h;->e:Ll0/b;

    iput-object p2, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    return-void
.end method

.method private t(IZ)Ll0/b;
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "WrongConstant"
        }
    .end annotation

    sget-object v0, Ll0/b;->e:Ll0/b;

    const/4 v1, 0x1

    :goto_3
    const/16 v2, 0x200

    if-gt v1, v2, :cond_17

    and-int v2, p1, v1

    if-nez v2, :cond_c

    goto :goto_14

    :cond_c
    invoke-virtual {p0, v1, p2}, Lt0/x0$h;->u(IZ)Ll0/b;

    move-result-object v2

    invoke-static {v0, v2}, Ll0/b;->a(Ll0/b;Ll0/b;)Ll0/b;

    move-result-object v0

    :goto_14
    shl-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_17
    return-object v0
.end method

.method private v()Ll0/b;
    .registers 2

    iget-object v0, p0, Lt0/x0$h;->f:Lt0/x0;

    if-eqz v0, :cond_b

    iget-object v0, v0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0}, Lt0/x0$o;->i()Ll0/b;

    move-result-object v0

    return-object v0

    :cond_b
    sget-object v0, Ll0/b;->e:Ll0/b;

    return-object v0
.end method

.method private w(Landroid/view/View;)Ll0/b;
    .registers 7

    const-string v0, "WindowInsetsCompat"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-ge v1, v2, :cond_63

    sget-boolean v1, Lt0/x0$h;->i:Z

    if-nez v1, :cond_f

    invoke-static {}, Lt0/x0$h;->x()V

    :cond_f
    sget-object v1, Lt0/x0$h;->j:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-eqz v1, :cond_62

    sget-object v3, Lt0/x0$h;->k:Ljava/lang/Class;

    if-eqz v3, :cond_62

    sget-object v3, Lt0/x0$h;->l:Ljava/lang/reflect/Field;

    if-nez v3, :cond_1d

    goto :goto_62

    :cond_1d
    :try_start_1d
    invoke-virtual {v1, p1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_30

    const-string p1, "Failed to get visible insets. getViewRootImpl() returned null from the provided view. This means that the view is either not attached or the method has been overridden"

    new-instance v1, Ljava/lang/NullPointerException;

    invoke-direct {v1}, Ljava/lang/NullPointerException;-><init>()V

    invoke-static {v0, p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2

    :catch_2e
    move-exception p1

    goto :goto_4d

    :cond_30
    sget-object v1, Lt0/x0$h;->m:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v1, Lt0/x0$h;->l:Ljava/lang/reflect/Field;

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Rect;

    if-eqz p1, :cond_62

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v3, p1, Landroid/graphics/Rect;->top:I

    iget v4, p1, Landroid/graphics/Rect;->right:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v1, v3, v4, p1}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p1
    :try_end_4c
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1d .. :try_end_4c} :catch_2e

    return-object p1

    :goto_4d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to get visible insets. (Reflection error). "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_62
    :goto_62
    return-object v2

    :cond_63
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "getVisibleInsets() should not be called on API >= 30. Use WindowInsets.isVisible() instead."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static x()V
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "PrivateApi"
        }
    .end annotation

    const/4 v0, 0x1

    :try_start_1
    const-class v1, Landroid/view/View;

    const-string v2, "getViewRootImpl"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    sput-object v1, Lt0/x0$h;->j:Ljava/lang/reflect/Method;

    const-string v1, "android.view.View$AttachInfo"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    sput-object v1, Lt0/x0$h;->k:Ljava/lang/Class;

    const-string v2, "mVisibleInsets"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lt0/x0$h;->l:Ljava/lang/reflect/Field;

    const-string v1, "android.view.ViewRootImpl"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-string v2, "mAttachInfo"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sput-object v1, Lt0/x0$h;->m:Ljava/lang/reflect/Field;

    sget-object v1, Lt0/x0$h;->l:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    sget-object v1, Lt0/x0$h;->m:Ljava/lang/reflect/Field;

    invoke-virtual {v1, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_34
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_1 .. :try_end_34} :catch_35

    goto :goto_4d

    :catch_35
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to get visible insets. (Reflection error). "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WindowInsetsCompat"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4d
    sput-boolean v0, Lt0/x0$h;->i:Z

    return-void
.end method

.method public static z(II)Z
    .registers 2

    and-int/lit8 p0, p0, 0x6

    and-int/lit8 p1, p1, 0x6

    if-ne p0, p1, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public d(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lt0/x0$h;->w(Landroid/view/View;)Ll0/b;

    move-result-object p1

    if-nez p1, :cond_8

    sget-object p1, Ll0/b;->e:Ll0/b;

    :cond_8
    invoke-virtual {p0, p1}, Lt0/x0$h;->y(Ll0/b;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    invoke-super {p0, p1}, Lt0/x0$o;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    check-cast p1, Lt0/x0$h;

    iget-object v0, p0, Lt0/x0$h;->g:Ll0/b;

    iget-object v2, p1, Lt0/x0$h;->g:Ll0/b;

    invoke-static {v0, v2}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    iget v0, p0, Lt0/x0$h;->h:I

    iget p1, p1, Lt0/x0$h;->h:I

    invoke-static {v0, p1}, Lt0/x0$h;->z(II)Z

    move-result p1

    if-eqz p1, :cond_20

    const/4 p1, 0x1

    return p1

    :cond_20
    return v1
.end method

.method public f(I)Ll0/b;
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lt0/x0$h;->t(IZ)Ll0/b;

    move-result-object p1

    return-object p1
.end method

.method public g(I)Ll0/b;
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lt0/x0$h;->t(IZ)Ll0/b;

    move-result-object p1

    return-object p1
.end method

.method public final k()Ll0/b;
    .registers 5

    iget-object v0, p0, Lt0/x0$h;->e:Ll0/b;

    if-nez v0, :cond_1c

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object v0

    iput-object v0, p0, Lt0/x0$h;->e:Ll0/b;

    :cond_1c
    iget-object v0, p0, Lt0/x0$h;->e:Ll0/b;

    return-object v0
.end method

.method public m(IIII)Lt0/x0;
    .registers 8

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_13

    new-instance v1, Lt0/x0$f;

    invoke-direct {v1, v0}, Lt0/x0$f;-><init>(Lt0/x0;)V

    goto :goto_36

    :cond_13
    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1d

    new-instance v1, Lt0/x0$e;

    invoke-direct {v1, v0}, Lt0/x0$e;-><init>(Lt0/x0;)V

    goto :goto_36

    :cond_1d
    const/16 v2, 0x1e

    if-lt v1, v2, :cond_27

    new-instance v1, Lt0/x0$d;

    invoke-direct {v1, v0}, Lt0/x0$d;-><init>(Lt0/x0;)V

    goto :goto_36

    :cond_27
    const/16 v2, 0x1d

    if-lt v1, v2, :cond_31

    new-instance v1, Lt0/x0$c;

    invoke-direct {v1, v0}, Lt0/x0$c;-><init>(Lt0/x0;)V

    goto :goto_36

    :cond_31
    new-instance v1, Lt0/x0$b;

    invoke-direct {v1, v0}, Lt0/x0$b;-><init>(Lt0/x0;)V

    :goto_36
    invoke-virtual {p0}, Lt0/x0$h;->k()Ll0/b;

    move-result-object v0

    invoke-static {v0, p1, p2, p3, p4}, Lt0/x0;->e(Ll0/b;IIII)Ll0/b;

    move-result-object v0

    invoke-virtual {v1, v0}, Lt0/x0$g;->g(Ll0/b;)V

    invoke-virtual {p0}, Lt0/x0$o;->i()Ll0/b;

    move-result-object v0

    invoke-static {v0, p1, p2, p3, p4}, Lt0/x0;->e(Ll0/b;IIII)Ll0/b;

    move-result-object p1

    invoke-virtual {v1, p1}, Lt0/x0$g;->e(Ll0/b;)V

    invoke-virtual {v1}, Lt0/x0$g;->b()Lt0/x0;

    move-result-object p1

    return-object p1
.end method

.method public o()Z
    .registers 2

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->isRound()Z

    move-result v0

    return v0
.end method

.method public p([Ll0/b;)V
    .registers 2

    iput-object p1, p0, Lt0/x0$h;->d:[Ll0/b;

    return-void
.end method

.method public q(Lt0/x0;)V
    .registers 2

    iput-object p1, p0, Lt0/x0$h;->f:Lt0/x0;

    return-void
.end method

.method public s(I)V
    .registers 2

    iput p1, p0, Lt0/x0$h;->h:I

    return-void
.end method

.method public u(IZ)Ll0/b;
    .registers 8

    const/4 v0, 0x1

    sget-object v1, Ll0/b;->e:Ll0/b;

    const/4 v2, 0x0

    if-eq p1, v0, :cond_f4

    const/4 v0, 0x0

    const/4 v3, 0x2

    if-eq p1, v3, :cond_a6

    const/16 p2, 0x8

    if-eq p1, p2, :cond_6f

    const/16 p2, 0x10

    if-eq p1, p2, :cond_6a

    const/16 p2, 0x20

    if-eq p1, p2, :cond_65

    const/16 p2, 0x40

    if-eq p1, p2, :cond_60

    const/16 p2, 0x80

    if-eq p1, p2, :cond_20

    goto/16 :goto_111

    :cond_20
    iget-object p1, p0, Lt0/x0$h;->f:Lt0/x0;

    if-eqz p1, :cond_2b

    iget-object p1, p1, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {p1}, Lt0/x0$o;->e()Lt0/g;

    move-result-object p1

    goto :goto_2f

    :cond_2b
    invoke-virtual {p0}, Lt0/x0$o;->e()Lt0/g;

    move-result-object p1

    :goto_2f
    if-eqz p1, :cond_111

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1c

    if-lt p2, v0, :cond_3e

    iget-object v1, p1, Lt0/g;->a:Landroid/view/DisplayCutout;

    invoke-static {v1}, Lt0/g$a;->b(Landroid/view/DisplayCutout;)I

    move-result v1

    goto :goto_3f

    :cond_3e
    const/4 v1, 0x0

    :goto_3f
    if-lt p2, v0, :cond_48

    iget-object v3, p1, Lt0/g;->a:Landroid/view/DisplayCutout;

    invoke-static {v3}, Lt0/g$a;->d(Landroid/view/DisplayCutout;)I

    move-result v3

    goto :goto_49

    :cond_48
    const/4 v3, 0x0

    :goto_49
    if-lt p2, v0, :cond_52

    iget-object v4, p1, Lt0/g;->a:Landroid/view/DisplayCutout;

    invoke-static {v4}, Lt0/g$a;->c(Landroid/view/DisplayCutout;)I

    move-result v4

    goto :goto_53

    :cond_52
    const/4 v4, 0x0

    :goto_53
    if-lt p2, v0, :cond_5b

    iget-object p1, p1, Lt0/g;->a:Landroid/view/DisplayCutout;

    invoke-static {p1}, Lt0/g$a;->a(Landroid/view/DisplayCutout;)I

    move-result v2

    :cond_5b
    invoke-static {v1, v3, v4, v2}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p1

    return-object p1

    :cond_60
    invoke-virtual {p0}, Lt0/x0$o;->l()Ll0/b;

    move-result-object p1

    return-object p1

    :cond_65
    invoke-virtual {p0}, Lt0/x0$o;->h()Ll0/b;

    move-result-object p1

    return-object p1

    :cond_6a
    invoke-virtual {p0}, Lt0/x0$o;->j()Ll0/b;

    move-result-object p1

    return-object p1

    :cond_6f
    iget-object p1, p0, Lt0/x0$h;->d:[Ll0/b;

    if-eqz p1, :cond_79

    invoke-static {p2}, Lt0/x0$p;->a(I)I

    move-result p2

    aget-object v0, p1, p2

    :cond_79
    if-eqz v0, :cond_7c

    return-object v0

    :cond_7c
    invoke-virtual {p0}, Lt0/x0$h;->k()Ll0/b;

    move-result-object p1

    invoke-direct {p0}, Lt0/x0$h;->v()Ll0/b;

    move-result-object p2

    iget p1, p1, Ll0/b;->d:I

    iget v0, p2, Ll0/b;->d:I

    if-le p1, v0, :cond_8f

    invoke-static {v2, v2, v2, p1}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p1

    return-object p1

    :cond_8f
    iget-object p1, p0, Lt0/x0$h;->g:Ll0/b;

    if-eqz p1, :cond_111

    invoke-virtual {p1, v1}, Ll0/b;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_111

    iget-object p1, p0, Lt0/x0$h;->g:Ll0/b;

    iget p1, p1, Ll0/b;->d:I

    iget p2, p2, Ll0/b;->d:I

    if-le p1, p2, :cond_111

    invoke-static {v2, v2, v2, p1}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p1

    return-object p1

    :cond_a6
    if-eqz p2, :cond_cd

    invoke-direct {p0}, Lt0/x0$h;->v()Ll0/b;

    move-result-object p1

    invoke-virtual {p0}, Lt0/x0$o;->i()Ll0/b;

    move-result-object p2

    iget v0, p1, Ll0/b;->a:I

    iget v1, p2, Ll0/b;->a:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v1, p1, Ll0/b;->c:I

    iget v3, p2, Ll0/b;->c:I

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget p1, p1, Ll0/b;->d:I

    iget p2, p2, Ll0/b;->d:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, v2, v1, p1}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p1

    return-object p1

    :cond_cd
    iget p1, p0, Lt0/x0$h;->h:I

    and-int/2addr p1, v3

    if-eqz p1, :cond_d3

    goto :goto_111

    :cond_d3
    invoke-virtual {p0}, Lt0/x0$h;->k()Ll0/b;

    move-result-object p1

    iget-object p2, p0, Lt0/x0$h;->f:Lt0/x0;

    if-eqz p2, :cond_e1

    iget-object p2, p2, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {p2}, Lt0/x0$o;->i()Ll0/b;

    move-result-object v0

    :cond_e1
    iget p2, p1, Ll0/b;->d:I

    if-eqz v0, :cond_eb

    iget v0, v0, Ll0/b;->d:I

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    :cond_eb
    iget v0, p1, Ll0/b;->a:I

    iget p1, p1, Ll0/b;->c:I

    invoke-static {v0, v2, p1, p2}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p1

    return-object p1

    :cond_f4
    if-eqz p2, :cond_10b

    invoke-direct {p0}, Lt0/x0$h;->v()Ll0/b;

    move-result-object p1

    iget p1, p1, Ll0/b;->b:I

    invoke-virtual {p0}, Lt0/x0$h;->k()Ll0/b;

    move-result-object p2

    iget p2, p2, Ll0/b;->b:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v2, p1, v2, v2}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p1

    return-object p1

    :cond_10b
    iget p1, p0, Lt0/x0$h;->h:I

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_112

    :cond_111
    :goto_111
    return-object v1

    :cond_112
    invoke-virtual {p0}, Lt0/x0$h;->k()Ll0/b;

    move-result-object p1

    iget p1, p1, Ll0/b;->b:I

    invoke-static {v2, p1, v2, v2}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object p1

    return-object p1
.end method

.method public y(Ll0/b;)V
    .registers 2

    iput-object p1, p0, Lt0/x0$h;->g:Ll0/b;

    return-void
.end method

###### Class t0.x0.i (t0.x0$i)
.class public Lt0/x0$i;
.super Lt0/x0$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "i"
.end annotation


# instance fields
.field public n:Ll0/b;


# direct methods
.method public constructor <init>(Lt0/x0;Landroid/view/WindowInsets;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lt0/x0$h;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lt0/x0$i;->n:Ll0/b;

    return-void
.end method


# virtual methods
.method public b()Lt0/x0;
    .registers 3

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->consumeStableInsets()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v0

    return-object v0
.end method

.method public c()Lt0/x0;
    .registers 3

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->consumeSystemWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v0

    return-object v0
.end method

.method public final i()Ll0/b;
    .registers 5

    iget-object v0, p0, Lt0/x0$i;->n:Ll0/b;

    if-nez v0, :cond_1c

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetTop()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetRight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getStableInsetBottom()I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object v0

    iput-object v0, p0, Lt0/x0$i;->n:Ll0/b;

    :cond_1c
    iget-object v0, p0, Lt0/x0$i;->n:Ll0/b;

    return-object v0
.end method

.method public n()Z
    .registers 2

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->isConsumed()Z

    move-result v0

    return v0
.end method

.method public r(Ll0/b;)V
    .registers 2

    iput-object p1, p0, Lt0/x0$i;->n:Ll0/b;

    return-void
.end method

###### Class t0.x0.j (t0.x0$j)
.class public Lt0/x0$j;
.super Lt0/x0$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "j"
.end annotation


# direct methods
.method public constructor <init>(Lt0/x0;Landroid/view/WindowInsets;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lt0/x0$i;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    return-void
.end method


# virtual methods
.method public a()Lt0/x0;
    .registers 3

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->consumeDisplayCutout()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v0

    return-object v0
.end method

.method public e()Lt0/g;
    .registers 3

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    new-instance v1, Lt0/g;

    invoke-direct {v1, v0}, Lt0/g;-><init>(Landroid/view/DisplayCutout;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lt0/x0$j;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lt0/x0$j;

    iget-object v1, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    iget-object v3, p1, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-static {v1, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget-object v1, p0, Lt0/x0$h;->g:Ll0/b;

    iget-object v3, p1, Lt0/x0$h;->g:Ll0/b;

    invoke-static {v1, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget v1, p0, Lt0/x0$h;->h:I

    iget p1, p1, Lt0/x0$h;->h:I

    invoke-static {v1, p1}, Lt0/x0$h;->z(II)Z

    move-result p1

    if-eqz p1, :cond_2b

    return v0

    :cond_2b
    return v2
.end method

.method public hashCode()I
    .registers 2

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->hashCode()I

    move-result v0

    return v0
.end method

###### Class t0.x0.k (t0.x0$k)
.class public Lt0/x0$k;
.super Lt0/x0$j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "k"
.end annotation


# instance fields
.field public o:Ll0/b;

.field public p:Ll0/b;

.field public q:Ll0/b;


# direct methods
.method public constructor <init>(Lt0/x0;Landroid/view/WindowInsets;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lt0/x0$j;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lt0/x0$k;->o:Ll0/b;

    iput-object p1, p0, Lt0/x0$k;->p:Ll0/b;

    iput-object p1, p0, Lt0/x0$k;->q:Ll0/b;

    return-void
.end method


# virtual methods
.method public h()Ll0/b;
    .registers 2

    iget-object v0, p0, Lt0/x0$k;->p:Ll0/b;

    if-nez v0, :cond_10

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getMandatorySystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object v0

    iput-object v0, p0, Lt0/x0$k;->p:Ll0/b;

    :cond_10
    iget-object v0, p0, Lt0/x0$k;->p:Ll0/b;

    return-object v0
.end method

.method public j()Ll0/b;
    .registers 2

    iget-object v0, p0, Lt0/x0$k;->o:Ll0/b;

    if-nez v0, :cond_10

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemGestureInsets()Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object v0

    iput-object v0, p0, Lt0/x0$k;->o:Ll0/b;

    :cond_10
    iget-object v0, p0, Lt0/x0$k;->o:Ll0/b;

    return-object v0
.end method

.method public l()Ll0/b;
    .registers 2

    iget-object v0, p0, Lt0/x0$k;->q:Ll0/b;

    if-nez v0, :cond_10

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0}, Landroid/view/WindowInsets;->getTappableElementInsets()Landroid/graphics/Insets;

    move-result-object v0

    invoke-static {v0}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object v0

    iput-object v0, p0, Lt0/x0$k;->q:Ll0/b;

    :cond_10
    iget-object v0, p0, Lt0/x0$k;->q:Ll0/b;

    return-object v0
.end method

.method public m(IIII)Lt0/x0;
    .registers 6

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/view/WindowInsets;->inset(IIII)Landroid/view/WindowInsets;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object p1

    return-object p1
.end method

.method public r(Ll0/b;)V
    .registers 2

    return-void
.end method

###### Class t0.x0.l (t0.x0$l)
.class public Lt0/x0$l;
.super Lt0/x0$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "l"
.end annotation


# static fields
.field public static final r:Lt0/x0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    invoke-static {}, Landroidx/mediarouter/media/x;->b()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v0

    sput-object v0, Lt0/x0$l;->r:Lt0/x0;

    return-void
.end method

.method public constructor <init>(Lt0/x0;Landroid/view/WindowInsets;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lt0/x0$k;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    return-void
.end method


# virtual methods
.method public final d(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public f(I)Ll0/b;
    .registers 3

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Lt0/x0$q;->a(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p1}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object p1

    return-object p1
.end method

.method public g(I)Ll0/b;
    .registers 3

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Lt0/x0$q;->a(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p1}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object p1

    return-object p1
.end method

###### Class t0.x0.m (t0.x0$m)
.class public Lt0/x0$m;
.super Lt0/x0$l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "m"
.end annotation


# direct methods
.method public constructor <init>(Lt0/x0;Landroid/view/WindowInsets;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lt0/x0$l;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    return-void
.end method

###### Class t0.x0.n (t0.x0$n)
.class public final Lt0/x0$n;
.super Lt0/x0$m;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "n"
.end annotation


# static fields
.field public static final s:Lt0/x0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    invoke-static {}, Landroidx/mediarouter/media/x;->b()Landroid/view/WindowInsets;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v0

    sput-object v0, Lt0/x0$n;->s:Lt0/x0;

    return-void
.end method

.method public constructor <init>(Lt0/x0;Landroid/view/WindowInsets;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lt0/x0$m;-><init>(Lt0/x0;Landroid/view/WindowInsets;)V

    return-void
.end method


# virtual methods
.method public f(I)Ll0/b;
    .registers 3

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Lt0/x0$r;->a(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p1}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object p1

    return-object p1
.end method

.method public g(I)Ll0/b;
    .registers 3

    iget-object v0, p0, Lt0/x0$h;->c:Landroid/view/WindowInsets;

    invoke-static {p1}, Lt0/x0$r;->a(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/WindowInsets;->getInsetsIgnoringVisibility(I)Landroid/graphics/Insets;

    move-result-object p1

    invoke-static {p1}, Ll0/b;->d(Landroid/graphics/Insets;)Ll0/b;

    move-result-object p1

    return-object p1
.end method

###### Class t0.x0.o (t0.x0$o)
.class public Lt0/x0$o;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "o"
.end annotation


# static fields
.field public static final b:Lt0/x0;


# instance fields
.field public final a:Lt0/x0;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x22

    if-lt v0, v1, :cond_c

    new-instance v0, Lt0/x0$f;

    invoke-direct {v0}, Lt0/x0$f;-><init>()V

    goto :goto_2f

    :cond_c
    const/16 v1, 0x1f

    if-lt v0, v1, :cond_16

    new-instance v0, Lt0/x0$e;

    invoke-direct {v0}, Lt0/x0$e;-><init>()V

    goto :goto_2f

    :cond_16
    const/16 v1, 0x1e

    if-lt v0, v1, :cond_20

    new-instance v0, Lt0/x0$d;

    invoke-direct {v0}, Lt0/x0$d;-><init>()V

    goto :goto_2f

    :cond_20
    const/16 v1, 0x1d

    if-lt v0, v1, :cond_2a

    new-instance v0, Lt0/x0$c;

    invoke-direct {v0}, Lt0/x0$c;-><init>()V

    goto :goto_2f

    :cond_2a
    new-instance v0, Lt0/x0$b;

    invoke-direct {v0}, Lt0/x0$b;-><init>()V

    :goto_2f
    invoke-virtual {v0}, Lt0/x0$g;->b()Lt0/x0;

    move-result-object v0

    iget-object v0, v0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0}, Lt0/x0$o;->a()Lt0/x0;

    move-result-object v0

    iget-object v0, v0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0}, Lt0/x0$o;->b()Lt0/x0;

    move-result-object v0

    iget-object v0, v0, Lt0/x0;->a:Lt0/x0$o;

    invoke-virtual {v0}, Lt0/x0$o;->c()Lt0/x0;

    move-result-object v0

    sput-object v0, Lt0/x0$o;->b:Lt0/x0;

    return-void
.end method

.method public constructor <init>(Lt0/x0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt0/x0$o;->a:Lt0/x0;

    return-void
.end method


# virtual methods
.method public a()Lt0/x0;
    .registers 2

    iget-object v0, p0, Lt0/x0$o;->a:Lt0/x0;

    return-object v0
.end method

.method public b()Lt0/x0;
    .registers 2

    iget-object v0, p0, Lt0/x0$o;->a:Lt0/x0;

    return-object v0
.end method

.method public c()Lt0/x0;
    .registers 2

    iget-object v0, p0, Lt0/x0$o;->a:Lt0/x0;

    return-object v0
.end method

.method public d(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public e()Lt0/g;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lt0/x0$o;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lt0/x0$o;

    invoke-virtual {p0}, Lt0/x0$o;->o()Z

    move-result v1

    invoke-virtual {p1}, Lt0/x0$o;->o()Z

    move-result v3

    if-ne v1, v3, :cond_4b

    invoke-virtual {p0}, Lt0/x0$o;->n()Z

    move-result v1

    invoke-virtual {p1}, Lt0/x0$o;->n()Z

    move-result v3

    if-ne v1, v3, :cond_4b

    invoke-virtual {p0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v1

    invoke-virtual {p1}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v3

    invoke-static {v1, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-virtual {p0}, Lt0/x0$o;->i()Ll0/b;

    move-result-object v1

    invoke-virtual {p1}, Lt0/x0$o;->i()Ll0/b;

    move-result-object v3

    invoke-static {v1, v3}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b

    invoke-virtual {p0}, Lt0/x0$o;->e()Lt0/g;

    move-result-object v1

    invoke-virtual {p1}, Lt0/x0$o;->e()Lt0/g;

    move-result-object p1

    invoke-static {v1, p1}, Lj$/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4b

    return v0

    :cond_4b
    return v2
.end method

.method public f(I)Ll0/b;
    .registers 2

    sget-object p1, Ll0/b;->e:Ll0/b;

    return-object p1
.end method

.method public g(I)Ll0/b;
    .registers 3

    and-int/lit8 p1, p1, 0x8

    if-nez p1, :cond_7

    sget-object p1, Ll0/b;->e:Ll0/b;

    return-object p1

    :cond_7
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unable to query the maximum insets for IME"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public h()Ll0/b;
    .registers 2

    invoke-virtual {p0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 8

    invoke-virtual {p0}, Lt0/x0$o;->o()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0}, Lt0/x0$o;->n()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v2

    invoke-virtual {p0}, Lt0/x0$o;->i()Ll0/b;

    move-result-object v3

    invoke-virtual {p0}, Lt0/x0$o;->e()Lt0/g;

    move-result-object v4

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v0, v5, v6

    const/4 v0, 0x1

    aput-object v1, v5, v0

    const/4 v0, 0x2

    aput-object v2, v5, v0

    const/4 v0, 0x3

    aput-object v3, v5, v0

    const/4 v0, 0x4

    aput-object v4, v5, v0

    invoke-static {v5}, Lj$/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public i()Ll0/b;
    .registers 2

    sget-object v0, Ll0/b;->e:Ll0/b;

    return-object v0
.end method

.method public j()Ll0/b;
    .registers 2

    invoke-virtual {p0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v0

    return-object v0
.end method

.method public k()Ll0/b;
    .registers 2

    sget-object v0, Ll0/b;->e:Ll0/b;

    return-object v0
.end method

.method public l()Ll0/b;
    .registers 2

    invoke-virtual {p0}, Lt0/x0$o;->k()Ll0/b;

    move-result-object v0

    return-object v0
.end method

.method public m(IIII)Lt0/x0;
    .registers 5

    sget-object p1, Lt0/x0$o;->b:Lt0/x0;

    return-object p1
.end method

.method public n()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public o()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public p([Ll0/b;)V
    .registers 2

    return-void
.end method

.method public q(Lt0/x0;)V
    .registers 2

    return-void
.end method

.method public r(Ll0/b;)V
    .registers 2

    return-void
.end method

.method public s(I)V
    .registers 2

    return-void
.end method

###### Class t0.x0.p (t0.x0$p)
.class public final Lt0/x0$p;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "p"
.end annotation


# direct methods
.method public static a(I)I
    .registers 4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_40

    const/4 v1, 0x2

    if-eq p0, v1, :cond_3f

    const/4 v0, 0x4

    if-eq p0, v0, :cond_3e

    const/16 v1, 0x8

    if-eq p0, v1, :cond_3c

    const/16 v2, 0x10

    if-eq p0, v2, :cond_3b

    const/16 v0, 0x20

    if-eq p0, v0, :cond_39

    const/16 v0, 0x40

    if-eq p0, v0, :cond_37

    const/16 v0, 0x80

    if-eq p0, v0, :cond_35

    const/16 v0, 0x100

    if-eq p0, v0, :cond_34

    const/16 v0, 0x200

    if-ne p0, v0, :cond_28

    const/16 p0, 0x9

    return p0

    :cond_28
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "type needs to be >= FIRST and <= LAST, type="

    invoke-static {p0, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_34
    return v1

    :cond_35
    const/4 p0, 0x7

    return p0

    :cond_37
    const/4 p0, 0x6

    return p0

    :cond_39
    const/4 p0, 0x5

    return p0

    :cond_3b
    return v0

    :cond_3c
    const/4 p0, 0x3

    return p0

    :cond_3e
    return v1

    :cond_3f
    return v0

    :cond_40
    const/4 p0, 0x0

    return p0
.end method

###### Class t0.x0.q (t0.x0$q)
.class public final Lt0/x0$q;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "q"
.end annotation


# direct methods
.method public static a(I)I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_3
    const/16 v3, 0x200

    if-gt v2, v3, :cond_54

    and-int v3, p0, v2

    if-eqz v3, :cond_51

    if-eq v2, v1, :cond_4c

    const/4 v3, 0x2

    if-eq v2, v3, :cond_47

    const/4 v3, 0x4

    if-eq v2, v3, :cond_42

    const/16 v3, 0x8

    if-eq v2, v3, :cond_3d

    const/16 v3, 0x10

    if-eq v2, v3, :cond_38

    const/16 v3, 0x20

    if-eq v2, v3, :cond_33

    const/16 v3, 0x40

    if-eq v2, v3, :cond_2e

    const/16 v3, 0x80

    if-eq v2, v3, :cond_28

    goto :goto_51

    :cond_28
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v3

    :goto_2c
    or-int/2addr v0, v3

    goto :goto_51

    :cond_2e
    invoke-static {}, Landroid/view/WindowInsets$Type;->tappableElement()I

    move-result v3

    goto :goto_2c

    :cond_33
    invoke-static {}, Landroid/view/WindowInsets$Type;->mandatorySystemGestures()I

    move-result v3

    goto :goto_2c

    :cond_38
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemGestures()I

    move-result v3

    goto :goto_2c

    :cond_3d
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v3

    goto :goto_2c

    :cond_42
    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v3

    goto :goto_2c

    :cond_47
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    goto :goto_2c

    :cond_4c
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v3

    goto :goto_2c

    :cond_51
    :goto_51
    shl-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_54
    return v0
.end method

###### Class t0.x0.r (t0.x0$r)
.class public final Lt0/x0$r;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "r"
.end annotation


# direct methods
.method public static a(I)I
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_3
    const/16 v3, 0x200

    if-gt v2, v3, :cond_5b

    and-int v4, p0, v2

    if-eqz v4, :cond_58

    if-eq v2, v1, :cond_53

    const/4 v4, 0x2

    if-eq v2, v4, :cond_4e

    const/4 v4, 0x4

    if-eq v2, v4, :cond_49

    const/16 v4, 0x8

    if-eq v2, v4, :cond_44

    const/16 v4, 0x10

    if-eq v2, v4, :cond_3f

    const/16 v4, 0x20

    if-eq v2, v4, :cond_3a

    const/16 v4, 0x40

    if-eq v2, v4, :cond_35

    const/16 v4, 0x80

    if-eq v2, v4, :cond_30

    if-eq v2, v3, :cond_2a

    goto :goto_58

    :cond_2a
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemOverlays()I

    move-result v3

    :goto_2e
    or-int/2addr v0, v3

    goto :goto_58

    :cond_30
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v3

    goto :goto_2e

    :cond_35
    invoke-static {}, Landroid/view/WindowInsets$Type;->tappableElement()I

    move-result v3

    goto :goto_2e

    :cond_3a
    invoke-static {}, Landroid/view/WindowInsets$Type;->mandatorySystemGestures()I

    move-result v3

    goto :goto_2e

    :cond_3f
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemGestures()I

    move-result v3

    goto :goto_2e

    :cond_44
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v3

    goto :goto_2e

    :cond_49
    invoke-static {}, Landroid/view/WindowInsets$Type;->captionBar()I

    move-result v3

    goto :goto_2e

    :cond_4e
    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v3

    goto :goto_2e

    :cond_53
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v3

    goto :goto_2e

    :cond_58
    :goto_58
    shl-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_5b
    return v0
.end method
