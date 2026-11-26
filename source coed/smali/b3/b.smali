###### Class b3.b (b3.b)
.class public final Lb3/b;
.super Landroid/graphics/drawable/Drawable;

# interfaces
.implements Landroid/graphics/drawable/Animatable;


# instance fields
.field public final a:Landroid/graphics/Movie;

.field public final b:Landroid/graphics/Bitmap$Config;

.field public final c:Li3/f;

.field public final d:Landroid/graphics/Paint;

.field public final e:Ljava/util/ArrayList;

.field public final f:Landroid/graphics/Rect;

.field public final g:Landroid/graphics/Rect;

.field public h:Landroid/graphics/Canvas;

.field public i:Landroid/graphics/Bitmap;

.field public j:F

.field public k:F

.field public l:F

.field public m:F

.field public n:Z

.field public o:J

.field public p:J

.field public q:I

.field public r:Landroid/graphics/Picture;

.field public s:Lk3/a;

.field public t:Z


# direct methods
.method public constructor <init>(Landroid/graphics/Movie;Landroid/graphics/Bitmap$Config;Li3/f;)V
    .registers 4

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput-object p1, p0, Lb3/b;->a:Landroid/graphics/Movie;

    iput-object p2, p0, Lb3/b;->b:Landroid/graphics/Bitmap$Config;

    iput-object p3, p0, Lb3/b;->c:Li3/f;

    new-instance p1, Landroid/graphics/Paint;

    const/4 p3, 0x3

    invoke-direct {p1, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lb3/b;->d:Landroid/graphics/Paint;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lb3/b;->e:Ljava/util/ArrayList;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lb3/b;->f:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lb3/b;->g:Landroid/graphics/Rect;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lb3/b;->j:F

    iput p1, p0, Lb3/b;->k:F

    const/4 p1, -0x1

    iput p1, p0, Lb3/b;->q:I

    sget-object p1, Lk3/a;->a:Lk3/a;

    iput-object p1, p0, Lb3/b;->s:Lk3/a;

    invoke-static {p2}, Lm3/c;->a(Landroid/graphics/Bitmap$Config;)Z

    move-result p1

    if-nez p1, :cond_3a

    return-void

    :cond_3a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Bitmap config must not be hardware."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Landroid/graphics/Canvas;)V
    .registers 8

    iget-object v0, p0, Lb3/b;->d:Landroid/graphics/Paint;

    iget-object v1, p0, Lb3/b;->h:Landroid/graphics/Canvas;

    iget-object v2, p0, Lb3/b;->i:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4d

    if-nez v2, :cond_b

    goto :goto_4d

    :cond_b
    const/4 v3, 0x0

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v3

    :try_start_15
    iget v4, p0, Lb3/b;->j:F

    invoke-virtual {v1, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v4, p0, Lb3/b;->a:Landroid/graphics/Movie;

    const/4 v5, 0x0

    invoke-virtual {v4, v1, v5, v5, v0}, Landroid/graphics/Movie;->draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    iget-object v4, p0, Lb3/b;->r:Landroid/graphics/Picture;

    if-eqz v4, :cond_2a

    invoke-virtual {v4, v1}, Landroid/graphics/Picture;->draw(Landroid/graphics/Canvas;)V
    :try_end_27
    .catchall {:try_start_15 .. :try_end_27} :catchall_28

    goto :goto_2a

    :catchall_28
    move-exception p1

    goto :goto_49

    :cond_2a
    :goto_2a
    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    :try_start_31
    iget v3, p0, Lb3/b;->l:F

    iget v4, p0, Lb3/b;->m:F

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    iget v3, p0, Lb3/b;->k:F

    invoke-virtual {p1, v3, v3}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-virtual {p1, v2, v5, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_40
    .catchall {:try_start_31 .. :try_end_40} :catchall_44

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void

    :catchall_44
    move-exception v0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    throw v0

    :goto_49
    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->restoreToCount(I)V

    throw p1

    :cond_4d
    :goto_4d
    return-void
.end method

.method public final b(Landroid/graphics/Rect;)V
    .registers 12

    iget-object v0, p0, Lb3/b;->f:Landroid/graphics/Rect;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto/16 :goto_86

    :cond_a
    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget-object v2, p0, Lb3/b;->a:Landroid/graphics/Movie;

    invoke-virtual {v2}, Landroid/graphics/Movie;->width()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Movie;->height()I

    move-result v2

    if-lez v3, :cond_86

    if-gtz v2, :cond_24

    goto :goto_86

    :cond_24
    iget-object v4, p0, Lb3/b;->c:Li3/f;

    invoke-static {v3, v2, v0, v1, v4}, La4/c;->g(IIIILi3/f;)D

    move-result-wide v5

    iget-boolean v7, p0, Lb3/b;->t:Z

    if-eqz v7, :cond_2f

    goto :goto_36

    :cond_2f
    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpl-double v9, v5, v7

    if-lez v9, :cond_36

    move-wide v5, v7

    :cond_36
    :goto_36
    double-to-float v5, v5

    iput v5, p0, Lb3/b;->j:F

    int-to-float v3, v3

    mul-float v3, v3, v5

    float-to-int v3, v3

    int-to-float v2, v2

    mul-float v5, v5, v2

    float-to-int v2, v5

    iget-object v5, p0, Lb3/b;->b:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v2, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v6, p0, Lb3/b;->i:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_4e

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :cond_4e
    iput-object v5, p0, Lb3/b;->i:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v6, p0, Lb3/b;->h:Landroid/graphics/Canvas;

    iget-boolean v5, p0, Lb3/b;->t:Z

    if-eqz v5, :cond_65

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lb3/b;->k:F

    const/4 p1, 0x0

    iput p1, p0, Lb3/b;->l:F

    iput p1, p0, Lb3/b;->m:F

    return-void

    :cond_65
    invoke-static {v3, v2, v0, v1, v4}, La4/c;->g(IIIILi3/f;)D

    move-result-wide v4

    double-to-float v4, v4

    iput v4, p0, Lb3/b;->k:F

    iget v5, p1, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    int-to-float v0, v0

    int-to-float v3, v3

    mul-float v3, v3, v4

    sub-float/2addr v0, v3

    const/4 v3, 0x2

    int-to-float v3, v3

    div-float/2addr v0, v3

    add-float/2addr v0, v5

    iput v0, p0, Lb3/b;->l:F

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    int-to-float v0, v1

    int-to-float v1, v2

    mul-float v4, v4, v1

    sub-float/2addr v0, v4

    div-float/2addr v0, v3

    add-float/2addr v0, p1

    iput v0, p0, Lb3/b;->m:F

    :cond_86
    :goto_86
    return-void
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .registers 10

    iget-object v0, p0, Lb3/b;->a:Landroid/graphics/Movie;

    invoke-virtual {v0}, Landroid/graphics/Movie;->duration()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_d

    const/4 v1, 0x0

    const/4 v6, 0x0

    goto :goto_30

    :cond_d
    iget-boolean v4, p0, Lb3/b;->n:Z

    if-eqz v4, :cond_17

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lb3/b;->p:J

    :cond_17
    iget-wide v4, p0, Lb3/b;->p:J

    iget-wide v6, p0, Lb3/b;->o:J

    sub-long/2addr v4, v6

    long-to-int v5, v4

    div-int v4, v5, v1

    iget v6, p0, Lb3/b;->q:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_29

    if-gt v4, v6, :cond_27

    goto :goto_29

    :cond_27
    const/4 v6, 0x0

    goto :goto_2a

    :cond_29
    :goto_29
    const/4 v6, 0x1

    :goto_2a
    if-eqz v6, :cond_30

    mul-int v4, v4, v1

    sub-int v1, v5, v4

    :cond_30
    :goto_30
    invoke-virtual {v0, v1}, Landroid/graphics/Movie;->setTime(I)Z

    iget-boolean v0, p0, Lb3/b;->t:Z

    if-eqz v0, :cond_5e

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    iget-object v4, p0, Lb3/b;->g:Landroid/graphics/Rect;

    invoke-virtual {v4, v3, v3, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {p0, v4}, Lb3/b;->b(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    int-to-float v1, v2

    :try_start_4c
    iget v2, p0, Lb3/b;->j:F

    div-float/2addr v1, v2

    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-virtual {p0, p1}, Lb3/b;->a(Landroid/graphics/Canvas;)V
    :try_end_55
    .catchall {:try_start_4c .. :try_end_55} :catchall_59

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_68

    :catchall_59
    move-exception v1

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    throw v1

    :cond_5e
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p0, v0}, Lb3/b;->b(Landroid/graphics/Rect;)V

    invoke-virtual {p0, p1}, Lb3/b;->a(Landroid/graphics/Canvas;)V

    :goto_68
    iget-boolean p1, p0, Lb3/b;->n:Z

    if-eqz p1, :cond_72

    if-eqz v6, :cond_72

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void

    :cond_72
    invoke-virtual {p0}, Lb3/b;->stop()V

    return-void
.end method

.method public final getIntrinsicHeight()I
    .registers 2

    iget-object v0, p0, Lb3/b;->a:Landroid/graphics/Movie;

    invoke-virtual {v0}, Landroid/graphics/Movie;->height()I

    move-result v0

    return v0
.end method

.method public final getIntrinsicWidth()I
    .registers 2

    iget-object v0, p0, Lb3/b;->a:Landroid/graphics/Movie;

    invoke-virtual {v0}, Landroid/graphics/Movie;->width()I

    move-result v0

    return v0
.end method

.method public final getOpacity()I
    .registers 3

    iget-object v0, p0, Lb3/b;->d:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getAlpha()I

    move-result v0

    const/16 v1, 0xff

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lb3/b;->s:Lk3/a;

    sget-object v1, Lk3/a;->b:Lk3/a;

    if-eq v0, v1, :cond_1c

    sget-object v1, Lk3/a;->a:Lk3/a;

    if-ne v0, v1, :cond_1e

    iget-object v0, p0, Lb3/b;->a:Landroid/graphics/Movie;

    invoke-virtual {v0}, Landroid/graphics/Movie;->isOpaque()Z

    move-result v0

    if-eqz v0, :cond_1e

    :cond_1c
    const/4 v0, -0x1

    return v0

    :cond_1e
    const/4 v0, -0x3

    return v0
.end method

.method public final isRunning()Z
    .registers 2

    iget-boolean v0, p0, Lb3/b;->n:Z

    return v0
.end method

.method public final setAlpha(I)V
    .registers 3

    if-ltz p1, :cond_c

    const/16 v0, 0x100

    if-ge p1, v0, :cond_c

    iget-object v0, p0, Lb3/b;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void

    :cond_c
    const-string v0, "Invalid alpha: "

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, Lb3/b;->d:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public final start()V
    .registers 5

    iget-boolean v0, p0, Lb3/b;->n:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lb3/b;->n:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lb3/b;->o:J

    iget-object v0, p0, Lb3/b;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_15
    if-ge v2, v1, :cond_23

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le2/c;

    invoke-virtual {v3, p0}, Le2/c;->b(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_23
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final stop()V
    .registers 5

    iget-boolean v0, p0, Lb3/b;->n:Z

    if-nez v0, :cond_5

    goto :goto_1c

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lb3/b;->n:Z

    iget-object v1, p0, Lb3/b;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_e
    if-ge v0, v2, :cond_1c

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le2/c;

    invoke-virtual {v3, p0}, Le2/c;->a(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_1c
    :goto_1c
    return-void
.end method
