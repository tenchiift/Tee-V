###### Class com.huawei.openalliance.ad.views.PPSNativeView (com.huawei.openalliance.ad.views.PPSNativeView)
.class public Lcom/huawei/openalliance/ad/views/PPSNativeView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/ft;
.implements Lcom/huawei/hms/ads/gk;
.implements Lcom/huawei/hms/ads/jy;


# static fields
.field public static final synthetic A:I


# instance fields
.field private B:Lcom/huawei/hms/ads/ir;

.field private C:Lcom/huawei/hms/ads/fu;

.field protected Code:Lcom/huawei/hms/ads/ha;

.field private D:Lcom/huawei/hms/ads/ChoicesView;

.field private F:Landroid/view/View;

.field private I:Z

.field private L:I

.field private S:Lcom/huawei/openalliance/ad/inter/data/m;

.field private a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

.field private b:Z

.field private c:Lcom/huawei/openalliance/ad/views/PPSNativeView$b;

.field private d:Lcom/huawei/openalliance/ad/views/PPSNativeView$d;

.field private e:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

.field private f:Lcom/huawei/openalliance/ad/views/PPSNativeView$c;

.field private g:Lcom/huawei/hms/ads/jt;

.field private h:Lcom/huawei/hms/ads/ju;

.field private i:Lcom/huawei/hms/ads/js;

.field private j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private k:Z

.field private final l:Ljava/lang/String;

.field private m:Z

.field private n:Z

.field private o:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

.field private p:Ljava/lang/String;

.field private q:Ljava/lang/String;

.field private r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

.field private s:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

.field private t:Lcom/huawei/hms/ads/hl;

.field private u:Lcom/huawei/hms/ads/AdFeedbackListener;

.field private v:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

.field private w:Lcom/huawei/hms/ads/cf;

.field private x:Landroid/view/View;

.field private y:Landroid/widget/ImageView;

.field private z:Landroid/view/View$OnClickListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    new-instance v0, Lcom/huawei/hms/ads/go;

    invoke-direct {v0}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "imp_event_monitor_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->l:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->m:Z

    sget-object v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Code:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->s:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->z:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "imp_event_monitor_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->l:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->m:Z

    sget-object p2, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Code:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->s:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->z:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    new-instance p2, Lcom/huawei/hms/ads/go;

    invoke-direct {p2}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k:Z

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "imp_event_monitor_"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->l:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->m:Z

    sget-object p2, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Code:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->s:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    new-instance p2, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->z:Landroid/view/View$OnClickListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    new-instance p1, Lcom/huawei/hms/ads/go;

    invoke-direct {p1}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k:Z

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "imp_event_monitor_"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->l:Ljava/lang/String;

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->m:Z

    sget-object p1, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Code:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->s:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->z:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/hms/ads/ir;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    return-object p0
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/views/PPSNativeView$e;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->e:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    return-object p0
.end method

