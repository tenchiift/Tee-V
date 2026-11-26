###### Class com.google.android.exoplayer2.ui.WebViewSubtitleOutput (com.google.android.exoplayer2.ui.WebViewSubtitleOutput)
.class final Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Lcom/google/android/exoplayer2/ui/SubtitleView$a;


# instance fields
.field public final a:Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;

.field public final b:Landroid/webkit/WebView;

.field public c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation
.end field

.field public d:Lcom/google/android/exoplayer2/ui/a;

.field public e:F

.field public f:I

.field public g:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v1, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->c:Ljava/util/List;

    sget-object v1, Lcom/google/android/exoplayer2/ui/a;->g:Lcom/google/android/exoplayer2/ui/a;

    iput-object v1, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->d:Lcom/google/android/exoplayer2/ui/a;

    const v1, 0x3d5a511a    # 0.0533f

    iput v1, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->e:F

    const/4 v1, 0x0

    iput v1, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->f:I

    const v2, 0x3da3d70a    # 0.08f

    iput v2, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->g:F

    new-instance v2, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;

    invoke-direct {v2, p1, v1}, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->a:Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;

    new-instance v3, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput$1;

    invoke-direct {v3, p1, v0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v3, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->b:Landroid/webkit/WebView;

    invoke-virtual {v3, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Lcom/google/android/exoplayer2/ui/a;FIF)V
    .registers 12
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

    iput-object p2, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->d:Lcom/google/android/exoplayer2/ui/a;

    iput p3, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->e:F

    iput p4, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->f:I

    iput p5, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->g:F

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_13
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2d

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr6/a;

    iget-object v4, v3, Lr6/a;->d:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_27

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2a

    :cond_27
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_2d
    iget-object p1, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->c:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3b

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_40

    :cond_3b
    iput-object v0, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->c:Ljava/util/List;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->c()V

    :cond_40
    iget-object v0, p0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->a:Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/google/android/exoplayer2/ui/CanvasSubtitleOutput;->a(Ljava/util/List;Lcom/google/android/exoplayer2/ui/a;FIF)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b(IF)Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {p1, p2, v0, v1}, Lcom/google/android/exoplayer2/ui/j;->b(IFII)F

    move-result p1

    const p2, -0x800001

    cmpl-float p2, p1, p2

    if-nez p2, :cond_20

    const-string p1, "unset"

    return-object p1

    :cond_20
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    sget p1, Ld7/j0;->a:I

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v0, "%.2fpx"

    invoke-static {p1, v0, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final c()V
    .registers 51

    move-object/from16 v0, p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->d:Lcom/google/android/exoplayer2/ui/a;

    iget v2, v2, Lcom/google/android/exoplayer2/ui/a;->a:I

    invoke-static {v2}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v2

    iget v3, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->f:I

    iget v4, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->e:F

    invoke-virtual {v0, v3, v4}, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->b(IF)Ljava/lang/String;

    move-result-object v3

    const v4, 0x3f99999a    # 1.2f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-object v6, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->d:Lcom/google/android/exoplayer2/ui/a;

    iget v7, v6, Lcom/google/android/exoplayer2/ui/a;->d:I

    iget v6, v6, Lcom/google/android/exoplayer2/ui/a;->e:I

    const/4 v8, 0x4

    const-string v9, "unset"

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x1

    if-eq v7, v13, :cond_62

    if-eq v7, v12, :cond_53

    if-eq v7, v10, :cond_44

    if-eq v7, v8, :cond_35

    move-object v6, v9

    goto :goto_74

    :cond_35
    invoke-static {v6}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v6

    sget v7, Ld7/j0;->a:I

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "-0.05em -0.05em 0.15em "

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_74

    :cond_44
    invoke-static {v6}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v6

    sget v7, Ld7/j0;->a:I

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "0.06em 0.08em 0.15em "

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_74

    :cond_53
    invoke-static {v6}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v6

    sget v7, Ld7/j0;->a:I

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v7, "0.1em 0.12em 0.15em "

    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_74

    :cond_62
    invoke-static {v6}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v6

    new-array v7, v13, [Ljava/lang/Object;

    aput-object v6, v7, v11

    sget v6, Ld7/j0;->a:I

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v14, "1px 1px 0 %1$s, 1px -1px 0 %1$s, -1px 1px 0 %1$s, -1px -1px 0 %1$s"

    invoke-static {v6, v14, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    :goto_74
    new-array v7, v8, [Ljava/lang/Object;

    aput-object v2, v7, v11

    aput-object v3, v7, v13

    aput-object v5, v7, v12

    aput-object v6, v7, v10

    sget v2, Ld7/j0;->a:I

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "<body><div style=\'-webkit-user-select:none;position:fixed;top:0;bottom:0;left:0;right:0;color:%s;font-size:%s;line-height:%.2f;text-shadow:%s;\'>"

    invoke-static {v2, v3, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iget-object v3, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->d:Lcom/google/android/exoplayer2/ui/a;

    iget v3, v3, Lcom/google/android/exoplayer2/ui/a;->b:I

    invoke-static {v3}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "background-color:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ";"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, ".default_bg,.default_bg *"

    invoke-virtual {v2, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x0

    :goto_b1
    iget-object v7, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->c:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v5, v7, :cond_6d3

    iget-object v7, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->c:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lr6/a;

    iget v14, v7, Lr6/a;->h:F

    iget v15, v7, Lr6/a;->g:I

    const v16, 0x3f99999a    # 1.2f

    iget v4, v7, Lr6/a;->p:I

    const v17, -0x800001

    const/high16 v18, 0x42c80000    # 100.0f

    cmpl-float v19, v14, v17

    if-eqz v19, :cond_d8

    mul-float v14, v14, v18

    :goto_d5
    const/16 v19, 0x4

    goto :goto_db

    :cond_d8
    const/high16 v14, 0x42480000    # 50.0f

    goto :goto_d5

    :goto_db
    iget v8, v7, Lr6/a;->i:I

    const/16 v20, -0x32

    const/16 v21, -0x64

    if-eq v8, v13, :cond_ea

    if-eq v8, v12, :cond_e7

    const/4 v8, 0x0

    goto :goto_ec

    :cond_e7
    const/16 v8, -0x64

    goto :goto_ec

    :cond_ea
    const/16 v8, -0x32

    :goto_ec
    iget v10, v7, Lr6/a;->e:F

    const/high16 v23, 0x3f800000    # 1.0f

    const/16 v24, 0x0

    const/16 v25, 0x0

    const-string v11, "%.2f%%"

    cmpl-float v26, v10, v17

    if-eqz v26, :cond_15e

    iget v12, v7, Lr6/a;->f:I

    if-eq v12, v13, :cond_12f

    mul-float v10, v10, v18

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    new-array v12, v13, [Ljava/lang/Object;

    aput-object v10, v12, v25

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v10, v11, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    if-ne v4, v13, :cond_121

    if-eq v15, v13, :cond_11a

    const/4 v12, 0x2

    if-eq v15, v12, :cond_117

    const/4 v15, 0x0

    goto :goto_11d

    :cond_117
    const/16 v15, -0x64

    goto :goto_11d

    :cond_11a
    const/4 v12, 0x2

    const/16 v15, -0x32

    :goto_11d
    neg-int v15, v15

    move/from16 v21, v15

    goto :goto_12d

    :cond_121
    const/4 v12, 0x2

    if-eq v15, v13, :cond_12b

    if-eq v15, v12, :cond_129

    const/16 v20, 0x0

    goto :goto_12b

    :cond_129
    const/16 v20, -0x64

    :cond_12b
    :goto_12b
    move/from16 v21, v20

    :goto_12d
    const/4 v12, 0x0

    goto :goto_173

    :cond_12f
    const-string v12, "%.2fem"

    cmpl-float v15, v10, v24

    if-ltz v15, :cond_149

    mul-float v10, v10, v16

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    new-array v15, v13, [Ljava/lang/Object;

    aput-object v10, v15, v25

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v10, v12, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x0

    :goto_146
    const/16 v21, 0x0

    goto :goto_173

    :cond_149
    neg-float v10, v10

    sub-float v10, v10, v23

    mul-float v10, v10, v16

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    new-array v15, v13, [Ljava/lang/Object;

    aput-object v10, v15, v25

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v10, v12, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x1

    goto :goto_146

    :cond_15e
    iget v10, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->g:F

    sub-float v23, v23, v10

    mul-float v23, v23, v18

    invoke-static/range {v23 .. v23}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    new-array v12, v13, [Ljava/lang/Object;

    aput-object v10, v12, v25

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v10, v11, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    goto :goto_12d

    :goto_173
    iget v15, v7, Lr6/a;->j:F

    cmpl-float v17, v15, v17

    if-eqz v17, :cond_18c

    mul-float v15, v15, v18

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    move/from16 v17, v5

    new-array v5, v13, [Ljava/lang/Object;

    aput-object v15, v5, v25

    sget-object v15, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v15, v11, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_190

    :cond_18c
    move/from16 v17, v5

    const-string v5, "fit-content"

    :goto_190
    iget-object v11, v7, Lr6/a;->b:Landroid/text/Layout$Alignment;

    const-string v15, "start"

    const-string v20, "end"

    const-string v23, "center"

    if-nez v11, :cond_1a1

    move-object/from16 v28, v5

    move-object/from16 v11, v23

    const/4 v5, 0x1

    const/4 v13, 0x2

    goto :goto_1be

    :cond_1a1
    sget-object v27, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput$a;->a:[I

    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    aget v11, v27, v11

    if-eq v11, v13, :cond_1b9

    const/4 v13, 0x2

    if-eq v11, v13, :cond_1b4

    move-object/from16 v28, v5

    move-object/from16 v11, v23

    :goto_1b2
    const/4 v5, 0x1

    goto :goto_1be

    :cond_1b4
    move-object/from16 v28, v5

    move-object/from16 v11, v20

    goto :goto_1b2

    :cond_1b9
    const/4 v13, 0x2

    move-object/from16 v28, v5

    move-object v11, v15

    goto :goto_1b2

    :goto_1be
    if-eq v4, v5, :cond_1c8

    if-eq v4, v13, :cond_1c5

    const-string v5, "horizontal-tb"

    goto :goto_1ca

    :cond_1c5
    const-string v5, "vertical-lr"

    goto :goto_1ca

    :cond_1c8
    const-string v5, "vertical-rl"

    :goto_1ca
    iget v13, v7, Lr6/a;->n:I

    move-object/from16 v29, v5

    iget v5, v7, Lr6/a;->o:F

    invoke-virtual {v0, v13, v5}, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->b(IF)Ljava/lang/String;

    move-result-object v5

    iget-boolean v13, v7, Lr6/a;->l:Z

    if-eqz v13, :cond_1db

    iget v13, v7, Lr6/a;->m:I

    goto :goto_1df

    :cond_1db
    iget-object v13, v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->d:Lcom/google/android/exoplayer2/ui/a;

    iget v13, v13, Lcom/google/android/exoplayer2/ui/a;->c:I

    :goto_1df
    invoke-static {v13}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v13

    const-string v30, "right"

    const-string v31, "top"

    const-string v32, "left"

    move-object/from16 v33, v5

    const/4 v5, 0x1

    if-eq v4, v5, :cond_201

    const/4 v5, 0x2

    if-eq v4, v5, :cond_1fb

    if-eqz v12, :cond_1f5

    const-string v31, "bottom"

    :cond_1f5
    move-object/from16 v30, v31

    move-object/from16 v31, v32

    :cond_1f9
    :goto_1f9
    const/4 v5, 0x2

    goto :goto_204

    :cond_1fb
    if-eqz v12, :cond_1fe

    goto :goto_1f9

    :cond_1fe
    :goto_1fe
    move-object/from16 v30, v32

    goto :goto_1f9

    :cond_201
    if-eqz v12, :cond_1f9

    goto :goto_1fe

    :goto_204
    if-eq v4, v5, :cond_20d

    const/4 v5, 0x1

    if-ne v4, v5, :cond_20a

    goto :goto_20d

    :cond_20a
    const-string v5, "width"

    goto :goto_215

    :cond_20d
    :goto_20d
    const-string v5, "height"

    move/from16 v49, v21

    move/from16 v21, v8

    move/from16 v8, v49

    :goto_215
    iget-object v12, v7, Lr6/a;->a:Ljava/lang/CharSequence;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v32

    invoke-virtual/range {v32 .. v32}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v32

    move-object/from16 v34, v5

    invoke-virtual/range {v32 .. v32}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->density:F

    sget-object v32, Lcom/google/android/exoplayer2/ui/f;->a:Ljava/util/regex/Pattern;

    move/from16 v32, v5

    const-string v5, "</span>"

    move/from16 v35, v8

    const-string v8, ";\'>"

    move-object/from16 v36, v10

    const-string v10, ""

    if-nez v12, :cond_24e

    new-instance v12, Lcom/google/android/exoplayer2/ui/f$a;

    move-object/from16 v37, v11

    sget-object v11, Lq9/m0;->g:Lq9/m0;

    invoke-direct {v12, v10, v11}, Lcom/google/android/exoplayer2/ui/f$a;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    move-object/from16 v41, v3

    move-object/from16 v42, v6

    move-object/from16 v38, v10

    :goto_246
    move-object/from16 v39, v13

    move/from16 v40, v14

    move-object/from16 v43, v15

    goto/16 :goto_5cb

    :cond_24e
    move-object/from16 v37, v11

    instance-of v11, v12, Landroid/text/Spanned;

    if-nez v11, :cond_267

    new-instance v11, Lcom/google/android/exoplayer2/ui/f$a;

    invoke-static {v12}, Lcom/google/android/exoplayer2/ui/f;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    move-object/from16 v38, v10

    sget-object v10, Lq9/m0;->g:Lq9/m0;

    invoke-direct {v11, v12, v10}, Lcom/google/android/exoplayer2/ui/f$a;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    move-object/from16 v41, v3

    move-object/from16 v42, v6

    move-object v12, v11

    goto :goto_246

    :cond_267
    move-object/from16 v38, v10

    check-cast v12, Landroid/text/Spanned;

    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v11

    move-object/from16 v39, v13

    const-class v13, Landroid/text/style/BackgroundColorSpan;

    move/from16 v40, v14

    const/4 v14, 0x0

    invoke-interface {v12, v14, v11, v13}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [Landroid/text/style/BackgroundColorSpan;

    array-length v13, v11

    const/4 v14, 0x0

    :goto_283
    if-ge v14, v13, :cond_299

    aget-object v41, v11, v14

    invoke-virtual/range {v41 .. v41}, Landroid/text/style/BackgroundColorSpan;->getBackgroundColor()I

    move-result v41

    move-object/from16 v42, v11

    invoke-static/range {v41 .. v41}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v11, v42

    goto :goto_283

    :cond_299
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v10}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2a2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2e7

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Integer;

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    const-string v14, "bg_"

    invoke-static {v13, v14}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v41, v10

    const-string v10, ",."

    move/from16 v42, v13

    const-string v13, " *"

    move-object/from16 v43, v15

    const-string v15, "."

    invoke-static {v15, v14, v10, v14, v13}, Landroidx/mediarouter/media/x;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static/range {v42 .. v42}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v13

    sget v14, Ld7/j0;->a:I

    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v10, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v10, v41

    move-object/from16 v15, v43

    goto :goto_2a2

    :cond_2e7
    move-object/from16 v43, v15

    new-instance v10, Landroid/util/SparseArray;

    invoke-direct {v10}, Landroid/util/SparseArray;-><init>()V

    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v13

    const-class v14, Ljava/lang/Object;

    const/4 v15, 0x0

    invoke-interface {v12, v15, v13, v14}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v13

    array-length v14, v13

    const/4 v15, 0x0

    :goto_2fb
    if-ge v15, v14, :cond_543

    move-object/from16 v41, v3

    aget-object v3, v13, v15

    move-object/from16 v42, v6

    instance-of v6, v3, Landroid/text/style/StrikethroughSpan;

    const/16 v44, 0x0

    if-eqz v6, :cond_319

    const-string v45, "<span style=\'text-decoration:line-through;\'>"

    move-object/from16 v46, v45

    move/from16 v45, v6

    move-object/from16 v6, v46

    move-object/from16 v46, v13

    :goto_313
    move/from16 v47, v14

    :goto_315
    move/from16 v48, v15

    goto/16 :goto_486

    :cond_319
    move/from16 v45, v6

    instance-of v6, v3, Landroid/text/style/ForegroundColorSpan;

    if-eqz v6, :cond_337

    move-object v6, v3

    check-cast v6, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v6}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    move-result v6

    invoke-static {v6}, La1/h;->q(I)Ljava/lang/String;

    move-result-object v6

    sget v46, Ld7/j0;->a:I

    sget-object v46, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object/from16 v46, v13

    const-string v13, "<span style=\'color:"

    invoke-static {v13, v6, v8}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_313

    :cond_337
    move-object/from16 v46, v13

    instance-of v6, v3, Landroid/text/style/BackgroundColorSpan;

    if-eqz v6, :cond_353

    move-object v6, v3

    check-cast v6, Landroid/text/style/BackgroundColorSpan;

    invoke-virtual {v6}, Landroid/text/style/BackgroundColorSpan;->getBackgroundColor()I

    move-result v6

    sget v13, Ld7/j0;->a:I

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "<span class=\'bg_"

    move/from16 v47, v14

    const-string v14, "\'>"

    invoke-static {v6, v13, v14}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_315

    :cond_353
    move/from16 v47, v14

    instance-of v6, v3, Lv6/a;

    if-eqz v6, :cond_35c

    const-string v6, "<span style=\'text-combine-upright:all;\'>"

    goto :goto_315

    :cond_35c
    instance-of v6, v3, Landroid/text/style/AbsoluteSizeSpan;

    if-eqz v6, :cond_38c

    move-object v6, v3

    check-cast v6, Landroid/text/style/AbsoluteSizeSpan;

    invoke-virtual {v6}, Landroid/text/style/AbsoluteSizeSpan;->getDip()Z

    move-result v13

    if-eqz v13, :cond_36f

    invoke-virtual {v6}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    move-result v6

    int-to-float v6, v6

    goto :goto_376

    :cond_36f
    invoke-virtual {v6}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v6, v32

    :goto_376
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/Object;

    const/16 v25, 0x0

    aput-object v6, v14, v25

    sget v6, Ld7/j0;->a:I

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "<span style=\'font-size:%.2fpx;\'>"

    invoke-static {v6, v13, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto :goto_315

    :cond_38c
    instance-of v6, v3, Landroid/text/style/RelativeSizeSpan;

    if-eqz v6, :cond_3b0

    move-object v6, v3

    check-cast v6, Landroid/text/style/RelativeSizeSpan;

    invoke-virtual {v6}, Landroid/text/style/RelativeSizeSpan;->getSizeChange()F

    move-result v6

    mul-float v6, v6, v18

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const/4 v13, 0x1

    new-array v14, v13, [Ljava/lang/Object;

    const/16 v25, 0x0

    aput-object v6, v14, v25

    sget v6, Ld7/j0;->a:I

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "<span style=\'font-size:%.2f%%;\'>"

    invoke-static {v6, v13, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_315

    :cond_3b0
    instance-of v6, v3, Landroid/text/style/TypefaceSpan;

    if-eqz v6, :cond_3d1

    move-object v6, v3

    check-cast v6, Landroid/text/style/TypefaceSpan;

    invoke-virtual {v6}, Landroid/text/style/TypefaceSpan;->getFamily()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3cb

    sget v13, Ld7/j0;->a:I

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "<span style=\'font-family:\""

    const-string v14, "\";\'>"

    invoke-static {v13, v6, v14}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_315

    :cond_3cb
    :goto_3cb
    move/from16 v48, v15

    move-object/from16 v6, v44

    goto/16 :goto_486

    :cond_3d1
    instance-of v6, v3, Landroid/text/style/StyleSpan;

    if-eqz v6, :cond_3f2

    move-object v6, v3

    check-cast v6, Landroid/text/style/StyleSpan;

    invoke-virtual {v6}, Landroid/text/style/StyleSpan;->getStyle()I

    move-result v6

    const/4 v13, 0x1

    if-eq v6, v13, :cond_3ee

    const/4 v13, 0x2

    if-eq v6, v13, :cond_3ea

    const/4 v13, 0x3

    if-eq v6, v13, :cond_3e6

    goto :goto_3cb

    :cond_3e6
    const-string v6, "<b><i>"

    goto/16 :goto_315

    :cond_3ea
    const-string v6, "<i>"

    goto/16 :goto_315

    :cond_3ee
    const-string v6, "<b>"

    goto/16 :goto_315

    :cond_3f2
    instance-of v6, v3, Lv6/c;

    if-eqz v6, :cond_411

    move-object v6, v3

    check-cast v6, Lv6/c;

    iget v6, v6, Lv6/c;->b:I

    const/4 v13, -0x1

    if-eq v6, v13, :cond_40d

    const/4 v13, 0x1

    if-eq v6, v13, :cond_409

    const/4 v13, 0x2

    if-eq v6, v13, :cond_405

    goto :goto_3cb

    :cond_405
    const-string v6, "<ruby style=\'ruby-position:under;\'>"

    goto/16 :goto_315

    :cond_409
    const-string v6, "<ruby style=\'ruby-position:over;\'>"

    goto/16 :goto_315

    :cond_40d
    const-string v6, "<ruby style=\'ruby-position:unset;\'>"

    goto/16 :goto_315

    :cond_411
    instance-of v6, v3, Landroid/text/style/UnderlineSpan;

    if-eqz v6, :cond_419

    const-string v6, "<u>"

    goto/16 :goto_315

    :cond_419
    instance-of v6, v3, Lv6/d;

    if-eqz v6, :cond_3cb

    move-object v6, v3

    check-cast v6, Lv6/d;

    iget v13, v6, Lv6/d;->a:I

    iget v14, v6, Lv6/d;->b:I

    move/from16 v48, v15

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x1

    if-eq v14, v0, :cond_438

    const/4 v0, 0x2

    if-eq v14, v0, :cond_432

    goto :goto_43e

    :cond_432
    const-string v14, "open "

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_43e

    :cond_438
    const/4 v0, 0x2

    const-string v14, "filled "

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_43e
    if-eqz v13, :cond_45e

    const/4 v14, 0x1

    if-eq v13, v14, :cond_458

    if-eq v13, v0, :cond_452

    const/4 v0, 0x3

    if-eq v13, v0, :cond_44c

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_463

    :cond_44c
    const-string v0, "sesame"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_463

    :cond_452
    const-string v0, "dot"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_463

    :cond_458
    const-string v0, "circle"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_463

    :cond_45e
    const-string v0, "none"

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_463
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget v6, v6, Lv6/d;->c:I

    const/4 v13, 0x2

    if-eq v6, v13, :cond_46f

    const-string v6, "over right"

    goto :goto_471

    :cond_46f
    const-string v6, "under left"

    :goto_471
    new-array v14, v13, [Ljava/lang/Object;

    const/16 v25, 0x0

    aput-object v0, v14, v25

    const/16 v27, 0x1

    aput-object v6, v14, v27

    sget v0, Ld7/j0;->a:I

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v6, "<span style=\'-webkit-text-emphasis-style:%1$s;text-emphasis-style:%1$s;-webkit-text-emphasis-position:%2$s;text-emphasis-position:%2$s;display:inline-block;\'>"

    invoke-static {v0, v6, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v6, v0

    :goto_486
    if-nez v45, :cond_4ae

    instance-of v0, v3, Landroid/text/style/ForegroundColorSpan;

    if-nez v0, :cond_4ae

    instance-of v0, v3, Landroid/text/style/BackgroundColorSpan;

    if-nez v0, :cond_4ae

    instance-of v0, v3, Lv6/a;

    if-nez v0, :cond_4ae

    instance-of v0, v3, Landroid/text/style/AbsoluteSizeSpan;

    if-nez v0, :cond_4ae

    instance-of v0, v3, Landroid/text/style/RelativeSizeSpan;

    if-nez v0, :cond_4ae

    instance-of v0, v3, Lv6/d;

    if-eqz v0, :cond_4a1

    goto :goto_4ae

    :cond_4a1
    instance-of v0, v3, Landroid/text/style/TypefaceSpan;

    if-eqz v0, :cond_4b3

    move-object v0, v3

    check-cast v0, Landroid/text/style/TypefaceSpan;

    invoke-virtual {v0}, Landroid/text/style/TypefaceSpan;->getFamily()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4b0

    :cond_4ae
    :goto_4ae
    move-object v0, v5

    goto :goto_4f9

    :cond_4b0
    :goto_4b0
    move-object/from16 v0, v44

    goto :goto_4f9

    :cond_4b3
    instance-of v0, v3, Landroid/text/style/StyleSpan;

    if-eqz v0, :cond_4d1

    move-object v0, v3

    check-cast v0, Landroid/text/style/StyleSpan;

    invoke-virtual {v0}, Landroid/text/style/StyleSpan;->getStyle()I

    move-result v0

    const/4 v13, 0x1

    if-eq v0, v13, :cond_4ce

    const/4 v13, 0x2

    if-eq v0, v13, :cond_4cb

    const/4 v13, 0x3

    if-eq v0, v13, :cond_4c8

    goto :goto_4b0

    :cond_4c8
    const-string v44, "</i></b>"

    goto :goto_4b0

    :cond_4cb
    const-string v44, "</i>"

    goto :goto_4b0

    :cond_4ce
    const-string v44, "</b>"

    goto :goto_4b0

    :cond_4d1
    instance-of v0, v3, Lv6/c;

    if-eqz v0, :cond_4f2

    move-object v0, v3

    check-cast v0, Lv6/c;

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "<rt>"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lv6/c;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/google/android/exoplayer2/ui/f;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "</rt></ruby>"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v44

    goto :goto_4b0

    :cond_4f2
    instance-of v0, v3, Landroid/text/style/UnderlineSpan;

    if-eqz v0, :cond_4b0

    const-string v44, "</u>"

    goto :goto_4b0

    :goto_4f9
    invoke-interface {v12, v3}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v13

    invoke-interface {v12, v3}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v3

    if-eqz v6, :cond_535

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v14, Lcom/google/android/exoplayer2/ui/f$b;

    invoke-direct {v14, v13, v6, v3, v0}, Lcom/google/android/exoplayer2/ui/f$b;-><init>(ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v10, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/ui/f$c;

    if-nez v0, :cond_51b

    new-instance v0, Lcom/google/android/exoplayer2/ui/f$c;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/ui/f$c;-><init>()V

    invoke-virtual {v10, v13, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_51b
    iget-object v0, v0, Lcom/google/android/exoplayer2/ui/f$c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/ui/f$c;

    if-nez v0, :cond_530

    new-instance v0, Lcom/google/android/exoplayer2/ui/f$c;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/ui/f$c;-><init>()V

    invoke-virtual {v10, v3, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_530
    iget-object v0, v0, Lcom/google/android/exoplayer2/ui/f$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_535
    add-int/lit8 v15, v48, 0x1

    move-object/from16 v0, p0

    move-object/from16 v3, v41

    move-object/from16 v6, v42

    move-object/from16 v13, v46

    move/from16 v14, v47

    goto/16 :goto_2fb

    :cond_543
    move-object/from16 v41, v3

    move-object/from16 v42, v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_552
    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    move-result v13

    if-ge v3, v13, :cond_5b3

    invoke-virtual {v10, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v13

    invoke-interface {v12, v6, v13}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-static {v6}, Lcom/google/android/exoplayer2/ui/f;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/exoplayer2/ui/f$c;

    iget-object v14, v6, Lcom/google/android/exoplayer2/ui/f$c;->b:Ljava/util/ArrayList;

    iget-object v15, v6, Lcom/google/android/exoplayer2/ui/f$c;->a:Ljava/util/ArrayList;

    move/from16 v18, v3

    sget-object v3, Lcom/google/android/exoplayer2/ui/f$b;->f:Lcom/google/android/exoplayer2/ui/h;

    invoke-static {v14, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    iget-object v3, v6, Lcom/google/android/exoplayer2/ui/f$c;->b:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v14, 0x0

    :goto_57f
    if-ge v14, v6, :cond_595

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v32

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v44, v3

    move-object/from16 v3, v32

    check-cast v3, Lcom/google/android/exoplayer2/ui/f$b;

    iget-object v3, v3, Lcom/google/android/exoplayer2/ui/f$b;->d:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v44

    goto :goto_57f

    :cond_595
    sget-object v3, Lcom/google/android/exoplayer2/ui/f$b;->e:Lcom/google/android/exoplayer2/ui/g;

    invoke-static {v15, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v6, 0x0

    :goto_59f
    if-ge v6, v3, :cond_5af

    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    add-int/lit8 v6, v6, 0x1

    check-cast v14, Lcom/google/android/exoplayer2/ui/f$b;

    iget-object v14, v14, Lcom/google/android/exoplayer2/ui/f$b;->c:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_59f

    :cond_5af
    add-int/lit8 v3, v18, 0x1

    move v6, v13

    goto :goto_552

    :cond_5b3
    invoke-interface {v12}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-interface {v12, v6, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v3}, Lcom/google/android/exoplayer2/ui/f;->a(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v12, Lcom/google/android/exoplayer2/ui/f$a;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v12, v0, v11}, Lcom/google/android/exoplayer2/ui/f$a;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    :goto_5cb
    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5d3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5ff

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_5fa

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5f8

    goto :goto_5fa

    :cond_5f8
    const/4 v3, 0x0

    goto :goto_5fb

    :cond_5fa
    :goto_5fa
    const/4 v3, 0x1

    :goto_5fb
    invoke-static {v3}, Ld7/a;->d(Z)V

    goto :goto_5d3

    :cond_5ff
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static/range {v40 .. v40}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static/range {v35 .. v35}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v11, v7, Lr6/a;->q:F

    cmpl-float v13, v11, v24

    if-eqz v13, :cond_638

    const/4 v13, 0x2

    const/4 v14, 0x1

    if-eq v4, v13, :cond_61f

    if-ne v4, v14, :cond_61c

    goto :goto_61f

    :cond_61c
    const-string v4, "skewX"

    goto :goto_621

    :cond_61f
    :goto_61f
    const-string v4, "skewY"

    :goto_621
    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    new-array v15, v13, [Ljava/lang/Object;

    const/16 v25, 0x0

    aput-object v4, v15, v25

    aput-object v11, v15, v14

    sget v4, Ld7/j0;->a:I

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v11, "%s(%.2fdeg)"

    invoke-static {v4, v11, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_63d

    :cond_638
    const/4 v14, 0x1

    const/16 v25, 0x0

    move-object/from16 v4, v38

    :goto_63d
    const/16 v11, 0xe

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v0, v11, v25

    aput-object v31, v11, v14

    const/16 v26, 0x2

    aput-object v3, v11, v26

    const/16 v22, 0x3

    aput-object v30, v11, v22

    aput-object v36, v11, v19

    const/4 v0, 0x5

    aput-object v34, v11, v0

    const/4 v0, 0x6

    aput-object v28, v11, v0

    const/4 v0, 0x7

    aput-object v37, v11, v0

    const/16 v0, 0x8

    aput-object v29, v11, v0

    const/16 v0, 0x9

    aput-object v33, v11, v0

    const/16 v0, 0xa

    aput-object v39, v11, v0

    const/16 v0, 0xb

    aput-object v6, v11, v0

    const/16 v0, 0xc

    aput-object v10, v11, v0

    const/16 v0, 0xd

    aput-object v4, v11, v0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v3, "<div style=\'position:absolute;z-index:%s;%s:%.2f%%;%s:%s;%s:%s;text-align:%s;writing-mode:%s;font-size:%s;background-color:%s;transform:translate(%s%%,%s%%)%s;\'>"

    invoke-static {v0, v3, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "<span class=\'default_bg\'>"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v7, Lr6/a;->c:Landroid/text/Layout$Alignment;

    iget-object v3, v12, Lcom/google/android/exoplayer2/ui/f$a;->a:Ljava/lang/String;

    if-eqz v0, :cond_6b8

    sget-object v4, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v4, v0

    const/4 v13, 0x1

    if-eq v0, v13, :cond_69a

    const/4 v13, 0x2

    if-eq v0, v13, :cond_697

    move-object/from16 v15, v23

    goto :goto_69d

    :cond_697
    move-object/from16 v15, v20

    goto :goto_69d

    :cond_69a
    const/4 v13, 0x2

    move-object/from16 v15, v43

    :goto_69d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "<span style=\'display:inline-block; text-align:"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6bc

    :cond_6b8
    const/4 v13, 0x2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_6bc
    const-string v0, "</span></div>"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v17, 0x1

    move-object/from16 v3, v41

    move-object/from16 v6, v42

    const v4, 0x3f99999a    # 1.2f

    const/4 v8, 0x4

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v12, 0x2

    const/4 v13, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_b1

    :cond_6d3
    const-string v0, "</div></body></html>"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "<html><head><style>"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6e7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_70a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "{"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "}"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6e7

    :cond_70a
    const-string v2, "</style></head>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const/4 v13, 0x1

    invoke-static {v0, v13}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const-string v1, "text/html"

    const-string v2, "base64"

    move-object/from16 v3, p0

    iget-object v4, v3, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->b:Landroid/webkit/WebView;

    invoke-virtual {v4, v0, v1, v2}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    move p2, p1

    move-object p1, p0

    if-eqz p2, :cond_12

    iget-object p2, p1, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->c:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_12

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput;->c()V

    :cond_12
    return-void
.end method

###### Class com.google.android.exoplayer2.ui.WebViewSubtitleOutput.AnonymousClass1 (com.google.android.exoplayer2.ui.WebViewSubtitleOutput$1)
.class Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput$1;
.super Landroid/webkit/WebView;


# virtual methods
.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    invoke-super {p0, p1}, Landroid/webkit/WebView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x0

    return p1
.end method

.method public final performClick()Z
    .registers 2

    invoke-super {p0}, Landroid/webkit/WebView;->performClick()Z

    const/4 v0, 0x0

    return v0
.end method

###### Class com.google.android.exoplayer2.ui.WebViewSubtitleOutput.a (com.google.android.exoplayer2.ui.WebViewSubtitleOutput$a)
.class public final synthetic Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Landroid/text/Layout$Alignment;->values()[Landroid/text/Layout$Alignment;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput$a;->a:[I

    :try_start_9
    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput$a;->a:[I

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/google/android/exoplayer2/ui/WebViewSubtitleOutput$a;->a:[I

    sget-object v1, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method
