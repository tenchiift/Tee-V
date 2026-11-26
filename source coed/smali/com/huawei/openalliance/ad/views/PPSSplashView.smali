###### Class com.huawei.openalliance.ad.views.PPSSplashView (com.huawei.openalliance.ad.views.PPSSplashView)
.class public Lcom/huawei/openalliance/ad/views/PPSSplashView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/ka;
.implements Lcom/huawei/hms/ads/km;


# instance fields
.field private A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

.field protected B:Lcom/huawei/hms/ads/ec;

.field protected C:J

.field Code:Lcom/huawei/openalliance/ad/views/SloganView;

.field private D:Landroid/view/View;

.field private E:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

.field private F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

.field private G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

.field private H:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

.field I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

.field private J:Lcom/huawei/openalliance/ad/views/PPSSplashView$b;

.field private K:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private L:I

.field V:Landroid/widget/RelativeLayout;

.field private a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

.field private b:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

.field private c:Lcom/huawei/hms/ads/fs;

.field private d:Lcom/huawei/hms/ads/jb;

.field private e:Lcom/huawei/openalliance/ad/inter/listeners/b;

.field private f:Lcom/huawei/openalliance/ad/inter/listeners/a;

.field private g:Z

.field private h:I

.field private i:Landroid/graphics/Bitmap;

.field private j:Landroid/view/View;

.field private k:Lcom/huawei/hms/ads/kc;

.field private l:I

.field private m:Ljava/lang/String;

.field private n:I

.field private o:I

.field private p:I

.field private q:I

.field private r:I

.field private s:I

.field private t:Landroid/view/View;

.field private u:Z

.field private v:I

.field private final w:Ljava/lang/String;

.field private x:I

.field private y:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

