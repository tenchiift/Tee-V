###### Class com.google.android.exoplayer.text.SubtitleLayout (com.google.android.exoplayer.text.SubtitleLayout)
.class public final Lcom/google/android/exoplayer/text/SubtitleLayout;
.super Landroid/view/View;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lu4/b;",
            ">;"
        }
    .end annotation
.end field

.field public c:I

.field public d:F

.field public e:Z

.field public f:Lu4/a;

.field public g:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->a:Ljava/util/ArrayList;

    const/4 p1, 0x0

    iput p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->c:I

    const p1, 0x3d5a511a    # 0.0533f

    iput p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->d:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->e:Z

    sget-object p1, Lu4/a;->f:Lu4/a;

    iput-object p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->f:Lu4/a;

    const p1, 0x3da3d70a    # 0.08f

    iput p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->g:F

    return-void
.end method


# virtual methods
.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->b:Ljava/util/List;

    if-nez v2, :cond_a

    const/4 v2, 0x0

    goto :goto_e

    :cond_a
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    :goto_e
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    add-int/2addr v7, v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v8

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    add-int/2addr v9, v8

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    sub-int v8, v5, v8

    if-le v8, v6, :cond_2c0

    if-gt v9, v7, :cond_39

    goto/16 :goto_2c0

    :cond_39
    iget v10, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->c:I

    const/4 v11, 0x2

    if-ne v10, v11, :cond_41

    iget v4, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->d:F

    goto :goto_4d

    :cond_41
    iget v12, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->d:F

    if-nez v10, :cond_48

    sub-int v4, v8, v6

    goto :goto_4a

    :cond_48
    sub-int v4, v5, v4

    :goto_4a
    int-to-float v4, v4

    mul-float v4, v4, v12

    :goto_4d
    const/4 v5, 0x0

    cmpg-float v10, v4, v5

    if-gtz v10, :cond_54

    goto/16 :goto_2c0

    :cond_54
    const/4 v10, 0x0

    :goto_55
    if-ge v10, v2, :cond_2c0

    iget-object v12, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->a:Ljava/util/ArrayList;

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lu4/c;

    iget-object v13, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->b:Ljava/util/List;

    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lu4/b;

    iget-boolean v14, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->e:Z

    iget-object v15, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->f:Lu4/a;

    const/16 v16, 0x0

    iget v5, v0, Lcom/google/android/exoplayer/text/SubtitleLayout;->g:F

    iget-object v3, v12, Lu4/c;->h:Landroid/text/TextPaint;

    iget-object v11, v13, Lu4/b;->a:Ljava/lang/CharSequence;

    iget v0, v13, Lu4/b;->h:F

    move/from16 v25, v2

    iget v2, v13, Lu4/b;->g:I

    move/from16 v26, v10

    iget v10, v13, Lu4/b;->f:F

    move-object/from16 v17, v11

    iget v11, v13, Lu4/b;->e:I

    move/from16 v27, v5

    iget v5, v13, Lu4/b;->d:I

    move/from16 v28, v4

    iget v4, v13, Lu4/b;->c:F

    iget-object v13, v13, Lu4/b;->b:Landroid/text/Layout$Alignment;

    invoke-static/range {v17 .. v17}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v18

    if-eqz v18, :cond_97

    :goto_91
    move/from16 v4, v28

    :goto_93
    const/4 v13, 0x0

    const/4 v14, 0x2

    goto/16 :goto_2b6

    :cond_97
    if-nez v14, :cond_9d

    invoke-interface/range {v17 .. v17}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v17

    :cond_9d
    move-object/from16 v19, v3

    move-object/from16 v3, v17

    move/from16 v17, v0

    iget-object v0, v12, Lu4/c;->j:Ljava/lang/CharSequence;

    if-eq v0, v3, :cond_b4

    if-eqz v0, :cond_b0

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b0

    goto :goto_b4

    :cond_b0
    move/from16 v18, v2

    goto/16 :goto_13d

    :cond_b4
    :goto_b4
    iget-object v0, v12, Lu4/c;->k:Landroid/text/Layout$Alignment;

    invoke-static {v0, v13}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b0

    iget v0, v12, Lu4/c;->l:F

    cmpl-float v0, v0, v4

    if-nez v0, :cond_b0

    iget v0, v12, Lu4/c;->m:I

    if-ne v0, v5, :cond_b0

    iget v0, v12, Lu4/c;->n:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move/from16 v18, v2

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13d

    iget v0, v12, Lu4/c;->o:F

    cmpl-float v0, v0, v10

    if-nez v0, :cond_13d

    iget v0, v12, Lu4/c;->p:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13d

    iget v0, v12, Lu4/c;->q:F

    cmpl-float v0, v0, v17

    if-nez v0, :cond_13d

    iget-boolean v0, v12, Lu4/c;->r:Z

    if-ne v0, v14, :cond_13d

    iget v0, v12, Lu4/c;->s:I

    iget v2, v15, Lu4/a;->a:I

    if-ne v0, v2, :cond_13d

    iget v0, v12, Lu4/c;->t:I

    iget v2, v15, Lu4/a;->b:I

    if-ne v0, v2, :cond_13d

    iget v0, v12, Lu4/c;->v:I

    iget v2, v15, Lu4/a;->c:I

    if-ne v0, v2, :cond_13d

    iget v0, v12, Lu4/c;->u:I

    iget v2, v15, Lu4/a;->d:I

    if-ne v0, v2, :cond_13d

    invoke-virtual/range {v19 .. v19}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    iget-object v2, v15, Lu4/a;->e:Landroid/graphics/Typeface;

    invoke-static {v0, v2}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13d

    iget v0, v12, Lu4/c;->w:F

    cmpl-float v0, v0, v28

    if-nez v0, :cond_13d

    iget v0, v12, Lu4/c;->x:F

    cmpl-float v0, v0, v27

    if-nez v0, :cond_13d

    iget v0, v12, Lu4/c;->y:I

    if-ne v0, v7, :cond_13d

    iget v0, v12, Lu4/c;->z:I

    if-ne v0, v6, :cond_13d

    iget v0, v12, Lu4/c;->A:I

    if-ne v0, v9, :cond_13d

    iget v0, v12, Lu4/c;->B:I

    if-ne v0, v8, :cond_13d

    invoke-virtual {v12, v1}, Lu4/c;->a(Landroid/graphics/Canvas;)V

    goto/16 :goto_91

    :cond_13d
    :goto_13d
    iput-object v3, v12, Lu4/c;->j:Ljava/lang/CharSequence;

    iput-object v13, v12, Lu4/c;->k:Landroid/text/Layout$Alignment;

    iput v4, v12, Lu4/c;->l:F

    iput v5, v12, Lu4/c;->m:I

    iput v11, v12, Lu4/c;->n:I

    iput v10, v12, Lu4/c;->o:F

    move/from16 v0, v18

    iput v0, v12, Lu4/c;->p:I

    move/from16 v0, v17

    iput v0, v12, Lu4/c;->q:F

    iput-boolean v14, v12, Lu4/c;->r:Z

    iget v0, v15, Lu4/a;->a:I

    iput v0, v12, Lu4/c;->s:I

    iget v0, v15, Lu4/a;->b:I

    iput v0, v12, Lu4/c;->t:I

    iget v0, v15, Lu4/a;->c:I

    iput v0, v12, Lu4/c;->v:I

    iget v0, v15, Lu4/a;->d:I

    iput v0, v12, Lu4/c;->u:I

    iget-object v0, v15, Lu4/a;->e:Landroid/graphics/Typeface;

    move-object/from16 v2, v19

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move/from16 v4, v28

    iput v4, v12, Lu4/c;->w:F

    move/from16 v0, v27

    iput v0, v12, Lu4/c;->x:F

    iput v7, v12, Lu4/c;->y:I

    iput v6, v12, Lu4/c;->z:I

    iput v9, v12, Lu4/c;->A:I

    iput v8, v12, Lu4/c;->B:I

    sub-int v5, v9, v7

    sub-int v10, v8, v6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    const/high16 v11, 0x3e000000    # 0.125f

    mul-float v11, v11, v4

    const/high16 v13, 0x3f000000    # 0.5f

    add-float/2addr v11, v13

    float-to-int v11, v11

    mul-int/lit8 v13, v11, 0x2

    sub-int v14, v5, v13

    iget v15, v12, Lu4/c;->q:F

    const/16 v27, 0x1

    cmpl-float v17, v15, v27

    if-eqz v17, :cond_199

    int-to-float v14, v14

    mul-float v14, v14, v15

    float-to-int v14, v14

    :cond_199
    move/from16 v20, v14

    if-gtz v20, :cond_1a6

    const-string v0, "CuePainter"

    const-string v2, "Skipped drawing subtitle cue (insufficient space)"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_93

    :cond_1a6
    iget-object v14, v12, Lu4/c;->k:Landroid/text/Layout$Alignment;

    if-nez v14, :cond_1ac

    sget-object v14, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    :cond_1ac
    move-object/from16 v21, v14

    new-instance v17, Landroid/text/StaticLayout;

    iget v14, v12, Lu4/c;->f:F

    iget v15, v12, Lu4/c;->g:F

    const/16 v24, 0x1

    move-object/from16 v19, v2

    move-object/from16 v18, v3

    move/from16 v22, v14

    move/from16 v23, v15

    invoke-direct/range {v17 .. v24}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    move-object/from16 v2, v17

    move/from16 v14, v20

    iput-object v2, v12, Lu4/c;->C:Landroid/text/StaticLayout;

    invoke-virtual {v2}, Landroid/text/Layout;->getHeight()I

    move-result v2

    iget-object v3, v12, Lu4/c;->C:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    move/from16 v17, v0

    const/4 v0, 0x0

    const/4 v15, 0x0

    :goto_1d5
    if-ge v0, v3, :cond_1f2

    move/from16 v20, v2

    iget-object v2, v12, Lu4/c;->C:Landroid/text/StaticLayout;

    invoke-virtual {v2, v0}, Landroid/text/Layout;->getLineWidth(I)F

    move-result v2

    move/from16 v22, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-static {v2, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    add-int/lit8 v0, v0, 0x1

    move/from16 v2, v20

    move/from16 v3, v22

    goto :goto_1d5

    :cond_1f2
    move/from16 v20, v2

    iget v0, v12, Lu4/c;->q:F

    cmpl-float v0, v0, v27

    if-eqz v0, :cond_1fd

    if-ge v15, v14, :cond_1fd

    goto :goto_1fe

    :cond_1fd
    move v14, v15

    :goto_1fe
    add-int/2addr v14, v13

    iget v0, v12, Lu4/c;->o:F

    const/4 v2, 0x1

    cmpl-float v3, v0, v27

    if-eqz v3, :cond_229

    int-to-float v3, v5

    mul-float v3, v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v3, v12, Lu4/c;->y:I

    add-int/2addr v0, v3

    iget v5, v12, Lu4/c;->p:I

    const/4 v13, 0x2

    if-ne v5, v13, :cond_217

    sub-int/2addr v0, v14

    goto :goto_21d

    :cond_217
    if-ne v5, v2, :cond_21d

    mul-int/lit8 v0, v0, 0x2

    sub-int/2addr v0, v14

    div-int/2addr v0, v13

    :cond_21d
    :goto_21d
    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v14, v0

    iget v3, v12, Lu4/c;->A:I

    invoke-static {v14, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_22f

    :cond_229
    const/4 v13, 0x2

    sub-int/2addr v5, v14

    div-int/lit8 v0, v5, 0x2

    add-int v3, v0, v14

    :goto_22f
    iget v5, v12, Lu4/c;->l:F

    cmpl-float v13, v5, v27

    if-eqz v13, :cond_28c

    iget v13, v12, Lu4/c;->m:I

    if-nez v13, :cond_245

    int-to-float v10, v10

    mul-float v10, v10, v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v10, v12, Lu4/c;->z:I

    add-int/2addr v5, v10

    const/4 v13, 0x0

    goto :goto_26e

    :cond_245
    iget-object v5, v12, Lu4/c;->C:Landroid/text/StaticLayout;

    const/4 v13, 0x0

    invoke-virtual {v5, v13}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v5

    iget-object v10, v12, Lu4/c;->C:Landroid/text/StaticLayout;

    invoke-virtual {v10, v13}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v10

    sub-int/2addr v5, v10

    iget v10, v12, Lu4/c;->l:F

    cmpl-float v14, v10, v16

    if-ltz v14, :cond_264

    int-to-float v5, v5

    mul-float v10, v10, v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v10, v12, Lu4/c;->z:I

    :goto_262
    add-int/2addr v5, v10

    goto :goto_26e

    :cond_264
    int-to-float v5, v5

    mul-float v10, v10, v5

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v5

    iget v10, v12, Lu4/c;->B:I

    goto :goto_262

    :goto_26e
    iget v10, v12, Lu4/c;->n:I

    const/4 v14, 0x2

    if-ne v10, v14, :cond_276

    sub-int v5, v5, v20

    goto :goto_27d

    :cond_276
    if-ne v10, v2, :cond_27d

    mul-int/lit8 v5, v5, 0x2

    sub-int v5, v5, v20

    div-int/2addr v5, v14

    :cond_27d
    :goto_27d
    add-int v2, v5, v20

    iget v10, v12, Lu4/c;->B:I

    if-le v2, v10, :cond_286

    sub-int v5, v10, v20

    goto :goto_298

    :cond_286
    iget v2, v12, Lu4/c;->z:I

    if-ge v5, v2, :cond_298

    move v5, v2

    goto :goto_298

    :cond_28c
    const/4 v13, 0x0

    const/4 v14, 0x2

    iget v2, v12, Lu4/c;->B:I

    sub-int v2, v2, v20

    int-to-float v5, v10

    mul-float v5, v5, v17

    float-to-int v5, v5

    sub-int v5, v2, v5

    :cond_298
    :goto_298
    sub-int v20, v3, v0

    new-instance v17, Landroid/text/StaticLayout;

    iget v2, v12, Lu4/c;->f:F

    iget v3, v12, Lu4/c;->g:F

    const/16 v24, 0x1

    move/from16 v22, v2

    move/from16 v23, v3

    invoke-direct/range {v17 .. v24}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    move-object/from16 v2, v17

    iput-object v2, v12, Lu4/c;->C:Landroid/text/StaticLayout;

    iput v0, v12, Lu4/c;->D:I

    iput v5, v12, Lu4/c;->E:I

    iput v11, v12, Lu4/c;->F:I

    invoke-virtual {v12, v1}, Lu4/c;->a(Landroid/graphics/Canvas;)V

    :goto_2b6
    add-int/lit8 v10, v26, 0x1

    move-object/from16 v0, p0

    move/from16 v2, v25

    const/4 v5, 0x0

    const/4 v11, 0x2

    goto/16 :goto_55

    :cond_2c0
    :goto_2c0
    return-void
.end method

.method public setApplyEmbeddedStyles(Z)V
    .registers 3

    iget-boolean v0, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->e:Z

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput-boolean p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->e:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setBottomPaddingFraction(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->g:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_7

    return-void

    :cond_7
    iput p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->g:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setCues(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lu4/b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->b:Ljava/util/List;

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->b:Ljava/util/List;

    if-nez p1, :cond_b

    const/4 p1, 0x0

    goto :goto_f

    :cond_b
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_f
    iget-object v0, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v1, p1, :cond_24

    new-instance v1, Lu4/c;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lu4/c;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_24
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setFractionalTextSize(F)V
    .registers 3

    iget v0, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->c:I

    if-nez v0, :cond_b

    iget v0, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->d:F

    cmpl-float v0, v0, p1

    if-nez v0, :cond_b

    return-void

    :cond_b
    const/4 v0, 0x0

    iput v0, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->c:I

    iput p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->d:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public setStyle(Lu4/a;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->f:Lu4/a;

    if-ne v0, p1, :cond_5

    return-void

    :cond_5
    iput-object p1, p0, Lcom/google/android/exoplayer/text/SubtitleLayout;->f:Lu4/a;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method
