###### Class androidx.appcompat.widget.h0 (androidx.appcompat.widget.h0)
.class public final Landroidx/appcompat/widget/h0;
.super Ljava/lang/Object;


# static fields
.field public static final h:Landroid/graphics/PorterDuff$Mode;

.field public static i:Landroidx/appcompat/widget/h0;

.field public static final j:Landroidx/appcompat/widget/h0$c;


# instance fields
.field public a:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/content/Context;",
            "Lv/h<",
            "Landroid/content/res/ColorStateList;",
            ">;>;"
        }
    .end annotation
.end field

.field public b:Lv/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/g<",
            "Ljava/lang/String;",
            "Landroidx/appcompat/widget/h0$e;",
            ">;"
        }
    .end annotation
.end field

.field public c:Lv/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/h<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/content/Context;",
            "Lv/d<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/drawable/Drawable$ConstantState;",
            ">;>;>;"
        }
    .end annotation
.end field

.field public e:Landroid/util/TypedValue;

.field public f:Z

.field public g:Landroidx/appcompat/widget/f$a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    sput-object v0, Landroidx/appcompat/widget/h0;->h:Landroid/graphics/PorterDuff$Mode;

    new-instance v0, Landroidx/appcompat/widget/h0$c;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lv/f;-><init>(I)V

    sput-object v0, Landroidx/appcompat/widget/h0;->j:Landroidx/appcompat/widget/h0$c;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/WeakHashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/WeakHashMap;-><init>(I)V

    iput-object v0, p0, Landroidx/appcompat/widget/h0;->d:Ljava/util/WeakHashMap;

    return-void
.end method

.method public static declared-synchronized d()Landroidx/appcompat/widget/h0;
    .registers 2

    const-class v0, Landroidx/appcompat/widget/h0;

    monitor-enter v0

    :try_start_3
    sget-object v1, Landroidx/appcompat/widget/h0;->i:Landroidx/appcompat/widget/h0;

    if-nez v1, :cond_14

    new-instance v1, Landroidx/appcompat/widget/h0;

    invoke-direct {v1}, Landroidx/appcompat/widget/h0;-><init>()V

    sput-object v1, Landroidx/appcompat/widget/h0;->i:Landroidx/appcompat/widget/h0;

    invoke-static {v1}, Landroidx/appcompat/widget/h0;->j(Landroidx/appcompat/widget/h0;)V

    goto :goto_14

    :catchall_12
    move-exception v1

    goto :goto_18

    :cond_14
    :goto_14
    sget-object v1, Landroidx/appcompat/widget/h0;->i:Landroidx/appcompat/widget/h0;
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_12

    monitor-exit v0

    return-object v1

    :goto_18
    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_12

    throw v1
.end method

