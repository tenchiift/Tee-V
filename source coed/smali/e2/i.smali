###### Class e2.i (e2.i)
.class public final Le2/i;
.super Le2/h;


# static fields
.field public static final j:Landroid/graphics/PorterDuff$Mode;


# instance fields
.field public b:Le2/i$g;

.field public c:Landroid/graphics/PorterDuffColorFilter;

.field public d:Landroid/graphics/ColorFilter;

.field public e:Z

.field public f:Z

.field public final g:[F

.field public final h:Landroid/graphics/Matrix;

.field public final i:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    sput-object v0, Le2/i;->j:Landroid/graphics/PorterDuff$Mode;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Le2/i;->f:Z

    const/16 v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Le2/i;->g:[F

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Le2/i;->h:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Le2/i;->i:Landroid/graphics/Rect;

    new-instance v0, Le2/i$g;

    invoke-direct {v0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    const/4 v1, 0x0

    iput-object v1, v0, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    sget-object v1, Le2/i;->j:Landroid/graphics/PorterDuff$Mode;

    iput-object v1, v0, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    new-instance v1, Le2/i$f;

    invoke-direct {v1}, Le2/i$f;-><init>()V

    iput-object v1, v0, Le2/i$g;->b:Le2/i$f;

    iput-object v0, p0, Le2/i;->b:Le2/i$g;

    return-void
.end method

.method public constructor <init>(Le2/i$g;)V
    .registers 3

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Le2/i;->f:Z

    const/16 v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Le2/i;->g:[F

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Le2/i;->h:Landroid/graphics/Matrix;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Le2/i;->i:Landroid/graphics/Rect;

    iput-object p1, p0, Le2/i;->b:Le2/i$g;

    iget-object v0, p1, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    iget-object p1, p1, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, v0, p1}, Le2/i;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object p1

    iput-object p1, p0, Le2/i;->c:Landroid/graphics/PorterDuffColorFilter;

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;
    .registers 5

    if-eqz p1, :cond_14

    if-nez p2, :cond_5

    goto :goto_14

    :cond_5
    invoke-virtual {p0}, Le2/h;->getState()[I

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    invoke-direct {v0, p1, p2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    return-object v0

    :cond_14
    :goto_14
    const/4 p1, 0x0

    return-object p1
.end method

.method public final canApplyTheme()Z
    .registers 2

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->canApplyTheme()Z

    :cond_7
    const/4 v0, 0x0

    return v0
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v2, :cond_c

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_c
    iget-object v2, v0, Le2/i;->i:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->copyBounds(Landroid/graphics/Rect;)V

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-lez v3, :cond_172

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-gtz v3, :cond_1f

    goto/16 :goto_172

    :cond_1f
    iget-object v3, v0, Le2/i;->d:Landroid/graphics/ColorFilter;

    if-nez v3, :cond_25

    iget-object v3, v0, Le2/i;->c:Landroid/graphics/PorterDuffColorFilter;

    :cond_25
    iget-object v4, v0, Le2/i;->h:Landroid/graphics/Matrix;

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->getMatrix(Landroid/graphics/Matrix;)V

    iget-object v5, v0, Le2/i;->g:[F

    invoke-virtual {v4, v5}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v4, 0x0

    aget v6, v5, v4

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const/4 v7, 0x4

    aget v7, v5, v7

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/4 v8, 0x1

    aget v9, v5, v8

    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/4 v10, 0x3

    aget v5, v5, v10

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    cmpl-float v9, v9, v11

    if-nez v9, :cond_56

    cmpl-float v5, v5, v11

    if-eqz v5, :cond_5a

    :cond_56
    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    :cond_5a
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v6

    float-to-int v5, v5

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v7

    float-to-int v6, v6

    const/16 v7, 0x800

    invoke-static {v7, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    if-lez v5, :cond_172

    if-gtz v6, :cond_7a

    goto/16 :goto_172

    :cond_7a
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v7

    iget v9, v2, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    iget v12, v2, Landroid/graphics/Rect;->top:I

    int-to-float v12, v12

    invoke-virtual {v1, v9, v12}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v0}, Le2/i;->isAutoMirrored()Z

    move-result v9

    if-eqz v9, :cond_a0

    invoke-static {v0}, Lm0/a;->b(Landroid/graphics/drawable/Drawable;)I

    move-result v9

    if-ne v9, v8, :cond_a0

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v1, v9, v11}, Landroid/graphics/Canvas;->translate(FF)V

    const/high16 v9, -0x40800000    # -1.0f

    invoke-virtual {v1, v9, v10}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_a0
    invoke-virtual {v2, v4, v4}, Landroid/graphics/Rect;->offsetTo(II)V

    iget-object v9, v0, Le2/i;->b:Le2/i$g;

    iget-object v10, v9, Le2/i$g;->f:Landroid/graphics/Bitmap;

    if-eqz v10, :cond_b8

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    if-ne v5, v10, :cond_b8

    iget-object v10, v9, Le2/i$g;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    if-ne v6, v10, :cond_b8

    goto :goto_c2

    :cond_b8
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    iput-object v10, v9, Le2/i$g;->f:Landroid/graphics/Bitmap;

    iput-boolean v8, v9, Le2/i$g;->k:Z

    :goto_c2
    iget-boolean v9, v0, Le2/i;->f:Z

    if-nez v9, :cond_e2

    iget-object v9, v0, Le2/i;->b:Le2/i$g;

    iget-object v10, v9, Le2/i$g;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    new-instance v15, Landroid/graphics/Canvas;

    iget-object v4, v9, Le2/i$g;->f:Landroid/graphics/Bitmap;

    invoke-direct {v15, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v12, v9, Le2/i$g;->b:Le2/i$f;

    iget-object v13, v12, Le2/i$f;->g:Le2/i$c;

    sget-object v14, Le2/i$f;->p:Landroid/graphics/Matrix;

    move/from16 v16, v5

    move/from16 v17, v6

    invoke-virtual/range {v12 .. v17}, Le2/i$f;->a(Le2/i$c;Landroid/graphics/Matrix;Landroid/graphics/Canvas;II)V

    goto :goto_138

    :cond_e2
    move/from16 v16, v5

    move/from16 v17, v6

    iget-object v5, v0, Le2/i;->b:Le2/i$g;

    iget-boolean v6, v5, Le2/i$g;->k:Z

    if-nez v6, :cond_109

    iget-object v6, v5, Le2/i$g;->g:Landroid/content/res/ColorStateList;

    iget-object v9, v5, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    if-ne v6, v9, :cond_109

    iget-object v6, v5, Le2/i$g;->h:Landroid/graphics/PorterDuff$Mode;

    iget-object v9, v5, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    if-ne v6, v9, :cond_109

    iget-boolean v6, v5, Le2/i$g;->j:Z

    iget-boolean v9, v5, Le2/i$g;->e:Z

    if-ne v6, v9, :cond_109

    iget v6, v5, Le2/i$g;->i:I

    iget-object v5, v5, Le2/i$g;->b:Le2/i$f;

    invoke-virtual {v5}, Le2/i$f;->getRootAlpha()I

    move-result v5

    if-ne v6, v5, :cond_109

    goto :goto_138

    :cond_109
    iget-object v5, v0, Le2/i;->b:Le2/i$g;

    iget-object v6, v5, Le2/i$g;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v6, v4}, Landroid/graphics/Bitmap;->eraseColor(I)V

    new-instance v15, Landroid/graphics/Canvas;

    iget-object v6, v5, Le2/i$g;->f:Landroid/graphics/Bitmap;

    invoke-direct {v15, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v12, v5, Le2/i$g;->b:Le2/i$f;

    iget-object v13, v12, Le2/i$f;->g:Le2/i$c;

    sget-object v14, Le2/i$f;->p:Landroid/graphics/Matrix;

    invoke-virtual/range {v12 .. v17}, Le2/i$f;->a(Le2/i$c;Landroid/graphics/Matrix;Landroid/graphics/Canvas;II)V

    iget-object v5, v0, Le2/i;->b:Le2/i$g;

    iget-object v6, v5, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    iput-object v6, v5, Le2/i$g;->g:Landroid/content/res/ColorStateList;

    iget-object v6, v5, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    iput-object v6, v5, Le2/i$g;->h:Landroid/graphics/PorterDuff$Mode;

    iget-object v6, v5, Le2/i$g;->b:Le2/i$f;

    invoke-virtual {v6}, Le2/i$f;->getRootAlpha()I

    move-result v6

    iput v6, v5, Le2/i$g;->i:I

    iget-boolean v6, v5, Le2/i$g;->e:Z

    iput-boolean v6, v5, Le2/i$g;->j:Z

    iput-boolean v4, v5, Le2/i$g;->k:Z

    :goto_138
    iget-object v4, v0, Le2/i;->b:Le2/i$g;

    iget-object v5, v4, Le2/i$g;->b:Le2/i$f;

    invoke-virtual {v5}, Le2/i$f;->getRootAlpha()I

    move-result v5

    const/16 v6, 0xff

    const/4 v9, 0x0

    if-ge v5, v6, :cond_146

    goto :goto_14a

    :cond_146
    if-nez v3, :cond_14a

    move-object v3, v9

    goto :goto_16a

    :cond_14a
    :goto_14a
    iget-object v5, v4, Le2/i$g;->l:Landroid/graphics/Paint;

    if-nez v5, :cond_158

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    iput-object v5, v4, Le2/i$g;->l:Landroid/graphics/Paint;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    :cond_158
    iget-object v5, v4, Le2/i$g;->l:Landroid/graphics/Paint;

    iget-object v6, v4, Le2/i$g;->b:Le2/i$f;

    invoke-virtual {v6}, Le2/i$f;->getRootAlpha()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v5, v4, Le2/i$g;->l:Landroid/graphics/Paint;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v3, v4, Le2/i$g;->l:Landroid/graphics/Paint;

    :goto_16a
    iget-object v4, v4, Le2/i$g;->f:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v4, v9, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    invoke-virtual {v1, v7}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_172
    :goto_172
    return-void
.end method

.method public final getAlpha()I
    .registers 2

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v0, v0, Le2/i$g;->b:Le2/i$f;

    invoke-virtual {v0}, Le2/i$f;->getRootAlpha()I

    move-result v0

    return v0
.end method

.method public final getChangingConfigurations()I
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getChangingConfigurations()I

    move-result v0

    return v0

    :cond_9
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->getChangingConfigurations()I

    move-result v0

    iget-object v1, p0, Le2/i;->b:Le2/i$g;

    invoke-virtual {v1}, Le2/i$g;->getChangingConfigurations()I

    move-result v1

    or-int/2addr v0, v1

    return v0
.end method

.method public final getColorFilter()Landroid/graphics/ColorFilter;
    .registers 2

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v0

    return-object v0

    :cond_9
    iget-object v0, p0, Le2/i;->d:Landroid/graphics/ColorFilter;

    return-object v0
.end method

.method public final getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_16

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_16

    new-instance v0, Le2/i$h;

    iget-object v1, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    invoke-direct {v0, v1}, Le2/i$h;-><init>(Landroid/graphics/drawable/Drawable$ConstantState;)V

    return-object v0

    :cond_16
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    invoke-virtual {p0}, Le2/i;->getChangingConfigurations()I

    move-result v1

    iput v1, v0, Le2/i$g;->a:I

    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    return-object v0
.end method

.method public final getIntrinsicHeight()I
    .registers 2

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v0, v0, Le2/i$g;->b:Le2/i$f;

    iget v0, v0, Le2/i$f;->i:F

    float-to-int v0, v0

    return v0
.end method

.method public final getIntrinsicWidth()I
    .registers 2

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v0, v0, Le2/i$g;->b:Le2/i$f;

    iget v0, v0, Le2/i$f;->h:F

    float-to-int v0, v0

    return v0
.end method

.method public final getOpacity()I
    .registers 2

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, -0x3

    return v0
.end method

.method public final inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/drawable/Drawable;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)V

    return-void

    :cond_8
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Le2/i;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    return-void
.end method

.method public final inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    iget-object v0, v1, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_12

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/graphics/drawable/Drawable;->inflate(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)V

    return-void

    :cond_12
    iget-object v6, v1, Le2/i;->b:Le2/i$g;

    new-instance v0, Le2/i$f;

    invoke-direct {v0}, Le2/i$f;-><init>()V

    iput-object v0, v6, Le2/i$g;->b:Le2/i$f;

    sget-object v0, Le2/a;->a:[I

    invoke-static {v2, v5, v4, v0}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v7

    iget-object v8, v1, Le2/i;->b:Le2/i$g;

    iget-object v9, v8, Le2/i$g;->b:Le2/i$f;

    const-string v0, "tintMode"

    invoke-static {v3, v0}, Lk0/j;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v0

    const/4 v10, -0x1

    const/4 v11, 0x6

    if-nez v0, :cond_31

    const/4 v0, -0x1

    goto :goto_35

    :cond_31
    invoke-virtual {v7, v11, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    :goto_35
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    const/16 v13, 0x9

    const/4 v14, 0x3

    const/4 v15, 0x5

    if-eq v0, v14, :cond_51

    if-eq v0, v15, :cond_53

    if-eq v0, v13, :cond_4e

    packed-switch v0, :pswitch_data_474

    goto :goto_53

    :pswitch_45
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    goto :goto_53

    :pswitch_48
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SCREEN:Landroid/graphics/PorterDuff$Mode;

    goto :goto_53

    :pswitch_4b
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->MULTIPLY:Landroid/graphics/PorterDuff$Mode;

    goto :goto_53

    :cond_4e
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    goto :goto_53

    :cond_51
    sget-object v12, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    :cond_53
    :goto_53
    iput-object v12, v8, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    const-string v0, "tint"

    const-string v12, "http://schemas.android.com/apk/res/android"

    invoke-interface {v3, v12, v0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v16, 0x0

    const/4 v11, 0x2

    const/4 v13, 0x0

    const/4 v10, 0x1

    if-eqz v0, :cond_7e

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v7, v10, v0}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    iget v14, v0, Landroid/util/TypedValue;->type:I

    if-eq v14, v11, :cond_9d

    const/16 v11, 0x1c

    if-lt v14, v11, :cond_81

    const/16 v11, 0x1f

    if-gt v14, v11, :cond_81

    iget v0, v0, Landroid/util/TypedValue;->data:I

    invoke-static {v0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v16

    :cond_7e
    :goto_7e
    move-object/from16 v0, v16

    goto :goto_b1

    :cond_81
    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v7, v10, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v11

    sget-object v14, Lk0/c;->a:Ljava/lang/ThreadLocal;

    :try_start_8b
    invoke-virtual {v0, v11}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v11

    invoke-static {v0, v11, v5}, Lk0/c;->a(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v16
    :try_end_93
    .catch Ljava/lang/Exception; {:try_start_8b .. :try_end_93} :catch_94

    goto :goto_7e

    :catch_94
    move-exception v0

    const-string v11, "CSLCompat"

    const-string v14, "Failed to inflate ColorStateList."

    invoke-static {v11, v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_7e

    :cond_9d
    new-instance v2, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to resolve attribute at index 1: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v2

    :goto_b1
    if-eqz v0, :cond_b5

    iput-object v0, v8, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    :cond_b5
    iget-boolean v0, v8, Le2/i$g;->e:Z

    const-string v11, "autoMirrored"

    invoke-interface {v3, v12, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_c3

    invoke-virtual {v7, v15, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    :cond_c3
    iput-boolean v0, v8, Le2/i$g;->e:Z

    iget v0, v9, Le2/i$f;->j:F

    const-string v8, "viewportWidth"

    invoke-interface {v3, v12, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x7

    if-eqz v8, :cond_d4

    invoke-virtual {v7, v11, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    :cond_d4
    iput v0, v9, Le2/i$f;->j:F

    iget v0, v9, Le2/i$f;->k:F

    const-string v8, "viewportHeight"

    invoke-interface {v3, v12, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v14, 0x8

    if-eqz v8, :cond_e6

    invoke-virtual {v7, v14, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    :cond_e6
    iput v0, v9, Le2/i$f;->k:F

    iget v8, v9, Le2/i$f;->j:F

    const/16 v16, 0x0

    cmpg-float v8, v8, v16

    if-lez v8, :cond_458

    cmpg-float v0, v0, v16

    if-lez v0, :cond_43d

    iget v0, v9, Le2/i$f;->h:F

    const/4 v8, 0x3

    invoke-virtual {v7, v8, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    iput v0, v9, Le2/i$f;->h:F

    iget v0, v9, Le2/i$f;->i:F

    const/4 v8, 0x2

    invoke-virtual {v7, v8, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    iput v0, v9, Le2/i$f;->i:F

    iget v8, v9, Le2/i$f;->h:F

    cmpg-float v8, v8, v16

    if-lez v8, :cond_422

    cmpg-float v0, v0, v16

    if-lez v0, :cond_407

    invoke-virtual {v9}, Le2/i$f;->getAlpha()F

    move-result v0

    const-string v8, "alpha"

    invoke-interface {v3, v12, v8}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v15, 0x4

    if-eqz v8, :cond_121

    invoke-virtual {v7, v15, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    :cond_121
    invoke-virtual {v9, v0}, Le2/i$f;->setAlpha(F)V

    invoke-virtual {v7, v13}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_131

    iput-object v0, v9, Le2/i$f;->m:Ljava/lang/String;

    iget-object v8, v9, Le2/i$f;->o:Lv/a;

    invoke-virtual {v8, v0, v9}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_131
    invoke-virtual {v7}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {v1}, Le2/i;->getChangingConfigurations()I

    move-result v0

    iput v0, v6, Le2/i$g;->a:I

    iput-boolean v10, v6, Le2/i$g;->k:Z

    iget-object v0, v1, Le2/i;->b:Le2/i$g;

    iget-object v7, v0, Le2/i$g;->b:Le2/i$f;

    new-instance v8, Ljava/util/ArrayDeque;

    invoke-direct {v8}, Ljava/util/ArrayDeque;-><init>()V

    iget-object v9, v7, Le2/i$f;->g:Le2/i$c;

    iget-object v7, v7, Le2/i$f;->o:Lv/a;

    invoke-virtual {v8, v9}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v9

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v18

    add-int/lit8 v11, v18, 0x1

    const/16 v18, 0x1

    :goto_158
    if-eq v9, v10, :cond_3f2

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v15

    if-ge v15, v11, :cond_163

    const/4 v15, 0x3

    if-eq v9, v15, :cond_3f2

    :cond_163
    const-string v15, "group"

    const/4 v14, 0x2

    if-ne v9, v14, :cond_3ce

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->peek()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Le2/i$c;

    const-string v10, "path"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v13, "fillType"

    move/from16 v20, v10

    const-string v10, "pathData"

    if-eqz v20, :cond_2c2

    new-instance v9, Le2/i$b;

    invoke-direct {v9}, Le2/i$b;-><init>()V

    sget-object v15, Le2/a;->c:[I

    invoke-static {v2, v5, v4, v15}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v15

    invoke-interface {v3, v12, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_29f

    move/from16 v20, v11

    const/4 v10, 0x0

    invoke-virtual {v15, v10}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_19c

    iput-object v11, v9, Le2/i$e;->b:Ljava/lang/String;

    :cond_19c
    const/4 v10, 0x2

    invoke-virtual {v15, v10}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1a9

    invoke-static {v11}, Ll0/d;->c(Ljava/lang/String;)[Ll0/d$a;

    move-result-object v10

    iput-object v10, v9, Le2/i$e;->a:[Ll0/d$a;

    :cond_1a9
    const-string v10, "fillColor"

    const/4 v11, 0x1

    invoke-static {v15, v3, v5, v10, v11}, Lk0/j;->b(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)Lk0/d;

    move-result-object v10

    iput-object v10, v9, Le2/i$b;->f:Lk0/d;

    iget v10, v9, Le2/i$b;->h:F

    const-string v11, "fillAlpha"

    invoke-interface {v3, v12, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1c2

    const/16 v11, 0xc

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v10

    :cond_1c2
    iput v10, v9, Le2/i$b;->h:F

    const-string v10, "strokeLineCap"

    invoke-interface {v3, v12, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_1d6

    const/4 v10, -0x1

    const/16 v11, 0x8

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v18

    move/from16 v10, v18

    goto :goto_1d7

    :cond_1d6
    const/4 v10, -0x1

    :goto_1d7
    iget-object v11, v9, Le2/i$b;->l:Landroid/graphics/Paint$Cap;

    if-eqz v10, :cond_1ec

    move-object/from16 v18, v11

    const/4 v11, 0x1

    if-eq v10, v11, :cond_1e9

    const/4 v11, 0x2

    if-eq v10, v11, :cond_1e6

    move-object/from16 v11, v18

    goto :goto_1ee

    :cond_1e6
    sget-object v11, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    goto :goto_1ee

    :cond_1e9
    sget-object v11, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    goto :goto_1ee

    :cond_1ec
    sget-object v11, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    :goto_1ee
    iput-object v11, v9, Le2/i$b;->l:Landroid/graphics/Paint$Cap;

    const-string v10, "strokeLineJoin"

    invoke-interface {v3, v12, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_202

    const/16 v10, 0x9

    const/4 v11, -0x1

    invoke-virtual {v15, v10, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v17

    move/from16 v10, v17

    goto :goto_204

    :cond_202
    const/4 v11, -0x1

    const/4 v10, -0x1

    :goto_204
    iget-object v11, v9, Le2/i$b;->m:Landroid/graphics/Paint$Join;

    if-eqz v10, :cond_219

    move-object/from16 v18, v11

    const/4 v11, 0x1

    if-eq v10, v11, :cond_216

    const/4 v11, 0x2

    if-eq v10, v11, :cond_213

    move-object/from16 v11, v18

    goto :goto_21b

    :cond_213
    sget-object v11, Landroid/graphics/Paint$Join;->BEVEL:Landroid/graphics/Paint$Join;

    goto :goto_21b

    :cond_216
    sget-object v11, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    goto :goto_21b

    :cond_219
    sget-object v11, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    :goto_21b
    iput-object v11, v9, Le2/i$b;->m:Landroid/graphics/Paint$Join;

    iget v10, v9, Le2/i$b;->n:F

    const-string v11, "strokeMiterLimit"

    invoke-interface {v3, v12, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_22d

    const/16 v11, 0xa

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v10

    :cond_22d
    iput v10, v9, Le2/i$b;->n:F

    const-string v10, "strokeColor"

    const/4 v11, 0x3

    invoke-static {v15, v3, v5, v10, v11}, Lk0/j;->b(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources$Theme;Ljava/lang/String;I)Lk0/d;

    move-result-object v10

    iput-object v10, v9, Le2/i$b;->d:Lk0/d;

    iget v10, v9, Le2/i$b;->g:F

    const-string v11, "strokeAlpha"

    invoke-interface {v3, v12, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_248

    const/16 v11, 0xb

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v10

    :cond_248
    iput v10, v9, Le2/i$b;->g:F

    iget v10, v9, Le2/i$b;->e:F

    const-string v11, "strokeWidth"

    invoke-interface {v3, v12, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_259

    const/4 v11, 0x4

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v10

    :cond_259
    iput v10, v9, Le2/i$b;->e:F

    iget v10, v9, Le2/i$b;->j:F

    const-string v11, "trimPathEnd"

    invoke-interface {v3, v12, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_26a

    const/4 v11, 0x6

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v10

    :cond_26a
    iput v10, v9, Le2/i$b;->j:F

    iget v10, v9, Le2/i$b;->k:F

    const-string v11, "trimPathOffset"

    invoke-interface {v3, v12, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_27b

    const/4 v11, 0x7

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v10

    :cond_27b
    iput v10, v9, Le2/i$b;->k:F

    iget v10, v9, Le2/i$b;->i:F

    const-string v11, "trimPathStart"

    invoke-interface {v3, v12, v11}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_28c

    const/4 v11, 0x5

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v10

    :cond_28c
    iput v10, v9, Le2/i$b;->i:F

    iget v10, v9, Le2/i$e;->c:I

    invoke-interface {v3, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_29c

    const/16 v11, 0xd

    invoke-virtual {v15, v11, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v10

    :cond_29c
    iput v10, v9, Le2/i$e;->c:I

    goto :goto_2a1

    :cond_29f
    move/from16 v20, v11

    :goto_2a1
    invoke-virtual {v15}, Landroid/content/res/TypedArray;->recycle()V

    iget-object v10, v14, Le2/i$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9}, Le2/i$e;->getPathName()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_2b6

    invoke-virtual {v9}, Le2/i$e;->getPathName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10, v9}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2b6
    iget v9, v0, Le2/i$g;->a:I

    iput v9, v0, Le2/i$g;->a:I

    const/4 v11, 0x0

    const/4 v15, 0x1

    const/16 v17, 0x9

    const/16 v18, 0x0

    goto/16 :goto_3ca

    :cond_2c2
    move/from16 v20, v11

    const/16 v17, 0x9

    const-string v11, "clip-path"

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_322

    new-instance v9, Le2/i$a;

    invoke-direct {v9}, Le2/i$e;-><init>()V

    invoke-interface {v3, v12, v10}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_308

    sget-object v10, Le2/a;->d:[I

    invoke-static {v2, v5, v4, v10}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v10

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_2e8

    iput-object v15, v9, Le2/i$e;->b:Ljava/lang/String;

    :cond_2e8
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_2f5

    invoke-static {v15}, Ll0/d;->c(Ljava/lang/String;)[Ll0/d$a;

    move-result-object v11

    iput-object v11, v9, Le2/i$e;->a:[Ll0/d$a;

    :cond_2f5
    invoke-static {v3, v13}, Lk0/j;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_2fd

    const/4 v15, 0x0

    goto :goto_303

    :cond_2fd
    const/4 v11, 0x2

    const/4 v13, 0x0

    invoke-virtual {v10, v11, v13}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v15

    :goto_303
    iput v15, v9, Le2/i$e;->c:I

    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    :cond_308
    iget-object v10, v14, Le2/i$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9}, Le2/i$e;->getPathName()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_31a

    invoke-virtual {v9}, Le2/i$e;->getPathName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10, v9}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_31a
    iget v9, v0, Le2/i$g;->a:I

    iput v9, v0, Le2/i$g;->a:I

    :cond_31e
    const/4 v11, 0x0

    const/4 v15, 0x1

    goto/16 :goto_3ca

    :cond_322
    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_31e

    new-instance v9, Le2/i$c;

    invoke-direct {v9}, Le2/i$c;-><init>()V

    sget-object v10, Le2/a;->b:[I

    invoke-static {v2, v5, v4, v10}, Lk0/j;->e(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v10

    iget v11, v9, Le2/i$c;->c:F

    const-string v13, "rotation"

    invoke-static {v3, v13}, Lk0/j;->d(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_33f

    const/4 v13, 0x5

    goto :goto_344

    :cond_33f
    const/4 v13, 0x5

    invoke-virtual {v10, v13, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    :goto_344
    iput v11, v9, Le2/i$c;->c:F

    iget v11, v9, Le2/i$c;->d:F

    const/4 v15, 0x1

    invoke-virtual {v10, v15, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    iput v11, v9, Le2/i$c;->d:F

    iget v11, v9, Le2/i$c;->e:F

    const/4 v13, 0x2

    invoke-virtual {v10, v13, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    iput v11, v9, Le2/i$c;->e:F

    iget v11, v9, Le2/i$c;->f:F

    const-string v13, "scaleX"

    invoke-interface {v3, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_367

    const/4 v13, 0x3

    invoke-virtual {v10, v13, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    :cond_367
    iput v11, v9, Le2/i$c;->f:F

    iget v11, v9, Le2/i$c;->g:F

    const-string v13, "scaleY"

    invoke-interface {v3, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_379

    const/4 v13, 0x4

    invoke-virtual {v10, v13, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    goto :goto_37a

    :cond_379
    const/4 v13, 0x4

    :goto_37a
    iput v11, v9, Le2/i$c;->g:F

    iget v11, v9, Le2/i$c;->h:F

    const-string v13, "translateX"

    invoke-interface {v3, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_38c

    const/4 v13, 0x6

    invoke-virtual {v10, v13, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    goto :goto_38d

    :cond_38c
    const/4 v13, 0x6

    :goto_38d
    iput v11, v9, Le2/i$c;->h:F

    iget v11, v9, Le2/i$c;->i:F

    const-string v13, "translateY"

    invoke-interface {v3, v12, v13}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_39f

    const/4 v13, 0x7

    invoke-virtual {v10, v13, v11}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    goto :goto_3a0

    :cond_39f
    const/4 v13, 0x7

    :goto_3a0
    iput v11, v9, Le2/i$c;->i:F

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_3ab

    iput-object v13, v9, Le2/i$c;->k:Ljava/lang/String;

    :cond_3ab
    invoke-virtual {v9}, Le2/i$c;->c()V

    invoke-virtual {v10}, Landroid/content/res/TypedArray;->recycle()V

    iget-object v10, v14, Le2/i$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8, v9}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    invoke-virtual {v9}, Le2/i$c;->getGroupName()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_3c6

    invoke-virtual {v9}, Le2/i$c;->getGroupName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10, v9}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3c6
    iget v9, v0, Le2/i$g;->a:I

    iput v9, v0, Le2/i$g;->a:I

    :goto_3ca
    const/4 v13, 0x3

    const/16 v19, 0x1

    goto :goto_3e5

    :cond_3ce
    move/from16 v20, v11

    const/4 v11, 0x0

    const/4 v13, 0x3

    const/16 v17, 0x9

    const/16 v19, 0x1

    if-ne v9, v13, :cond_3e5

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v15, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3e5

    invoke-virtual {v8}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    :cond_3e5
    :goto_3e5
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v9

    move/from16 v11, v20

    const/4 v10, 0x1

    const/4 v13, 0x0

    const/16 v14, 0x8

    const/4 v15, 0x4

    goto/16 :goto_158

    :cond_3f2
    if-nez v18, :cond_3ff

    iget-object v0, v6, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    iget-object v2, v6, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v0, v2}, Le2/i;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v0

    iput-object v0, v1, Le2/i;->c:Landroid/graphics/PorterDuffColorFilter;

    return-void

    :cond_3ff
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "no path defined"

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_407
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "<vector> tag requires height > 0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_422
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "<vector> tag requires width > 0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_43d
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "<vector> tag requires viewportHeight > 0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_458
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "<vector> tag requires viewportWidth > 0"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_474
    .packed-switch 0xe
        :pswitch_4b
        :pswitch_48
        :pswitch_45
    .end packed-switch
.end method

.method public final invalidateSelf()V
    .registers 2

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void

    :cond_8
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    return-void
.end method

.method public final isAutoMirrored()Z
    .registers 2

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isAutoMirrored()Z

    move-result v0

    return v0

    :cond_9
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-boolean v0, v0, Le2/i$g;->e:Z

    return v0
.end method

.method public final isStateful()Z
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    return v0

    :cond_9
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    if-eqz v0, :cond_3a

    iget-object v0, v0, Le2/i$g;->b:Le2/i$f;

    iget-object v1, v0, Le2/i$f;->n:Ljava/lang/Boolean;

    if-nez v1, :cond_25

    iget-object v1, v0, Le2/i$f;->g:Le2/i$c;

    invoke-virtual {v1}, Le2/i$c;->a()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Le2/i$f;->n:Ljava/lang/Boolean;

    :cond_25
    iget-object v0, v0, Le2/i$f;->n:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_3c

    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v0, v0, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Landroid/content/res/ColorStateList;->isStateful()Z

    move-result v0

    if-eqz v0, :cond_3a

    goto :goto_3c

    :cond_3a
    const/4 v0, 0x0

    return v0

    :cond_3c
    :goto_3c
    const/4 v0, 0x1

    return v0
.end method

.method public final mutate()Landroid/graphics/drawable/Drawable;
    .registers 6

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    return-object p0

    :cond_8
    iget-boolean v0, p0, Le2/i;->e:Z

    if-nez v0, :cond_64

    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-ne v0, p0, :cond_64

    new-instance v0, Le2/i$g;

    iget-object v1, p0, Le2/i;->b:Le2/i$g;

    invoke-direct {v0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    const/4 v2, 0x0

    iput-object v2, v0, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    sget-object v2, Le2/i;->j:Landroid/graphics/PorterDuff$Mode;

    iput-object v2, v0, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    if-eqz v1, :cond_5f

    iget v2, v1, Le2/i$g;->a:I

    iput v2, v0, Le2/i$g;->a:I

    new-instance v2, Le2/i$f;

    iget-object v3, v1, Le2/i$g;->b:Le2/i$f;

    invoke-direct {v2, v3}, Le2/i$f;-><init>(Le2/i$f;)V

    iput-object v2, v0, Le2/i$g;->b:Le2/i$f;

    iget-object v3, v1, Le2/i$g;->b:Le2/i$f;

    iget-object v3, v3, Le2/i$f;->e:Landroid/graphics/Paint;

    if-eqz v3, :cond_40

    new-instance v3, Landroid/graphics/Paint;

    iget-object v4, v1, Le2/i$g;->b:Le2/i$f;

    iget-object v4, v4, Le2/i$f;->e:Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v3, v2, Le2/i$f;->e:Landroid/graphics/Paint;

    :cond_40
    iget-object v2, v1, Le2/i$g;->b:Le2/i$f;

    iget-object v2, v2, Le2/i$f;->d:Landroid/graphics/Paint;

    if-eqz v2, :cond_53

    iget-object v2, v0, Le2/i$g;->b:Le2/i$f;

    new-instance v3, Landroid/graphics/Paint;

    iget-object v4, v1, Le2/i$g;->b:Le2/i$f;

    iget-object v4, v4, Le2/i$f;->d:Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v3, v2, Le2/i$f;->d:Landroid/graphics/Paint;

    :cond_53
    iget-object v2, v1, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    iput-object v2, v0, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    iget-object v2, v1, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    iput-object v2, v0, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    iget-boolean v1, v1, Le2/i$g;->e:Z

    iput-boolean v1, v0, Le2/i$g;->e:Z

    :cond_5f
    iput-object v0, p0, Le2/i;->b:Le2/i$g;

    const/4 v0, 0x1

    iput-boolean v0, p0, Le2/i;->e:Z

    :cond_64
    return-object p0
.end method

.method public final onBoundsChange(Landroid/graphics/Rect;)V
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_7
    return-void
.end method

.method public final onStateChange([I)Z
    .registers 7

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    move-result p1

    return p1

    :cond_9
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v1, v0, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    const/4 v2, 0x1

    if-eqz v1, :cond_1f

    iget-object v3, v0, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    if-eqz v3, :cond_1f

    invoke-virtual {p0, v1, v3}, Le2/i;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v1

    iput-object v1, p0, Le2/i;->c:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Le2/i;->invalidateSelf()V

    const/4 v1, 0x1

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    :goto_20
    iget-object v3, v0, Le2/i$g;->b:Le2/i$f;

    iget-object v4, v3, Le2/i$f;->n:Ljava/lang/Boolean;

    if-nez v4, :cond_32

    iget-object v4, v3, Le2/i$f;->g:Le2/i$c;

    invoke-virtual {v4}, Le2/i$c;->a()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    iput-object v4, v3, Le2/i$f;->n:Ljava/lang/Boolean;

    :cond_32
    iget-object v3, v3, Le2/i$f;->n:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_4d

    iget-object v3, v0, Le2/i$g;->b:Le2/i$f;

    iget-object v3, v3, Le2/i$f;->g:Le2/i$c;

    invoke-virtual {v3, p1}, Le2/i$c;->b([I)Z

    move-result p1

    iget-boolean v3, v0, Le2/i$g;->k:Z

    or-int/2addr v3, p1

    iput-boolean v3, v0, Le2/i$g;->k:Z

    if-eqz p1, :cond_4d

    invoke-virtual {p0}, Le2/i;->invalidateSelf()V

    return v2

    :cond_4d
    return v1
.end method

.method public final scheduleSelf(Ljava/lang/Runnable;J)V
    .registers 5

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1, p2, p3}, Landroid/graphics/drawable/Drawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void

    :cond_8
    invoke-super {p0, p1, p2, p3}, Landroid/graphics/drawable/Drawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public final setAlpha(I)V
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    return-void

    :cond_8
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v0, v0, Le2/i$g;->b:Le2/i$f;

    invoke-virtual {v0}, Le2/i$f;->getRootAlpha()I

    move-result v0

    if-eq v0, p1, :cond_1c

    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v0, v0, Le2/i$g;->b:Le2/i$f;

    invoke-virtual {v0, p1}, Le2/i$f;->setRootAlpha(I)V

    invoke-virtual {p0}, Le2/i;->invalidateSelf()V

    :cond_1c
    return-void
.end method

.method public final setAutoMirrored(Z)V
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAutoMirrored(Z)V

    return-void

    :cond_8
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iput-boolean p1, v0, Le2/i$g;->e:Z

    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void

    :cond_8
    iput-object p1, p0, Le2/i;->d:Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Le2/i;->invalidateSelf()V

    return-void
.end method

.method public final setTint(I)V
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-static {v0, p1}, Lm0/a;->d(Landroid/graphics/drawable/Drawable;I)V

    return-void

    :cond_8
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p0, p1}, Le2/i;->setTintList(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method public final setTintList(Landroid/content/res/ColorStateList;)V
    .registers 4

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    return-void

    :cond_8
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v1, v0, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    if-eq v1, p1, :cond_1b

    iput-object p1, v0, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    iget-object v0, v0, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, v0}, Le2/i;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object p1

    iput-object p1, p0, Le2/i;->c:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Le2/i;->invalidateSelf()V

    :cond_1b
    return-void
.end method

.method public final setTintMode(Landroid/graphics/PorterDuff$Mode;)V
    .registers 4

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    return-void

    :cond_8
    iget-object v0, p0, Le2/i;->b:Le2/i$g;

    iget-object v1, v0, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    if-eq v1, p1, :cond_1b

    iput-object p1, v0, Le2/i$g;->d:Landroid/graphics/PorterDuff$Mode;

    iget-object v0, v0, Le2/i$g;->c:Landroid/content/res/ColorStateList;

    invoke-virtual {p0, v0, p1}, Le2/i;->a(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuffColorFilter;

    move-result-object p1

    iput-object p1, p0, Le2/i;->c:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {p0}, Le2/i;->invalidateSelf()V

    :cond_1b
    return-void
.end method

.method public final setVisible(ZZ)Z
    .registers 4

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    return p1

    :cond_9
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    return p1
.end method

.method public final unscheduleSelf(Ljava/lang/Runnable;)V
    .registers 3

    iget-object v0, p0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void

    :cond_8
    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class e2.i.a (e2.i$a)
.class public final Le2/i$a;
.super Le2/i$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

###### Class e2.i.b (e2.i$b)
.class public final Le2/i$b;
.super Le2/i$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public d:Lk0/d;

.field public e:F

.field public f:Lk0/d;

.field public g:F

.field public h:F

.field public i:F

.field public j:F

.field public k:F

.field public l:Landroid/graphics/Paint$Cap;

.field public m:Landroid/graphics/Paint$Join;

.field public n:F


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Le2/i$e;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Le2/i$b;->e:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Le2/i$b;->g:F

    iput v1, p0, Le2/i$b;->h:F

    iput v0, p0, Le2/i$b;->i:F

    iput v1, p0, Le2/i$b;->j:F

    iput v0, p0, Le2/i$b;->k:F

    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    iput-object v0, p0, Le2/i$b;->l:Landroid/graphics/Paint$Cap;

    sget-object v0, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    iput-object v0, p0, Le2/i$b;->m:Landroid/graphics/Paint$Join;

    const/high16 v0, 0x40800000    # 4.0f

    iput v0, p0, Le2/i$b;->n:F

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-object v0, p0, Le2/i$b;->f:Lk0/d;

    invoke-virtual {v0}, Lk0/d;->b()Z

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Le2/i$b;->d:Lk0/d;

    invoke-virtual {v0}, Lk0/d;->b()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    return v0

    :cond_13
    :goto_13
    const/4 v0, 0x1

    return v0
.end method

.method public final b([I)Z
    .registers 8

    iget-object v0, p0, Le2/i$b;->f:Lk0/d;

    invoke-virtual {v0}, Lk0/d;->b()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1c

    iget-object v1, v0, Lk0/d;->b:Landroid/content/res/ColorStateList;

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v4

    invoke-virtual {v1, p1, v4}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result v1

    iget v4, v0, Lk0/d;->c:I

    if-eq v1, v4, :cond_1c

    iput v1, v0, Lk0/d;->c:I

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    iget-object v1, p0, Le2/i$b;->d:Lk0/d;

    invoke-virtual {v1}, Lk0/d;->b()Z

    move-result v4

    if-eqz v4, :cond_36

    iget-object v4, v1, Lk0/d;->b:Landroid/content/res/ColorStateList;

    invoke-virtual {v4}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v5

    invoke-virtual {v4, p1, v5}, Landroid/content/res/ColorStateList;->getColorForState([II)I

    move-result p1

    iget v4, v1, Lk0/d;->c:I

    if-eq p1, v4, :cond_36

    iput p1, v1, Lk0/d;->c:I

    goto :goto_37

    :cond_36
    const/4 v2, 0x0

    :goto_37
    or-int p1, v0, v2

    return p1
.end method

.method public getFillAlpha()F
    .registers 2

    iget v0, p0, Le2/i$b;->h:F

    return v0
.end method

.method public getFillColor()I
    .registers 2

    iget-object v0, p0, Le2/i$b;->f:Lk0/d;

    iget v0, v0, Lk0/d;->c:I

    return v0
.end method

.method public getStrokeAlpha()F
    .registers 2

    iget v0, p0, Le2/i$b;->g:F

    return v0
.end method

.method public getStrokeColor()I
    .registers 2

    iget-object v0, p0, Le2/i$b;->d:Lk0/d;

    iget v0, v0, Lk0/d;->c:I

    return v0
.end method

.method public getStrokeWidth()F
    .registers 2

    iget v0, p0, Le2/i$b;->e:F

    return v0
.end method

.method public getTrimPathEnd()F
    .registers 2

    iget v0, p0, Le2/i$b;->j:F

    return v0
.end method

.method public getTrimPathOffset()F
    .registers 2

    iget v0, p0, Le2/i$b;->k:F

    return v0
.end method

.method public getTrimPathStart()F
    .registers 2

    iget v0, p0, Le2/i$b;->i:F

    return v0
.end method

.method public setFillAlpha(F)V
    .registers 2

    iput p1, p0, Le2/i$b;->h:F

    return-void
.end method

.method public setFillColor(I)V
    .registers 3

    iget-object v0, p0, Le2/i$b;->f:Lk0/d;

    iput p1, v0, Lk0/d;->c:I

    return-void
.end method

.method public setStrokeAlpha(F)V
    .registers 2

    iput p1, p0, Le2/i$b;->g:F

    return-void
.end method

.method public setStrokeColor(I)V
    .registers 3

    iget-object v0, p0, Le2/i$b;->d:Lk0/d;

    iput p1, v0, Lk0/d;->c:I

    return-void
.end method

.method public setStrokeWidth(F)V
    .registers 2

    iput p1, p0, Le2/i$b;->e:F

    return-void
.end method

.method public setTrimPathEnd(F)V
    .registers 2

    iput p1, p0, Le2/i$b;->j:F

    return-void
.end method

.method public setTrimPathOffset(F)V
    .registers 2

    iput p1, p0, Le2/i$b;->k:F

    return-void
.end method

.method public setTrimPathStart(F)V
    .registers 2

    iput p1, p0, Le2/i$b;->i:F

    return-void
.end method

###### Class e2.i.c (e2.i$c)
.class public final Le2/i$c;
.super Le2/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Landroid/graphics/Matrix;

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Le2/i$d;",
            ">;"
        }
    .end annotation
.end field

.field public c:F

.field public d:F

.field public e:F

.field public f:F

.field public g:F

.field public h:F

.field public i:F

.field public final j:Landroid/graphics/Matrix;

.field public k:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Le2/i$d;-><init>()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Le2/i$c;->a:Landroid/graphics/Matrix;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Le2/i$c;->b:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Le2/i$c;->c:F

    iput v0, p0, Le2/i$c;->d:F

    iput v0, p0, Le2/i$c;->e:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Le2/i$c;->f:F

    iput v1, p0, Le2/i$c;->g:F

    iput v0, p0, Le2/i$c;->h:F

    iput v0, p0, Le2/i$c;->i:F

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Le2/i$c;->j:Landroid/graphics/Matrix;

    const/4 v0, 0x0

    iput-object v0, p0, Le2/i$c;->k:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Le2/i$c;Lv/a;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le2/i$c;",
            "Lv/a<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Le2/i$d;-><init>()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Le2/i$c;->a:Landroid/graphics/Matrix;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Le2/i$c;->b:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Le2/i$c;->c:F

    iput v0, p0, Le2/i$c;->d:F

    iput v0, p0, Le2/i$c;->e:F

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Le2/i$c;->f:F

    iput v1, p0, Le2/i$c;->g:F

    iput v0, p0, Le2/i$c;->h:F

    iput v0, p0, Le2/i$c;->i:F

    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Le2/i$c;->j:Landroid/graphics/Matrix;

    const/4 v3, 0x0

    iput-object v3, p0, Le2/i$c;->k:Ljava/lang/String;

    iget v3, p1, Le2/i$c;->c:F

    iput v3, p0, Le2/i$c;->c:F

    iget v3, p1, Le2/i$c;->d:F

    iput v3, p0, Le2/i$c;->d:F

    iget v3, p1, Le2/i$c;->e:F

    iput v3, p0, Le2/i$c;->e:F

    iget v3, p1, Le2/i$c;->f:F

    iput v3, p0, Le2/i$c;->f:F

    iget v3, p1, Le2/i$c;->g:F

    iput v3, p0, Le2/i$c;->g:F

    iget v3, p1, Le2/i$c;->h:F

    iput v3, p0, Le2/i$c;->h:F

    iget v3, p1, Le2/i$c;->i:F

    iput v3, p0, Le2/i$c;->i:F

    iget-object v3, p1, Le2/i$c;->k:Ljava/lang/String;

    iput-object v3, p0, Le2/i$c;->k:Ljava/lang/String;

    if-eqz v3, :cond_51

    invoke-virtual {p2, v3, p0}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_51
    iget-object v3, p1, Le2/i$c;->j:Landroid/graphics/Matrix;

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    iget-object p1, p1, Le2/i$c;->b:Ljava/util/ArrayList;

    const/4 v2, 0x0

    :goto_59
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_eb

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Le2/i$c;

    if-eqz v4, :cond_74

    check-cast v3, Le2/i$c;

    iget-object v4, p0, Le2/i$c;->b:Ljava/util/ArrayList;

    new-instance v5, Le2/i$c;

    invoke-direct {v5, v3, p2}, Le2/i$c;-><init>(Le2/i$c;Lv/a;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_df

    :cond_74
    instance-of v4, v3, Le2/i$b;

    if-eqz v4, :cond_c8

    new-instance v4, Le2/i$b;

    check-cast v3, Le2/i$b;

    invoke-direct {v4, v3}, Le2/i$e;-><init>(Le2/i$e;)V

    iput v0, v4, Le2/i$b;->e:F

    iput v1, v4, Le2/i$b;->g:F

    iput v1, v4, Le2/i$b;->h:F

    iput v0, v4, Le2/i$b;->i:F

    iput v1, v4, Le2/i$b;->j:F

    iput v0, v4, Le2/i$b;->k:F

    sget-object v5, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    iput-object v5, v4, Le2/i$b;->l:Landroid/graphics/Paint$Cap;

    sget-object v5, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    iput-object v5, v4, Le2/i$b;->m:Landroid/graphics/Paint$Join;

    const/high16 v5, 0x40800000    # 4.0f

    iput v5, v4, Le2/i$b;->n:F

    iget-object v5, v3, Le2/i$b;->d:Lk0/d;

    iput-object v5, v4, Le2/i$b;->d:Lk0/d;

    iget v5, v3, Le2/i$b;->e:F

    iput v5, v4, Le2/i$b;->e:F

    iget v5, v3, Le2/i$b;->g:F

    iput v5, v4, Le2/i$b;->g:F

    iget-object v5, v3, Le2/i$b;->f:Lk0/d;

    iput-object v5, v4, Le2/i$b;->f:Lk0/d;

    iget v5, v3, Le2/i$e;->c:I

    iput v5, v4, Le2/i$e;->c:I

    iget v5, v3, Le2/i$b;->h:F

    iput v5, v4, Le2/i$b;->h:F

    iget v5, v3, Le2/i$b;->i:F

    iput v5, v4, Le2/i$b;->i:F

    iget v5, v3, Le2/i$b;->j:F

    iput v5, v4, Le2/i$b;->j:F

    iget v5, v3, Le2/i$b;->k:F

    iput v5, v4, Le2/i$b;->k:F

    iget-object v5, v3, Le2/i$b;->l:Landroid/graphics/Paint$Cap;

    iput-object v5, v4, Le2/i$b;->l:Landroid/graphics/Paint$Cap;

    iget-object v5, v3, Le2/i$b;->m:Landroid/graphics/Paint$Join;

    iput-object v5, v4, Le2/i$b;->m:Landroid/graphics/Paint$Join;

    iget v3, v3, Le2/i$b;->n:F

    iput v3, v4, Le2/i$b;->n:F

    goto :goto_d3

    :cond_c8
    instance-of v4, v3, Le2/i$a;

    if-eqz v4, :cond_e3

    new-instance v4, Le2/i$a;

    check-cast v3, Le2/i$a;

    invoke-direct {v4, v3}, Le2/i$e;-><init>(Le2/i$e;)V

    :goto_d3
    iget-object v3, p0, Le2/i$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v3, v4, Le2/i$e;->b:Ljava/lang/String;

    if-eqz v3, :cond_df

    invoke-virtual {p2, v3, v4}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_df
    :goto_df
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_59

    :cond_e3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unknown object in the tree!"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_eb
    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Le2/i$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_1b

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le2/i$d;

    invoke-virtual {v2}, Le2/i$d;->a()Z

    move-result v2

    if-eqz v2, :cond_18

    const/4 v0, 0x1

    return v0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1b
    return v0
.end method

.method public final b([I)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Le2/i$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_18

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le2/i$d;

    invoke-virtual {v2, p1}, Le2/i$d;->b([I)Z

    move-result v2

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_18
    return v1
.end method

.method public final c()V
    .registers 5

    iget-object v0, p0, Le2/i$c;->j:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    iget v1, p0, Le2/i$c;->d:F

    neg-float v1, v1

    iget v2, p0, Le2/i$c;->e:F

    neg-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget v1, p0, Le2/i$c;->f:F

    iget v2, p0, Le2/i$c;->g:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    iget v1, p0, Le2/i$c;->c:F

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    iget v1, p0, Le2/i$c;->h:F

    iget v2, p0, Le2/i$c;->d:F

    add-float/2addr v1, v2

    iget v2, p0, Le2/i$c;->i:F

    iget v3, p0, Le2/i$c;->e:F

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method public getGroupName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Le2/i$c;->k:Ljava/lang/String;

    return-object v0
.end method

.method public getLocalMatrix()Landroid/graphics/Matrix;
    .registers 2

    iget-object v0, p0, Le2/i$c;->j:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public getPivotX()F
    .registers 2

    iget v0, p0, Le2/i$c;->d:F

    return v0
.end method

.method public getPivotY()F
    .registers 2

    iget v0, p0, Le2/i$c;->e:F

    return v0
.end method

.method public getRotation()F
    .registers 2

    iget v0, p0, Le2/i$c;->c:F

    return v0
.end method

.method public getScaleX()F
    .registers 2

    iget v0, p0, Le2/i$c;->f:F

    return v0
.end method

.method public getScaleY()F
    .registers 2

    iget v0, p0, Le2/i$c;->g:F

    return v0
.end method

.method public getTranslateX()F
    .registers 2

    iget v0, p0, Le2/i$c;->h:F

    return v0
.end method

.method public getTranslateY()F
    .registers 2

    iget v0, p0, Le2/i$c;->i:F

    return v0
.end method

.method public setPivotX(F)V
    .registers 3

    iget v0, p0, Le2/i$c;->d:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_b

    iput p1, p0, Le2/i$c;->d:F

    invoke-virtual {p0}, Le2/i$c;->c()V

    :cond_b
    return-void
.end method

.method public setPivotY(F)V
    .registers 3

    iget v0, p0, Le2/i$c;->e:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_b

    iput p1, p0, Le2/i$c;->e:F

    invoke-virtual {p0}, Le2/i$c;->c()V

    :cond_b
    return-void
.end method

.method public setRotation(F)V
    .registers 3

    iget v0, p0, Le2/i$c;->c:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_b

    iput p1, p0, Le2/i$c;->c:F

    invoke-virtual {p0}, Le2/i$c;->c()V

    :cond_b
    return-void
.end method

.method public setScaleX(F)V
    .registers 3

    iget v0, p0, Le2/i$c;->f:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_b

    iput p1, p0, Le2/i$c;->f:F

    invoke-virtual {p0}, Le2/i$c;->c()V

    :cond_b
    return-void
.end method

.method public setScaleY(F)V
    .registers 3

    iget v0, p0, Le2/i$c;->g:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_b

    iput p1, p0, Le2/i$c;->g:F

    invoke-virtual {p0}, Le2/i$c;->c()V

    :cond_b
    return-void
.end method

.method public setTranslateX(F)V
    .registers 3

    iget v0, p0, Le2/i$c;->h:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_b

    iput p1, p0, Le2/i$c;->h:F

    invoke-virtual {p0}, Le2/i$c;->c()V

    :cond_b
    return-void
.end method

.method public setTranslateY(F)V
    .registers 3

    iget v0, p0, Le2/i$c;->i:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_b

    iput p1, p0, Le2/i$c;->i:F

    invoke-virtual {p0}, Le2/i$c;->c()V

    :cond_b
    return-void
.end method

###### Class e2.i.d (e2.i$d)
.class public abstract Le2/i$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "d"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public b([I)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

###### Class e2.i.e (e2.i$e)
.class public abstract Le2/i$e;
.super Le2/i$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "e"
.end annotation


# instance fields
.field public a:[Ll0/d$a;

.field public b:Ljava/lang/String;

.field public c:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Le2/i$d;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Le2/i$e;->a:[Ll0/d$a;

    const/4 v0, 0x0

    iput v0, p0, Le2/i$e;->c:I

    return-void
.end method

.method public constructor <init>(Le2/i$e;)V
    .registers 3

    invoke-direct {p0}, Le2/i$d;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Le2/i$e;->a:[Ll0/d$a;

    const/4 v0, 0x0

    iput v0, p0, Le2/i$e;->c:I

    iget-object v0, p1, Le2/i$e;->b:Ljava/lang/String;

    iput-object v0, p0, Le2/i$e;->b:Ljava/lang/String;

    iget-object p1, p1, Le2/i$e;->a:[Ll0/d$a;

    invoke-static {p1}, Ll0/d;->e([Ll0/d$a;)[Ll0/d$a;

    move-result-object p1

    iput-object p1, p0, Le2/i$e;->a:[Ll0/d$a;

    return-void
.end method


# virtual methods
.method public getPathData()[Ll0/d$a;
    .registers 2

    iget-object v0, p0, Le2/i$e;->a:[Ll0/d$a;

    return-object v0
.end method

.method public getPathName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Le2/i$e;->b:Ljava/lang/String;

    return-object v0
.end method

.method public setPathData([Ll0/d$a;)V
    .registers 8

    iget-object v0, p0, Le2/i$e;->a:[Ll0/d$a;

    invoke-static {v0, p1}, Ll0/d;->a([Ll0/d$a;[Ll0/d$a;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {p1}, Ll0/d;->e([Ll0/d$a;)[Ll0/d$a;

    move-result-object p1

    iput-object p1, p0, Le2/i$e;->a:[Ll0/d$a;

    return-void

    :cond_f
    iget-object v0, p0, Le2/i$e;->a:[Ll0/d$a;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_13
    array-length v3, p1

    if-ge v2, v3, :cond_34

    aget-object v3, v0, v2

    aget-object v4, p1, v2

    iget-char v4, v4, Ll0/d$a;->a:C

    iput-char v4, v3, Ll0/d$a;->a:C

    const/4 v3, 0x0

    :goto_1f
    aget-object v4, p1, v2

    iget-object v4, v4, Ll0/d$a;->b:[F

    array-length v5, v4

    if-ge v3, v5, :cond_31

    aget-object v5, v0, v2

    iget-object v5, v5, Ll0/d$a;->b:[F

    aget v4, v4, v3

    aput v4, v5, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_31
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_34
    return-void
.end method

###### Class e2.i.f (e2.i$f)
.class public final Le2/i$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# static fields
.field public static final p:Landroid/graphics/Matrix;


# instance fields
.field public final a:Landroid/graphics/Path;

.field public final b:Landroid/graphics/Path;

.field public final c:Landroid/graphics/Matrix;

.field public d:Landroid/graphics/Paint;

.field public e:Landroid/graphics/Paint;

.field public f:Landroid/graphics/PathMeasure;

.field public final g:Le2/i$c;

.field public h:F

.field public i:F

.field public j:F

.field public k:F

.field public l:I

.field public m:Ljava/lang/String;

.field public n:Ljava/lang/Boolean;

.field public final o:Lv/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/a<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    sput-object v0, Le2/i$f;->p:Landroid/graphics/Matrix;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Le2/i$f;->c:Landroid/graphics/Matrix;

    const/4 v0, 0x0

    iput v0, p0, Le2/i$f;->h:F

    iput v0, p0, Le2/i$f;->i:F

    iput v0, p0, Le2/i$f;->j:F

    iput v0, p0, Le2/i$f;->k:F

    const/16 v0, 0xff

    iput v0, p0, Le2/i$f;->l:I

    const/4 v0, 0x0

    iput-object v0, p0, Le2/i$f;->m:Ljava/lang/String;

    iput-object v0, p0, Le2/i$f;->n:Ljava/lang/Boolean;

    new-instance v0, Lv/a;

    invoke-direct {v0}, Lv/a;-><init>()V

    iput-object v0, p0, Le2/i$f;->o:Lv/a;

    new-instance v0, Le2/i$c;

    invoke-direct {v0}, Le2/i$c;-><init>()V

    iput-object v0, p0, Le2/i$f;->g:Le2/i$c;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Le2/i$f;->a:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Le2/i$f;->b:Landroid/graphics/Path;

    return-void
.end method

.method public constructor <init>(Le2/i$f;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Le2/i$f;->c:Landroid/graphics/Matrix;

    const/4 v0, 0x0

    iput v0, p0, Le2/i$f;->h:F

    iput v0, p0, Le2/i$f;->i:F

    iput v0, p0, Le2/i$f;->j:F

    iput v0, p0, Le2/i$f;->k:F

    const/16 v0, 0xff

    iput v0, p0, Le2/i$f;->l:I

    const/4 v0, 0x0

    iput-object v0, p0, Le2/i$f;->m:Ljava/lang/String;

    iput-object v0, p0, Le2/i$f;->n:Ljava/lang/Boolean;

    new-instance v0, Lv/a;

    invoke-direct {v0}, Lv/a;-><init>()V

    iput-object v0, p0, Le2/i$f;->o:Lv/a;

    new-instance v1, Le2/i$c;

    iget-object v2, p1, Le2/i$f;->g:Le2/i$c;

    invoke-direct {v1, v2, v0}, Le2/i$c;-><init>(Le2/i$c;Lv/a;)V

    iput-object v1, p0, Le2/i$f;->g:Le2/i$c;

    new-instance v1, Landroid/graphics/Path;

    iget-object v2, p1, Le2/i$f;->a:Landroid/graphics/Path;

    invoke-direct {v1, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    iput-object v1, p0, Le2/i$f;->a:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/Path;

    iget-object v2, p1, Le2/i$f;->b:Landroid/graphics/Path;

    invoke-direct {v1, v2}, Landroid/graphics/Path;-><init>(Landroid/graphics/Path;)V

    iput-object v1, p0, Le2/i$f;->b:Landroid/graphics/Path;

    iget v1, p1, Le2/i$f;->h:F

    iput v1, p0, Le2/i$f;->h:F

    iget v1, p1, Le2/i$f;->i:F

    iput v1, p0, Le2/i$f;->i:F

    iget v1, p1, Le2/i$f;->j:F

    iput v1, p0, Le2/i$f;->j:F

    iget v1, p1, Le2/i$f;->k:F

    iput v1, p0, Le2/i$f;->k:F

    iget v1, p1, Le2/i$f;->l:I

    iput v1, p0, Le2/i$f;->l:I

    iget-object v1, p1, Le2/i$f;->m:Ljava/lang/String;

    iput-object v1, p0, Le2/i$f;->m:Ljava/lang/String;

    iget-object v1, p1, Le2/i$f;->m:Ljava/lang/String;

    if-eqz v1, :cond_5d

    invoke-virtual {v0, v1, p0}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5d
    iget-object p1, p1, Le2/i$f;->n:Ljava/lang/Boolean;

    iput-object p1, p0, Le2/i$f;->n:Ljava/lang/Boolean;

    return-void
.end method


# virtual methods
.method public final a(Le2/i$c;Landroid/graphics/Matrix;Landroid/graphics/Canvas;II)V
    .registers 26

    move-object/from16 v0, p1

    iget-object v1, v0, Le2/i$c;->a:Landroid/graphics/Matrix;

    iget-object v6, v0, Le2/i$c;->b:Ljava/util/ArrayList;

    move-object/from16 v2, p2

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    iget-object v2, v0, Le2/i$c;->a:Landroid/graphics/Matrix;

    iget-object v0, v0, Le2/i$c;->j:Landroid/graphics/Matrix;

    invoke-virtual {v2, v0}, Landroid/graphics/Matrix;->preConcat(Landroid/graphics/Matrix;)Z

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/Canvas;->save()I

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_17
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v8, v0, :cond_21e

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le2/i$d;

    instance-of v1, v0, Le2/i$c;

    if-eqz v1, :cond_3c

    move-object v1, v0

    check-cast v1, Le2/i$c;

    move-object/from16 v0, p0

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-virtual/range {v0 .. v5}, Le2/i$f;->a(Le2/i$c;Landroid/graphics/Matrix;Landroid/graphics/Canvas;II)V

    move-object v1, v0

    :goto_36
    move/from16 v9, p5

    move/from16 v18, v8

    goto/16 :goto_219

    :cond_3c
    move-object/from16 v1, p0

    move-object/from16 v3, p3

    instance-of v4, v0, Le2/i$e;

    if-eqz v4, :cond_215

    check-cast v0, Le2/i$e;

    move/from16 v4, p4

    int-to-float v5, v4

    iget v9, v1, Le2/i$f;->j:F

    div-float/2addr v5, v9

    move/from16 v9, p5

    int-to-float v10, v9

    iget v11, v1, Le2/i$f;->k:F

    div-float/2addr v10, v11

    invoke-static {v5, v10}, Ljava/lang/Math;->min(FF)F

    move-result v11

    iget-object v12, v1, Le2/i$f;->c:Landroid/graphics/Matrix;

    invoke-virtual {v12, v2}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    invoke-virtual {v12, v5, v10}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/4 v5, 0x4

    new-array v5, v5, [F

    fill-array-data v5, :array_226

    invoke-virtual {v2, v5}, Landroid/graphics/Matrix;->mapVectors([F)V

    aget v10, v5, v7

    float-to-double v13, v10

    const/4 v10, 0x1

    aget v15, v5, v10

    move/from16 p1, v11

    const/16 p2, 0x1

    float-to-double v10, v15

    invoke-static {v13, v14, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v10

    double-to-float v10, v10

    const/4 v11, 0x2

    aget v13, v5, v11

    float-to-double v13, v13

    const/4 v15, 0x3

    const/16 v16, 0x2

    aget v11, v5, v15

    move/from16 v18, v8

    const/16 v17, 0x0

    float-to-double v7, v11

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v7, v7

    aget v8, v5, v17

    aget v11, v5, p2

    aget v13, v5, v16

    aget v5, v5, v15

    mul-float v8, v8, v5

    mul-float v11, v11, v13

    sub-float/2addr v8, v11

    invoke-static {v10, v7}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/4 v7, 0x0

    cmpl-float v10, v5, v7

    if-lez v10, :cond_a6

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    div-float/2addr v8, v5

    goto :goto_a7

    :cond_a6
    const/4 v8, 0x0

    :goto_a7
    cmpl-float v5, v8, v7

    if-nez v5, :cond_ad

    goto/16 :goto_219

    :cond_ad
    iget-object v5, v1, Le2/i$f;->a:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    iget-object v10, v0, Le2/i$e;->a:[Ll0/d$a;

    if-eqz v10, :cond_b9

    invoke-static {v10, v5}, Ll0/d$a;->b([Ll0/d$a;Landroid/graphics/Path;)V

    :cond_b9
    iget-object v10, v1, Le2/i$f;->b:Landroid/graphics/Path;

    invoke-virtual {v10}, Landroid/graphics/Path;->reset()V

    instance-of v11, v0, Le2/i$a;

    if-eqz v11, :cond_d6

    iget v0, v0, Le2/i$e;->c:I

    if-nez v0, :cond_c9

    sget-object v0, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    goto :goto_cb

    :cond_c9
    sget-object v0, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    :goto_cb
    invoke-virtual {v10, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    invoke-virtual {v10, v5, v12}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    invoke-virtual {v3, v10}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    goto/16 :goto_219

    :cond_d6
    check-cast v0, Le2/i$b;

    iget v11, v0, Le2/i$b;->i:F

    const/high16 v13, 0x3f800000    # 1.0f

    cmpl-float v14, v11, v7

    if-nez v14, :cond_e6

    iget v14, v0, Le2/i$b;->j:F

    cmpl-float v14, v14, v13

    if-eqz v14, :cond_127

    :cond_e6
    iget v14, v0, Le2/i$b;->k:F

    add-float/2addr v11, v14

    rem-float/2addr v11, v13

    iget v15, v0, Le2/i$b;->j:F

    add-float/2addr v15, v14

    rem-float/2addr v15, v13

    iget-object v13, v1, Le2/i$f;->f:Landroid/graphics/PathMeasure;

    if-nez v13, :cond_f9

    new-instance v13, Landroid/graphics/PathMeasure;

    invoke-direct {v13}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v13, v1, Le2/i$f;->f:Landroid/graphics/PathMeasure;

    :cond_f9
    iget-object v13, v1, Le2/i$f;->f:Landroid/graphics/PathMeasure;

    const/4 v14, 0x0

    invoke-virtual {v13, v5, v14}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    iget-object v13, v1, Le2/i$f;->f:Landroid/graphics/PathMeasure;

    invoke-virtual {v13}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v13

    mul-float v11, v11, v13

    mul-float v15, v15, v13

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    cmpl-float v16, v11, v15

    if-lez v16, :cond_11d

    iget-object v14, v1, Le2/i$f;->f:Landroid/graphics/PathMeasure;

    const/4 v7, 0x1

    invoke-virtual {v14, v11, v13, v5, v7}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    iget-object v11, v1, Le2/i$f;->f:Landroid/graphics/PathMeasure;

    const/4 v13, 0x0

    invoke-virtual {v11, v13, v15, v5, v7}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    goto :goto_124

    :cond_11d
    const/4 v7, 0x1

    const/4 v13, 0x0

    iget-object v14, v1, Le2/i$f;->f:Landroid/graphics/PathMeasure;

    invoke-virtual {v14, v11, v15, v5, v7}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    :goto_124
    invoke-virtual {v5, v13, v13}, Landroid/graphics/Path;->rLineTo(FF)V

    :cond_127
    invoke-virtual {v10, v5, v12}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;Landroid/graphics/Matrix;)V

    iget-object v5, v0, Le2/i$b;->f:Lk0/d;

    iget-object v7, v5, Lk0/d;->a:Landroid/graphics/Shader;

    const/4 v13, 0x0

    const/16 v14, 0xff

    const/high16 v15, 0x437f0000    # 255.0f

    if-eqz v7, :cond_136

    goto :goto_13a

    :cond_136
    iget v7, v5, Lk0/d;->c:I

    if-eqz v7, :cond_19d

    :goto_13a
    iget-object v7, v1, Le2/i$f;->e:Landroid/graphics/Paint;

    if-nez v7, :cond_14f

    new-instance v7, Landroid/graphics/Paint;

    const/4 v11, 0x1

    const v16, 0xffffff

    invoke-direct {v7, v11}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, v1, Le2/i$f;->e:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_152

    :cond_14f
    const v16, 0xffffff

    :goto_152
    iget-object v7, v1, Le2/i$f;->e:Landroid/graphics/Paint;

    iget-object v11, v5, Lk0/d;->a:Landroid/graphics/Shader;

    if-eqz v11, :cond_16c

    invoke-virtual {v11, v12}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v5, v0, Le2/i$b;->h:F

    mul-float v5, v5, v15

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v19, 0x437f0000    # 255.0f

    goto :goto_18a

    :cond_16c
    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v7, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v5, v5, Lk0/d;->c:I

    iget v11, v0, Le2/i$b;->h:F

    sget-object v19, Le2/i;->j:Landroid/graphics/PorterDuff$Mode;

    const/high16 v19, 0x437f0000    # 255.0f

    invoke-static {v5}, Landroid/graphics/Color;->alpha(I)I

    move-result v15

    and-int v5, v5, v16

    int-to-float v15, v15

    mul-float v15, v15, v11

    float-to-int v11, v15

    shl-int/lit8 v11, v11, 0x18

    or-int/2addr v5, v11

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setColor(I)V

    :goto_18a
    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget v5, v0, Le2/i$e;->c:I

    if-nez v5, :cond_194

    sget-object v5, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    goto :goto_196

    :cond_194
    sget-object v5, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    :goto_196
    invoke-virtual {v10, v5}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    invoke-virtual {v3, v10, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_1a2

    :cond_19d
    const v16, 0xffffff

    const/high16 v19, 0x437f0000    # 255.0f

    :goto_1a2
    iget-object v5, v0, Le2/i$b;->d:Lk0/d;

    iget-object v7, v5, Lk0/d;->a:Landroid/graphics/Shader;

    if-eqz v7, :cond_1a9

    goto :goto_1ad

    :cond_1a9
    iget v7, v5, Lk0/d;->c:I

    if-eqz v7, :cond_219

    :goto_1ad
    iget-object v7, v1, Le2/i$f;->d:Landroid/graphics/Paint;

    if-nez v7, :cond_1be

    new-instance v7, Landroid/graphics/Paint;

    const/4 v11, 0x1

    invoke-direct {v7, v11}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, v1, Le2/i$f;->d:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_1be
    iget-object v7, v1, Le2/i$f;->d:Landroid/graphics/Paint;

    iget-object v11, v0, Le2/i$b;->m:Landroid/graphics/Paint$Join;

    if-eqz v11, :cond_1c7

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    :cond_1c7
    iget-object v11, v0, Le2/i$b;->l:Landroid/graphics/Paint$Cap;

    if-eqz v11, :cond_1ce

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    :cond_1ce
    iget v11, v0, Le2/i$b;->n:F

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    iget-object v11, v5, Lk0/d;->a:Landroid/graphics/Shader;

    if-eqz v11, :cond_1e9

    invoke-virtual {v11, v12}, Landroid/graphics/Shader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v5, v0, Le2/i$b;->g:F

    mul-float v5, v5, v19

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_205

    :cond_1e9
    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v7, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    iget v5, v5, Lk0/d;->c:I

    iget v11, v0, Le2/i$b;->g:F

    sget-object v12, Le2/i;->j:Landroid/graphics/PorterDuff$Mode;

    invoke-static {v5}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    and-int v5, v5, v16

    int-to-float v12, v12

    mul-float v12, v12, v11

    float-to-int v11, v12

    shl-int/lit8 v11, v11, 0x18

    or-int/2addr v5, v11

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setColor(I)V

    :goto_205
    invoke-virtual {v7, v13}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    mul-float v11, p1, v8

    iget v0, v0, Le2/i$b;->e:F

    mul-float v0, v0, v11

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v3, v10, v7}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_219

    :cond_215
    move/from16 v4, p4

    goto/16 :goto_36

    :cond_219
    :goto_219
    add-int/lit8 v8, v18, 0x1

    const/4 v7, 0x0

    goto/16 :goto_17

    :cond_21e
    move-object/from16 v1, p0

    move-object/from16 v3, p3

    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    return-void

    :array_226
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public getAlpha()F
    .registers 3

    invoke-virtual {p0}, Le2/i$f;->getRootAlpha()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public getRootAlpha()I
    .registers 2

    iget v0, p0, Le2/i$f;->l:I

    return v0
.end method

.method public setAlpha(F)V
    .registers 3

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Le2/i$f;->setRootAlpha(I)V

    return-void
.end method

.method public setRootAlpha(I)V
    .registers 2

    iput p1, p0, Le2/i$f;->l:I

    return-void
.end method

###### Class e2.i.g (e2.i$g)
.class public final Le2/i$g;
.super Landroid/graphics/drawable/Drawable$ConstantState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field public a:I

.field public b:Le2/i$f;

.field public c:Landroid/content/res/ColorStateList;

.field public d:Landroid/graphics/PorterDuff$Mode;

.field public e:Z

.field public f:Landroid/graphics/Bitmap;

.field public g:Landroid/content/res/ColorStateList;

.field public h:Landroid/graphics/PorterDuff$Mode;

.field public i:I

.field public j:Z

.field public k:Z

.field public l:Landroid/graphics/Paint;


# virtual methods
.method public getChangingConfigurations()I
    .registers 2

    iget v0, p0, Le2/i$g;->a:I

    return v0
.end method

.method public final newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 2

    new-instance v0, Le2/i;

    invoke-direct {v0, p0}, Le2/i;-><init>(Le2/i$g;)V

    return-object v0
.end method

.method public final newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .registers 2

    new-instance p1, Le2/i;

    invoke-direct {p1, p0}, Le2/i;-><init>(Le2/i$g;)V

    return-object p1
.end method

###### Class e2.i.h (e2.i$h)
.class public final Le2/i$h;
.super Landroid/graphics/drawable/Drawable$ConstantState;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# instance fields
.field public final a:Landroid/graphics/drawable/Drawable$ConstantState;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/Drawable$ConstantState;)V
    .registers 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable$ConstantState;-><init>()V

    iput-object p1, p0, Le2/i$h;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    return-void
.end method


# virtual methods
.method public final canApplyTheme()Z
    .registers 2

    iget-object v0, p0, Le2/i$h;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->canApplyTheme()Z

    move-result v0

    return v0
.end method

.method public getChangingConfigurations()I
    .registers 2

    iget-object v0, p0, Le2/i$h;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable$ConstantState;->getChangingConfigurations()I

    move-result v0

    return v0
.end method

.method public final newDrawable()Landroid/graphics/drawable/Drawable;
    .registers 3

    new-instance v0, Le2/i;

    invoke-direct {v0}, Le2/i;-><init>()V

    iget-object v1, p0, Le2/i$h;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/VectorDrawable;

    iput-object v1, v0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;
    .registers 4

    new-instance v0, Le2/i;

    invoke-direct {v0}, Le2/i;-><init>()V

    iget-object v1, p0, Le2/i$h;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/VectorDrawable;

    iput-object p1, v0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public final newDrawable(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;
    .registers 5

    new-instance v0, Le2/i;

    invoke-direct {v0}, Le2/i;-><init>()V

    iget-object v1, p0, Le2/i$h;->a:Landroid/graphics/drawable/Drawable$ConstantState;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/VectorDrawable;

    iput-object p1, v0, Le2/h;->a:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method
