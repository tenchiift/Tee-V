###### Class com.huawei.openalliance.ad.views.dialog.a (com.huawei.openalliance.ad.views.dialog.a)
.class public Lcom/huawei/openalliance/ad/views/dialog/a;
.super Ljava/lang/Object;


# static fields
.field public static final B:I = 0x0

.field private static final C:Ljava/lang/String; = "PPSDialogUtil"

.field public static final Code:F = 16.0f

.field public static final I:I = 0x10

.field public static final V:F = 6.0f

.field protected static final Z:I = 0x24


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;ILandroid/widget/ImageView;Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;I)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/views/dialog/a;->Code(Landroid/content/Context;ILandroid/widget/ImageView;Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;II)V

    return-void
.end method

.method public static Code(Landroid/content/Context;ILandroid/widget/ImageView;Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;II)V
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p3

    move/from16 v3, p4

    move/from16 v4, p5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    const-string v5, "PPSDialogUtil"

    const-string v9, "getRealOrientation orientation %s"

    invoke-static {v5, v9, v7}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_21

    if-eqz v2, :cond_21

    if-nez p2, :cond_26

    :cond_21
    const-string v7, "param is invalid, return"

    invoke-static {v5, v7}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_26
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getX()F

    move-result v9

    float-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    const/high16 v10, 0x42100000    # 36.0f

    invoke-static {v0, v10}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v10

    shr-int/lit8 v11, v10, 0x1

    add-int/2addr v11, v9

    int-to-float v12, v3

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->getViewWidthPercent()F

    move-result v14

    sub-float/2addr v13, v14

    mul-float v13, v13, v12

    float-to-double v12, v13

    const-wide/high16 v14, 0x3fe0000000000000L    # 0.5

    mul-double v12, v12, v14

    const/16 v16, 0x0

    const/high16 v8, 0x41800000    # 16.0f

    move-wide/from16 v17, v14

    invoke-static {v0, v8}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v14

    int-to-double v14, v14

    add-double/2addr v12, v14

    int-to-double v14, v10

    mul-double v14, v14, v17

    add-double/2addr v12, v14

    double-to-int v12, v12

    move-object/from16 v19, v7

    const/4 v13, 0x1

    int-to-double v6, v3

    const/16 p2, 0x1

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->getViewWidthPercent()F

    move-result v13

    move/from16 v20, v9

    float-to-double v8, v13

    mul-double v8, v8, v17

    add-double v8, v8, v17

    mul-double v8, v8, v6

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v0, v6}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v7

    int-to-double v6, v7

    sub-double/2addr v8, v6

    sub-double/2addr v8, v14

    double-to-int v6, v8

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x2

    new-array v13, v9, [Ljava/lang/Object;

    aput-object v7, v13, v16

    aput-object v8, v13, p2

    const-string v7, "locationX: %s, locationX2: %s"

    invoke-static {v5, v7, v13}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x3

    new-array v15, v14, [Ljava/lang/Object;

    aput-object v7, v15, v16

    aput-object v8, v15, p2

    aput-object v13, v15, v9

    const-string v7, "curImgX: %s, curImgWidth: %s, curImgCenter: %s"

    invoke-static {v5, v7, v15}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v7, 0xe

    const/4 v13, 0x1

    if-eq v13, v1, :cond_b2

    const/16 v8, 0x9

    if-ne v8, v1, :cond_b5

    :cond_b2
    move-object/from16 v1, v19

    goto :goto_ef

    :cond_b5
    move-object/from16 v1, v19

    invoke-virtual {v1, v7}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    div-int/lit8 v1, v3, 0x3

    const/high16 v6, 0x41800000    # 16.0f

    if-ge v11, v1, :cond_ca

    invoke-static {v0, v6}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v1

    sub-int v9, v20, v1

    goto :goto_e5

    :cond_ca
    mul-int/lit8 v1, v3, 0x2

    div-int/2addr v1, v14

    if-ge v11, v1, :cond_d8

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->getViewWith()I

    move-result v1

    const/4 v13, 0x1

    shr-int/2addr v1, v13

    sub-int v9, v11, v1

    goto :goto_e5

    :cond_d8
    add-int v9, v20, v10

    invoke-static {v0, v6}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v1, v9

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->getViewWith()I

    move-result v3

    sub-int v9, v1, v3

    :goto_e5
    int-to-float v1, v4

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v9, v0

    invoke-virtual {v2, v9}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->setPaddingStart(I)V

    return-void

    :goto_ef
    if-ge v11, v12, :cond_10e

    const-string v3, "curImgCenter < locationX"

    invoke-static {v5, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v0, v6}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v1

    sub-int v9, v20, v1

    int-to-float v1, v4

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v9, v0

    invoke-virtual {v2, v9}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->setPaddingStart(I)V

    return-void

    :cond_10e
    if-le v11, v6, :cond_141

    const-string v3, "curImgCenter > locationX2"

    invoke-static {v5, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    add-int v9, v20, v10

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v0, v6}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v1, v9

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->getViewWith()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v13, 0x1

    new-array v6, v13, [Ljava/lang/Object;

    aput-object v3, v6, v16

    const-string v3, "paddingStart: %s"

    invoke-static {v5, v3, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    int-to-float v3, v4

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v1, v0

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/views/PPSBaseDialogContentView;->setPaddingStart(I)V

    return-void

    :cond_141
    const-string v0, "locationX =< curImgCenter =< locationX2"

    invoke-static {v5, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