.method private Code(Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/hms/ads/ie;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/ie;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/jy;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    new-instance v0, Lcom/huawei/hms/ads/fu;

    invoke-direct {v0, p0, p0}, Lcom/huawei/hms/ads/fu;-><init>(Landroid/view/View;Lcom/huawei/hms/ads/ft;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/cw;->V()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->b:Z

    if-nez p1, :cond_1d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->L()V

    :cond_1d
    return-void
.end method

.method private Code(Landroid/view/View;)V
    .registers 3

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_d

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_d
    return-void
.end method

.method private Code(Lcom/huawei/hms/ads/ha;Lcom/huawei/openalliance/ad/inter/data/m;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->Code(Lcom/huawei/hms/ads/ha;Lcom/huawei/openalliance/ad/inter/data/m;)V

    :cond_b
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setWhyAdViewStatus(Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void
.end method

.method private Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    goto :goto_50

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->b_()Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/utils/c;->Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/m;->aa()Z

    move-result v1

    if-eqz v1, :cond_20

    if-eqz v0, :cond_50

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->U()Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_50

    :cond_20
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/huawei/hms/ads/ir;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    const/4 p1, 0x1

    if-eqz v0, :cond_2d

    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/inter/data/c;->Z(Z)V

    :cond_2d
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/m;->aa()Z

    move-result p2

    if-eqz p2, :cond_36

    goto :goto_50

    :cond_36
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->e:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    if-eqz p1, :cond_42

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$e;->B()V

    :cond_42
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz p1, :cond_49

    invoke-interface {p1}, Lcom/huawei/hms/ads/hq;->D()V

    :cond_49
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->f:Lcom/huawei/openalliance/ad/views/PPSNativeView$c;

    if-eqz p1, :cond_50

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$c;->Code()V

    :cond_50
    :goto_50
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    return p1
.end method

.method public static synthetic D(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->o()V

    return-void
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/hms/ads/js;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    return-object p0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->d()V

    return-void
.end method

.method private L()V
    .registers 4

    const-string v0, "PPSNativeView"

    const-string v1, "initChoicesView start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    if-nez v0, :cond_40

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$layout;->hiad_choices_wrapper:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    sget v1, Lcom/huawei/hms/ads/nativead/R$id;->hiad_choices_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/ChoicesView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    sget v1, Lcom/huawei/hms/ads/nativead/R$id;->compliance_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->y:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    if-eqz v0, :cond_40

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_40
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setChoiceViewPosition(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->y:Landroid/widget/ImageView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSNativeView$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$2;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/views/PPSNativeView$d;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->d:Lcom/huawei/openalliance/ad/views/PPSNativeView$d;

    return-object p0
.end method

.method private V(Landroid/content/Context;)V
    .registers 9

    const-string v0, "showV3Ad"

    const-string v1, "PPSNativeView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/g;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->v:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    if-eqz v0, :cond_b4

    new-instance v0, Lcom/huawei/hms/ads/cf;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v0, p1, p0, v2}, Lcom/huawei/hms/ads/cf;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/views/PPSNativeView;Lcom/huawei/openalliance/ad/inter/data/m;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->w:Lcom/huawei/hms/ads/cf;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v2

    check-cast v2, Landroid/os/IBinder;

    const-string v3, "context"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    const-string v2, "content"

    invoke-virtual {v0, v2, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "sdkVersion"

    const v3, 0x7c6c1fc

    invoke-virtual {v0, v2, v3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bb;->f(Landroid/content/Context;)Z

    move-result v2

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_6c

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v6, v5, [Ljava/lang/Object;

    aput-object v3, v6, v4

    const-string v3, "emui9 dark %s"

    invoke-static {v1, v3, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6c
    const-string v3, "emui9DarkMode"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :try_start_71
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->v:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->w:Lcom/huawei/hms/ads/cf;

    invoke-interface {v2, v0, v3}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newNativeTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/c;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->x:Landroid/view/View;

    if-nez v0, :cond_8b

    const-string p1, "templateView is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_89
    move-exception p1

    goto :goto_a2

    :cond_8b
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->x:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->v:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->x:Landroid/view/View;

    invoke-static {v2}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v2

    invoke-interface {v0, v2, p1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->bindData(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;)V
    :try_end_a1
    .catchall {:try_start_71 .. :try_end_a1} :catchall_89

    goto :goto_b3

    :goto_a2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v5, [Ljava/lang/Object;

    aput-object p1, v0, v4

    const-string p1, "create newNativeTemplateView err: %s"

    invoke-static {v1, p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_b3
    return-void

    :cond_b4
    const-string p1, "Creator is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private V(Landroid/view/View;)V
    .registers 3

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    :cond_b
    return-void
.end method

.method private V(Landroid/view/View;I)V
    .registers 5

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_17

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_7
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_17

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/view/View;->setVisibility(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_17
    return-void
.end method

.method private V(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2d

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2d

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    if-eqz v1, :cond_25

    check-cast v0, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->z:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->setCoverClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_25
    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->z:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_2d
    :goto_2d
    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->n:Z

    return p0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/hms/ads/fu;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    return-object p0
.end method

.method private a()V
    .registers 3

    const-string v0, "update choiceView start."

    const-string v1, "PPSNativeView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    if-nez v0, :cond_11

    const-string v0, "do not need update choiceView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-nez v0, :cond_18

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Z()V

    :cond_18
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->n:Z

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-eqz v0, :cond_2b

    const-string v0, "cusWhyView is not null, set choiceView as close."

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ChoicesView;->V()V

    return-void

    :cond_2b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->p:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4d

    const-string v0, "update choiceView."

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->q:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ChoicesView;->I()V

    return-void

    :cond_46
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->q:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ChoicesView;->setAdChoiceIcon(Ljava/lang/String;)V

    :cond_4d
    return-void
.end method

.method private b()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ao()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ao()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v1, v0, :cond_1e

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Landroid/content/Context;)V

    const/4 v0, 0x1

    return v0

    :cond_1e
    const/4 v0, 0x0

    return v0
.end method

.method private c()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->y:Landroid/widget/ImageView;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->n:Z

    if-eqz v0, :cond_b

    return v1

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_27

    const/4 v0, 0x1

    return v0

    :cond_27
    return v1
.end method

.method private d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_10

    const/4 v1, 0x4

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Landroid/view/View;I)V

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/huawei/hms/ads/nativead/R$color;->hiad_whythisad_root_bg:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_23
    return-void
.end method

.method private e()V
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->L:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Landroid/view/View;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->b:Z

    if-nez v0, :cond_20

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->f()Z

    move-result v0

    if-eqz v0, :cond_20

    sget-object v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Code:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setWhyAdViewStatus(Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    const/4 v0, 0x0

    invoke-direct {p0, p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Landroid/view/View;I)V

    :cond_20
    return-void
.end method

.method private f()Z
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->getWhyAdViewStatus()Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Code:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    if-eq v0, v1, :cond_12

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->getWhyAdViewStatus()Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->V:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    if-ne v0, v1, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private g()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->v:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->x:Landroid/view/View;

    if-eqz v1, :cond_26

    :try_start_8
    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->destroyView(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)V
    :try_end_f
    .catchall {:try_start_8 .. :try_end_f} :catchall_10

    goto :goto_26

    :catchall_10
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSNativeView"

    const-string v2, "destory remote view err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_26
    :goto_26
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->v:Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->x:Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->w:Lcom/huawei/hms/ads/cf;

    return-void
.end method

.method private getWhyAdViewStatus()Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->s:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    return-object v0
.end method

.method private h()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/er;->V()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fu;->V()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Lcom/huawei/hms/ads/jt;->S()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    nop

    :cond_1b
    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->o:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->u:Lcom/huawei/hms/ads/AdFeedbackListener;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k()V

    return-void
.end method

.method public static hideFeedback(Landroid/content/Context;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    if-eqz p0, :cond_e

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.huawei.ads.feedback.action.FINISH_FEEDBACK_ACTIVITY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "feedback_receive"

    invoke-static {p0, v1, v0}, Lcom/huawei/openalliance/ad/msgnotify/b;->Code(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)V

    :cond_e
    return-void
.end method

.method private i()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    if-eqz v0, :cond_c

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSNativeView$5;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$5;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/js;->setClickActionListener(Lcom/huawei/hms/ads/kn;)V

    :cond_c
    return-void
.end method

.method private j()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C()Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_b

    goto :goto_1b

    :cond_b
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ab()Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "PPSNativeView"

    const-string v1, " maybe report show start."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I()V

    :cond_1b
    :goto_1b
    return-void
.end method

.method private k()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->j:Ljava/util/List;

    if-eqz v0, :cond_27

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_27

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_11

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_11

    :cond_24
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_27
    :goto_27
    return-void
.end method

.method private l()V
    .registers 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->j:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Ljava/util/List;)V

    return-void
.end method

.method private m()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->n()V

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/lang/Integer;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->d()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    if-eqz v0, :cond_1f

    invoke-interface {v0}, Lcom/huawei/hms/ads/jt;->S()V

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->o:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    if-eqz v0, :cond_24

    nop

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->h()V

    return-void
.end method

.method private n()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    if-eqz v0, :cond_c

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSNativeView$9;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$9;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_c
    return-void
.end method

.method private o()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->n()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz v0, :cond_f

    invoke-interface {v0}, Lcom/huawei/hms/ads/hv;->d()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/huawei/hms/ads/jt;->S()V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->o:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    if-eqz v0, :cond_1b

    nop

    :cond_1b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->h()V

    return-void
.end method

.method private setNativeVideoViewClickable(Lcom/huawei/hms/ads/jt;)V
    .registers 3

    instance-of v0, p1, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    if-eqz v0, :cond_11

    check-cast p1, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Ljava/util/List;)V

    :cond_11
    return-void
.end method

.method private setWhyAdViewStatus(Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->s:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    return-void
.end method

.method private setWindowImageViewClickable(Lcom/huawei/hms/ads/ju;)V
    .registers 3

    instance-of v0, p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    if-eqz v0, :cond_11

    check-cast p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Ljava/util/List;)V

    :cond_11
    return-void
.end method


# virtual methods
.method public B()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->h()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/er;->V()V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->b:Z

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/view/View;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz v0, :cond_2a

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    :cond_2a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g()V

    return-void
.end method

.method public C()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->d()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public Code(I)V
    .registers 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changeChoiceViewPosition option = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSNativeView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->b:Z

    if-eqz v0, :cond_1d

    const-string p1, "china rom should not call this method"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    if-eqz v0, :cond_a4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->c()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->y:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_2d
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/huawei/hms/ads/nativead/R$dimen;->hiad_10_dp:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    const/16 v4, 0x14

    const/16 v5, 0xa

    const/high16 v6, -0x40800000    # -1.0f

    if-eqz p1, :cond_90

    const/4 v7, 0x2

    const/16 v8, 0xc

    const/16 v9, 0x15

    if-eq p1, v7, :cond_8c

    const/4 v7, 0x3

    if-eq p1, v7, :cond_75

    const/4 v4, 0x4

    if-eq p1, v4, :cond_64

    invoke-virtual {v0, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :goto_5a
    invoke-virtual {v0, v9}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v2, v2, v3, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    goto :goto_94

    :cond_64
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->n:Z

    if-eqz p1, :cond_94

    const-string p1, "ADCHOICES_INVISIBLE is called and not default feedback!"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    const/16 v0, 0x8

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Landroid/view/View;I)V

    return-void

    :cond_75
    invoke-virtual {v0, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    :goto_78
    invoke-virtual {v0, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {v0, v3, v2, v2, v2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    invoke-virtual {p1, v6}, Landroid/view/View;->setScaleX(F)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    invoke-virtual {p1, v6}, Landroid/view/View;->setScaleX(F)V

    goto :goto_94

    :cond_8c
    invoke-virtual {v0, v8}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_5a

    :cond_90
    invoke-virtual {v0, v5}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    goto :goto_78

    :cond_94
    :goto_94
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->bringToFront()V

    return-void

    :cond_a4
    const-string p1, "choicesView is null, error"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(JI)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->l:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/ads/fu;->Code(J)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k:Z

    if-nez v0, :cond_21

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k:Z

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    :cond_21
    return-void
.end method

.method public Code(Landroid/view/View;I)V
    .registers 6

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    const-string v0, "onClick"

    const-string v1, "PPSNativeView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->m:Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->c:Lcom/huawei/openalliance/ad/views/PPSNativeView$b;

    if-eqz v2, :cond_19

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$b;->Code(Landroid/view/View;)V

    :cond_19
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/hms/ads/er;->Code()V

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/lang/Integer;Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/p;->V()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Lcom/huawei/hms/ads/ir;->Code(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)Z

    move-result p1

    if-nez p1, :cond_6f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    instance-of p2, p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    if-eqz p2, :cond_78

    check-cast p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object p1

    sget-object p2, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne p2, p1, :cond_78

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz p1, :cond_78

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->l_()Z

    move-result p1

    if-eqz p1, :cond_78

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->A()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/jf;->I(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_78

    const-string p1, "download app directly"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    check-cast p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_78

    :cond_6f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz p1, :cond_78

    sget-object p2, Lcom/huawei/hms/ads/hw;->Code:Lcom/huawei/hms/ads/hw;

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hw;)V

    :cond_78
    :goto_78
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSNativeView$8;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$8;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    const-wide/16 v0, 0x1f4

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/d;)V
    .registers 6

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_4e

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_4e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-nez v1, :cond_16

    goto :goto_4e

    :cond_16
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v1, v2, v0, p0, v3}, Lcom/huawei/hms/ads/ha;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/gk;Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/ha;->Code(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/hl;->Z()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->V()Lcom/huawei/hms/ads/hl;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->t:Lcom/huawei/hms/ads/hl;

    if-eqz v0, :cond_49

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    sget-object v2, Lcom/huawei/hms/ads/hk;->Z:Lcom/huawei/hms/ads/hk;

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->t:Lcom/huawei/hms/ads/hl;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->t:Lcom/huawei/hms/ads/hl;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F:Landroid/view/View;

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    :cond_49
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/hms/ads/ha;Lcom/huawei/openalliance/ad/inter/data/m;)V

    :cond_4e
    :goto_4e
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 6

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    if-nez p1, :cond_6

    return-void

    :cond_6
    const-string v0, "PPSNativeView"

    const-string v1, "register nativeAd"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/m;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->e()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->b()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->i()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->p:Ljava/lang/String;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->j()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->q:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a()V

    :cond_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/c;->t()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/hms/ads/fu;->V(JI)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/ir;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ir;->V()V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/d;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->j()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->l()V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    if-nez p1, :cond_6

    return-void

    :cond_6
    const-string v0, "PPSNativeView"

    const-string v1, "register nativeAd"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    move-object v0, p1

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/m;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->e()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->b()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->i()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->p:Ljava/lang/String;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->j()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->q:Ljava/lang/String;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a()V

    :cond_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/c;->t()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/hms/ads/fu;->V(JI)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/ir;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ir;->V()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->j()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->j:Ljava/util/List;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Ljava/util/List;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/d;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;Lcom/huawei/hms/ads/jt;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Lcom/huawei/hms/ads/jt;",
            ")V"
        }
    .end annotation

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)V

    if-eqz p3, :cond_c

    nop

    nop

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setNativeVideoViewClickable(Lcom/huawei/hms/ads/jt;)V

    :cond_c
    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->j:Ljava/util/List;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Ljava/util/List;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;Lcom/huawei/hms/ads/ju;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Lcom/huawei/hms/ads/ju;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)V

    iput-object p3, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->h:Lcom/huawei/hms/ads/ju;

    if-eqz p3, :cond_d

    nop

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->h:Lcom/huawei/hms/ads/ju;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setWindowImageViewClickable(Lcom/huawei/hms/ads/ju;)V

    :cond_d
    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->j:Ljava/util/List;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Ljava/util/List;)V

    return-void
.end method

.method public Code(Ljava/lang/Integer;Z)V
    .registers 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fu;->Z()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/fu;->I()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void
.end method

.method public Code(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "PPSNativeView"

    const-string v1, "onClose keyWords"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/ir;->Code(Ljava/util/List;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->m()V

    return-void
.end method

.method public Code()Z
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->n:Z

    const/4 v1, 0x0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-eqz v0, :cond_1d

    sget-object v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->I:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setWhyAdViewStatus(Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->d()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->V()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k()V

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I:Z

    const/4 v0, 0x1

    return v0

    :cond_1d
    return v1
.end method

.method public Code(Lcom/huawei/hms/ads/js;)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_2e

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    if-eqz p1, :cond_13

    nop

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/js;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)Z

    move-result p1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i()V

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_2d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "register downloadbutton, succ:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSNativeView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2d
    return p1

    :cond_2e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Register INativeAd first"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public D()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz v0, :cond_9

    sget-object v1, Lcom/huawei/hms/ads/hw;->Code:Lcom/huawei/hms/ads/hw;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hw;)V

    :cond_9
    return-void
.end method

.method public F()V
    .registers 3

    const-string v0, "PPSNativeView"

    const-string v1, "onClose"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/util/List;)V

    return-void
.end method

.method public I()V
    .registers 7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->k:Z

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v4, :cond_92

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Z)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/inter/data/c;->Z(Z)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/inter/data/m;->C(Z)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v4, v3}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v4, v1, v2}, Lcom/huawei/openalliance/ad/inter/data/m;->V(J)V

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->m:Z

    if-eqz v4, :cond_34

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->e:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    if-eqz v4, :cond_34

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->m:Z

    invoke-interface {v4}, Lcom/huawei/openalliance/ad/views/PPSNativeView$e;->Z()V

    :cond_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->Y()Z

    move-result v0

    if-nez v0, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0, v5}, Lcom/huawei/openalliance/ad/inter/data/m;->V(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->d:Lcom/huawei/openalliance/ad/views/PPSNativeView$d;

    if-eqz v0, :cond_4d

    new-instance v0, Lcom/huawei/openalliance/ad/views/PPSNativeView$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$6;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_4d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0, v3}, Lcom/huawei/hms/ads/ir;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/ir;->Code(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    if-eqz v0, :cond_63

    invoke-interface {v0, v3}, Lcom/huawei/hms/ads/jt;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->g:Lcom/huawei/hms/ads/jt;

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/jt;->Code(J)V

    :cond_63
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    if-eqz v0, :cond_6f

    invoke-interface {v0, v3}, Lcom/huawei/hms/ads/js;->Z(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/js;->Code(J)V

    :cond_6f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->w:Lcom/huawei/hms/ads/cf;

    if-eqz v0, :cond_7b

    invoke-virtual {v0, v3}, Lcom/huawei/hms/ads/cf;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->w:Lcom/huawei/hms/ads/cf;

    invoke-virtual {v0, v1, v2}, Lcom/huawei/hms/ads/cf;->Code(J)V

    :cond_7b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz v0, :cond_82

    invoke-interface {v0}, Lcom/huawei/hms/ads/hq;->L()V

    :cond_82
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0}, Lcom/huawei/hms/ads/ir;->Code()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->w:Lcom/huawei/hms/ads/cf;

    if-eqz v0, :cond_91

    const-string v1, "attachToWindow"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/huawei/hms/ads/cf;->Code(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_91
    return-void

    :cond_92
    const-string v0, "PPSNativeView"

    const-string v1, "nativeAd is null, please register first"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public S()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    :cond_7
    return-void
.end method

.method public V(JI)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->l:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_d

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/m;->C(Z)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/ir;->Code(JI)V

    return-void
.end method

.method public V(Lcom/huawei/hms/ads/js;)V
    .registers 3

    if-eqz p1, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    if-ne p1, v0, :cond_f

    const/4 p1, 0x0

    nop

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/js;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    :cond_f
    return-void
.end method

.method public Z()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-eqz v0, :cond_c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->getWhyAdViewStatus()Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->V:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    if-eq v0, v1, :cond_3e

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    if-eqz v0, :cond_16

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/view/View;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    :cond_16
    sget-object v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->V:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setWhyAdViewStatus(Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;)V

    new-instance v0, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;-><init>(Landroid/content/Context;Landroid/widget/RelativeLayout;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->a:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView;->setOnCloseCallBack(Lcom/huawei/hms/ads/whythisad/b;)V

    return-void
.end method

.method public a_()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_12

    new-instance v1, Lcom/huawei/openalliance/ad/views/PPSNativeView$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$4;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->l:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_12
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p1}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/MotionEvent;)I

    move-result v1

    if-nez v1, :cond_19

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/View;Landroid/view/MotionEvent;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    if-eqz v3, :cond_19

    check-cast v3, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setClickInfo(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    goto :goto_19

    :catchall_17
    move-exception v1

    goto :goto_2d

    :cond_19
    :goto_19
    if-ne v0, v1, :cond_41

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v1}, Lcom/huawei/hms/ads/jr;->Code(Landroid/view/View;Landroid/view/MotionEvent;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->i:Lcom/huawei/hms/ads/js;

    if-eqz v1, :cond_41

    check-cast v1, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setClickInfo(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V
    :try_end_2c
    .catchall {:try_start_1 .. :try_end_2c} :catchall_17

    goto :goto_41

    :goto_2d
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "PPSNativeView"

    const-string v2, "dispatchTouchEvent exception : %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_41
    :goto_41
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public getAdSessionAgent()Lcom/huawei/hms/ads/hl;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->t:Lcom/huawei/hms/ads/hl;

    return-object v0
.end method

.method public getFeedBackView()Landroid/view/View;
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    :try_start_0
    invoke-static {}, Lcom/huawei/hms/ads/g;->V()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->x:Landroid/view/View;

    if-eqz v1, :cond_2f

    if-eqz v0, :cond_2f

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/uiengine/d;->Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_19

    return-object v0

    :catchall_19
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSNativeView"

    const-string v2, "get anchor view err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2f
    const/4 v0, 0x0

    return-object v0
.end method

.method public getNativeAd()Lcom/huawei/openalliance/ad/inter/data/m;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    return-object v0
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public gotoWhyThisAdPage()V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/d;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    return-void

    :cond_e
    const-string v0, "PPSNativeView"

    const-string v1, "skipWhyThisAdPage nativaAd is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public hideAdvertiserInfoDialog()V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->hideFeedback(Landroid/content/Context;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->D()V

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_11

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/d;)V

    :cond_11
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
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSNativeView"

    const-string v1, "onDetechedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->L()V

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code:Lcom/huawei/hms/ads/ha;

    if-eqz v0, :cond_18

    invoke-interface {v0}, Lcom/huawei/hms/ads/ha;->I()V

    :cond_18
    return-void
.end method

.method public onViewUpdate()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSNativeView"

    const-string v1, "manual updateView"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->onGlobalLayout()V

    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C:Lcom/huawei/hms/ads/fu;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->a()V

    :cond_a
    return-void
.end method

.method public pause()V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    :try_start_0
    invoke-static {}, Lcom/huawei/hms/ads/g;->V()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->x:Landroid/view/View;

    if-eqz v1, :cond_15

    if-eqz v0, :cond_15

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/uiengine/d;->Code(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Landroid/os/Bundle;)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return-void

    :catchall_13
    move-exception v0

    goto :goto_16

    :cond_15
    return-void

    :goto_16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSNativeView"

    const-string v2, "pauseVideo err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public resume()V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    :try_start_0
    invoke-static {}, Lcom/huawei/hms/ads/g;->V()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->x:Landroid/view/View;

    if-eqz v1, :cond_15

    if-eqz v0, :cond_15

    invoke-static {v1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/uiengine/d;->V(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Landroid/os/Bundle;)V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return-void

    :catchall_13
    move-exception v0

    goto :goto_16

    :cond_15
    return-void

    :goto_16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSNativeView"

    const-string v2, "resumeVideo err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public setAdContainerSizeMatched(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/ir;->V(Ljava/lang/String;)V

    return-void
.end method

.method public setAdFeedbackListener(Lcom/huawei/hms/ads/AdFeedbackListener;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->u:Lcom/huawei/hms/ads/AdFeedbackListener;

    return-void
.end method

.method public setChoiceViewPosition(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setChoiceViewPosition option = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSNativeView"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_1a

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->L:I

    return-void

    :cond_1a
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(I)V

    return-void
.end method

.method public setDislikeAdListener(Lcom/huawei/hms/ads/nativead/DislikeAdListener;)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->b:Z

    if-eqz v0, :cond_c

    const-string p1, "PPSNativeView"

    const-string v0, "china rom should not call setChoiceViewPosition method"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->o:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    return-void
.end method

.method public setIsCustomDislikeThisAdEnabled(Z)V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->b:Z

    const-string v1, "PPSNativeView"

    if-eqz v0, :cond_18

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "china rom should not call this method and isCustomDislikeThisAdEnabled = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_18
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->n:Z

    if-nez p1, :cond_31

    const-string p1, "like default feedback!"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D:Lcom/huawei/hms/ads/ChoicesView;

    if-eqz p1, :cond_2d

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ChoicesView;->V()V

    const-string p1, "setCustomLikeBackgroundResource"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Z()V

    return-void

    :cond_31
    const-string p1, "dont like default feedback!"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setMaterialClickInfo(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    return-void
.end method

.method public setOnNativeAdClickListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->c:Lcom/huawei/openalliance/ad/views/PPSNativeView$b;

    return-void
.end method

.method public setOnNativeAdImpressionListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->f:Lcom/huawei/openalliance/ad/views/PPSNativeView$c;

    return-void
.end method

.method public setOnNativeAdStatusChangedListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->d:Lcom/huawei/openalliance/ad/views/PPSNativeView$d;

    return-void
.end method

.method public setOnNativeAdStatusTrackingListener(Lcom/huawei/openalliance/ad/views/PPSNativeView$e;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->e:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B:Lcom/huawei/hms/ads/ir;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/ir;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView$e;)V

    return-void
.end method

.method public showAdvertiserInfoDialog(Landroid/view/View;Z)V
    .registers 6
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    const-string v0, "PPSNativeView"

    if-nez p1, :cond_9

    const-string v1, "anchorView is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :try_start_9
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v1, :cond_15

    const-string p1, "adInfo is null"

    :goto_f
    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_13
    move-exception p1

    goto :goto_2e

    :cond_15
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_26

    const-string p1, "advertiser Info is null"

    goto :goto_f

    :cond_26
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1, v1, p2}, Lcom/huawei/openalliance/ad/activity/ComplianceActivity;->Code(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V
    :try_end_2d
    .catchall {:try_start_9 .. :try_end_2d} :catchall_13

    return-void

    :goto_2e
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    const-string p1, "showAdvertiserInfoDialog has exception %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public showFeedback(Landroid/view/View;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/AllApi;
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/feedback/a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/feedback/a;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/feedback/a;->Code(Landroid/view/View;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->u:Lcom/huawei/hms/ads/AdFeedbackListener;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/feedback/a;->V(Lcom/huawei/hms/ads/AdFeedbackListener;)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/PPSNativeView$a;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$a;-><init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/feedback/a;->Code(Lcom/huawei/hms/ads/AdFeedbackListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-static {p1}, Lcom/huawei/hms/ads/dh;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/activity/FeedbackActivity;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/feedback/a;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass1 (com.huawei.openalliance.ad.views.PPSNativeView$1)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code()Z

    move-result v0

    if-nez v0, :cond_5c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    if-eqz v0, :cond_5c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    if-nez v0, :cond_24

    const-string p1, "PPSNativeView"

    const-string v0, "adInfo is null"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/d;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    return-void

    :cond_48
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$1;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/activity/ComplianceActivity;->Code(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    :cond_5c
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass2 (com.huawei.openalliance.ad.views.PPSNativeView$2)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Z

    move-result v0

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_25

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$2;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/activity/ComplianceActivity;->Code(Landroid/content/Context;Landroid/view/View;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Z)V

    :cond_25
    :goto_25
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass3 (com.huawei.openalliance.ad.views.PPSNativeView$3)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/whythisad/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->I(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    sget-object v1, Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;->Z:Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;Lcom/huawei/hms/ads/whythisad/CusWhyThisAdView$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Ljava/util/List;)V

    return-void
.end method

.method public I()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    if-nez v0, :cond_11

    const-string v0, "PPSNativeView"

    const-string v1, "getKeyWords nativaAd is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->l()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$3;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/d;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z

    return-void

    :cond_18
    const-string v0, "PPSNativeView"

    const-string v1, "processWhyThisAdEvent nativaAd is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass4 (com.huawei.openalliance.ad.views.PPSNativeView$4)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    if-eqz v0, :cond_25

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$4;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Z(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/hms/ads/fu;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fu;->I()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v1, v0, v2, v3, v4}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    :cond_25
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass5 (com.huawei.openalliance.ad.views.PPSNativeView$5)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/kn;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/hms/ads/ir;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0, v0}, Lcom/huawei/hms/ads/ir;->Code(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/Integer;)Z

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    move-result-object p1

    if-eqz p1, :cond_1a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$e;->V()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$5;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->C(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$e;->I()V

    :cond_1a
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass6 (com.huawei.openalliance.ad.views.PPSNativeView$6)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/views/PPSNativeView$d;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$6;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->S(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/openalliance/ad/views/PPSNativeView$d;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView$d;->Code()V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass7 (com.huawei.openalliance.ad.views.PPSNativeView$7)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$7;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    const/4 v1, 0x7

    invoke-virtual {v0, p1, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Landroid/view/View;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass8 (com.huawei.openalliance.ad.views.PPSNativeView$8)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$8;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.AnonymousClass9 (com.huawei.openalliance.ad.views.PPSNativeView$9)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$9;->Code:Lcom/huawei/openalliance/ad/views/PPSNativeView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->F(Lcom/huawei/openalliance/ad/views/PPSNativeView;)Lcom/huawei/hms/ads/js;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/js;->cancel()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.a (com.huawei.openalliance.ad.views.PPSNativeView$a)
.class Lcom/huawei/openalliance/ad/views/PPSNativeView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/AdFeedbackListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/PPSNativeView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$a;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onAdDisliked()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PPSNativeView$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/PPSNativeView;

    if-eqz v0, :cond_d

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->D(Lcom/huawei/openalliance/ad/views/PPSNativeView;)V

    :cond_d
    return-void
.end method

.method public onAdFeedbackShowFailed()V
    .registers 1

    return-void
.end method

.method public onAdLiked()V
    .registers 1

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.b (com.huawei.openalliance.ad.views.PPSNativeView$b)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSNativeView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract Code(Landroid/view/View;)V
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.c (com.huawei.openalliance.ad.views.PPSNativeView$c)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSNativeView$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract Code()V
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.d (com.huawei.openalliance.ad.views.PPSNativeView$d)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSNativeView$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract Code()V
.end method

###### Class com.huawei.openalliance.ad.views.PPSNativeView.e (com.huawei.openalliance.ad.views.PPSNativeView$e)
.class public interface abstract Lcom/huawei/openalliance/ad/views/PPSNativeView$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract B()V
.end method

.method public abstract I()V
.end method

.method public abstract V()V
.end method

.method public abstract Z()V
.end method
