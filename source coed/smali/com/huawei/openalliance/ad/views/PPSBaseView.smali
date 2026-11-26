###### Class com.huawei.openalliance.ad.views.PPSBaseView (com.huawei.openalliance.ad.views.PPSBaseView)
.class public abstract Lcom/huawei/openalliance/ad/views/PPSBaseView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/kc;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P::",
        "Lcom/huawei/hms/ads/iw;",
        ">",
        "Landroid/widget/RelativeLayout;",
        "Lcom/huawei/hms/ads/kc;"
    }
.end annotation


# instance fields
.field protected B:Lcom/huawei/hms/ads/iw;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TP;"
        }
    .end annotation
.end field

.field protected C:Lcom/huawei/hms/ads/ha;

.field protected D:Lcom/huawei/hms/ads/fs;

.field protected F:I

.field protected S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private a:Z

.field private b:Ljava/lang/Long;

.field private c:Landroid/view/View;

.field private d:Lcom/huawei/hms/ads/jm;

.field private l:I

.field private m:I

.field private n:I

.field private o:I

.field private p:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

.field private q:Lcom/huawei/hms/ads/fx;

.field private r:Landroid/view/View$OnTouchListener;

.field private s:Landroid/view/View$OnTouchListener;

.field private t:Landroid/view/View$OnTouchListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Lcom/huawei/hms/ads/go;

    invoke-direct {p1}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->a:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->b:Ljava/lang/Long;

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;Landroid/view/View;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->q:Lcom/huawei/hms/ads/fx;

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSBaseView$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->r:Landroid/view/View$OnTouchListener;

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;-><init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->s:Landroid/view/View$OnTouchListener;

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSBaseView$4;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->t:Landroid/view/View$OnTouchListener;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->r:Landroid/view/View$OnTouchListener;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->p:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Ljava/lang/Long;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->b:Ljava/lang/Long;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;Ljava/lang/Long;)Ljava/lang/Long;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->b:Ljava/lang/Long;

    return-object p1
.end method

