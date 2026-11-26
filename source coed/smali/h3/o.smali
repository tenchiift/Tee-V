###### Class h3.o (h3.o)
.class public final Lh3/o;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ly2/f;

.field public final b:Lm3/r;

.field public final c:Lm3/n;


# direct methods
.method public constructor <init>(Ly2/f;Lm3/r;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh3/o;->a:Ly2/f;

    iput-object p2, p0, Lh3/o;->b:Lm3/r;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_26

    sget-boolean v0, Lm3/d;->a:Z

    if-eqz v0, :cond_12

    goto :goto_28

    :cond_12
    if-eq p1, p2, :cond_20

    const/16 p2, 0x1b

    if-ne p1, p2, :cond_19

    goto :goto_20

    :cond_19
    new-instance p1, Lm3/p;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lm3/p;-><init>(Z)V

    goto :goto_2e

    :cond_20
    :goto_20
    new-instance p1, Landroidx/lifecycle/s;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    goto :goto_2e

    :cond_26
    sget-boolean p1, Lm3/d;->a:Z

    :goto_28
    new-instance p1, Lm3/p;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lm3/p;-><init>(Z)V

    :goto_2e
    iput-object p1, p0, Lh3/o;->c:Lm3/n;

    return-void
.end method

.method public static a(Lh3/g;Ljava/lang/Throwable;)Lh3/e;
    .registers 5

    new-instance v0, Lh3/e;

    instance-of v1, p1, Lh3/j;

    if-eqz v1, :cond_1a

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, Lh3/g;->z:Lh3/b;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lm3/h;->a:Lh3/b;

    iget-object v2, p0, Lh3/g;->x:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v2}, Lm3/h;->b(Lh3/g;Ljava/lang/Integer;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_25

    :cond_1a
    iget-object v1, p0, Lh3/g;->x:Ljava/lang/Integer;

    iget-object v2, p0, Lh3/g;->z:Lh3/b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0, v1}, Lm3/h;->b(Lh3/g;Ljava/lang/Integer;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :goto_25
    invoke-direct {v0, v1, p0, p1}, Lh3/e;-><init>(Landroid/graphics/drawable/Drawable;Lh3/g;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public static b(Lh3/g;Landroid/graphics/Bitmap$Config;)Z
    .registers 2

    invoke-static {p1}, Lm3/a;->b(Landroid/graphics/Bitmap$Config;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_26

    :cond_7
    iget-boolean p1, p0, Lh3/g;->l:Z

    if-nez p1, :cond_c

    goto :goto_24

    :cond_c
    iget-object p0, p0, Lh3/g;->c:Lj3/b;

    instance-of p1, p0, Lj3/c;

    if-eqz p1, :cond_26

    check-cast p0, Lj3/c;

    invoke-interface {p0}, Lj3/c;->f()Landroid/widget/ImageView;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    if-eqz p1, :cond_26

    invoke-virtual {p0}, Landroid/view/View;->isHardwareAccelerated()Z

    move-result p0

    if-nez p0, :cond_26

    :goto_24
    const/4 p0, 0x0

    return p0

    :cond_26
    :goto_26
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final c(Lh3/g;Li3/g;)Lh3/l;
    .registers 19

    move-object/from16 v0, p1

    move-object/from16 v4, p2

    iget-object v1, v0, Lh3/g;->g:Ljava/util/List;

    iget-object v2, v0, Lh3/g;->e:Landroid/graphics/Bitmap$Config;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1a

    sget-object v3, Lm3/j;->a:[Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v2}, Ldc/k;->u([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    goto :goto_1a

    :cond_17
    move-object/from16 v3, p0

    goto :goto_34

    :cond_1a
    :goto_1a
    invoke-static {v2}, Lm3/a;->b(Landroid/graphics/Bitmap$Config;)Z

    move-result v3

    if-nez v3, :cond_23

    move-object/from16 v3, p0

    goto :goto_36

    :cond_23
    invoke-static {v0, v2}, Lh3/o;->b(Lh3/g;Landroid/graphics/Bitmap$Config;)Z

    move-result v3

    if-eqz v3, :cond_17

    move-object/from16 v3, p0

    iget-object v5, v3, Lh3/o;->c:Lm3/n;

    invoke-interface {v5, v4}, Lm3/n;->d(Li3/g;)Z

    move-result v5

    if-eqz v5, :cond_34

    goto :goto_36

    :cond_34
    :goto_34
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_36
    iget-object v5, v4, Li3/g;->a:Li3/a;

    sget-object v6, Li3/a$b;->a:Li3/a$b;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4c

    iget-object v5, v4, Li3/g;->b:Li3/a;

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_49

    goto :goto_4c

    :cond_49
    iget-object v5, v0, Lh3/g;->u:Li3/f;

    goto :goto_4e

    :cond_4c
    :goto_4c
    sget-object v5, Li3/f;->b:Li3/f;

    :goto_4e
    iget-boolean v6, v0, Lh3/g;->m:Z

    if-eqz v6, :cond_5f

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5f

    sget-object v1, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    if-eq v2, v1, :cond_5f

    const/4 v1, 0x1

    const/4 v7, 0x1

    goto :goto_61

    :cond_5f
    const/4 v1, 0x0

    const/4 v7, 0x0

    :goto_61
    new-instance v1, Lh3/l;

    move-object v6, v1

    iget-object v1, v0, Lh3/g;->a:Landroid/content/Context;

    move-object v8, v6

    invoke-static {v0}, Lm3/h;->a(Lh3/g;)Z

    move-result v6

    move-object v9, v8

    iget-boolean v8, v0, Lh3/g;->n:Z

    iget-object v10, v0, Lh3/g;->i:Lokhttp3/Headers;

    iget-object v11, v0, Lh3/g;->j:Lh3/q;

    iget-object v12, v0, Lh3/g;->v:Lh3/m;

    iget v13, v0, Lh3/g;->A:I

    iget v14, v0, Lh3/g;->B:I

    iget v15, v0, Lh3/g;->C:I

    const/4 v3, 0x0

    move-object v0, v9

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v15}, Lh3/l;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap$Config;Landroid/graphics/ColorSpace;Li3/g;Li3/f;ZZZLjava/lang/String;Lokhttp3/Headers;Lh3/q;Lh3/m;III)V

    return-object v0
.end method

.method public final d(Lh3/l;)Lh3/l;
    .registers 24

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v0, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    iget v3, v0, Lh3/l;->o:I

    invoke-static {v2}, Lm3/a;->b(Landroid/graphics/Bitmap$Config;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_1d

    iget-object v4, v1, Lh3/o;->c:Lm3/n;

    invoke-interface {v4}, Lm3/n;->c()Z

    move-result v4

    if-eqz v4, :cond_18

    goto :goto_1d

    :cond_18
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x1

    :goto_1b
    move-object v8, v2

    goto :goto_1f

    :cond_1d
    :goto_1d
    const/4 v4, 0x0

    goto :goto_1b

    :goto_1f
    iget v2, v0, Lh3/l;->o:I

    invoke-static {v2}, Landroidx/appcompat/view/menu/r;->b(I)Z

    move-result v2

    if-eqz v2, :cond_39

    iget-object v2, v1, Lh3/o;->b:Lm3/r;

    monitor-enter v2

    :try_start_2a
    invoke-virtual {v2}, Lm3/r;->a()V

    iget-boolean v6, v2, Lm3/r;->e:Z
    :try_end_2f
    .catchall {:try_start_2a .. :try_end_2f} :catchall_36

    monitor-exit v2

    if-nez v6, :cond_39

    const/4 v3, 0x4

    const/16 v21, 0x4

    goto :goto_3c

    :catchall_36
    move-exception v0

    :try_start_37
    monitor-exit v2
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_36

    throw v0

    :cond_39
    move/from16 v21, v3

    move v5, v4

    :goto_3c
    if-eqz v5, :cond_68

    iget-object v7, v0, Lh3/l;->a:Landroid/content/Context;

    iget-object v9, v0, Lh3/l;->c:Landroid/graphics/ColorSpace;

    iget-object v10, v0, Lh3/l;->d:Li3/g;

    iget-object v11, v0, Lh3/l;->e:Li3/f;

    iget-boolean v12, v0, Lh3/l;->f:Z

    iget-boolean v13, v0, Lh3/l;->g:Z

    iget-boolean v14, v0, Lh3/l;->h:Z

    iget-object v15, v0, Lh3/l;->i:Ljava/lang/String;

    iget-object v2, v0, Lh3/l;->j:Lokhttp3/Headers;

    iget-object v3, v0, Lh3/l;->k:Lh3/q;

    iget-object v4, v0, Lh3/l;->l:Lh3/m;

    iget v5, v0, Lh3/l;->m:I

    iget v0, v0, Lh3/l;->n:I

    new-instance v6, Lh3/l;

    move/from16 v20, v0

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v5

    invoke-direct/range {v6 .. v21}, Lh3/l;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap$Config;Landroid/graphics/ColorSpace;Li3/g;Li3/f;ZZZLjava/lang/String;Lokhttp3/Headers;Lh3/q;Lh3/m;III)V

    return-object v6

    :cond_68
    return-object v0
.end method
