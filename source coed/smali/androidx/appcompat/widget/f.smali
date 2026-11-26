###### Class androidx.appcompat.widget.f (androidx.appcompat.widget.f)
.class public final Landroidx/appcompat/widget/f;
.super Ljava/lang/Object;


# static fields
.field public static final b:Landroid/graphics/PorterDuff$Mode;

.field public static c:Landroidx/appcompat/widget/f;


# instance fields
.field public a:Landroidx/appcompat/widget/h0;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    sput-object v0, Landroidx/appcompat/widget/f;->b:Landroid/graphics/PorterDuff$Mode;

    return-void
.end method

.method public static declared-synchronized a()Landroidx/appcompat/widget/f;
    .registers 2

    const-class v0, Landroidx/appcompat/widget/f;

    monitor-enter v0

    :try_start_3
    sget-object v1, Landroidx/appcompat/widget/f;->c:Landroidx/appcompat/widget/f;

    if-nez v1, :cond_d

    invoke-static {}, Landroidx/appcompat/widget/f;->d()V

    goto :goto_d

    :catchall_b
    move-exception v1

    goto :goto_11

    :cond_d
    :goto_d
    sget-object v1, Landroidx/appcompat/widget/f;->c:Landroidx/appcompat/widget/f;
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_b

    monitor-exit v0

    return-object v1

    :goto_11
    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_b

    throw v1
.end method

.method public static declared-synchronized c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
    .registers 3

    const-class v0, Landroidx/appcompat/widget/f;

    monitor-enter v0

    :try_start_3
    invoke-static {p0, p1}, Landroidx/appcompat/widget/h0;->h(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_3 .. :try_end_7} :catchall_9

    monitor-exit v0

    return-object p0

    :catchall_9
    move-exception p0

    :try_start_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p0
.end method

.method public static declared-synchronized d()V
    .registers 3

    const-class v0, Landroidx/appcompat/widget/f;

    monitor-enter v0

    :try_start_3
    sget-object v1, Landroidx/appcompat/widget/f;->c:Landroidx/appcompat/widget/f;

    if-nez v1, :cond_23

    new-instance v1, Landroidx/appcompat/widget/f;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Landroidx/appcompat/widget/f;->c:Landroidx/appcompat/widget/f;

    invoke-static {}, Landroidx/appcompat/widget/h0;->d()Landroidx/appcompat/widget/h0;

    move-result-object v2

    iput-object v2, v1, Landroidx/appcompat/widget/f;->a:Landroidx/appcompat/widget/h0;

    sget-object v1, Landroidx/appcompat/widget/f;->c:Landroidx/appcompat/widget/f;

    iget-object v1, v1, Landroidx/appcompat/widget/f;->a:Landroidx/appcompat/widget/h0;

    new-instance v2, Landroidx/appcompat/widget/f$a;

    invoke-direct {v2}, Landroidx/appcompat/widget/f$a;-><init>()V

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/h0;->m(Landroidx/appcompat/widget/f$a;)V
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_21

    goto :goto_23

    :catchall_21
    move-exception v1

    goto :goto_25

    :cond_23
    :goto_23
    monitor-exit v0

    return-void

    :goto_25
    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_21

    throw v1
.end method

