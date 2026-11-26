###### Class studio.scillarium.ottnavigator.ui.views.LiveProgressView (studio.scillarium.ottnavigator.ui.views.LiveProgressView)
.class public final Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;
.super Landroid/view/View;


# static fields
.field public static final synthetic e:I


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public final b:Landroid/graphics/Paint;

.field public c:F

.field public final d:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    sget-boolean v0, Lvh/m1;->a:Z

    const v0, 0x7f04027c

    invoke-static {v0, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v0, 0x7f

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->a:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    const v0, 0x7f040086

    invoke-static {v0, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/16 p1, 0x3f

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->b:Landroid/graphics/Paint;

    const/high16 p1, 0x42200000    # 40.0f

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->c:F

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->d:F

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Number;)V
    .registers 3

    const/high16 v0, 0x42c80000    # 100.0f

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->c:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_16

    return-void

    :cond_16
    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->c:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b(Lng/h;J)V
    .registers 8

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    sub-long/2addr v0, p2

    const/16 p2, 0x3e8

    int-to-long p2, p2

    div-long/2addr v0, p2

    long-to-int p2, v0

    invoke-virtual {p1}, Lng/h;->x()Z

    move-result p3

    if-eqz p3, :cond_17

    const/4 p1, 0x0

    goto :goto_24

    :cond_17
    int-to-long p2, p2

    iget v0, p1, Lng/h;->c:I

    int-to-long v0, v0

    sub-long/2addr p2, v0

    long-to-float p2, p2

    invoke-virtual {p1}, Lng/h;->q()I

    move-result p1

    int-to-float p1, p1

    div-float p1, p2, p1

    :goto_24
    const/16 p2, 0x64

    int-to-float p2, p2

    mul-float p2, p2, p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p0, p1}, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->a(Ljava/lang/Number;)V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x2

    int-to-float v3, v3

    iget v5, v0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->d:F

    mul-float v3, v3, v5

    sub-float v3, v1, v3

    iget v4, v0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->c:F

    mul-float v3, v3, v4

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    add-float v7, v5, v3

    sub-float v8, v2, v5

    iget-object v9, v0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->a:Landroid/graphics/Paint;

    move v6, v5

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget v12, v0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->d:F

    add-float v11, v12, v3

    sub-float v13, v1, v12

    sub-float v14, v2, v12

    iget-object v15, v0, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->b:Landroid/graphics/Paint;

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method