.method public static declared-synchronized h(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
    .registers 6

    const-class v0, Landroidx/appcompat/widget/h0;

    monitor-enter v0

    :try_start_3
    sget-object v1, Landroidx/appcompat/widget/h0;->j:Landroidx/appcompat/widget/h0$c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v2, 0x1f

    add-int v3, v2, p0

    mul-int/lit8 v3, v3, 0x1f

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lv/f;->b(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/PorterDuffColorFilter;

    if-nez v2, :cond_36

    new-instance v2, Landroid/graphics/PorterDuffColorFilter;

    invoke-direct {v2, p0, p1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v1, p0, v2}, Lv/f;->c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/PorterDuffColorFilter;
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_34

    goto :goto_36

    :catchall_34
    move-exception p0

    goto :goto_38

    :cond_36
    :goto_36
    monitor-exit v0

    return-object v2

    :goto_38
    :try_start_38
    monitor-exit v0
    :try_end_39
    .catchall {:try_start_38 .. :try_end_39} :catchall_34

    throw p0
.end method

.method public static j(Landroidx/appcompat/widget/h0;)V
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-ge v0, v1, :cond_2e

    new-instance v0, Landroidx/appcompat/widget/h0$f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "vector"

    invoke-virtual {p0, v1, v0}, Landroidx/appcompat/widget/h0;->a(Ljava/lang/String;Landroidx/appcompat/widget/h0$e;)V

    new-instance v0, Landroidx/appcompat/widget/h0$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "animated-vector"

    invoke-virtual {p0, v1, v0}, Landroidx/appcompat/widget/h0;->a(Ljava/lang/String;Landroidx/appcompat/widget/h0$e;)V

    new-instance v0, Landroidx/appcompat/widget/h0$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "animated-selector"

    invoke-virtual {p0, v1, v0}, Landroidx/appcompat/widget/h0;->a(Ljava/lang/String;Landroidx/appcompat/widget/h0$e;)V

    new-instance v0, Landroidx/appcompat/widget/h0$d;

    invoke-direct {v0}, Landroidx/appcompat/widget/h0$d;-><init>()V

    const-string v1, "drawable"

    invoke-virtual {p0, v1, v0}, Landroidx/appcompat/widget/h0;->a(Ljava/lang/String;Landroidx/appcompat/widget/h0$e;)V

    :cond_2e
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Landroidx/appcompat/widget/h0$e;)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/widget/h0;->b:Lv/g;

    if-nez v0, :cond_b

    new-instance v0, Lv/g;

    invoke-direct {v0}, Lv/g;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/h0;->b:Lv/g;

    :cond_b
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->b:Lv/g;

    invoke-virtual {v0, p1, p2}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final declared-synchronized b(Landroid/content/Context;JLandroid/graphics/drawable/Drawable;)V
    .registers 7

    monitor-enter p0

    :try_start_1
    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p4

    if-eqz p4, :cond_28

    iget-object v0, p0, Landroidx/appcompat/widget/h0;->d:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/d;

    if-nez v0, :cond_1e

    new-instance v0, Lv/d;

    invoke-direct {v0}, Lv/d;-><init>()V

    iget-object v1, p0, Landroidx/appcompat/widget/h0;->d:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e

    :catchall_1c
    move-exception p1

    goto :goto_2a

    :cond_1e
    :goto_1e
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, p2, p3}, Lv/d;->g(Ljava/lang/Object;J)V
    :try_end_26
    .catchall {:try_start_1 .. :try_end_26} :catchall_1c

    monitor-exit p0

    return-void

    :cond_28
    monitor-exit p0

    return-void

    :goto_2a
    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_1c

    throw p1
.end method