.method public static e(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;[I)V
    .registers 7

    sget-object v0, Landroidx/appcompat/widget/h0;->h:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getState()[I

    move-result-object v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-ne v1, p0, :cond_55

    instance-of v1, p0, Landroid/graphics/drawable/LayerDrawable;

    const/4 v2, 0x0

    if-eqz v1, :cond_1f

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_1f

    new-array v1, v2, [I

    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_1f
    iget-boolean v0, p1, Landroidx/appcompat/widget/o0;->d:Z

    if-nez v0, :cond_2c

    iget-boolean v1, p1, Landroidx/appcompat/widget/o0;->c:Z

    if-eqz v1, :cond_28

    goto :goto_2c

    :cond_28
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->clearColorFilter()V

    goto :goto_4c

    :cond_2c
    :goto_2c
    const/4 v1, 0x0

    if-eqz v0, :cond_32

    iget-object v0, p1, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    goto :goto_33

    :cond_32
    move-object v0, v1

    :goto_33
    iget-boolean v3, p1, Landroidx/appcompat/widget/o0;->c:Z

    if-eqz v3, :cond_3a

    iget-object p1, p1, Landroidx/appcompat/widget/o0;->b:Landroid/graphics/PorterDuff$Mode;

    goto :goto_3c

    :cond_3a
    sget-object p1, Landroidx/appcompat/widget/h0;->h:Landroid/graphics/PorterDuff$Mode;

    :goto_3c
    if-eqz v0, :cond_49

    if-nez p1, :cond_41

    goto :goto_49

    :cond_41
    invoke-virtual {v0, p2, v2}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p2

    invoke-static {p2, p1}, Landroidx/appcompat/widget/h0;->h(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v1

    :cond_49
    :goto_49
    invoke-virtual {p0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :goto_4c
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x17

    if-gt p1, p2, :cond_55

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_55
    return-void
.end method


# virtual methods
.method public final declared-synchronized b(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 4

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Landroidx/appcompat/widget/f;->a:Landroidx/appcompat/widget/h0;

    invoke-virtual {v0, p1, p2}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object p1

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

###### Class androidx.appcompat.widget.f.a (androidx.appcompat.widget.f$a)
.class public final Landroidx/appcompat/widget/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final a:[I

.field public final b:[I

.field public final c:[I

.field public final d:[I

.field public final e:[I

.field public final f:[I


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f08007c

    const v1, 0x7f080032

    const v2, 0x7f08007e

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/widget/f$a;->a:[I

    const/4 v0, 0x7

    new-array v1, v0, [I

    fill-array-data v1, :array_50

    iput-object v1, p0, Landroidx/appcompat/widget/f$a;->b:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_62

    iput-object v0, p0, Landroidx/appcompat/widget/f$a;->c:[I

    const v0, 0x7f080041

    const v1, 0x7f080062

    const v2, 0x7f080063

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/widget/f$a;->d:[I

    const v0, 0x7f080075

    const v1, 0x7f08007f

    filled-new-array {v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/widget/f$a;->e:[I

    const v0, 0x7f080036

    const v1, 0x7f08003c

    const v2, 0x7f080035

    const v3, 0x7f08003b

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/widget/f$a;->f:[I

    return-void

    nop

    :array_50
    .array-data 4
        0x7f08004a
        0x7f08006d
        0x7f080051
        0x7f08004c
        0x7f08004d
        0x7f080050
        0x7f08004f
    .end array-data

    :array_62
    .array-data 4
        0x7f08007b
        0x7f08007d
        0x7f080043
        0x7f080077
        0x7f080078
        0x7f080079
        0x7f08007a
    .end array-data
.end method

.method public static a(I[I)Z
    .registers 6

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    if-ge v2, v0, :cond_e

    aget v3, p1, v2

    if-ne v3, p0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_e
    return v1
.end method

.method public static b(ILandroid/content/Context;)Landroid/content/res/ColorStateList;
    .registers 7

    const v0, 0x7f04014a

    invoke-static {v0, p1}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result v0

    const v1, 0x7f040145

    invoke-static {v1, p1}, Landroidx/appcompat/widget/l0;->b(ILandroid/content/Context;)I

    move-result p1

    invoke-static {v0, p0}, Ll0/a;->g(II)I

    move-result v1

    invoke-static {v0, p0}, Ll0/a;->g(II)I

    move-result v0

    const/4 v2, 0x4

    new-array v2, v2, [[I

    sget-object v3, Landroidx/appcompat/widget/l0;->b:[I

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Landroidx/appcompat/widget/l0;->d:[I

    const/4 v4, 0x1

    aput-object v3, v2, v4

    sget-object v3, Landroidx/appcompat/widget/l0;->c:[I

    const/4 v4, 0x2

    aput-object v3, v2, v4

    sget-object v3, Landroidx/appcompat/widget/l0;->f:[I

    const/4 v4, 0x3

    aput-object v3, v2, v4

    filled-new-array {p1, v1, v0, p0}, [I

    move-result-object p0

    new-instance p1, Landroid/content/res/ColorStateList;

    invoke-direct {p1, v2, p0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p1
.end method

.method public static c(Landroidx/appcompat/widget/h0;Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;
    .registers 7

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    const v0, 0x7f080071

    invoke-virtual {p0, v0, p1}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const v1, 0x7f080072

    invoke-virtual {p0, v1, p1}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    instance-of p1, v0, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v1, 0x0

    if-eqz p1, :cond_33

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    if-ne p1, p2, :cond_33

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    if-ne p1, p2, :cond_33

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {p1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    goto :goto_4f

    :cond_33
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p2, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v1, v1, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v2, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    move-object p1, v2

    :goto_4f
    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/BitmapDrawable;->setTileModeX(Landroid/graphics/Shader$TileMode;)V

    instance-of v2, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_67

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    if-ne v2, p2, :cond_67

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    if-ne v2, p2, :cond_67

    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    goto :goto_7d

    :cond_67
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p2, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1, v1, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    new-instance p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {p0, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    :goto_7d
    new-instance p2, Landroid/graphics/drawable/LayerDrawable;

    const/4 v2, 0x3

    new-array v2, v2, [Landroid/graphics/drawable/Drawable;

    aput-object v0, v2, v1

    const/4 v0, 0x1

    aput-object p0, v2, v0

    const/4 p0, 0x2

    aput-object p1, v2, p0

    invoke-direct {p2, v2}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x1020000

    invoke-virtual {p2, v1, p1}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    const p1, 0x102000f

    invoke-virtual {p2, v0, p1}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    const p1, 0x102000d

    invoke-virtual {p2, p0, p1}, Landroid/graphics/drawable/LayerDrawable;->setId(II)V

    return-object p2
.end method

.method public static e(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V
    .registers 3

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-nez p2, :cond_8

    sget-object p2, Landroidx/appcompat/widget/f;->b:Landroid/graphics/PorterDuff$Mode;

    :cond_8
    invoke-static {p1, p2}, Landroidx/appcompat/widget/f;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method


# virtual methods
.method public final d(ILandroid/content/Context;)Landroid/content/res/ColorStateList;
    .registers 11

    const v0, 0x7f080046

    if-ne p1, v0, :cond_d

    const p1, 0x7f060015

    invoke-static {p1, p2}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_d
    const v0, 0x7f080074

    if-ne p1, v0, :cond_1a

    const p1, 0x7f060018

    invoke-static {p1, p2}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_1a
    const v0, 0x7f080073

    const/4 v1, 0x0

    if-ne p1, v0, :cond_7c

    const/4 p1, 0x3

    new-array v0, p1, [[I

    new-array p1, p1, [I

    const v2, 0x7f04017e

    invoke-static {v2, p2}, Landroidx/appcompat/widget/l0;->d(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object v3

    const/4 v4, 0x2

    const v5, 0x7f040149

    const/4 v6, 0x1

    if-eqz v3, :cond_58

    invoke-virtual {v3}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v7

    if-eqz v7, :cond_58

    sget-object v2, Landroidx/appcompat/widget/l0;->b:[I

    aput-object v2, v0, v1

    invoke-virtual {v3, v2, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v2

    aput v2, p1, v1

    sget-object v1, Landroidx/appcompat/widget/l0;->e:[I

    aput-object v1, v0, v6

    invoke-static {v5, p2}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result p2

    aput p2, p1, v6

    sget-object p2, Landroidx/appcompat/widget/l0;->f:[I

    aput-object p2, v0, v4

    invoke-virtual {v3}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p2

    aput p2, p1, v4

    goto :goto_76

    :cond_58
    sget-object v3, Landroidx/appcompat/widget/l0;->b:[I

    aput-object v3, v0, v1

    invoke-static {v2, p2}, Landroidx/appcompat/widget/l0;->b(ILandroid/content/Context;)I

    move-result v3

    aput v3, p1, v1

    sget-object v1, Landroidx/appcompat/widget/l0;->e:[I

    aput-object v1, v0, v6

    invoke-static {v5, p2}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result v1

    aput v1, p1, v6

    sget-object v1, Landroidx/appcompat/widget/l0;->f:[I

    aput-object v1, v0, v4

    invoke-static {v2, p2}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result p2

    aput p2, p1, v4

    :goto_76
    new-instance p2, Landroid/content/res/ColorStateList;

    invoke-direct {p2, v0, p1}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object p2

    :cond_7c
    const v0, 0x7f08003a

    if-ne p1, v0, :cond_8d

    const p1, 0x7f040145

    invoke-static {p1, p2}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result p1

    invoke-static {p1, p2}, Landroidx/appcompat/widget/f$a;->b(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_8d
    const v0, 0x7f080034

    if-ne p1, v0, :cond_97

    invoke-static {v1, p2}, Landroidx/appcompat/widget/f$a;->b(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_97
    const v0, 0x7f080039

    if-ne p1, v0, :cond_a8

    const p1, 0x7f040143

    invoke-static {p1, p2}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result p1

    invoke-static {p1, p2}, Landroidx/appcompat/widget/f$a;->b(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_a8
    const v0, 0x7f08006f

    if-eq p1, v0, :cond_f2

    const v0, 0x7f080070

    if-ne p1, v0, :cond_b3

    goto :goto_f2

    :cond_b3
    iget-object v0, p0, Landroidx/appcompat/widget/f$a;->b:[I

    invoke-static {p1, v0}, Landroidx/appcompat/widget/f$a;->a(I[I)Z

    move-result v0

    if-eqz v0, :cond_c3

    const p1, 0x7f04014b

    invoke-static {p1, p2}, Landroidx/appcompat/widget/l0;->d(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_c3
    iget-object v0, p0, Landroidx/appcompat/widget/f$a;->e:[I

    invoke-static {p1, v0}, Landroidx/appcompat/widget/f$a;->a(I[I)Z

    move-result v0

    if-eqz v0, :cond_d3

    const p1, 0x7f060014

    invoke-static {p1, p2}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_d3
    iget-object v0, p0, Landroidx/appcompat/widget/f$a;->f:[I

    invoke-static {p1, v0}, Landroidx/appcompat/widget/f$a;->a(I[I)Z

    move-result v0

    if-eqz v0, :cond_e3

    const p1, 0x7f060013

    invoke-static {p1, p2}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_e3
    const v0, 0x7f08006c

    if-ne p1, v0, :cond_f0

    const p1, 0x7f060016

    invoke-static {p1, p2}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1

    :cond_f0
    const/4 p1, 0x0

    return-object p1

    :cond_f2
    :goto_f2
    const p1, 0x7f060017

    invoke-static {p1, p2}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p1

    return-object p1
.end method