.field private z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x8

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->L:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->g:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->l:I

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->n:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->o:I

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->s:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->u:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->v:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "skip_btn_delay_id_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->w:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0x8

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->L:I

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->g:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->l:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->n:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->o:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->s:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->u:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->v:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "skip_btn_delay_id_"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->w:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x8

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->L:I

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->g:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->l:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->n:I

    const/4 p3, 0x1

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->o:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->s:I

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->u:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->v:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "skip_btn_delay_id_"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->w:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method private B()V
    .registers 13

    const-string v0, "PPSSplashView"

    :try_start_2
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->j:Landroid/view/View;

    if-nez v1, :cond_1d

    sget v1, Lcom/huawei/hms/ads/splash/R$id;->hiad_logo_stub:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewStub;

    invoke-virtual {v1}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->j:Landroid/view/View;

    sget v2, Lcom/huawei/hms/ads/splash/R$id;->hiad_full_logo_region:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setId(I)V

    goto :goto_1d

    :catch_1a
    move-exception v1

    goto/16 :goto_13a

    :cond_1d
    :goto_1d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->j:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v6, v2, :cond_6c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->L()V

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    if-lez v2, :cond_133

    const-string v2, "left: %s, top: %s, right: %s"

    iget v7, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v7, v3, v5

    aput-object v8, v3, v6

    aput-object v9, v3, v4

    invoke-static {v0, v2, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    add-int/2addr v3, v4

    iget v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget v5, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_65
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->j:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_133

    :cond_6c
    const-string v2, "showFullModeLogo, orientation: %s, leftNotchHeight: %s"

    iget-object v7, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    new-array v9, v4, [Ljava/lang/Object;

    aput-object v7, v9, v5

    aput-object v8, v9, v6

    invoke-static {v0, v2, v9}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v2, "left:%s, top:%s, right:%s, leftNotchHeight:%s"

    iget v7, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v8, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget v9, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v10, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v11, 0x4

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v7, v11, v5

    aput-object v8, v11, v6

    aput-object v9, v11, v4

    aput-object v10, v11, v3

    invoke-static {v0, v2, v11}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_db

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    if-lez v2, :cond_db

    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result v2

    if-eqz v2, :cond_cc

    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    goto :goto_122

    :cond_cc
    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    add-int/2addr v2, v3

    iget v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    :goto_d5
    iget v5, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_122

    :cond_db
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_103

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_122

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v2

    if-ne v2, v6, :cond_122

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/m;->B(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_122

    :cond_103
    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result v2

    if-eqz v2, :cond_115

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    goto :goto_122

    :cond_115
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result v2

    iget v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    goto :goto_d5

    :cond_122
    :goto_122
    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    goto/16 :goto_65

    :cond_133
    :goto_133
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->D()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->S()V
    :try_end_139
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_2 .. :try_end_139} :catch_14c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_139} :catch_1a

    return-void

    :goto_13a
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "showFullModeLogo "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_148
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_14f

    :catch_14c
    const-string v1, "showFullModeLogo res not found"

    goto :goto_148

    :goto_14f
    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->d()V

    return-void
.end method

.method private C()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->j:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSSplashView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private Code(Ljava/lang/String;ILjava/lang/String;ZFI)Lcom/huawei/openalliance/ad/views/PPSSkipButton;
    .registers 20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->I()I

    move-result v5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->L()V

    const/4 v0, 0x1

    if-ne v0, v4, :cond_29

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget v9, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    const/4 v12, 0x0

    move-object v3, p1

    move v6, p2

    move-object/from16 v7, p3

    move/from16 v8, p4

    move/from16 v10, p5

    move/from16 v11, p6

    invoke-direct/range {v1 .. v12}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;-><init>(Landroid/content/Context;Ljava/lang/String;IIILjava/lang/String;ZIFIZ)V

    goto :goto_69

    :cond_29
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v1, v6, v7

    aput-object v2, v6, v0

    const/4 v1, 0x2

    aput-object v3, v6, v1

    const-string v1, "PPSSplashView"

    const-string v2, "createSkipAdButton, orientation: %s, leftNotchHeight: %s, rightNotchHeight: %s"

    invoke-static {v1, v2, v6}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    if-lez v1, :cond_52

    const/4 v12, 0x1

    :goto_50
    move v9, v1

    goto :goto_56

    :cond_52
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    const/4 v12, 0x0

    goto :goto_50

    :goto_56
    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move-object v3, p1

    move v6, p2

    move-object/from16 v7, p3

    move/from16 v8, p4

    move/from16 v10, p5

    move/from16 v11, p6

    invoke-direct/range {v1 .. v12}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;-><init>(Landroid/content/Context;Ljava/lang/String;IIILjava/lang/String;ZIFIZ)V

    :goto_69
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->setAdMediator(Lcom/huawei/hms/ads/fs;)V

    return-object v1
.end method

.method private Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->S()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    return-object p2

    :cond_7
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->a()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_14
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->z()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private Code(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->K:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/utils/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_12

    return-object v0

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->x()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_24

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->x()Ljava/lang/String;

    move-result-object p1

    :cond_24
    return-object p1
.end method

.method private Code(ILjava/lang/String;Z)V
    .registers 6

    const-string v0, "PPSSplashView"

    const-string v1, "showClickButton"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->setDesc(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->setOrientation(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {p2, p3, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->Code(ZI)V

    if-eqz p1, :cond_31

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_31
    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/hms/ads/ip;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/ip;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/ka;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->d:Lcom/huawei/hms/ads/jb;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/m;->I(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->x:I

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSSplashView$b;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/views/PPSSplashView$b;-><init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;Lcom/huawei/openalliance/ad/views/PPSSplashView$1;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->J:Lcom/huawei/openalliance/ad/views/PPSSplashView$b;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/inter/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->J:Lcom/huawei/openalliance/ad/views/PPSSplashView$b;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/d;->Code(Lcom/huawei/openalliance/ad/inter/d$b;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;[I[I)V
    .registers 10

    const/4 v0, 0x2

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v1

    if-eqz v1, :cond_6b

    if-nez p1, :cond_10

    goto :goto_6b

    :cond_10
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    if-eqz v1, :cond_48

    const/4 v1, 0x0

    aget v2, p2, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aget v4, p2, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v5, v0, [Ljava/lang/Object;

    aput-object v2, v5, v1

    aput-object v4, v5, v3

    const-string v2, "PPSSplashView"

    const-string v4, "addComplianceDialog, loc: %s, %s"

    invoke-static {v2, v4, v5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    aget v4, p3, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aget v5, p3, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v4, v0, v1

    aput-object v5, v0, v3

    const-string v1, "addComplianceDialog, size: %s, %s"

    invoke-static {v2, v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_48
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v1, Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p2, p3}, Lcom/huawei/openalliance/ad/views/dialog/PPSAdvertiserInfoDialog;-><init>(Landroid/content/Context;[I[I)V

    invoke-virtual {p0, v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setScreenWidth(I)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setScreenHeight(I)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/views/dialog/PPSBaseDialog;->setAdContent(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_6b
    :goto_6b
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->S()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSSplashView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;[I[I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;[I[I)V

    return-void
.end method

.method private Code(ZI)V
    .registers 8

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSSplashView"

    const-string v4, "showNewStyle, cfg= %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->K:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v2, p2}, Lcom/huawei/openalliance/ad/utils/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->K:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v2, :cond_24

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v2

    goto :goto_25

    :cond_24
    const/4 v2, 0x0

    :goto_25
    const/4 v4, 0x4

    if-ne v1, p2, :cond_54

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    if-nez p2, :cond_2e

    goto/16 :goto_d6

    :cond_2e
    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setOrientation(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setShowLogo(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    :goto_50
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_54
    const/4 v1, 0x2

    if-ne v1, p2, :cond_80

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    if-nez p2, :cond_5d

    goto/16 :goto_d6

    :cond_5d
    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setOrientation(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setShowLogo(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    goto :goto_50

    :cond_80
    const/4 v1, 0x3

    if-ne v1, p2, :cond_ab

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->H:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    if-nez p2, :cond_88

    goto :goto_d6

    :cond_88
    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->H:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Z(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->H:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setOrientation(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->H:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setShowLogo(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->H:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    goto :goto_50

    :cond_ab
    if-ne v4, p2, :cond_d6

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    if-nez p2, :cond_b2

    goto :goto_d6

    :cond_b2
    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setOrientation(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseStyleView;->setShowLogo(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    goto/16 :goto_50

    :cond_d6
    :goto_d6
    return-void
.end method

.method private Code(Ljava/lang/Long;)Z
    .registers 10

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/hms/ads/ec;->ag()I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, -0x1

    const/4 v5, 0x1

    cmp-long v6, v1, v3

    if-nez v6, :cond_19

    return v5

    :cond_19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/32 v6, 0x5265c00

    mul-long v1, v1, v6

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    add-long/2addr v6, v1

    cmp-long p1, v3, v6

    if-gez p1, :cond_2c

    return v5

    :cond_2c
    return v0
.end method

.method private D()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->j:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget v1, Lcom/huawei/hms/ads/splash/R$id;->hiad_full_mode_logo:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->h:I

    const/4 v2, 0x0

    if-lez v1, :cond_19

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_19
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->i:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_24

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_24
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private F()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->j:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSSplashView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method private I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)I
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Code()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Code()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->w()I

    move-result p1

    return p1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSSplashView;)Lcom/huawei/openalliance/ad/views/PPSWLSView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    return-object p0
.end method

.method private I(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->D()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method private static I(Landroid/content/Context;)Z
    .registers 3

    instance-of v0, p0, Landroid/app/Activity;

    const/4 v1, 0x1

    if-eqz v0, :cond_16

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x0

    return p0

    :cond_16
    :goto_16
    return v1
.end method

.method private L()V
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    if-gtz v0, :cond_2c

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/cw;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2c

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->f(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    :cond_2c
    return-void
.end method

.method private S()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->j:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    sget v1, Lcom/huawei/hms/ads/splash/R$id;->hiad_media_name:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->l:I

    const/4 v2, 0x0

    if-lez v1, :cond_19

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_19
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->m:Ljava/lang/String;

    if-eqz v1, :cond_24

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_24
    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->F()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method private V(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    return-object p2

    :cond_7
    if-eqz p1, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->a()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_14
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->E()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private V(Landroid/content/Context;)V
    .registers 3

    sget v0, Lcom/huawei/hms/ads/splash/R$layout;->hiad_view_splash_ad:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->rl_splash_container:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V:Landroid/widget/RelativeLayout;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->splash_wls_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSWLSView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    sget v0, Lcom/huawei/hms/ads/splash/R$id;->splash_ad_source_view:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->b:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->u:Z

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_splash_pro_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_splash_swipe_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_splash_twist_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->E:Lcom/huawei/openalliance/ad/views/PPSSplashTwistView;

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_splash_twist_click_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->H:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    sget p1, Lcom/huawei/hms/ads/splash/R$id;->hiad_splash_swipe_click_view:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 14

    if-eqz p1, :cond_fb

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v5

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v1

    if-nez v1, :cond_14

    const/4 v1, 0x0

    goto :goto_18

    :cond_14
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->B()Ljava/lang/Integer;

    move-result-object v1

    :goto_18
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->L()V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->u:Z

    const/4 v3, 0x2

    const/4 v4, 0x3

    const-string v6, "showAdLabel, orientation: %s, leftNotchHeight: %s, rightNotchHeight: %s"

    const-string v7, "PPSSplashView"

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-nez v2, :cond_95

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    iget-object v10, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    invoke-virtual {v2, v10}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->setAdMediator(Lcom/huawei/hms/ads/fs;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {v2, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Ljava/lang/Integer;Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    if-ne v9, v5, :cond_4d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result v0

    if-ne v0, v9, :cond_44

    const/4 v3, 0x1

    goto :goto_45

    :cond_44
    const/4 v3, 0x0

    :goto_45
    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    const/4 v6, 0x0

    move-object v2, p1

    :goto_49
    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZIIZ)V

    goto :goto_80

    :cond_4d
    move-object v2, p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v8

    aput-object v0, v4, v9

    aput-object v1, v4, v3

    invoke-static {v7, v6, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    if-lez p1, :cond_70

    const/4 v6, 0x1

    :goto_6e
    move v4, p1

    goto :goto_74

    :cond_70
    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    const/4 v6, 0x0

    goto :goto_6e

    :goto_74
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result p1

    if-ne p1, v9, :cond_7e

    const/4 v3, 0x1

    goto :goto_49

    :cond_7e
    const/4 v3, 0x0

    goto :goto_49

    :goto_80
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_fb

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a:Lcom/huawei/openalliance/ad/views/PPSWLSView;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a;

    invoke-direct {v0, p0, v2}, Lcom/huawei/openalliance/ad/views/PPSSplashView$a;-><init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->setChoiceViewOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_95
    move-object v2, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->b:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    iget-object v10, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    invoke-virtual {p1, v10}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->setAdMediator(Lcom/huawei/hms/ads/fs;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->b:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aP()Z

    move-result v10

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aO()Ljava/lang/String;

    move-result-object v11

    invoke-static {v9, v10, v11}, Lcom/huawei/openalliance/ad/utils/w;->Code(ZZLjava/lang/String;)Z

    move-result v10

    invoke-virtual {p1, p0, v0, v1, v10}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(Lcom/huawei/hms/ads/gb;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->b:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    invoke-virtual {p1, v8}, Landroid/view/View;->setVisibility(I)V

    if-ne v9, v5, :cond_c7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->b:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result p1

    if-ne p1, v9, :cond_bf

    const/4 v3, 0x1

    goto :goto_c0

    :cond_bf
    const/4 v3, 0x0

    :goto_c0
    iget v4, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZIIZ)V

    return-void

    :cond_c7
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v8

    aput-object v0, v4, v9

    aput-object v1, v4, v3

    invoke-static {v7, v6, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    if-lez p1, :cond_e9

    const/4 v6, 0x1

    :goto_e7
    move v4, p1

    goto :goto_ed

    :cond_e9
    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    const/4 v6, 0x0

    goto :goto_e7

    :goto_ed
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->b:Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result p1

    if-ne p1, v9, :cond_f7

    const/4 v3, 0x1

    goto :goto_f8

    :cond_f7
    const/4 v3, 0x0

    :goto_f8
    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/views/PPSSplashAdSourceView;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZIIZ)V

    :cond_fb
    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 14

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string p1, "PPSSplashView"

    const-string p2, "addSkipAdButton - activity finished, not add view"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    const/4 v0, 0x0

    if-eqz p1, :cond_36

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1d

    const/4 v0, 0x1

    :cond_1d
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->B()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->o()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->af()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ag()I

    move-result p1

    move v10, p1

    move v8, v0

    move-object v5, v1

    move-object v7, v2

    move v9, v3

    :goto_33
    move-object v4, p0

    move v6, p2

    goto :goto_3e

    :cond_36
    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v5, v1

    move-object v7, v5

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    goto :goto_33

    :goto_3e
    invoke-direct/range {v4 .. v10}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Ljava/lang/String;ILjava/lang/String;ZFI)Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    move-result-object p1

    iput-object p1, v4, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    sget p2, Lcom/huawei/hms/ads/splash/R$id;->hiad_btn_skip:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setId(I)V

    iget-object p1, v4, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p1, v4, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    const/4 p2, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->D()V

    return-void
.end method

.method private Z(Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->L()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method private Z()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_14

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->d:Lcom/huawei/hms/ads/jb;

    const/4 v3, 0x1

    invoke-interface {v1, v0, v3}, Lcom/huawei/hms/ads/jb;->Code(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->d:Lcom/huawei/hms/ads/jb;

    invoke-interface {v0}, Lcom/huawei/hms/ads/jb;->S()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/d;->Code(Z)V

    return-void
.end method

.method private Z(I)Z
    .registers 3

    const/4 v0, 0x2

    if-eq v0, p1, :cond_9

    const/4 v0, 0x3

    if-ne v0, p1, :cond_7

    goto :goto_9

    :cond_7
    const/4 p1, 0x0

    return p1

    :cond_9
    :goto_9
    const/4 p1, 0x1

    return p1
.end method

.method private a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    if-eqz v0, :cond_33

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->v:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSSplashView"

    const-string v3, "%d delay, skip btn show"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->v:I

    if-lez v1, :cond_29

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSSplashView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->w:Ljava/lang/String;

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->v:I

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void

    :cond_29
    const-string v1, "skip btn show"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_33
    return-void
.end method

.method private b()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->f()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_a

    return v1

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/m;->Z(Landroid/content/Context;)Z

    move-result v0

    xor-int/2addr v0, v1

    return v0
.end method

.method private c()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->y()I

    move-result v0

    if-lez v0, :cond_43

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    int-to-float v0, v0

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v1}, Landroid/view/ViewGroup$MarginLayoutParams;->isMarginRelative()Z

    move-result v2

    if-eqz v2, :cond_31

    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    sub-int/2addr v2, v0

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    goto :goto_3e

    :cond_31
    iget v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v2, v0

    iget v3, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget v4, v1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    sub-int/2addr v4, v0

    iget v0, v1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_43
    return-void
.end method

.method private d()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->g:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    if-eqz v0, :cond_12

    const-string v0, "PPSSplashView"

    const-string v1, " exsplash start, dismiss"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Z()V

    :cond_12
    return-void
.end method

.method private setSkipBtnDelayTime(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aq()I

    move-result v0

    if-lez v0, :cond_e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aq()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->v:I

    :cond_e
    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/Integer;
    .registers 11

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/jf;->C(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_11

    const/4 p1, 0x0

    return-object p1

    :cond_11
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    aput-object v3, v5, v0

    const-string v3, "PPSSplashView"

    const-string v6, "initial mode: %s"

    invoke-static {v3, v6, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p1, :cond_2c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_2c
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v5

    invoke-virtual {v5}, Lcom/huawei/hms/ads/ec;->ah()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v5

    const/4 v6, 0x2

    if-eqz v5, :cond_6f

    const/4 v7, 0x4

    if-eq v6, p1, :cond_45

    const/4 v8, 0x3

    if-ne v8, p1, :cond_58

    :cond_45
    const-string v8, "twist"

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/huawei/openalliance/ad/utils/ax;->I(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Ljava/lang/Long;)Z

    move-result v8

    if-eqz v8, :cond_58

    const/4 p1, 0x4

    :cond_58
    if-eq v4, p1, :cond_5c

    if-ne v7, p1, :cond_6f

    :cond_5c
    const-string v7, "swipe"

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/ax;->I(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Ljava/lang/Long;)Z

    move-result v5

    if-eqz v5, :cond_6f

    return-object v1

    :cond_6f
    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v5

    if-ne v4, v5, :cond_9e

    if-ne v6, v2, :cond_9e

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Z(I)Z

    move-result v2

    if-eqz v2, :cond_99

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->b()Z

    move-result v2

    if-eqz v2, :cond_99

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->f()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array v2, v4, [Ljava/lang/Object;

    aput-object p1, v2, v0

    const-string p1, "can\'t use twist, enable : %s"

    invoke-static {v3, p1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :cond_99
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_9e
    return-object v1
.end method

.method public Code(I)V
    .registers 4

    invoke-static {p1, p0}, Lcom/huawei/hms/ads/fp;->Code(ILcom/huawei/hms/ads/ka;)Lcom/huawei/hms/ads/fo;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->e:Lcom/huawei/openalliance/ad/inter/listeners/b;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/openalliance/ad/inter/listeners/b;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->f:Lcom/huawei/openalliance/ad/inter/listeners/a;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/openalliance/ad/inter/listeners/a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->s:I

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/fs;->Code(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->C:J

    invoke-interface {p1, v0, v1}, Lcom/huawei/hms/ads/fs;->V(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->y:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    invoke-interface {p1}, Lcom/huawei/hms/ads/fs;->l()V

    return-void
.end method

.method public Code(IILjava/lang/String;ZLjava/lang/Integer;)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSSplashView"

    const-string v4, "set splashpro mode: %d"

    invoke-static {v0, v4, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p5, v1, v3

    const-string v2, "interactCfg = %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p5, :cond_29

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3a

    :cond_29
    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_33

    invoke-direct {p0, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(ILjava/lang/String;Z)V

    goto :goto_3a

    :cond_33
    invoke-virtual {p5}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p4, p2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(ZI)V

    :goto_3a
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->setMode(I)V

    return-void
.end method

.method public Code(IZ)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->D:Landroid/view/View;

    if-nez v0, :cond_5

    goto :goto_17

    :cond_5
    const/4 v1, 0x1

    if-ne v1, p1, :cond_d

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_d
    const/16 p1, 0x8

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_17

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B()V

    :cond_17
    :goto_17
    return-void
.end method

.method public Code(Landroid/view/View;)V
    .registers 5

    const-string v0, "showTemplateView"

    const-string v1, "PPSSplashView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string p1, "showAdView - activity finished, not add view"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V:Landroid/widget/RelativeLayout;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/kc;Ljava/lang/Integer;)V
    .registers 9

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I(Landroid/content/Context;)Z

    move-result v0

    const-string v1, "PPSSplashView"

    if-eqz v0, :cond_12

    const-string p1, "showAdView - activity finished, not add view"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    if-eqz p1, :cond_7d

    instance-of v0, p1, Landroid/view/View;

    if-nez v0, :cond_19

    goto :goto_7d

    :cond_19
    move-object v0, p1

    check-cast v0, Landroid/view/View;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->k:Lcom/huawei/hms/ads/kc;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V:Landroid/widget/RelativeLayout;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_2b

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_2b
    if-eqz v2, :cond_37

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_37

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_3a

    :cond_37
    if-eqz v2, :cond_3a

    goto :goto_7d

    :cond_3a
    :goto_3a
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V:Landroid/widget/RelativeLayout;

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->o:I

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/kc;->setAudioFocusType(I)V

    const-string v0, "set splashpro view to adview"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_65

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_65

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;->getClickAreaView()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lcom/huawei/hms/ads/kc;->Code(Landroid/view/View;Ljava/lang/Integer;)V

    return-void

    :cond_65
    if-eqz p2, :cond_78

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_78

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->H:Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashTwistClickView;->getClickAreaView()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-interface {p1, v0, p2}, Lcom/huawei/hms/ads/kc;->Code(Landroid/view/View;Ljava/lang/Integer;)V

    return-void

    :cond_78
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    invoke-interface {p1, v0, p2}, Lcom/huawei/hms/ads/kc;->Code(Landroid/view/View;Ljava/lang/Integer;)V

    :cond_7d
    :goto_7d
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/ko;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->D:Landroid/view/View;

    if-eqz v0, :cond_9

    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->L:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->t:Landroid/view/View;

    if-eqz v0, :cond_1c

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Lcom/huawei/hms/ads/id;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B:Lcom/huawei/hms/ads/ec;

    invoke-direct {v0, v1, p1}, Lcom/huawei/hms/ads/id;-><init>(Lcom/huawei/hms/ads/ec;Lcom/huawei/hms/ads/ko;)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/id;->V()V

    return-void

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    if-eqz v0, :cond_29

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/SloganView;->setSloganShowListener(Lcom/huawei/hms/ads/ko;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/SloganView;->Code()V

    return-void

    :cond_29
    const-string v0, "PPSSplashView"

    const-string v1, "create default slogan"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget v0, Lcom/huawei/hms/ads/splash/R$drawable;->hiad_default_slogan:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setSloganResId(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    if-eqz v0, :cond_41

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/SloganView;->setSloganShowListener(Lcom/huawei/hms/ads/ko;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/SloganView;->Code()V

    :cond_41
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->K:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setSkipBtnDelayTime(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    if-nez v0, :cond_c

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    :cond_c
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    if-eqz p2, :cond_44

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->k:Lcom/huawei/hms/ads/kc;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->C()Z

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->setShowLeftTime(Z)V

    :cond_1b
    if-eqz p1, :cond_41

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object p2

    if-eqz p2, :cond_41

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result p2

    const/16 v0, 0x9

    if-ne p2, v0, :cond_41

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->j()J

    move-result-wide v0

    long-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code(I)V

    :cond_41
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->a()V

    :cond_44
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public I(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSSkipButton;->Code(I)V

    :cond_7
    return-void
.end method

.method public V(I)Lcom/huawei/hms/ads/kc;
    .registers 8

    const/4 v0, 0x2

    if-eq p1, v0, :cond_28

    const/16 v0, 0x9

    if-eq p1, v0, :cond_9

    const/4 p1, 0x0

    return-object p1

    :cond_9
    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSVideoView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v2

    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    if-lez p1, :cond_1b

    move v3, p1

    goto :goto_1d

    :cond_1b
    const/4 p1, 0x0

    const/4 v3, 0x0

    :goto_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->I()I

    move-result v4

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/views/PPSVideoView;-><init>(Landroid/content/Context;IIII)V

    return-object v0

    :cond_28
    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSImageView;-><init>(Landroid/content/Context;)V

    return-object p1
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/SloganView;->V()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->t:Landroid/view/View;

    if-eqz v0, :cond_10

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_10
    return-void
.end method

.method public destroyView()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->k:Lcom/huawei/hms/ads/kc;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/km;->destroyView()V

    :cond_7
    const/4 v0, 0x0

    :try_start_8
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->Code()V

    goto :goto_12

    :catchall_10
    move-exception v1

    goto :goto_48

    :cond_12
    :goto_12
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    if-eqz v1, :cond_19

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->V()V

    :cond_19
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    if-eqz v1, :cond_20

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->V()V

    :cond_20
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->J:Lcom/huawei/openalliance/ad/views/PPSSplashView$b;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/inter/d;->V(Lcom/huawei/openalliance/ad/inter/d$b;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/inter/d;->Code(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V:Landroid/widget/RelativeLayout;

    if-eqz v1, :cond_5c

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V
    :try_end_47
    .catchall {:try_start_8 .. :try_end_47} :catchall_10

    goto :goto_5c

    :goto_48
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v1, "PPSSplashView"

    const-string v3, "destroy err: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5c
    :goto_5c
    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->g:Z

    return-void
.end method

.method public getAdListener()Lcom/huawei/openalliance/ad/inter/listeners/b;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->e:Lcom/huawei/openalliance/ad/inter/listeners/b;

    return-object v0
.end method

.method public getAdMediator()Lcom/huawei/hms/ads/fs;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    return-object v0
.end method

.method public getAdSlotParam()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    return-object v0
.end method

.method public getAdType()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public getAudioFocusType()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->o:I

    return v0
.end method

.method public getLogo()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->D:Landroid/view/View;

    return-object v0
.end method

.method public getLogoBitmap()Landroid/graphics/Bitmap;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->i:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getLogoResId()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->h:I

    return v0
.end method

.method public getMediaNameResId()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->l:I

    return v0
.end method

.method public getMediaNameString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->m:Ljava/lang/String;

    return-object v0
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public getSloganView()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->t:Landroid/view/View;

    return-object v0
.end method

.method public getSplashPresenter()Lcom/huawei/hms/ads/jb;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->d:Lcom/huawei/hms/ads/jb;

    return-object v0
.end method

.method public getUniqueId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->k()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public isLoaded()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->V()Lcom/huawei/openalliance/ad/constant/b;

    move-result-object v0

    sget-object v2, Lcom/huawei/openalliance/ad/constant/b;->I:Lcom/huawei/openalliance/ad/constant/b;

    if-ne v0, v2, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    return v1
.end method

.method public isLoading()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->g:Z

    return v0

    :cond_7
    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->V()Lcom/huawei/openalliance/ad/constant/b;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/constant/b;->V:Lcom/huawei/openalliance/ad/constant/b;

    if-ne v0, v1, :cond_11

    const/4 v0, 0x1

    return v0

    :cond_11
    const/4 v0, 0x0

    return v0
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    const-string v0, "onApplyWindowInsets"

    const-string v1, "PPSSplashView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->V()Z

    move-result v0

    if-eqz v0, :cond_5e

    if-eqz p1, :cond_5e

    invoke-virtual {p1}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v0

    if-eqz v0, :cond_5e

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getBoundingRects()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_2c

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    :cond_2c
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v2

    iput v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "notchHeight left:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->q:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notchHeight right:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->r:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5e
    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    if-gtz v0, :cond_8e

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_8e

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/huawei/hms/ads/cw;->Code(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8e

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v2

    invoke-interface {v2, p0}, Lcom/huawei/hms/ads/cw;->Code(Landroid/view/View;)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    :cond_8e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "notchHeight:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->p:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const-string v0, "PPSSplashView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->w:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->Code()V

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->V()V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->V()V

    :cond_1d
    return-void
.end method

.method public pauseView()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->k:Lcom/huawei/hms/ads/kc;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/km;->pauseView()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->z:Lcom/huawei/openalliance/ad/views/PPSSplashProView;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashProView;->Code()V

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->A:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeView;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->V()V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->G:Lcom/huawei/openalliance/ad/views/PPSSplashSwipeClickView;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseSwipeView;->V()V

    :cond_1c
    return-void
.end method

.method public resumeView()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->k:Lcom/huawei/hms/ads/kc;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/km;->resumeView()V

    :cond_7
    return-void
.end method

.method public setAdActionListener(Lcom/huawei/openalliance/ad/inter/listeners/a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->f:Lcom/huawei/openalliance/ad/inter/listeners/a;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/openalliance/ad/inter/listeners/a;)V

    :cond_9
    return-void
.end method

.method public setAdListener(Lcom/huawei/openalliance/ad/inter/listeners/b;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->e:Lcom/huawei/openalliance/ad/inter/listeners/b;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->d:Lcom/huawei/hms/ads/jb;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/jb;->Code(Lcom/huawei/openalliance/ad/inter/listeners/b;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->c:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_e

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/openalliance/ad/inter/listeners/b;)V

    :cond_e
    return-void
.end method

.method public setAdSlotParam(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_7e

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/ba;->Code(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Z(I)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->B(I)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->x:I

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->I(I)V

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->s:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->L(Ljava/lang/Integer;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->B()Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Z(Ljava/lang/Integer;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->isNewProcess()Z

    move-result v1

    if-eqz v1, :cond_63

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/d;->L(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_63

    goto :goto_64

    :cond_63
    const/4 v0, 0x1

    :goto_64
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->B(Ljava/lang/Integer;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/g;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/h;

    move-result-object v0

    instance-of v1, v0, Lcom/huawei/openalliance/ad/inter/g;

    if-eqz v1, :cond_7e

    check-cast v0, Lcom/huawei/openalliance/ad/inter/g;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/g;->I(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;)V

    :cond_7e
    :goto_7e
    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->o:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->k:Lcom/huawei/hms/ads/kc;

    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/kc;->setAudioFocusType(I)V

    :cond_9
    return-void
.end method

.method public setLinkedSupportMode(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->s:I

    return-void
.end method

.method public setLogo(Landroid/view/View;)V
    .registers 3

    const/16 v0, 0x8

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->setLogo(Landroid/view/View;I)V

    return-void
.end method

.method public setLogo(Landroid/view/View;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->D:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    iput p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->L:I

    return-void
.end method

.method public setLogoBitmap(Landroid/graphics/Bitmap;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->i:Landroid/graphics/Bitmap;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->h:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F()V

    return-void
.end method

.method public setLogoResId(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->h:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->i:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F()V

    return-void
.end method

.method public setMediaNameResId(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->l:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->m:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->C()V

    return-void
.end method

.method public setMediaNameString(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->m:Ljava/lang/String;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->l:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->C()V

    return-void
.end method

.method public setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->y:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    return-void
.end method

.method public setSloganResId(I)V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_57

    :cond_b
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1d

    const-string p1, "PPSSplashView"

    const-string v0, "setSloganResId - activity finished, not add view"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->F:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    if-nez v0, :cond_2e

    instance-of v0, p0, Lcom/huawei/hms/ads/splash/SplashView;

    if-eqz v0, :cond_26

    goto :goto_2e

    :cond_26
    new-instance p1, Lcom/huawei/hms/ads/dq;

    const-string v0, "Must invoke SplashAdView\'s setAdSlotParam method before invoke setSloganResId method"

    invoke-direct {p1, v0}, Lcom/huawei/hms/ads/dq;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2e
    :goto_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    if-nez v0, :cond_57

    new-instance v0, Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/views/SloganView;-><init>(Landroid/content/Context;II)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->n:I

    if-lez p1, :cond_45

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/SloganView;->setWideSloganResId(I)V

    :cond_45
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V:Landroid/widget/RelativeLayout;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/SloganView;->V()V

    :cond_57
    :goto_57
    return-void
.end method

.method public setSloganView(Landroid/view/View;)V
    .registers 3

    if-eqz p1, :cond_9

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->t:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    return-void
.end method

.method public setWideSloganResId(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code:Lcom/huawei/openalliance/ad/views/SloganView;

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/SloganView;->setWideSloganResId(I)V

    return-void

    :cond_8
    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->n:I

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSSplashView$1)
.class Lcom/huawei/openalliance/ad/views/PPSSplashView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashView.AnonymousClass2 (com.huawei.openalliance.ad.views.PPSSplashView$2)
.class Lcom/huawei/openalliance/ad/views/PPSSplashView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->V(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashView.AnonymousClass4 (com.huawei.openalliance.ad.views.PPSSplashView$4)
.class Lcom/huawei/openalliance/ad/views/PPSSplashView$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    if-eqz v0, :cond_15

    const-string v0, "PPSSplashView"

    const-string v1, "skip btn show"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I:Lcom/huawei/openalliance/ad/views/PPSSkipButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashView.a (com.huawei.openalliance.ad.views.PPSSplashView$a)
.class Lcom/huawei/openalliance/ad/views/PPSSplashView$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSSplashView;",
            ">;"
        }
    .end annotation
.end field

.field private V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a;->Code:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSSplashView$a;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/PPSSplashView;

    if-eqz p1, :cond_2f

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I(Lcom/huawei/openalliance/ad/views/PPSSplashView;)Lcom/huawei/openalliance/ad/views/PPSWLSView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->getChoiceViewLoc()[I

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->I(Lcom/huawei/openalliance/ad/views/PPSSplashView;)Lcom/huawei/openalliance/ad/views/PPSWLSView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSWLSView;->getChoiceViewSize()[I

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v3

    if-eqz v3, :cond_2f

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/w;->Code([II)Z

    move-result v2

    if-eqz v2, :cond_2f

    new-instance v2, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;

    invoke-direct {v2, p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSSplashView$a;Lcom/huawei/openalliance/ad/views/PPSSplashView;[I[I)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_2f
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashView.a.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSSplashView$a$1)
.class Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

.field final synthetic I:[I

.field final synthetic V:[I

.field final synthetic Z:Lcom/huawei/openalliance/ad/views/PPSSplashView$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSplashView$a;Lcom/huawei/openalliance/ad/views/PPSSplashView;[I[I)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;->Z:Lcom/huawei/openalliance/ad/views/PPSSplashView$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;->V:[I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;->I:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;->Z:Lcom/huawei/openalliance/ad/views/PPSSplashView$a;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSSplashView$a;->Code(Lcom/huawei/openalliance/ad/views/PPSSplashView$a;)Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;->V:[I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$a$1;->I:[I

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->Code(Lcom/huawei/openalliance/ad/views/PPSSplashView;Lcom/huawei/openalliance/ad/inter/data/AdContentData;[I[I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSSplashView.b (com.huawei.openalliance.ad.views.PPSSplashView$b)
.class Lcom/huawei/openalliance/ad/views/PPSSplashView$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/d$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;Lcom/huawei/openalliance/ad/views/PPSSplashView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSSplashView$b;-><init>(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "PPSSplashView"

    const-string v1, "onStart"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSSplashView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->B(Lcom/huawei/openalliance/ad/views/PPSSplashView;)V

    return-void
.end method