.method public final c(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 11

    iget-object v0, p0, Landroidx/appcompat/widget/h0;->e:Landroid/util/TypedValue;

    if-nez v0, :cond_b

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/h0;->e:Landroid/util/TypedValue;

    :cond_b
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->e:Landroid/util/TypedValue;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    iget v1, v0, Landroid/util/TypedValue;->assetCookie:I

    int-to-long v3, v1

    const/16 v1, 0x20

    shl-long/2addr v3, v1

    iget v1, v0, Landroid/util/TypedValue;->data:I

    int-to-long v5, v1

    or-long/2addr v3, v5

    invoke-virtual {p0, p2, v3, v4}, Landroidx/appcompat/widget/h0;->e(Landroid/content/Context;J)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_26

    return-object v1

    :cond_26
    iget-object v1, p0, Landroidx/appcompat/widget/h0;->g:Landroidx/appcompat/widget/f$a;

    const/4 v5, 0x0

    if-nez v1, :cond_2c

    goto :goto_73

    :cond_2c
    const v1, 0x7f080042

    if-ne p1, v1, :cond_4d

    new-instance v5, Landroid/graphics/drawable/LayerDrawable;

    const p1, 0x7f080041

    invoke-virtual {p0, p1, p2}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const v1, 0x7f080043

    invoke-virtual {p0, v1, p2}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v6, 0x2

    new-array v6, v6, [Landroid/graphics/drawable/Drawable;

    const/4 v7, 0x0

    aput-object p1, v6, v7

    aput-object v1, v6, v2

    invoke-direct {v5, v6}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    goto :goto_73

    :cond_4d
    const v1, 0x7f080065

    if-ne p1, v1, :cond_5a

    const p1, 0x7f07003b

    invoke-static {p0, p2, p1}, Landroidx/appcompat/widget/f$a;->c(Landroidx/appcompat/widget/h0;Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v5

    goto :goto_73

    :cond_5a
    const v1, 0x7f080064

    if-ne p1, v1, :cond_67

    const p1, 0x7f07003c

    invoke-static {p0, p2, p1}, Landroidx/appcompat/widget/f$a;->c(Landroidx/appcompat/widget/h0;Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v5

    goto :goto_73

    :cond_67
    const v1, 0x7f080066

    if-ne p1, v1, :cond_73

    const p1, 0x7f07003d

    invoke-static {p0, p2, p1}, Landroidx/appcompat/widget/f$a;->c(Landroidx/appcompat/widget/h0;Landroid/content/Context;I)Landroid/graphics/drawable/LayerDrawable;

    move-result-object v5

    :cond_73
    :goto_73
    if-eqz v5, :cond_7d

    iget p1, v0, Landroid/util/TypedValue;->changingConfigurations:I

    invoke-virtual {v5, p1}, Landroid/graphics/drawable/Drawable;->setChangingConfigurations(I)V

    invoke-virtual {p0, p2, v3, v4, v5}, Landroidx/appcompat/widget/h0;->b(Landroid/content/Context;JLandroid/graphics/drawable/Drawable;)V

    :cond_7d
    return-object v5
.end method

.method public final declared-synchronized e(Landroid/content/Context;J)Landroid/graphics/drawable/Drawable;
    .registers 7

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->d:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/d;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_28

    const/4 v1, 0x0

    if-nez v0, :cond_e

    monitor-exit p0

    return-object v1

    :cond_e
    :try_start_e
    invoke-virtual {v0, p2, p3}, Lv/d;->d(J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_41

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/drawable/Drawable$ConstantState;

    if-eqz v2, :cond_2a

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_26
    .catchall {:try_start_e .. :try_end_26} :catchall_28

    monitor-exit p0

    return-object p1

    :catchall_28
    move-exception p1

    goto :goto_43

    :cond_2a
    :try_start_2a
    iget-object p1, v0, Lv/d;->b:[J

    iget v2, v0, Lv/d;->d:I

    invoke-static {p1, v2, p2, p3}, Lw/a;->b([JIJ)I

    move-result p1

    if-ltz p1, :cond_41

    iget-object p2, v0, Lv/d;->c:[Ljava/lang/Object;

    aget-object p3, p2, p1

    sget-object v2, Lv/e;->a:Ljava/lang/Object;

    if-eq p3, v2, :cond_41

    aput-object v2, p2, p1

    const/4 p1, 0x1

    iput-boolean p1, v0, Lv/d;->a:Z
    :try_end_41
    .catchall {:try_start_2a .. :try_end_41} :catchall_28

    :cond_41
    monitor-exit p0

    return-object v1

    :goto_43
    :try_start_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_28

    throw p1
.end method

.method public final declared-synchronized f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 4

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0, p2, v0, p1}, Landroidx/appcompat/widget/h0;->g(Landroid/content/Context;ZI)Landroid/graphics/drawable/Drawable;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-object p1

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public final declared-synchronized g(Landroid/content/Context;ZI)Landroid/graphics/drawable/Drawable;
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Landroidx/appcompat/widget/h0;->f:Z

    if-eqz v0, :cond_6

    goto :goto_26

    :cond_6
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/widget/h0;->f:Z

    const v0, 0x7f080080

    invoke-virtual {p0, v0, p1}, Landroidx/appcompat/widget/h0;->f(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_46

    instance-of v1, v0, Le2/i;

    if-nez v1, :cond_26

    const-string v1, "android.graphics.drawable.VectorDrawable"

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    :cond_26
    :goto_26
    invoke-virtual {p0, p3, p1}, Landroidx/appcompat/widget/h0;->k(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_33

    invoke-virtual {p0, p3, p1}, Landroidx/appcompat/widget/h0;->c(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_33

    :catchall_31
    move-exception p1

    goto :goto_51

    :cond_33
    :goto_33
    if-nez v0, :cond_39

    invoke-virtual {p1, p3}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_39
    if-eqz v0, :cond_3f

    invoke-virtual {p0, p1, p3, p2, v0}, Landroidx/appcompat/widget/h0;->n(Landroid/content/Context;IZLandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_3f
    if-eqz v0, :cond_44

    invoke-static {v0}, Landroidx/appcompat/widget/b0;->a(Landroid/graphics/drawable/Drawable;)V
    :try_end_44
    .catchall {:try_start_1 .. :try_end_44} :catchall_31

    :cond_44
    monitor-exit p0

    return-object v0

    :cond_46
    const/4 p1, 0x0

    :try_start_47
    iput-boolean p1, p0, Landroidx/appcompat/widget/h0;->f:Z

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "This app has been built with an incorrect configuration. Please configure your build for VectorDrawableCompat."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_51
    monitor-exit p0
    :try_end_52
    .catchall {:try_start_47 .. :try_end_52} :catchall_31

    throw p1
.end method

.method public final declared-synchronized i(ILandroid/content/Context;)Landroid/content/res/ColorStateList;
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->a:Ljava/util/WeakHashMap;

    const/4 v1, 0x0

    if-eqz v0, :cond_15

    invoke-virtual {v0, p2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/h;

    if-eqz v0, :cond_15

    invoke-virtual {v0, p1}, Lv/h;->c(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/res/ColorStateList;

    goto :goto_16

    :cond_15
    move-object v0, v1

    :goto_16
    if-nez v0, :cond_49

    iget-object v0, p0, Landroidx/appcompat/widget/h0;->g:Landroidx/appcompat/widget/f$a;

    if-nez v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {v0, p1, p2}, Landroidx/appcompat/widget/f$a;->d(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object v1

    :goto_21
    if-eqz v1, :cond_45

    iget-object v0, p0, Landroidx/appcompat/widget/h0;->a:Ljava/util/WeakHashMap;

    if-nez v0, :cond_2e

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/h0;->a:Ljava/util/WeakHashMap;

    :cond_2e
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv/h;

    if-nez v0, :cond_42

    new-instance v0, Lv/h;

    invoke-direct {v0}, Lv/h;-><init>()V

    iget-object v2, p0, Landroidx/appcompat/widget/h0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p2, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_42
    invoke-virtual {v0, p1, v1}, Lv/h;->a(ILjava/lang/Object;)V
    :try_end_45
    .catchall {:try_start_1 .. :try_end_45} :catchall_47

    :cond_45
    move-object v0, v1

    goto :goto_49

    :catchall_47
    move-exception p1

    goto :goto_4b

    :cond_49
    :goto_49
    monitor-exit p0

    return-object v0

    :goto_4b
    :try_start_4b
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_47

    throw p1
.end method

.method public final k(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 13

    iget-object v0, p0, Landroidx/appcompat/widget/h0;->b:Lv/g;

    if-eqz v0, :cond_b9

    invoke-virtual {v0}, Lv/g;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b9

    iget-object v0, p0, Landroidx/appcompat/widget/h0;->c:Lv/h;

    const-string v1, "appcompat_skip_skip"

    if-eqz v0, :cond_28

    invoke-virtual {v0, p1}, Lv/h;->c(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b9

    if-eqz v0, :cond_2f

    iget-object v2, p0, Landroidx/appcompat/widget/h0;->b:Lv/g;

    invoke-virtual {v2, v0}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2f

    goto/16 :goto_b9

    :cond_28
    new-instance v0, Lv/h;

    invoke-direct {v0}, Lv/h;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/h0;->c:Lv/h;

    :cond_2f
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->e:Landroid/util/TypedValue;

    if-nez v0, :cond_3a

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/h0;->e:Landroid/util/TypedValue;

    :cond_3a
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->e:Landroid/util/TypedValue;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v0, v3}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    iget v4, v0, Landroid/util/TypedValue;->assetCookie:I

    int-to-long v4, v4

    const/16 v6, 0x20

    shl-long/2addr v4, v6

    iget v6, v0, Landroid/util/TypedValue;->data:I

    int-to-long v6, v6

    or-long/2addr v4, v6

    invoke-virtual {p0, p2, v4, v5}, Landroidx/appcompat/widget/h0;->e(Landroid/content/Context;J)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    if-eqz v6, :cond_55

    return-object v6

    :cond_55
    iget-object v7, v0, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    if-eqz v7, :cond_b1

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, ".xml"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b1

    :try_start_65
    invoke-virtual {v2, p1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v2

    invoke-static {v2}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v7

    :goto_6d
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v8

    const/4 v9, 0x2

    if-eq v8, v9, :cond_77

    if-eq v8, v3, :cond_77

    goto :goto_6d

    :cond_77
    if-ne v8, v9, :cond_a2

    invoke-interface {v2}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    iget-object v8, p0, Landroidx/appcompat/widget/h0;->c:Lv/h;

    invoke-virtual {v8, p1, v3}, Lv/h;->a(ILjava/lang/Object;)V

    iget-object v8, p0, Landroidx/appcompat/widget/h0;->b:Lv/g;

    invoke-virtual {v8, v3}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/h0$e;

    if-eqz v3, :cond_97

    invoke-virtual {p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    invoke-interface {v3, p2, v2, v7, v8}, Landroidx/appcompat/widget/h0$e;->a(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_97

    :catch_95
    move-exception p2

    goto :goto_aa

    :cond_97
    :goto_97
    if-eqz v6, :cond_b1

    iget v0, v0, Landroid/util/TypedValue;->changingConfigurations:I

    invoke-virtual {v6, v0}, Landroid/graphics/drawable/Drawable;->setChangingConfigurations(I)V

    invoke-virtual {p0, p2, v4, v5, v6}, Landroidx/appcompat/widget/h0;->b(Landroid/content/Context;JLandroid/graphics/drawable/Drawable;)V

    goto :goto_b1

    :cond_a2
    new-instance p2, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v0, "No start tag found"

    invoke-direct {p2, v0}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_aa} :catch_95

    :goto_aa
    const-string v0, "ResourceManagerInternal"

    const-string v2, "Exception while inflating drawable"

    invoke-static {v0, v2, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_b1
    :goto_b1
    if-nez v6, :cond_b8

    iget-object p2, p0, Landroidx/appcompat/widget/h0;->c:Lv/h;

    invoke-virtual {p2, p1, v1}, Lv/h;->a(ILjava/lang/Object;)V

    :cond_b8
    return-object v6

    :cond_b9
    :goto_b9
    const/4 p1, 0x0

    return-object p1
.end method

.method public final declared-synchronized l(Landroid/content/Context;)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->d:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lv/d;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lv/d;->b()V
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_f

    goto :goto_11

    :catchall_f
    move-exception p1

    goto :goto_13

    :cond_11
    :goto_11
    monitor-exit p0

    return-void

    :goto_13
    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_f

    throw p1
.end method

.method public final declared-synchronized m(Landroidx/appcompat/widget/f$a;)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput-object p1, p0, Landroidx/appcompat/widget/h0;->g:Landroidx/appcompat/widget/f$a;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method public final n(Landroid/content/Context;IZLandroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 12

    invoke-virtual {p0, p2, p1}, Landroidx/appcompat/widget/h0;->i(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    iget-object p3, p0, Landroidx/appcompat/widget/h0;->g:Landroidx/appcompat/widget/f$a;

    if-nez p3, :cond_17

    goto :goto_1e

    :cond_17
    const p3, 0x7f080073

    if-ne p2, p3, :cond_1e

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    :cond_1e
    :goto_1e
    if-eqz v1, :cond_23

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    :cond_23
    return-object p1

    :cond_24
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->g:Landroidx/appcompat/widget/f$a;

    if-eqz v0, :cond_98

    const v0, 0x7f08006e

    const v2, 0x102000d

    const v3, 0x102000f

    const/high16 v4, 0x1020000

    const v5, 0x7f040149

    const v6, 0x7f04014b

    if-ne p2, v0, :cond_62

    move-object p2, p4

    check-cast p2, Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {p2, v4}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-static {v6, p1}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result v0

    sget-object v1, Landroidx/appcompat/widget/f;->b:Landroid/graphics/PorterDuff$Mode;

    invoke-static {p3, v0, v1}, Landroidx/appcompat/widget/f$a;->e(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p2, v3}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-static {v6, p1}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result v0

    invoke-static {p3, v0, v1}, Landroidx/appcompat/widget/f$a;->e(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p2, v2}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-static {v5, p1}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result p1

    invoke-static {p2, p1, v1}, Landroidx/appcompat/widget/f$a;->e(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    return-object p4

    :cond_62
    const v0, 0x7f080065

    if-eq p2, v0, :cond_71

    const v0, 0x7f080064

    if-eq p2, v0, :cond_71

    const v0, 0x7f080066

    if-ne p2, v0, :cond_98

    :cond_71
    move-object p2, p4

    check-cast p2, Landroid/graphics/drawable/LayerDrawable;

    invoke-virtual {p2, v4}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-static {v6, p1}, Landroidx/appcompat/widget/l0;->b(ILandroid/content/Context;)I

    move-result v0

    sget-object v1, Landroidx/appcompat/widget/f;->b:Landroid/graphics/PorterDuff$Mode;

    invoke-static {p3, v0, v1}, Landroidx/appcompat/widget/f$a;->e(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p2, v3}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p3

    invoke-static {v5, p1}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result v0

    invoke-static {p3, v0, v1}, Landroidx/appcompat/widget/f$a;->e(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p2, v2}, Landroid/graphics/drawable/LayerDrawable;->findDrawableByLayerId(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-static {v5, p1}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result p1

    invoke-static {p2, p1, v1}, Landroidx/appcompat/widget/f$a;->e(Landroid/graphics/drawable/Drawable;ILandroid/graphics/PorterDuff$Mode;)V

    return-object p4

    :cond_98
    iget-object v0, p0, Landroidx/appcompat/widget/h0;->g:Landroidx/appcompat/widget/f$a;

    const/4 v2, 0x0

    if-eqz v0, :cond_100

    sget-object v3, Landroidx/appcompat/widget/f;->b:Landroid/graphics/PorterDuff$Mode;

    iget-object v4, v0, Landroidx/appcompat/widget/f$a;->a:[I

    invoke-static {p2, v4}, Landroidx/appcompat/widget/f$a;->a(I[I)Z

    move-result v4

    const/4 v5, 0x1

    const/4 v6, -0x1

    if-eqz v4, :cond_af

    const p2, 0x7f04014b

    :goto_ac
    const/4 v0, -0x1

    :goto_ad
    const/4 v4, 0x1

    goto :goto_e9

    :cond_af
    iget-object v4, v0, Landroidx/appcompat/widget/f$a;->c:[I

    invoke-static {p2, v4}, Landroidx/appcompat/widget/f$a;->a(I[I)Z

    move-result v4

    if-eqz v4, :cond_bb

    const p2, 0x7f040149

    goto :goto_ac

    :cond_bb
    iget-object v0, v0, Landroidx/appcompat/widget/f$a;->d:[I

    invoke-static {p2, v0}, Landroidx/appcompat/widget/f$a;->a(I[I)Z

    move-result v0

    const v4, 0x1010031

    if-eqz v0, :cond_cc

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    :goto_c8
    const p2, 0x1010031

    goto :goto_ac

    :cond_cc
    const v0, 0x7f080057

    if-ne p2, v0, :cond_e0

    const p2, 0x42233333    # 40.8f

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const v0, 0x1010030

    move v0, p2

    const p2, 0x1010030

    goto :goto_ad

    :cond_e0
    const v0, 0x7f080045

    if-ne p2, v0, :cond_e6

    goto :goto_c8

    :cond_e6
    const/4 p2, 0x0

    const/4 v0, -0x1

    const/4 v4, 0x0

    :goto_e9
    if-eqz v4, :cond_100

    invoke-virtual {p4}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-static {p2, p1}, Landroidx/appcompat/widget/l0;->c(ILandroid/content/Context;)I

    move-result p1

    invoke-static {p1, v3}, Landroidx/appcompat/widget/f;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    if-eq v0, v6, :cond_ff

    invoke-virtual {v2, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_ff
    const/4 v2, 0x1

    :cond_100
    if-nez v2, :cond_105

    if-eqz p3, :cond_105

    return-object v1

    :cond_105
    return-object p4
.end method

###### Class androidx.appcompat.widget.h0.a (androidx.appcompat.widget.h0$a)
.class public final Landroidx/appcompat/widget/h0$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/widget/h0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# virtual methods
.method public final a(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    .registers 6

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {p1, v0, p2, p3, p4}, Lk/a;->f(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Lk/a;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    const-string p2, "AsldcInflateDelegate"

    const-string p3, "Exception while inflating <animated-selector>"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    return-object p1
.end method

###### Class androidx.appcompat.widget.h0.b (androidx.appcompat.widget.h0$b)
.class public final Landroidx/appcompat/widget/h0$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/widget/h0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# virtual methods
.method public final a(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    .registers 8

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Le2/d;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Le2/d;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v1, v0, p2, p3, p4}, Le2/d;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_e

    return-object v1

    :catch_e
    move-exception p1

    const-string p2, "AvdcInflateDelegate"

    const-string p3, "Exception while inflating <animated-vector>"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    return-object p1
.end method

###### Class androidx.appcompat.widget.h0.c (androidx.appcompat.widget.h0$c)
.class public final Landroidx/appcompat/widget/h0$c;
.super Lv/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lv/f<",
        "Ljava/lang/Integer;",
        "Landroid/graphics/PorterDuffColorFilter;",
        ">;"
    }
.end annotation

###### Class androidx.appcompat.widget.h0.d (androidx.appcompat.widget.h0$d)
.class public final Landroidx/appcompat/widget/h0$d;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/widget/h0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    .registers 8

    invoke-interface {p3}, Landroid/util/AttributeSet;->getClassAttribute()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    :try_start_7
    const-class v2, Landroidx/appcompat/widget/h0$d;

    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v2, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {v0, p1, p2, p3, p4}, Ll/a;->c(Landroid/graphics/drawable/Drawable;Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_28} :catch_29

    return-object v0

    :catch_29
    move-exception p1

    const-string p2, "DrawableDelegate"

    const-string p3, "Exception while inflating <drawable>"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_31
    return-object v1
.end method

###### Class androidx.appcompat.widget.h0.e (androidx.appcompat.widget.h0$e)
.class public interface abstract Landroidx/appcompat/widget/h0$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract a(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
.end method

###### Class androidx.appcompat.widget.h0.f (androidx.appcompat.widget.h0$f)
.class public final Landroidx/appcompat/widget/h0$f;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/widget/h0$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# virtual methods
.method public final a(Landroid/content/Context;Landroid/content/res/XmlResourceParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    .registers 6

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    new-instance v0, Le2/i;

    invoke-direct {v0}, Le2/i;-><init>()V

    invoke-virtual {v0, p1, p2, p3, p4}, Le2/i;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    :catch_d
    move-exception p1

    const-string p2, "VdcInflateDelegate"

    const-string p3, "Exception while inflating <vector>"

    invoke-static {p2, p3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    return-object p1
.end method