.method private Code(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 16

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_76

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v4

    const/4 v5, 0x2

    if-eqz v4, :cond_33

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v4, v7, v0

    aput-object v6, v7, v1

    const-string v0, "PPSBaseView"

    const-string v4, "touch down image x=%f, y=%f"

    invoke-static {v0, v4, v7}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_33
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/utils/j;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->p:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    if-eqz p1, :cond_51

    sget-object p2, Lcom/huawei/openalliance/ad/constant/w;->cY:Ljava/lang/Integer;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code(Ljava/lang/Integer;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->p:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/d;->a(Landroid/content/Context;)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;->Code(Ljava/lang/Float;)V

    :cond_51
    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    float-to-int v7, v2

    float-to-int v8, v3

    iget-object v9, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget-object v10, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->b:Ljava/lang/Long;

    iget-object v11, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->p:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jf;->C(Ljava/lang/String;)I

    move-result p1

    if-ne v5, p1, :cond_6a

    const/16 p1, 0x11

    const/16 v12, 0x11

    goto :goto_6c

    :cond_6a
    const/4 p1, 0x7

    const/4 v12, 0x7

    :goto_6c
    invoke-interface/range {v6 .. v12}, Lcom/huawei/hms/ads/iw;->Code(IILcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    sget-object p2, Lcom/huawei/hms/ads/hw;->Code:Lcom/huawei/hms/ads/hw;

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hw;)V

    :cond_76
    return v1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Lcom/huawei/hms/ads/jm;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->d:Lcom/huawei/hms/ads/jm;

    return-object p0
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->n:I

    return p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->o:I

    return p0
.end method

.method private L()V
    .registers 4

    new-instance v0, Lcom/huawei/hms/ads/jm;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/jm;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->d:Lcom/huawei/hms/ads/jm;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;-><init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;Lcom/huawei/openalliance/ad/views/PPSBaseView$1;)V

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/jm;->Code(Lcom/huawei/hms/ads/jm$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->d:Lcom/huawei/hms/ads/jm;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jm;->Code()V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->p:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->l:I

    return p0
.end method


# virtual methods
.method public B()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->F()V

    return-void
.end method

.method public C()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->m()V

    return-void
.end method

.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->V(I)V

    return-void
.end method

.method public Code(II)V
    .registers 5

    const-string v0, "PPSBaseView"

    const-string v1, "user click skip button"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->b:Ljava/lang/Long;

    invoke-interface {v0, p1, p2, v1}, Lcom/huawei/hms/ads/iw;->Code(IILjava/lang/Long;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hv;->d()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

.method public Code(Landroid/view/View;Ljava/lang/Integer;)V
    .registers 10

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->c:Landroid/view/View;

    if-eqz p1, :cond_9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->r:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_9
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v0, 0x0

    if-nez p1, :cond_10

    move-object p1, v0

    goto :goto_14

    :cond_10
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object p1

    :goto_14
    invoke-static {p1}, Lcom/huawei/hms/ads/jf;->C(Ljava/lang/String;)I

    move-result v1

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v2, :cond_3b

    new-array v2, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p1, v2, v5

    const-string p1, "PPSBaseView"

    const-string v6, "ctrlswitch:%s"

    invoke-static {p1, v6, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v2, v6, v5

    aput-object p2, v6, v3

    const-string v2, "splashpro mode:%s, splashInteractCfg: %s"

    invoke-static {p1, v2, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3b
    if-ne v1, v4, :cond_86

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    if-nez p2, :cond_43

    goto :goto_86

    :cond_43
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eq v3, p1, :cond_76

    const/4 p1, 0x4

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne p1, v1, :cond_51

    goto :goto_76

    :cond_51
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-eq v4, p1, :cond_5e

    const/4 p1, 0x3

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne p1, v1, :cond_86

    :cond_5e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->t:Landroid/view/View$OnTouchListener;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->L()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->c:Landroid/view/View;

    if-eqz p1, :cond_86

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne v4, p1, :cond_86

    :goto_70
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->c:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void

    :cond_76
    :goto_76
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->s:Landroid/view/View$OnTouchListener;

    invoke-virtual {p0, p1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->c:Landroid/view/View;

    if-eqz p1, :cond_86

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne v3, p1, :cond_86

    goto :goto_70

    :cond_86
    :goto_86
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/ha;)V
    .registers 2

    if-eqz p1, :cond_4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    :cond_4
    return-void
.end method

.method public D()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->b:Ljava/lang/Long;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/iw;->V(Ljava/lang/Long;)V

    :cond_9
    return-void
.end method

.method public F()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->b:Ljava/lang/Long;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/iw;->Code(Ljava/lang/Long;)V

    :cond_9
    return-void
.end method

.method public I(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->C(I)V

    return-void
.end method

.method public S()V
    .registers 1

    return-void
.end method

.method public V()V
    .registers 3

    const-string v0, "PPSBaseView"

    const-string v1, "show ad"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/iw;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public V(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->I(I)V

    return-void
.end method

.method public Z()V
    .registers 3

    const-string v0, "PPSBaseView"

    const-string v1, "notifyAdLoaded"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->a:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->b:Ljava/lang/Long;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public destroyView()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->d:Lcom/huawei/hms/ads/jm;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jm;->V()V

    :cond_7
    return-void
.end method

.method public getAdMediator()Lcom/huawei/hms/ads/fs;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    return-object v0
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->q:Lcom/huawei/hms/ads/fx;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->D()V

    :cond_a
    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSBaseView"

    const-string v1, "detached from window"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->q:Lcom/huawei/hms/ads/fx;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->L()V

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->q:Lcom/huawei/hms/ads/fx;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->a()V

    :cond_a
    return-void
.end method

.method public pauseView()V
    .registers 1

    return-void
.end method

.method public resumeView()V
    .registers 1

    return-void
.end method

.method public setAdContent(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object v0

    if-eqz v0, :cond_8c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->az()Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->V()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->V()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_25

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->V()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_31

    :cond_25
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->A()I

    move-result v0

    :goto_31
    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->l:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->I()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_4c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->I()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_4c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->I()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_58

    :cond_4c
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->H()I

    move-result v0

    :goto_58
    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->n:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Z()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_73

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Z()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-lez v0, :cond_73

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->Z()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_7f

    :cond_73
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->G()I

    move-result v0

    :goto_7f
    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->m:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/InteractCfg;->C()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->o:I

    return-void

    :cond_8c
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->A()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->l:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->H()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->n:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->G()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->m:I

    return-void
.end method

.method public setAdMediator(Lcom/huawei/hms/ads/fs;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 2

    return-void
.end method

.method public setDisplayDuration(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->F:I

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBaseView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSBaseView$1)
.class Lcom/huawei/openalliance/ad/views/PPSBaseView$1;
.super Lcom/huawei/hms/ads/fx;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fx;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D:Lcom/huawei/hms/ads/fs;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->L()V

    :cond_9
    return-void
.end method

.method public Code(JI)V
    .registers 6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Ljava/lang/Long;

    move-result-object p1

    if-nez p1, :cond_15

    const-string p1, "PPSBaseView"

    const-string p2, "onViewShowEnd - no adShowStartTime"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p3}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long/2addr p1, v0

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    iget-object v0, p3, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    if-eqz v0, :cond_38

    iget-object p3, p3, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/16 v1, 0x64

    invoke-interface {v0, p3, p1, p2, v1}, Lcom/huawei/hms/ads/iw;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    invoke-interface {p1}, Lcom/huawei/hms/ads/iw;->C()V

    :cond_38
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;Ljava/lang/Long;)Ljava/lang/Long;

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSBaseView$1$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSBaseView$1$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSBaseView$1;)V

    const-wide/16 p2, 0x96

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBaseView.AnonymousClass1.RunnableC01831 (com.huawei.openalliance.ad.views.PPSBaseView$1$1)
.class Lcom/huawei/openalliance/ad/views/PPSBaseView$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBaseView$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBaseView$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBaseView.AnonymousClass2 (com.huawei.openalliance.ad.views.PPSBaseView$2)
.class Lcom/huawei/openalliance/ad/views/PPSBaseView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

###### Class com.huawei.openalliance.ad.views.PPSBaseView.AnonymousClass3 (com.huawei.openalliance.ad.views.PPSBaseView$3)
.class Lcom/huawei/openalliance/ad/views/PPSBaseView$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

.field private I:F

.field private V:F


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private Code(FF)Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->I(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Z(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_15

    return v1

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->I(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I

    move-result v0

    if-ne v1, v0, :cond_33

    mul-float p1, p1, p1

    mul-float p2, p2, p2

    add-float/2addr p2, p1

    float-to-double p1, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Z(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I

    move-result v0

    int-to-double v2, v0

    cmpl-double v0, p1, v2

    if-ltz v0, :cond_33

    return v1

    :cond_33
    const/4 p1, 0x0

    return p1
.end method

.method private Code(Landroid/view/MotionEvent;)Z
    .registers 13

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    const-string v4, "PPSBaseView"

    if-nez v0, :cond_3d

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->V:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->I:F

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_34

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->V:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget v5, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->I:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v0, v6, v1

    aput-object v5, v6, v2

    const-string v0, "startX = %s, startY = %s"

    invoke-static {v4, v0, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/j;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    :cond_3d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v3, v0, :cond_ba

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v6

    if-eqz v6, :cond_78

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    iget v8, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->V:F

    sub-float/2addr v8, v0

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    iget v9, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->I:F

    sub-float/2addr v9, v5

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/4 v10, 0x4

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v6, v10, v1

    aput-object v7, v10, v2

    aput-object v8, v10, v3

    const/4 v1, 0x3

    aput-object v9, v10, v1

    const-string v1, " endX= %s, endY = %s, startX - endX= %s, startY - endY= %s"

    invoke-static {v4, v1, v10}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_78
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->V:F

    sub-float/2addr v1, v0

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->I:F

    sub-float/2addr v0, v5

    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code(FF)Z

    move-result v0

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    sget-object v3, Lcom/huawei/openalliance/ad/constant/w;->cZ:Ljava/lang/Integer;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->V(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v4

    invoke-static {v0, p1, v3, v4}, Lcom/huawei/openalliance/ad/utils/j;->Code(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    iget-object v3, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    iget-object v6, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Ljava/lang/Long;

    move-result-object v7

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->V(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v8

    const/16 v9, 0x12

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-interface/range {v3 .. v9}, Lcom/huawei/hms/ads/iw;->Code(IILcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    sget-object v0, Lcom/huawei/hms/ads/hw;->Code:Lcom/huawei/hms/ads/hw;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hw;)V

    :cond_ba
    return v2
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSBaseView$3;->Code(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

###### Class com.huawei.openalliance.ad.views.PPSBaseView.AnonymousClass4 (com.huawei.openalliance.ad.views.PPSBaseView$4)
.class Lcom/huawei/openalliance/ad/views/PPSBaseView$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method

###### Class com.huawei.openalliance.ad.views.PPSBaseView.a (com.huawei.openalliance.ad.views.PPSBaseView$a)
.class Lcom/huawei/openalliance/ad/views/PPSBaseView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/jm$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;Lcom/huawei/openalliance/ad/views/PPSBaseView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;-><init>(Lcom/huawei/openalliance/ad/views/PPSBaseView;)V

    return-void
.end method


# virtual methods
.method public Code(FFF)V
    .registers 12

    mul-float v0, p1, p1

    mul-float v1, p2, p2

    add-float/2addr v1, v0

    mul-float v0, p3, p3

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-string v5, "PPSBaseView"

    if-eqz v1, :cond_47

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->F(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    const/4 v7, 0x5

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v1, v7, v4

    aput-object p1, v7, v3

    aput-object p2, v7, v2

    const/4 p1, 0x3

    aput-object p3, v7, p1

    const/4 p1, 0x4

    aput-object v6, v7, p1

    const-string p1, "accLimitNew: %s, xAcc: %s yAcc: %s zAcc: %s, sqrtAcc: %s"

    invoke-static {v5, p1, v7}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_47
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Ljava/lang/Long;

    move-result-object p1

    if-eqz p1, :cond_e6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->F(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, v0, p1

    if-ltz p1, :cond_e6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->F(Lcom/huawei/openalliance/ad/views/PPSBaseView;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    new-array p3, v2, [Ljava/lang/Object;

    aput-object p1, p3, v4

    aput-object p2, p3, v3

    const-string p1, "meet, accLimitNew: %s, sqrtAcc: %s"

    invoke-static {v5, p1, p3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->D(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Lcom/huawei/hms/ads/jm;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/jm;->V()V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "*"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    new-instance p3, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    invoke-direct {p3}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;-><init>()V

    sget-object v0, Lcom/huawei/openalliance/ad/constant/w;->da:Ljava/lang/Integer;

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->I(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-virtual {p3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/d;->a(Landroid/content/Context;)F

    move-result p3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code(Ljava/lang/Float;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo$a;->Code()Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    iget-object v0, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->B:Lcom/huawei/hms/ads/iw;

    iget-object v3, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->S:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->Code(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Ljava/lang/Long;

    move-result-object v4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBaseView;->V(Lcom/huawei/openalliance/ad/views/PPSBaseView;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v5

    const/16 v6, 0x13

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-interface/range {v0 .. v6}, Lcom/huawei/hms/ads/iw;->Code(IILcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBaseView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBaseView;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/views/PPSBaseView;->C:Lcom/huawei/hms/ads/ha;

    sget-object p2, Lcom/huawei/hms/ads/hw;->Code:Lcom/huawei/hms/ads/hw;

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hw;)V

    :cond_e6
    return-void
.end method
