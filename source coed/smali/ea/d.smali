###### Class ea.d (ea.d)
.class public final Lea/d;
.super Ljava/lang/Object;

# interfaces
.implements Ll7/a;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lfa/f;

    invoke-direct {v0}, Lfa/f;-><init>()V

    iput-object v0, p0, Lea/d;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lea/d;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Exception;)V
    .registers 5

    iget-object v0, p0, Lea/d;->a:Ljava/lang/Object;

    check-cast v0, Lfa/f;

    iget-object v1, v0, Lfa/f;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_7
    iget-boolean v2, v0, Lfa/f;->b:Z

    if-eqz v2, :cond_f

    :goto_b
    monitor-exit v1

    return-void

    :catchall_d
    move-exception p1

    goto :goto_1d

    :cond_f
    const/4 v2, 0x1

    iput-boolean v2, v0, Lfa/f;->b:Z

    iput-object p1, v0, Lfa/f;->d:Ljava/lang/Exception;

    iget-object p1, v0, Lfa/f;->a:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    invoke-virtual {v0}, Lfa/f;->f()V

    goto :goto_b

    :goto_1d
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_d

    throw p1
.end method

.method public b(Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lea/d;->a:Ljava/lang/Object;

    check-cast v0, Lfa/f;

    iget-object v1, v0, Lfa/f;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_7
    iget-boolean v2, v0, Lfa/f;->b:Z

    if-eqz v2, :cond_f

    :goto_b
    monitor-exit v1

    return-void

    :catchall_d
    move-exception p1

    goto :goto_1d

    :cond_f
    const/4 v2, 0x1

    iput-boolean v2, v0, Lfa/f;->b:Z

    iput-object p1, v0, Lfa/f;->c:Ljava/lang/Object;

    iget-object p1, v0, Lfa/f;->a:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    invoke-virtual {v0}, Lfa/f;->f()V

    goto :goto_b

    :goto_1d
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_d

    throw p1
.end method

.method public f(Landroid/graphics/Bitmap;)V
    .registers 10

    const/4 v0, 0x0

    if-nez p1, :cond_4

    goto :goto_3a

    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v3, v1

    const/high16 v4, 0x41100000    # 9.0f

    mul-float v4, v4, v3

    const/high16 v5, 0x41800000    # 16.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    float-to-int v4, v4

    sub-int v5, v4, v2

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    new-instance v6, Landroid/graphics/RectF;

    int-to-float v2, v2

    add-float/2addr v2, v5

    const/4 v7, 0x0

    invoke-direct {v6, v7, v5, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    if-nez v2, :cond_2d

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :cond_2d
    invoke-static {v1, v4, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, p1, v0, v6, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    move-object v0, v1

    :goto_3a
    iget-object p1, p0, Lea/d;->a:Ljava/lang/Object;

    check-cast p1, Ll7/i;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Ll7/i;->i(Landroid/graphics/Bitmap;I)V

    return-void
.end method
