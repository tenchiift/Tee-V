###### Class com.huawei.openalliance.ad.views.PPSBannerView (com.huawei.openalliance.ad.views.PPSBannerView)
.class public Lcom/huawei/openalliance/ad/views/PPSBannerView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/gk;
.implements Lcom/huawei/hms/ads/jv;
.implements Lcom/huawei/openalliance/ad/views/PPSLabelView$a;


# instance fields
.field private A:Lcom/huawei/hms/ads/ec;

.field private E:Ljava/lang/String;

.field private G:Landroid/widget/ImageView;

.field private final H:[B

.field private J:Z

.field private K:Ljava/lang/String;

.field private M:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

.field private N:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

.field private O:I

.field private P:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private Q:Ljava/lang/String;

.field private R:Ljava/lang/String;

.field private T:Lcom/huawei/hms/ads/RequestOptions;

.field private U:Landroid/location/Location;

.field V:Landroid/os/Handler;

.field private W:Lcom/huawei/openalliance/ad/inter/data/s;

.field private aa:Ljava/lang/Integer;

.field private ab:F

.field private ac:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

.field private ad:Lcom/huawei/hms/ads/fx;

.field private d:Lcom/huawei/hms/ads/iq;

.field private e:J

.field private f:J

.field private g:Ljava/lang/String;

.field private h:Lcom/huawei/openalliance/ad/inter/listeners/d;

.field private i:Lcom/huawei/openalliance/ad/inter/listeners/o;

.field private j:Lcom/huawei/openalliance/ad/inter/data/b;

.field private k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

.field private l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

.field private m:Landroid/widget/ImageView;

.field private n:Landroid/widget/ImageView;

.field private o:Lcom/huawei/hms/ads/ChoicesView;

.field private p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

.field private q:Landroid/widget/ImageView;

.field private r:Z

.field private s:Landroid/widget/LinearLayout;

.field private t:Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;

.field private u:Lcom/huawei/openalliance/ad/views/PPSLabelView;

.field private v:Landroid/widget/TextView;

.field private w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

.field private x:Lcom/huawei/openalliance/ad/inter/data/g;

.field private y:Lcom/huawei/openalliance/ad/inter/data/g;

.field private z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    sget-object v0, Lcom/huawei/openalliance/ad/inter/data/b;->Code:Lcom/huawei/openalliance/ad/inter/data/b;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->z:I

    new-array v2, v1, [B

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->J:Z

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->M:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->N:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->O:I

    const v0, 0x3d4ccccd    # 0.05f

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ab:F

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;

    invoke-direct {v0, p0, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Landroid/view/View;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ad:Lcom/huawei/hms/ads/fx;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    sget-object v0, Lcom/huawei/openalliance/ad/inter/data/b;->Code:Lcom/huawei/openalliance/ad/inter/data/b;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->z:I

    new-array v2, v1, [B

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->J:Z

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->M:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->N:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    iput v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->O:I

    const v0, 0x3d4ccccd    # 0.05f

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ab:F

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;

    invoke-direct {v0, p0, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Landroid/view/View;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ad:Lcom/huawei/hms/ads/fx;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    sget-object p3, Lcom/huawei/openalliance/ad/inter/data/b;->Code:Lcom/huawei/openalliance/ad/inter/data/b;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->z:I

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->J:Z

    sget-object p3, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->M:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    sget-object p3, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->N:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->O:I

    const p3, 0x3d4ccccd    # 0.05f

    iput p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ab:F

    new-instance p3, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;

    invoke-direct {p3, p0, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Landroid/view/View;)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ad:Lcom/huawei/hms/ads/fx;

    new-instance p3, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p3, p0, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d()Z

    move-result p0

    return p0
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/g;)J
    .registers 9

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_2f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->f()J

    move-result-wide v4

    cmp-long p1, v2, v4

    if-ltz p1, :cond_11

    goto :goto_13

    :cond_11
    sub-long v0, v4, v2

    :goto_13
    const-string p1, "calcAdLeftTime,currentTime:"

    const-string v6, ",expireTime:"

    invoke-static {p1, v2, v3, v6}, Lcom/applovin/impl/mediation/ads/d;->d(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",leftTime:"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "PPSBannerView"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2f
    return-wide v0
.end method

.method private Code(II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->h:Lcom/huawei/openalliance/ad/inter/listeners/d;

    if-nez v0, :cond_5

    goto :goto_d

    :cond_5
    if-eqz p1, :cond_16

    const/4 v1, 0x1

    if-eq p1, v1, :cond_12

    const/4 p2, 0x2

    if-eq p1, p2, :cond_e

    :goto_d
    return-void

    :cond_e
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/d;->b()V

    return-void

    :cond_12
    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/inter/listeners/d;->Code(I)V

    return-void

    :cond_16
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/d;->F()V

    return-void
.end method

.method private Code(ILcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    if-eqz v0, :cond_4d

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz p1, :cond_1b

    if-eq p1, v2, :cond_11

    if-eq p1, v1, :cond_d

    goto :goto_2e

    :cond_d
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->I(Lcom/huawei/openalliance/ad/inter/data/g;)V

    goto :goto_2e

    :cond_11
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2e

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V(Lcom/huawei/openalliance/ad/inter/data/g;)V

    goto :goto_2e

    :cond_1b
    iget p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->z:I

    sub-int/2addr p1, v2

    rem-int/2addr p1, v1

    if-nez p1, :cond_29

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz p1, :cond_2e

    :goto_25
    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/util/List;)V

    goto :goto_2e

    :cond_29
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz p1, :cond_2e

    goto :goto_25

    :cond_2e
    :goto_2e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    const/16 p2, 0x8

    if-eqz p1, :cond_37

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_37
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz p1, :cond_3e

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_3e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ad:Lcom/huawei/hms/ads/fx;

    if-eqz p1, :cond_4a

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->onGlobalLayout()V

    :cond_4a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->S()V

    :cond_4d
    return-void
.end method

.method private Code(Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/ia;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/ia;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/jv;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->A:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->s()F

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ab:F

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/graphics/drawable/Drawable;)V
    .registers 8

    const-string v0, "PPSBannerView"

    const-string v1, "show Ad"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v1, :cond_71

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ac:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    if-eqz v1, :cond_14

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/d;->Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    check-cast v1, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/iq;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/m;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->X()Z

    move-result v2

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->W()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/utils/w;->Code(ZZLjava/lang/String;)Z

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->t:Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->Code(Landroid/content/Context;Z)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->t:Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v3

    invoke-virtual {v2, p0, p0, v3, v1}, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->Code(Lcom/huawei/openalliance/ad/views/PPSLabelView$a;Lcom/huawei/hms/ads/gb;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->t:Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->getAdLabel()Lcom/huawei/openalliance/ad/views/PPSLabelView;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->u:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->t:Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;->getAdSource()Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->v:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->u:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/huawei/hms/ads/banner/R$string;->hiad_ad_label_new:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->u:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->M()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->N()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->O()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/views/PPSLabelView;->Code(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_71
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->u:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->E:Ljava/lang/String;

    const/16 v2, 0x8

    if-eqz v0, :cond_96

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_89

    goto :goto_96

    :cond_89
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->v:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->E:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->v:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9b

    :cond_96
    :goto_96
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->v:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_9b
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    const/4 v3, 0x1

    if-nez v0, :cond_cd

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-eqz v0, :cond_a7

    invoke-virtual {v0}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->Code()V

    :cond_a7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    if-eqz v0, :cond_b1

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setChoiceViewPosition(I)V

    :cond_b1
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->G:Landroid/widget/ImageView;

    if-eqz v0, :cond_d0

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    if-eqz v0, :cond_d0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_d0

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->G:Landroid/widget/ImageView;

    :goto_c9
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_d0

    :cond_cd
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->q:Landroid/widget/ImageView;

    goto :goto_c9

    :cond_d0
    :goto_d0
    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->z:I

    add-int/lit8 v4, v0, 0x1

    iput v4, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->z:I

    rem-int/lit8 v0, v0, 0x2

    const/4 v4, 0x4

    const/4 v5, 0x0

    if-nez v0, :cond_123

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->n:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->n:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->m:Landroid/widget/ImageView;

    invoke-interface {v0, v2, v5, p1}, Lcom/huawei/hms/ads/iq;->Code(Landroid/content/Context;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    if-nez p1, :cond_109

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setIsCustomDislikeThisAdEnabled(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {p1, v4}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setChoiceViewPosition(I)V

    :cond_109
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->S()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->I(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    :goto_11f
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_167

    :cond_123
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->n:Landroid/widget/ImageView;

    invoke-interface {v0, v2, v5, p1}, Lcom/huawei/hms/ads/iq;->Code(Landroid/content/Context;Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->n:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    if-nez p1, :cond_150

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setIsCustomDislikeThisAdEnabled(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {p1, v4}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setChoiceViewPosition(I)V

    :cond_150
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->S()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->I(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    goto :goto_11f

    :goto_167
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->t:Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/ViewGroup;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->s:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bg;->Code(Landroid/view/ViewGroup;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method private Code(Landroid/util/AttributeSet;)V
    .registers 6

    const-string v0, "PPSBannerView"

    const-string v1, "initDefAttr "

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Lcom/huawei/hms/ads/banner/R$styleable;->PPSBannerView:[I

    invoke-virtual {v2, p1, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    if-eqz p1, :cond_75

    :try_start_10
    sget v2, Lcom/huawei/hms/ads/banner/R$styleable;->PPSBannerView_hiad_adId:I

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_25

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_25

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g:Ljava/lang/String;

    goto :goto_25

    :catchall_21
    move-exception v2

    goto :goto_4f

    :catch_23
    move-exception v2

    goto :goto_64

    :cond_25
    :goto_25
    sget v2, Lcom/huawei/hms/ads/banner/R$styleable;->PPSBannerView_hiad_bannerSize:I

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4b

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4b

    const-string v3, "BANNER"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    sget-object v2, Lcom/huawei/openalliance/ad/inter/data/b;->Code:Lcom/huawei/openalliance/ad/inter/data/b;

    :goto_3d
    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    goto :goto_4b

    :cond_40
    const-string v3, "LARGE_BANNER"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4b

    sget-object v2, Lcom/huawei/openalliance/ad/inter/data/b;->V:Lcom/huawei/openalliance/ad/inter/data/b;
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_4a} :catch_23
    .catchall {:try_start_10 .. :try_end_4a} :catchall_21

    goto :goto_3d

    :cond_4b
    :goto_4b
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :goto_4f
    :try_start_4f
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_5b
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5e
    .catchall {:try_start_4f .. :try_end_5e} :catchall_62

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_75

    :catchall_62
    move-exception v0

    goto :goto_71

    :goto_64
    :try_start_64
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_70
    .catchall {:try_start_64 .. :try_end_70} :catchall_62

    goto :goto_5b

    :goto_71
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    throw v0

    :cond_75
    :goto_75
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->b()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setBannerVisibility(I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;ILcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ILcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;ZII)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setOnNativeAdImpressionListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$c;)V

    return-void
.end method

.method private Code(ZII)V
    .registers 8

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "PPSBannerView"

    const-string v1, "notifyResult isRefreshAd:%s,resultType:%s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(II)V

    if-nez p1, :cond_20

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->c()V

    :cond_20
    return-void
.end method

.method private Code(Ljava/lang/String;Ljava/util/List;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const-string v3, "PPSBannerView"

    const-string v4, "invalidcontentIds is %s"

    invoke-static {v3, v4, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v0, [Ljava/lang/Object;

    aput-object p1, v1, v2

    const-string v4, "currentContentId is %s"

    invoke-static {v3, v4, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2c

    if-eqz p2, :cond_2c

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_25

    goto :goto_2c

    :cond_25
    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2c

    return v0

    :cond_2c
    :goto_2c
    return v2
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/b;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    return-object p0
.end method

.method private D()V
    .registers 3

    const-string v0, "PPSBannerView"

    const-string v1, "initChoicesView start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    if-nez v0, :cond_22

    new-instance v0, Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/ChoicesView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    sget v1, Lcom/huawei/hms/ads/banner/R$id;->hiad_choice_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget-object v0, Lcom/huawei/openalliance/ad/inter/data/b;->Code:Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getBannerSize()Lcom/huawei/openalliance/ad/inter/data/b;

    move-result-object v1

    if-ne v0, v1, :cond_40

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ChoicesView;->V()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    sget v1, Lcom/huawei/hms/ads/banner/R$dimen;->hiad_banner_choice_view_size:I

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ChoicesView;->Code(I)V

    :cond_40
    return-void
.end method

.method private F()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->G:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v0, "PPSBannerView"

    const-string v1, "init compliance activity"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->G:Landroid/widget/ImageView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$5;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$5;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->J:Z

    return p0
.end method

.method private I(J)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    if-nez v0, :cond_5

    goto :goto_4a

    :cond_5
    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_12
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getBannerVisibility()I

    move-result v0

    const/4 v2, 0x4

    const-string v3, "PPSBannerView"

    if-eq v0, v2, :cond_4b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getBannerState()Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    move-result-object v0

    sget-object v2, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    if-eq v0, v2, :cond_4b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getBannerState()Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    move-result-object v0

    sget-object v2, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    if-ne v0, v2, :cond_2c

    goto :goto_4b

    :cond_2c
    const-wide/16 v4, 0x0

    cmp-long v0, v4, p1

    if-eqz v0, :cond_4a

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v2, v4

    const-string v0, "start refreshAd ad will be refreshed in %s"

    invoke-static {v3, v0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    mul-long p1, p1, v2

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_4a
    :goto_4a
    return-void

    :cond_4b
    :goto_4b
    const-string p1, "stopRefreshAd"

    invoke-static {v3, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private I(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    if-eqz v0, :cond_16

    if-eqz p1, :cond_16

    const-string v0, "PPSBannerView"

    const-string v1, "reportAdCancelled"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    const-string v1, "49"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, p1, v2, v3}, Lcom/huawei/hms/ads/iq;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/g;J)V

    :cond_16
    return-void
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->c()V

    return-void
.end method

.method private I(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->i:Lcom/huawei/openalliance/ad/inter/listeners/o;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$8;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setOnNativeAdClickListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$b;)V

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$9;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$9;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setOnNativeAdStatusTrackingListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$e;)V

    return-void
.end method

.method public static synthetic L(Lcom/huawei/openalliance/ad/views/PPSBannerView;)F
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ab:F

    return p0
.end method

.method private L()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_f

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setChildrenViewsInVisible(Landroid/view/View;)V

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    if-eqz v0, :cond_26

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/huawei/hms/ads/banner/R$color;->hiad_whythisad_root_bg:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_26
    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->aa:Ljava/lang/Integer;

    return-object p0
.end method

.method private V(J)J
    .registers 13

    const-wide/16 v0, 0x0

    cmp-long v2, v0, p1

    if-eqz v2, :cond_42

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->A:Lcom/huawei/hms/ads/ec;

    if-nez v2, :cond_b

    goto :goto_42

    :cond_b
    invoke-virtual {v2}, Lcom/huawei/hms/ads/ec;->n()J

    move-result-wide v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->A:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v4}, Lcom/huawei/hms/ads/ec;->p()J

    move-result-wide v4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v6

    if-eqz v6, :cond_33

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v6, v8, v9

    const/4 v6, 0x1

    aput-object v7, v8, v6

    const-string v6, "PPSBannerView"

    const-string v7, "setBannerRefresh,minInterval:%s,maxInterval:%s"

    invoke-static {v6, v7, v8}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_33
    cmp-long v6, v2, v4

    if-lez v6, :cond_38

    return-wide v0

    :cond_38
    cmp-long v0, p1, v2

    if-gez v0, :cond_3d

    return-wide v2

    :cond_3d
    invoke-static {p1, p2, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    return-wide p1

    :cond_42
    :goto_42
    return-wide v0
.end method

.method private V(Landroid/content/Context;)V
    .registers 4

    sget v0, Lcom/huawei/hms/ads/banner/R$layout;->hiad_view_banner_ad:I

    invoke-static {p1, v0, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    sget v0, Lcom/huawei/hms/ads/banner/R$id;->hiad_banner_layout_1:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    sget v0, Lcom/huawei/hms/ads/banner/R$id;->hiad_banner_layout_2:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    sget v0, Lcom/huawei/hms/ads/banner/R$id;->hiad_banner_image_1:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->m:Landroid/widget/ImageView;

    sget v0, Lcom/huawei/hms/ads/banner/R$id;->hiad_banner_image_2:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->n:Landroid/widget/ImageView;

    sget v0, Lcom/huawei/hms/ads/banner/R$id;->custom_ad_bg_layout:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->t:Lcom/huawei/openalliance/ad/views/PPSLabelSourceView;

    sget v0, Lcom/huawei/hms/ads/banner/R$id;->custom_ad_bg_layout_container:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->s:Landroid/widget/LinearLayout;

    sget v0, Lcom/huawei/hms/ads/banner/R$id;->compliance_icon_banner:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->G:Landroid/widget/ImageView;

    sget v0, Lcom/huawei/hms/ads/banner/R$id;->hiad_banner_ad:I

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setAdViewParam(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "PPSBannerView"

    const-string v1, "isChinaRom = %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->r:Z

    if-nez p1, :cond_88

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->a()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->D()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->F()V

    goto :goto_9a

    :cond_88
    sget p1, Lcom/huawei/hms/ads/banner/R$id;->hiad_banner_close_button:I

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->q:Landroid/widget/ImageView;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$3;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_9a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    if-eqz v0, :cond_18

    if-eqz p1, :cond_18

    const-string v0, "PPSBannerView"

    const-string v1, "reportAdExpire"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    const-string v1, "48"

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->f()J

    move-result-wide v2

    invoke-interface {v0, v1, p1, v2, v3}, Lcom/huawei/hms/ads/iq;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/g;J)V

    :cond_18
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g()V

    return-void
.end method

.method private V(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->getAdSessionAgent()Lcom/huawei/hms/ads/hl;

    move-result-object p1

    if-eqz p1, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->q:Landroid/widget/ImageView;

    sget-object v1, Lcom/huawei/hms/ads/hk;->V:Lcom/huawei/hms/ads/hk;

    const/4 v2, 0x0

    invoke-interface {p1, v0, v1, v2}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->u:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    sget-object v1, Lcom/huawei/hms/ads/hk;->Z:Lcom/huawei/hms/ads/hk;

    invoke-interface {p1, v0, v1, v2}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->v:Landroid/widget/TextView;

    invoke-interface {p1, v0, v1, v2}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    invoke-interface {p1, v0, v1, v2}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-interface {p1, v0, v1, v2}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    :cond_24
    return-void
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->h()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/hms/ads/iq;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    return-object p0
.end method

.method private a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-nez v0, :cond_36

    new-instance v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;-><init>(Landroid/content/Context;Landroid/widget/RelativeLayout;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->setOnCloseCallBack(Lcom/huawei/hms/ads/whythisad/b;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_36
    const-string v0, "PPSBannerView"

    const-string v1, "SDK-banner cusWhyView is not null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->p:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    return-object p0
.end method

.method private b()V
    .registers 6

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_c

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->I(J)V

    return-void

    :cond_c
    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f:J

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->I(J)V

    return-void
.end method

.method private c()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    if-eqz v0, :cond_19

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_19

    :cond_d
    const-string v0, "PPSBannerView"

    const-string v2, "stopRefreshAd"

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_19
    :goto_19
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->L()V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/hms/ads/ChoicesView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    return-object p0
.end method

.method private d()Z
    .registers 6

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_11

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    return v0

    :cond_11
    :goto_11
    const/4 v0, 0x1

    return v0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    return-object p0
.end method

.method private e()V
    .registers 4

    const-string v0, "PPSBannerView"

    const-string v1, "hide activity"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "feedback_receive"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    return-object p0
.end method

.method private f()V
    .registers 5

    const-string v0, "PPSBannerView"

    const-string v1, "hide dsa activity"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "feedback_receive"

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/listeners/o;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->i:Lcom/huawei/openalliance/ad/inter/listeners/o;

    return-object p0
.end method

.method private g()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    if-eqz v0, :cond_30

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_30

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_1e
    const-string v0, "PPSBannerView"

    const-string v2, "start closeAdWhenExpire"

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_30
    :goto_30
    return-void
.end method

.method private getAdLoadState()Lcom/huawei/openalliance/ad/views/PPSBannerView$b;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->M:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private getBannerVisibility()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->O:I

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private h()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    if-eqz v0, :cond_19

    const/16 v1, 0x3e9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_19

    :cond_d
    const-string v0, "PPSBannerView"

    const-string v2, "stopCloseAdWhenExpire"

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_19
    :goto_19
    return-void
.end method

.method private setAdLoadState(Lcom/huawei/openalliance/ad/views/PPSBannerView$b;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->M:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method private setAdViewParam(Landroid/content/Context;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    if-eqz v0, :cond_36

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    if-eqz v1, :cond_36

    if-eqz p1, :cond_36

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->w:Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/b;->Code()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/b;->V()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    :cond_36
    return-void
.end method

.method private setBannerVisibility(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    monitor-enter v0

    :try_start_3
    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->O:I

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method private setChildrenViewsInVisible(Landroid/view/View;)V
    .registers 5

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_18

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_18

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_18
    return-void
.end method

.method private setChoiceViewPosition(I)V
    .registers 11

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSBannerView"

    const-string v3, "bannerView option = %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    if-eqz v1, :cond_86

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/huawei/hms/ads/banner/R$dimen;->hiad_banner_choice_custom_margin:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0xa

    if-eqz p1, :cond_71

    const/4 v6, 0x2

    const/16 v7, 0xc

    const/16 v8, 0x15

    if-eq p1, v6, :cond_67

    const/4 v6, 0x3

    if-eq p1, v6, :cond_5a

    const/4 v4, 0x4

    if-eq p1, v4, :cond_52

    invoke-virtual {v0, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v2, v3, v1, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_4e
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    goto :goto_7b

    :cond_52
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_7b

    :cond_5a
    invoke-virtual {v0, v7}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v1, v2, v2, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    :goto_63
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    goto :goto_7b

    :cond_67
    invoke-virtual {v0, v7}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v2, v2, v1, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_4e

    :cond_71
    invoke-virtual {v0, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v1, v3, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    goto :goto_63

    :goto_7b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->o:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    return-void

    :cond_86
    const-string p1, "choicesView is null, error"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public B()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v1, :cond_e

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->i_()Ljava/lang/String;

    move-result-object v0

    :goto_c
    move-object v2, v0

    goto :goto_11

    :cond_e
    const-string v0, ""

    goto :goto_c

    :goto_11
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g:Ljava/lang/String;

    const/16 v5, 0x1f3

    const-string v6, "Fail to display ad because of missing presentation material"

    const/16 v4, 0x8

    invoke-static/range {v1 .. v6}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    return-void
.end method

.method public C()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getAdLoadState()Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public Code()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    invoke-interface {v0}, Lcom/huawei/hms/ads/iq;->C()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_13

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d()Z

    move-result v0

    const/16 v2, 0x3e9

    invoke-direct {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    return-void

    :cond_13
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getAdLoadState()Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    move-result-object v0

    sget-object v2, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    if-ne v0, v2, :cond_8e

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setAdLoadState(Lcom/huawei/openalliance/ad/views/PPSBannerView$b;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Q:Ljava/lang/String;

    if-eqz v2, :cond_35

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_35

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Q:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    :goto_36
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->U:Landroid/location/Location;

    invoke-interface {v2, v3}, Lcom/huawei/hms/ads/iq;->Code(Landroid/location/Location;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->T:Lcom/huawei/hms/ads/RequestOptions;

    invoke-interface {v2, v3}, Lcom/huawei/hms/ads/iq;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->W:Lcom/huawei/openalliance/ad/inter/data/s;

    invoke-interface {v2, v3}, Lcom/huawei/hms/ads/iq;->Code(Lcom/huawei/openalliance/ad/inter/data/s;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->aa:Ljava/lang/Integer;

    invoke-interface {v2, v3}, Lcom/huawei/hms/ads/iq;->Code(Ljava/lang/Integer;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/b;->Code()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/huawei/hms/ads/iq;->V(Ljava/lang/Integer;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/b;->V()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/huawei/hms/ads/iq;->I(Ljava/lang/Integer;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->K:Ljava/lang/String;

    invoke-interface {v2, v3}, Lcom/huawei/hms/ads/iq;->V(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e:J

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_80

    goto :goto_81

    :cond_80
    const/4 v1, 0x0

    :goto_81
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d:Lcom/huawei/hms/ads/iq;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g:Ljava/lang/String;

    const/16 v4, 0x8

    invoke-interface {v2, v3, v4, v0, v1}, Lcom/huawei/hms/ads/iq;->Code(Ljava/lang/String;ILjava/util/List;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->b()V

    return-void

    :cond_8e
    const-string v0, "PPSBannerView"

    const-string v2, "ad is loading now!"

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d()Z

    move-result v0

    const/16 v2, 0x2bd

    invoke-direct {p0, v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    return-void
.end method

.method public Code(I)V
    .registers 5

    const-string v0, "PPSBannerView"

    const-string v1, "onReqAdFail "

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Q:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->P:Ljava/util/List;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Ljava/lang/String;Ljava/util/List;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_20

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    const/4 v0, 0x0

    const/4 v2, 0x2

    invoke-direct {p0, v2, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ILcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V

    const/4 p1, 0x0

    const/16 v0, 0x2c1

    invoke-direct {p0, p1, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    goto :goto_27

    :cond_20
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d()Z

    move-result v0

    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    :goto_27
    sget-object p1, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setAdLoadState(Lcom/huawei/openalliance/ad/views/PPSBannerView$b;)V

    return-void
.end method

.method public Code(J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f:J

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->b()V

    return-void
.end method

.method public Code(Landroid/graphics/drawable/Drawable;Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 11

    const/4 v0, 0x1

    const-string v1, "PPSBannerView"

    if-eqz p1, :cond_77

    if-nez p2, :cond_8

    goto :goto_77

    :cond_8
    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->d()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->E:Ljava/lang/String;

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Q:Ljava/lang/String;

    const-wide/16 v2, 0x0

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)J

    move-result-wide v4

    const/4 v6, 0x0

    cmp-long v7, v2, v4

    if-nez v7, :cond_40

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V(Lcom/huawei/openalliance/ad/inter/data/g;)V

    const-string p1, "do not show ad due to ad expired"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x2c0

    invoke-direct {p0, v6, v0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->R:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->P:Ljava/util/List;

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Ljava/lang/String;Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_6b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->y:Lcom/huawei/openalliance/ad/inter/data/g;

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, v1, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ILcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V

    goto :goto_6b

    :cond_40
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Q:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->P:Ljava/util/List;

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Ljava/lang/String;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_58

    const-string p1, "do not show ad due to ad cancelled"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->I(Lcom/huawei/openalliance/ad/inter/data/g;)V

    const/16 p1, 0x2c1

    invoke-direct {p0, v6, v0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    goto :goto_6b

    :cond_58
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f()V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Landroid/graphics/drawable/Drawable;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d()Z

    move-result p1

    invoke-direct {p0, p1, v6, v6}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g()V

    :cond_6b
    :goto_6b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Q:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->R:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->y:Lcom/huawei/openalliance/ad/inter/data/g;

    :goto_71
    sget-object p1, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setAdLoadState(Lcom/huawei/openalliance/ad/views/PPSBannerView$b;)V

    return-void

    :cond_77
    :goto_77
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d()Z

    move-result p1

    const/16 p2, 0x1f3

    invoke-direct {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(ZII)V

    const-string p1, "onAdContentLoaded,content is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_71
.end method

.method public Code(Lcom/huawei/hms/ads/gb;[I[I)V
    .registers 4

    const-string p1, "PPSBannerView"

    const-string p2, "on label click"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    if-eqz p1, :cond_1e

    instance-of p1, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz p1, :cond_1e

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->u:Lcom/huawei/openalliance/ad/views/PPSLabelView;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->x:Lcom/huawei/openalliance/ad/inter/data/g;

    invoke-interface {p3}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/huawei/hms/ads/ck;->Code(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_1e
    return-void
.end method

.method public Code(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->P:Ljava/util/List;

    return-void
.end method

.method public I()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getBannerState()Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    const-string v2, "PPSBannerView"

    if-ne v0, v1, :cond_10

    const-string v0, "hasDestroyed"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    const-string v0, "pause"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setBannerState(Lcom/huawei/openalliance/ad/views/PPSBannerView$a;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->c()V

    return-void
.end method

.method public S()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->k:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->l:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S()V

    :cond_e
    return-void
.end method

.method public V()V
    .registers 3

    const-string v0, "PPSBannerView"

    const-string v1, "destroy"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setBannerState(Lcom/huawei/openalliance/ad/views/PPSBannerView$a;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->c()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->h()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V:Landroid/os/Handler;

    return-void
.end method

.method public Z()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->getBannerState()Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    const-string v2, "PPSBannerView"

    if-ne v0, v1, :cond_10

    const-string v0, "hasDestroyed"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    const-string v0, "resume"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->I:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setBannerState(Lcom/huawei/openalliance/ad/views/PPSBannerView$a;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->b()V

    return-void
.end method

.method public getAdId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getBannerRefresh()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e:J

    return-wide v0
.end method

.method public getBannerSize()Lcom/huawei/openalliance/ad/inter/data/b;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    return-object v0
.end method

.method public getBannerState()Lcom/huawei/openalliance/ad/views/PPSBannerView$a;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->N:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public getIsSmart()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->aa:Ljava/lang/Integer;

    return-object v0
.end method

.method public getLocation()Landroid/location/Location;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->U:Landroid/location/Location;

    return-object v0
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public getRequestOptions()Lcom/huawei/hms/ads/RequestOptions;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->T:Lcom/huawei/hms/ads/RequestOptions;

    return-object v0
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ad:Lcom/huawei/hms/ads/fx;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->D()V

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/je;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/je;->V(Landroid/content/Context;)V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ad:Lcom/huawei/hms/ads/fx;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->L()V

    :cond_a
    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ad:Lcom/huawei/hms/ads/fx;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->a()V

    :cond_a
    return-void
.end method

.method public setAdContainerSizeMatched(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->J:Z

    return-void
.end method

.method public setAdId(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g:Ljava/lang/String;

    return-void
.end method

.method public setAdListener(Lcom/huawei/openalliance/ad/inter/listeners/d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->h:Lcom/huawei/openalliance/ad/inter/listeners/d;

    return-void
.end method

.method public setBannerRefresh(J)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "PPSBannerView"

    const-string v0, "setBannerRefresh:%s"

    invoke-static {p1, v0, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setBannerSize(Lcom/huawei/openalliance/ad/inter/data/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->j:Lcom/huawei/openalliance/ad/inter/data/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->setAdViewParam(Landroid/content/Context;)V

    return-void
.end method

.method public setBannerState(Lcom/huawei/openalliance/ad/views/PPSBannerView$a;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->H:[B

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->N:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public setContentBundle(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->K:Ljava/lang/String;

    return-void
.end method

.method public setIsSmart(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->aa:Ljava/lang/Integer;

    return-void
.end method

.method public setLocation(Landroid/location/Location;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->U:Landroid/location/Location;

    return-void
.end method

.method public setOnBannerAdStatusTrackingListener(Lcom/huawei/openalliance/ad/inter/listeners/o;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->i:Lcom/huawei/openalliance/ad/inter/listeners/o;

    return-void
.end method

.method public setRequestOptions(Lcom/huawei/hms/ads/RequestOptions;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->T:Lcom/huawei/hms/ads/RequestOptions;

    return-void
.end method

.method public setRewardVerifyConfig(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->ac:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    return-void
.end method

.method public setTargetingInfo(Lcom/huawei/openalliance/ad/inter/data/s;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView;->W:Lcom/huawei/openalliance/ad/inter/data/s;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSBannerView$1)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$1;
.super Lcom/huawei/hms/ads/fx;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fx;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    const-string v0, "PPSBannerView"

    const-string v1, "onViewShowStart"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->V(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    return-void
.end method

.method public Code(JI)V
    .registers 4

    const-string p1, "PPSBannerView"

    const-string p2, "onViewShowEnd"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    const/4 p2, 0x4

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->I(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Z(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass2 (com.huawei.openalliance.ad.views.PPSBannerView$2)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$2;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Landroid/os/Looper;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 5

    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_17

    const/16 v0, 0x3e9

    if-eq p1, v0, :cond_b

    return-void

    :cond_b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p1, v2, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;ILcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V

    return-void

    :cond_17
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass3 (com.huawei.openalliance.ad.views.PPSBannerView$3)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;ILcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->C(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Z

    move-result v0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;ZII)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass4 (com.huawei.openalliance.ad.views.PPSBannerView$4)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/PPSNativeView$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->S(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/constant/w;->aK:Ljava/lang/Integer;

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->F(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Z

    move-result v0

    goto :goto_27

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->a(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/hms/ads/iq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->D(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/b;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->L(Lcom/huawei/openalliance/ad/views/PPSBannerView;)F

    move-result v2

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/iq;->Code(Lcom/huawei/openalliance/ad/inter/data/b;F)Z

    move-result v0

    :goto_27
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz v0, :cond_2e

    const-string v0, "1"

    goto :goto_30

    :cond_2e
    const-string v0, "0"

    :goto_30
    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setAdContainerSizeMatched(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass5 (com.huawei.openalliance.ad.views.PPSBannerView$5)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    instance-of v0, v0, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/m;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v1, p1, v0, v2}, Lcom/huawei/openalliance/ad/activity/ComplianceActivity;->Code(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    :cond_28
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass6 (com.huawei.openalliance.ad.views.PPSBannerView$6)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->b(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    move-result-object p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->c(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->b(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->V()V

    goto :goto_36

    :cond_17
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz p1, :cond_36

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/m;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    :cond_36
    :goto_36
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->d(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/hms/ads/ChoicesView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass7 (com.huawei.openalliance.ad.views.PPSBannerView$7)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/whythisad/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;

    move-result-object v0

    const/16 v1, 0x8

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_24
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;

    move-result-object v0

    const/16 v1, 0x8

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->e(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->f(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/views/PPSNativeView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_24
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_35

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_35

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    :goto_36
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p1, v2, v1, v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;ILcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->C(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Z

    move-result v0

    const/4 v1, 0x2

    invoke-static {p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->Code(Lcom/huawei/openalliance/ad/views/PPSBannerView;ZII)V

    return-void
.end method

.method public I()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/g;->l()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    instance-of v0, v0, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->B(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/m;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    :cond_1f
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass8 (com.huawei.openalliance.ad.views.PPSBannerView$8)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$8;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/PPSNativeView$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/listeners/o;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/listeners/o;->D()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.AnonymousClass9 (com.huawei.openalliance.ad.views.PPSBannerView$9)
.class Lcom/huawei/openalliance/ad/views/PPSBannerView$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/PPSNativeView$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSBannerView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public B()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/listeners/o;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/o;->c()V

    return-void
.end method

.method public I()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/listeners/o;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/o;->a()V

    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/listeners/o;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/o;->L()V

    return-void
.end method

.method public Z()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSBannerView;->g(Lcom/huawei/openalliance/ad/views/PPSBannerView;)Lcom/huawei/openalliance/ad/inter/listeners/o;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/o;->b()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.a (com.huawei.openalliance.ad.views.PPSBannerView$a)
.class final enum Lcom/huawei/openalliance/ad/views/PPSBannerView$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/views/PPSBannerView$a;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic B:[Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

.field public static final enum Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

.field public static final enum I:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

.field public static final enum V:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

.field public static final enum Z:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    const-string v1, "STARTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    const-string v3, "PAUSED"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    new-instance v3, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    const-string v5, "RESUMED"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->I:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    new-instance v5, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    const-string v7, "DESTROYED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->Z:Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->B:[Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/views/PPSBannerView$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/views/PPSBannerView$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->B:[Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/views/PPSBannerView$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/views/PPSBannerView$a;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.views.PPSBannerView.b (com.huawei.openalliance.ad.views.PPSBannerView$b)
.class final enum Lcom/huawei/openalliance/ad/views/PPSBannerView$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/views/PPSBannerView$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

.field private static final synthetic I:[Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

.field public static final enum V:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    const-string v1, "IDLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->Code:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    const-string v3, "LOADING"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->V:Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->I:[Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/views/PPSBannerView$b;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/views/PPSBannerView$b;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->I:[Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/views/PPSBannerView$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/views/PPSBannerView$b;

    return-object v0
.end method
