###### Class com.google.android.exoplayer2.ui.CanvasSubtitleOutput (com.google.android.exoplayer2.ui.CanvasSubtitleOutput)
.class final Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;
.super Landroid/view/View;

# interfaces
.implements Lcom/google/android/exoplayer2/ui/SubtitleView$a;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation
.end field

.field public c:I

.field public d:F

.field public e:Lcom/google/android/exoplayer2/ui/a;

.field public f:F


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->a:Ljava/util/ArrayList;

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->b:Ljava/util/List;

    const/4 p1, 0x0

    iput p1, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->c:I

    const p1, 0x3d5a511a    # 0.0533f

    iput p1, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->d:F

    sget-object p1, Lcom/google/android/exoplayer2/ui/a;->g:Lcom/google/android/exoplayer2/ui/a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->e:Lcom/google/android/exoplayer2/ui/a;

    const p1, 0x3da3d70a    # 0.08f

    iput p1, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->f:F

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Lcom/google/android/exoplayer2/ui/a;FIF)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lr6/a;",
            ">;",
            "Lcom/google/android/exoplayer2/ui/a;",
            "FIF)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->b:Ljava/util/List;

    iput-object p2, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->e:Lcom/google/android/exoplayer2/ui/a;

    iput p3, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->d:F

    iput p4, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->c:I

    iput p5, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->f:F

    :goto_a
    iget-object p2, p0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->a:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p4

    if-ge p3, p4, :cond_23

    new-instance p3, Lcom/google/android/exoplayer2/ui/i;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p3, p4}, Lcom/google/android/exoplayer2/ui/i;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_23
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 38

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->b:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_e

    goto/16 :goto_4a0

    :cond_e
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v7

    sub-int v7, v3, v7

    if-le v7, v5, :cond_4a0

    if-gt v6, v4, :cond_2f

    goto/16 :goto_4a0

    :cond_2f
    sub-int v8, v7, v5

    iget v9, v0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->c:I

    iget v10, v0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->d:F

    invoke-static {v9, v10, v3, v8}, Lcom/google/android/exoplayer2/ui/j;->b(IFII)F

    move-result v9

    const/4 v10, 0x0

    cmpg-float v11, v9, v10

    if-gtz v11, :cond_40

    goto/16 :goto_4a0

    :cond_40
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    const/4 v13, 0x0

    :goto_45
    if-ge v13, v11, :cond_4a0

    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lr6/a;

    iget v15, v14, Lr6/a;->p:I

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const/high16 v12, -0x80000000

    if-eq v15, v12, :cond_91

    invoke-virtual {v14}, Lr6/a;->a()Lr6/a$a;

    move-result-object v15

    iget v10, v14, Lr6/a;->e:F

    move-object/from16 v19, v2

    const v2, -0x800001

    iput v2, v15, Lr6/a$a;->h:F

    iput v12, v15, Lr6/a$a;->i:I

    const/4 v2, 0x0

    iput-object v2, v15, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    iget v2, v14, Lr6/a;->f:I

    if-nez v2, :cond_75

    sub-float v2, v17, v10

    iput v2, v15, Lr6/a$a;->e:F

    const/4 v2, 0x0

    iput v2, v15, Lr6/a$a;->f:I

    goto :goto_7e

    :cond_75
    const/4 v2, 0x0

    neg-float v10, v10

    sub-float v10, v10, v17

    iput v10, v15, Lr6/a$a;->e:F

    const/4 v10, 0x1

    iput v10, v15, Lr6/a$a;->f:I

    :goto_7e
    iget v10, v14, Lr6/a;->g:I

    if-eqz v10, :cond_89

    const/4 v12, 0x2

    if-eq v10, v12, :cond_86

    goto :goto_8c

    :cond_86
    iput v2, v15, Lr6/a$a;->g:I

    goto :goto_8c

    :cond_89
    const/4 v12, 0x2

    iput v12, v15, Lr6/a$a;->g:I

    :goto_8c
    invoke-virtual {v15}, Lr6/a$a;->a()Lr6/a;

    move-result-object v14

    goto :goto_93

    :cond_91
    move-object/from16 v19, v2

    :goto_93
    iget v2, v14, Lr6/a;->n:I

    iget v10, v14, Lr6/a;->o:F

    invoke-static {v2, v10, v3, v8}, Lcom/google/android/exoplayer2/ui/j;->b(IFII)F

    move-result v2

    iget-object v10, v0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->a:Ljava/util/ArrayList;

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/google/android/exoplayer2/ui/i;

    iget-object v12, v0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->e:Lcom/google/android/exoplayer2/ui/a;

    iget v15, v0, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->f:F

    iget-object v0, v10, Lcom/google/android/exoplayer2/ui/i;->f:Landroid/text/TextPaint;

    move/from16 v28, v3

    iget-object v3, v14, Lr6/a;->d:Landroid/graphics/Bitmap;

    move/from16 v29, v8

    iget v8, v14, Lr6/a;->k:F

    move/from16 v30, v11

    iget v11, v14, Lr6/a;->j:F

    move/from16 v31, v13

    iget v13, v14, Lr6/a;->i:I

    move/from16 v20, v15

    iget v15, v14, Lr6/a;->h:F

    move/from16 v21, v2

    iget v2, v14, Lr6/a;->g:I

    move/from16 v32, v9

    iget v9, v14, Lr6/a;->f:I

    move-object/from16 v22, v0

    iget v0, v14, Lr6/a;->e:F

    move/from16 v23, v8

    iget-object v8, v14, Lr6/a;->b:Landroid/text/Layout$Alignment;

    move/from16 v24, v11

    iget-object v11, v14, Lr6/a;->a:Ljava/lang/CharSequence;

    move/from16 v25, v13

    if-nez v3, :cond_d7

    const/4 v13, 0x1

    goto :goto_d8

    :cond_d7
    const/4 v13, 0x0

    :goto_d8
    if-eqz v13, :cond_f3

    invoke-static {v11}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v26

    if-eqz v26, :cond_e7

    :goto_e0
    move/from16 v33, v4

    move/from16 v34, v5

    const/4 v15, 0x0

    goto/16 :goto_48b

    :cond_e7
    move/from16 v26, v15

    iget-boolean v15, v14, Lr6/a;->l:Z

    if-eqz v15, :cond_f0

    iget v14, v14, Lr6/a;->m:I

    goto :goto_f7

    :cond_f0
    iget v14, v12, Lcom/google/android/exoplayer2/ui/a;->c:I

    goto :goto_f7

    :cond_f3
    move/from16 v26, v15

    const/high16 v14, -0x1000000

    :goto_f7
    iget-object v15, v10, Lcom/google/android/exoplayer2/ui/i;->i:Ljava/lang/CharSequence;

    if-eq v15, v11, :cond_108

    if-eqz v15, :cond_104

    invoke-virtual {v15, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_104

    goto :goto_108

    :cond_104
    move/from16 v27, v2

    goto/16 :goto_1a1

    :cond_108
    :goto_108
    iget-object v15, v10, Lcom/google/android/exoplayer2/ui/i;->j:Landroid/text/Layout$Alignment;

    invoke-static {v15, v8}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_104

    iget-object v15, v10, Lcom/google/android/exoplayer2/ui/i;->k:Landroid/graphics/Bitmap;

    if-ne v15, v3, :cond_104

    iget v15, v10, Lcom/google/android/exoplayer2/ui/i;->l:F

    cmpl-float v15, v15, v0

    if-nez v15, :cond_104

    iget v15, v10, Lcom/google/android/exoplayer2/ui/i;->m:I

    if-ne v15, v9, :cond_104

    iget v15, v10, Lcom/google/android/exoplayer2/ui/i;->n:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    move/from16 v27, v2

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->o:F

    cmpl-float v2, v2, v26

    if-nez v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->p:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v2, v15}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->q:F

    cmpl-float v2, v2, v24

    if-nez v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->r:F

    cmpl-float v2, v2, v23

    if-nez v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->s:I

    iget v15, v12, Lcom/google/android/exoplayer2/ui/a;->a:I

    if-ne v2, v15, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->t:I

    iget v15, v12, Lcom/google/android/exoplayer2/ui/a;->b:I

    if-ne v2, v15, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->u:I

    if-ne v2, v14, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->w:I

    iget v15, v12, Lcom/google/android/exoplayer2/ui/a;->d:I

    if-ne v2, v15, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->v:I

    iget v15, v12, Lcom/google/android/exoplayer2/ui/a;->e:I

    if-ne v2, v15, :cond_1a1

    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    iget-object v15, v12, Lcom/google/android/exoplayer2/ui/a;->f:Landroid/graphics/Typeface;

    invoke-static {v2, v15}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->x:F

    cmpl-float v2, v2, v32

    if-nez v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->y:F

    cmpl-float v2, v2, v21

    if-nez v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->z:F

    cmpl-float v2, v2, v20

    if-nez v2, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->A:I

    if-ne v2, v4, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->B:I

    if-ne v2, v5, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->C:I

    if-ne v2, v6, :cond_1a1

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->D:I

    if-ne v2, v7, :cond_1a1

    invoke-virtual {v10, v1, v13}, Lcom/google/android/exoplayer2/ui/i;->a(Landroid/graphics/Canvas;Z)V

    goto/16 :goto_e0

    :cond_1a1
    :goto_1a1
    iput-object v11, v10, Lcom/google/android/exoplayer2/ui/i;->i:Ljava/lang/CharSequence;

    iput-object v8, v10, Lcom/google/android/exoplayer2/ui/i;->j:Landroid/text/Layout$Alignment;

    iput-object v3, v10, Lcom/google/android/exoplayer2/ui/i;->k:Landroid/graphics/Bitmap;

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->l:F

    iput v9, v10, Lcom/google/android/exoplayer2/ui/i;->m:I

    move/from16 v0, v27

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->n:I

    move/from16 v0, v26

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->o:F

    move/from16 v0, v25

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->p:I

    move/from16 v0, v24

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->q:F

    move/from16 v0, v23

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->r:F

    iget v0, v12, Lcom/google/android/exoplayer2/ui/a;->a:I

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->s:I

    iget v0, v12, Lcom/google/android/exoplayer2/ui/a;->b:I

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->t:I

    iput v14, v10, Lcom/google/android/exoplayer2/ui/i;->u:I

    iget v0, v12, Lcom/google/android/exoplayer2/ui/a;->d:I

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->w:I

    iget v0, v12, Lcom/google/android/exoplayer2/ui/a;->e:I

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->v:I

    iget-object v0, v12, Lcom/google/android/exoplayer2/ui/a;->f:Landroid/graphics/Typeface;

    move-object/from16 v2, v22

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    move/from16 v0, v32

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->x:F

    move/from16 v3, v21

    iput v3, v10, Lcom/google/android/exoplayer2/ui/i;->y:F

    move/from16 v3, v20

    iput v3, v10, Lcom/google/android/exoplayer2/ui/i;->z:F

    iput v4, v10, Lcom/google/android/exoplayer2/ui/i;->A:I

    iput v5, v10, Lcom/google/android/exoplayer2/ui/i;->B:I

    iput v6, v10, Lcom/google/android/exoplayer2/ui/i;->C:I

    iput v7, v10, Lcom/google/android/exoplayer2/ui/i;->D:I

    if-eqz v13, :cond_409

    iget-object v3, v10, Lcom/google/android/exoplayer2/ui/i;->i:Ljava/lang/CharSequence;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v10, Lcom/google/android/exoplayer2/ui/i;->i:Ljava/lang/CharSequence;

    instance-of v8, v3, Landroid/text/SpannableStringBuilder;

    if-eqz v8, :cond_1fc

    check-cast v3, Landroid/text/SpannableStringBuilder;

    goto :goto_203

    :cond_1fc
    new-instance v3, Landroid/text/SpannableStringBuilder;

    iget-object v8, v10, Lcom/google/android/exoplayer2/ui/i;->i:Ljava/lang/CharSequence;

    invoke-direct {v3, v8}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    :goto_203
    iget v8, v10, Lcom/google/android/exoplayer2/ui/i;->C:I

    iget v9, v10, Lcom/google/android/exoplayer2/ui/i;->A:I

    sub-int/2addr v8, v9

    iget v9, v10, Lcom/google/android/exoplayer2/ui/i;->D:I

    iget v11, v10, Lcom/google/android/exoplayer2/ui/i;->B:I

    sub-int/2addr v9, v11

    iget v11, v10, Lcom/google/android/exoplayer2/ui/i;->x:F

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v11, v10, Lcom/google/android/exoplayer2/ui/i;->x:F

    const/high16 v12, 0x3e000000    # 0.125f

    mul-float v11, v11, v12

    const/high16 v12, 0x3f000000    # 0.5f

    add-float/2addr v11, v12

    float-to-int v11, v11

    mul-int/lit8 v12, v11, 0x2

    sub-int v14, v8, v12

    iget v15, v10, Lcom/google/android/exoplayer2/ui/i;->q:F

    const v18, -0x800001

    cmpl-float v20, v15, v18

    if-eqz v20, :cond_22d

    int-to-float v14, v14

    mul-float v14, v14, v15

    float-to-int v14, v14

    :cond_22d
    move/from16 v23, v14

    const-string v14, "SubtitlePainter"

    if-gtz v23, :cond_241

    const-string v2, "Skipped drawing subtitle cue (insufficient space)"

    invoke-static {v14, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    move/from16 v32, v0

    move/from16 v33, v4

    move/from16 v34, v5

    :goto_23e
    const/4 v15, 0x0

    goto/16 :goto_488

    :cond_241
    iget v15, v10, Lcom/google/android/exoplayer2/ui/i;->y:F

    move/from16 v32, v0

    cmpl-float v15, v15, v16

    if-lez v15, :cond_260

    new-instance v15, Landroid/text/style/AbsoluteSizeSpan;

    iget v0, v10, Lcom/google/android/exoplayer2/ui/i;->y:F

    float-to-int v0, v0

    invoke-direct {v15, v0}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    move-object/from16 v22, v2

    move/from16 v33, v4

    const/4 v2, 0x0

    const/high16 v4, 0xff0000

    invoke-virtual {v3, v15, v2, v0, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_265

    :cond_260
    move-object/from16 v22, v2

    move/from16 v33, v4

    const/4 v2, 0x0

    :goto_265
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, v3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->w:I

    const/4 v15, 0x1

    if-ne v4, v15, :cond_28b

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    const-class v15, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v0, v2, v4, v15}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Landroid/text/style/ForegroundColorSpan;

    array-length v2, v4

    const/4 v15, 0x0

    :goto_27d
    if-ge v15, v2, :cond_28b

    move/from16 v21, v2

    aget-object v2, v4, v15

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v15, v15, 0x1

    move/from16 v2, v21

    goto :goto_27d

    :cond_28b
    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->t:I

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-lez v2, :cond_2c3

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->w:I

    if-eqz v2, :cond_29a

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2a0

    :cond_29a
    move/from16 v34, v5

    const/high16 v5, 0xff0000

    const/4 v15, 0x0

    goto :goto_2b4

    :cond_2a0
    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->t:I

    invoke-direct {v2, v4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    move/from16 v34, v5

    const/high16 v5, 0xff0000

    const/4 v15, 0x0

    invoke-virtual {v0, v2, v15, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2c5

    :goto_2b4
    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->t:I

    invoke-direct {v2, v4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    invoke-virtual {v3, v2, v15, v4, v5}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2c5

    :cond_2c3
    move/from16 v34, v5

    :goto_2c5
    iget-object v2, v10, Lcom/google/android/exoplayer2/ui/i;->j:Landroid/text/Layout$Alignment;

    if-nez v2, :cond_2cb

    sget-object v2, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    :cond_2cb
    move-object/from16 v24, v2

    new-instance v20, Landroid/text/StaticLayout;

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->d:F

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->e:F

    const/16 v27, 0x1

    move/from16 v25, v2

    move-object/from16 v21, v3

    move/from16 v26, v4

    invoke-direct/range {v20 .. v27}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    move-object/from16 v3, v20

    move/from16 v2, v23

    iput-object v3, v10, Lcom/google/android/exoplayer2/ui/i;->E:Landroid/text/StaticLayout;

    invoke-virtual {v3}, Landroid/text/Layout;->getHeight()I

    move-result v3

    iget-object v4, v10, Lcom/google/android/exoplayer2/ui/i;->E:Landroid/text/StaticLayout;

    invoke-virtual {v4}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v4

    const/4 v5, 0x0

    const/4 v15, 0x0

    :goto_2f0
    if-ge v5, v4, :cond_311

    move-object/from16 v35, v0

    iget-object v0, v10, Lcom/google/android/exoplayer2/ui/i;->E:Landroid/text/StaticLayout;

    invoke-virtual {v0, v5}, Landroid/text/Layout;->getLineWidth(I)F

    move-result v0

    move/from16 v20, v3

    move/from16 v23, v4

    float-to-double v3, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v0, v3

    invoke-static {v0, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    add-int/lit8 v5, v5, 0x1

    move/from16 v3, v20

    move/from16 v4, v23

    move-object/from16 v0, v35

    goto :goto_2f0

    :cond_311
    move-object/from16 v35, v0

    move/from16 v20, v3

    iget v0, v10, Lcom/google/android/exoplayer2/ui/i;->q:F

    const v18, -0x800001

    cmpl-float v0, v0, v18

    if-eqz v0, :cond_323

    if-ge v15, v2, :cond_323

    move/from16 v23, v2

    goto :goto_325

    :cond_323
    move/from16 v23, v15

    :goto_325
    add-int v23, v23, v12

    iget v0, v10, Lcom/google/android/exoplayer2/ui/i;->o:F

    cmpl-float v2, v0, v18

    if-eqz v2, :cond_356

    int-to-float v2, v8

    mul-float v2, v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->A:I

    add-int/2addr v0, v2

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->p:I

    const/4 v15, 0x1

    if-eq v3, v15, :cond_343

    const/4 v4, 0x2

    if-eq v3, v4, :cond_340

    goto :goto_349

    :cond_340
    sub-int v0, v0, v23

    goto :goto_349

    :cond_343
    const/4 v4, 0x2

    mul-int/lit8 v0, v0, 0x2

    sub-int v0, v0, v23

    div-int/2addr v0, v4

    :goto_349
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int v2, v0, v23

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->C:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_35f

    :cond_356
    const/4 v4, 0x2

    sub-int v8, v8, v23

    div-int/2addr v8, v4

    iget v0, v10, Lcom/google/android/exoplayer2/ui/i;->A:I

    add-int/2addr v0, v8

    add-int v2, v0, v23

    :goto_35f
    sub-int v23, v2, v0

    if-gtz v23, :cond_36a

    const-string v0, "Skipped drawing subtitle cue (invalid horizontal positioning)"

    invoke-static {v14, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_23e

    :cond_36a
    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->l:F

    const v18, -0x800001

    cmpl-float v3, v2, v18

    if-eqz v3, :cond_3cf

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->m:I

    if-nez v3, :cond_393

    int-to-float v3, v9

    mul-float v3, v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->B:I

    add-int/2addr v2, v3

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->n:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_389

    sub-int v2, v2, v20

    goto :goto_391

    :cond_389
    const/4 v15, 0x1

    if-ne v3, v15, :cond_391

    mul-int/lit8 v2, v2, 0x2

    sub-int v2, v2, v20

    div-int/2addr v2, v4

    :cond_391
    :goto_391
    const/4 v15, 0x0

    goto :goto_3c0

    :cond_393
    iget-object v2, v10, Lcom/google/android/exoplayer2/ui/i;->E:Landroid/text/StaticLayout;

    const/4 v15, 0x0

    invoke-virtual {v2, v15}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    iget-object v3, v10, Lcom/google/android/exoplayer2/ui/i;->E:Landroid/text/StaticLayout;

    invoke-virtual {v3, v15}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->l:F

    cmpl-float v4, v3, v16

    if-ltz v4, :cond_3b2

    int-to-float v2, v2

    mul-float v3, v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->B:I

    add-int/2addr v2, v3

    goto :goto_3c0

    :cond_3b2
    add-float v3, v3, v17

    int-to-float v2, v2

    mul-float v3, v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->D:I

    add-int/2addr v2, v3

    sub-int v2, v2, v20

    :goto_3c0
    add-int v3, v2, v20

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->D:I

    if-le v3, v4, :cond_3c9

    sub-int v2, v4, v20

    goto :goto_3db

    :cond_3c9
    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->B:I

    if-ge v2, v3, :cond_3db

    move v2, v3

    goto :goto_3db

    :cond_3cf
    const/4 v15, 0x0

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->D:I

    sub-int v2, v2, v20

    int-to-float v3, v9

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->z:F

    mul-float v3, v3, v4

    float-to-int v3, v3

    sub-int/2addr v2, v3

    :cond_3db
    :goto_3db
    new-instance v20, Landroid/text/StaticLayout;

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->d:F

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->e:F

    const/16 v27, 0x1

    move/from16 v25, v3

    move/from16 v26, v4

    invoke-direct/range {v20 .. v27}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    move-object/from16 v3, v20

    iput-object v3, v10, Lcom/google/android/exoplayer2/ui/i;->E:Landroid/text/StaticLayout;

    new-instance v20, Landroid/text/StaticLayout;

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->d:F

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->e:F

    move/from16 v25, v3

    move/from16 v26, v4

    move-object/from16 v21, v35

    invoke-direct/range {v20 .. v27}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    move-object/from16 v3, v20

    iput-object v3, v10, Lcom/google/android/exoplayer2/ui/i;->F:Landroid/text/StaticLayout;

    iput v0, v10, Lcom/google/android/exoplayer2/ui/i;->G:I

    iput v2, v10, Lcom/google/android/exoplayer2/ui/i;->H:I

    iput v11, v10, Lcom/google/android/exoplayer2/ui/i;->I:I

    goto/16 :goto_488

    :cond_409
    move/from16 v32, v0

    move/from16 v33, v4

    move/from16 v34, v5

    const/4 v15, 0x0

    iget-object v0, v10, Lcom/google/android/exoplayer2/ui/i;->k:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v10, Lcom/google/android/exoplayer2/ui/i;->k:Landroid/graphics/Bitmap;

    iget v2, v10, Lcom/google/android/exoplayer2/ui/i;->C:I

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->A:I

    sub-int/2addr v2, v3

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->D:I

    iget v5, v10, Lcom/google/android/exoplayer2/ui/i;->B:I

    sub-int/2addr v4, v5

    int-to-float v3, v3

    int-to-float v2, v2

    iget v8, v10, Lcom/google/android/exoplayer2/ui/i;->o:F

    mul-float v8, v8, v2

    add-float/2addr v8, v3

    int-to-float v3, v5

    int-to-float v4, v4

    iget v5, v10, Lcom/google/android/exoplayer2/ui/i;->l:F

    mul-float v5, v5, v4

    add-float/2addr v5, v3

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->q:F

    mul-float v2, v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->r:F

    const v18, -0x800001

    cmpl-float v9, v3, v18

    if-eqz v9, :cond_447

    mul-float v4, v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    goto :goto_459

    :cond_447
    int-to-float v3, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v4, v0

    mul-float v4, v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v0

    :goto_459
    iget v3, v10, Lcom/google/android/exoplayer2/ui/i;->p:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_461

    int-to-float v3, v2

    :goto_45f
    sub-float/2addr v8, v3

    goto :goto_468

    :cond_461
    const/4 v4, 0x1

    if-ne v3, v4, :cond_468

    div-int/lit8 v3, v2, 0x2

    int-to-float v3, v3

    goto :goto_45f

    :cond_468
    :goto_468
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v4, v10, Lcom/google/android/exoplayer2/ui/i;->n:I

    const/4 v12, 0x2

    if-ne v4, v12, :cond_474

    int-to-float v4, v0

    :goto_472
    sub-float/2addr v5, v4

    goto :goto_47b

    :cond_474
    const/4 v8, 0x1

    if-ne v4, v8, :cond_47b

    div-int/lit8 v4, v0, 0x2

    int-to-float v4, v4

    goto :goto_472

    :cond_47b
    :goto_47b
    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v4

    new-instance v5, Landroid/graphics/Rect;

    add-int/2addr v2, v3

    add-int/2addr v0, v4

    invoke-direct {v5, v3, v4, v2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v5, v10, Lcom/google/android/exoplayer2/ui/i;->J:Landroid/graphics/Rect;

    :goto_488
    invoke-virtual {v10, v1, v13}, Lcom/google/android/exoplayer2/ui/i;->a(Landroid/graphics/Canvas;Z)V

    :goto_48b
    add-int/lit8 v13, v31, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, v19

    move/from16 v3, v28

    move/from16 v8, v29

    move/from16 v11, v30

    move/from16 v9, v32

    move/from16 v4, v33

    move/from16 v5, v34

    const/4 v10, 0x0

    goto/16 :goto_45

    :cond_4a0
    :goto_4a0
    return-void
.end method
