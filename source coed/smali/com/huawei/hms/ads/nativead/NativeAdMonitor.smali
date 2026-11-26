###### Class com.huawei.hms.ads.nativead.NativeAdMonitor (com.huawei.hms.ads.nativead.NativeAdMonitor)
.class public final Lcom/huawei/hms/ads/nativead/NativeAdMonitor;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Lcom/huawei/hms/ads/ft;


# static fields
.field private static final Code:Ljava/lang/String; = "NativeAdMonitor"

.field private static V:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/View;",
            "Lcom/huawei/hms/ads/nativead/NativeAdMonitor;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private B:Landroid/view/View;

.field private C:Lcom/huawei/hms/ads/by;

.field private D:Lcom/huawei/hms/ads/ju;

.field private F:Lcom/huawei/hms/ads/jt;

.field private I:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private L:Lcom/huawei/openalliance/ad/inter/data/m;

.field private S:Lcom/huawei/hms/ads/fu;

.field private Z:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private a:Z

.field private b:Z

.field private final c:Ljava/lang/String;

.field private final d:Ljava/lang/String;

.field private e:Z

.field private f:Lcom/huawei/openalliance/ad/views/PPSNativeView$b;

.field private g:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

.field private h:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

.field private i:Landroid/view/View$OnClickListener;

.field private j:Landroid/view/View$OnClickListener;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->V:Ljava/util/WeakHashMap;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Ljava/util/Map;Ljava/util/Map;)V
    .registers 7
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Z:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->b:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "imp_event_monitor_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "visibility_and_imparea_check_monitor_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->d:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->e:Z

    new-instance v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->i:Landroid/view/View$OnClickListener;

    new-instance v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$3;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$3;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->j:Landroid/view/View$OnClickListener;

    instance-of v0, p1, Lcom/huawei/hms/ads/nativead/NativeView;

    if-eqz v0, :cond_5b

    sget-object p1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string p2, "containerView can\'t be an instance of NativeView class or NativeView subclass"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5b
    if-nez p1, :cond_65

    sget-object p1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string p2, "containerView can\'t be null"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_65
    sget-object v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->V:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_a8

    sget-object v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->V:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p1, p0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    new-instance v0, Lcom/huawei/hms/ads/bz;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    invoke-direct {v0, v1, v2}, Lcom/huawei/hms/ads/bz;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    new-instance v0, Lcom/huawei/hms/ads/fu;

    invoke-direct {v0, p1, p0}, Lcom/huawei/hms/ads/fu;-><init>(Landroid/view/View;Lcom/huawei/hms/ads/ft;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    if-eqz p2, :cond_9a

    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I:Ljava/util/List;

    :cond_9a
    if-eqz p3, :cond_a7

    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Z:Ljava/util/List;

    :cond_a7
    return-void

    :cond_a8
    sget-object p1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string p2, "containerView has been existed in other NativeAdMonitor object."

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/openalliance/ad/views/PPSNativeView$b;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->f:Lcom/huawei/openalliance/ad/views/PPSNativeView$b;

    return-object p0
.end method

.method public static synthetic B()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic C(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/hms/ads/by;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    return-object p0
.end method

.method private C()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    if-eqz v1, :cond_19

    if-eqz v0, :cond_19

    new-instance v1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$1;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$1;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->d:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v3

    const-wide/16 v5, 0x2

    div-long/2addr v3, v5

    invoke-static {v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_19
    return-void
.end method

.method private Code(Landroid/view/View;)Lcom/huawei/hms/ads/nativead/MediaView;
    .registers 6

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_c

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :cond_c
    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result p1

    if-lez p1, :cond_37

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    instance-of v1, p1, Lcom/huawei/hms/ads/nativead/MediaView;

    if-eqz v1, :cond_1f

    check-cast p1, Lcom/huawei/hms/ads/nativead/MediaView;

    return-object p1

    :cond_1f
    instance-of v1, p1, Landroid/view/ViewGroup;

    if-eqz v1, :cond_c

    const/4 v1, 0x0

    :goto_24
    move-object v2, p1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_c

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->offer(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    :cond_37
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/openalliance/ad/inter/data/m;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    return-object p0
.end method

.method private Code(Lcom/huawei/hms/ads/nativead/NativeAd;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    if-eqz v0, :cond_91

    sget-object v1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->V:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_e

    goto/16 :goto_91

    :cond_e
    instance-of v0, p1, Lcom/huawei/hms/ads/bw;

    if-eqz v0, :cond_8a

    move-object v0, p1

    check-cast v0, Lcom/huawei/hms/ads/bw;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    instance-of v1, v0, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v1, :cond_8a

    move-object v1, v0

    check-cast v1, Lcom/huawei/openalliance/ad/inter/data/m;

    iput-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v3

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->t()I

    move-result v1

    invoke-virtual {v2, v3, v4, v1}, Lcom/huawei/hms/ads/fu;->V(JI)V

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-interface {v1, v2}, Lcom/huawei/hms/ads/by;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->i:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Landroid/view/View;)Lcom/huawei/hms/ads/nativead/MediaView;

    move-result-object v1

    if-eqz v1, :cond_80

    invoke-virtual {v1}, Lcom/huawei/hms/ads/nativead/MediaView;->getMediaViewAdapter()Lcom/huawei/hms/ads/nativead/b;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/huawei/hms/ads/nativead/b;->Code(Lcom/huawei/hms/ads/nativead/NativeAd;)V

    invoke-virtual {p1}, Lcom/huawei/hms/ads/nativead/NativeAd;->getVideoOperator()Lcom/huawei/hms/ads/VideoOperator;

    move-result-object p1

    instance-of v3, p1, Lcom/huawei/hms/ads/nativead/c;

    if-eqz v3, :cond_5b

    check-cast p1, Lcom/huawei/hms/ads/nativead/c;

    invoke-virtual {p1, v1}, Lcom/huawei/hms/ads/nativead/c;->Code(Lcom/huawei/hms/ads/nativead/MediaView;)V

    :cond_5b
    invoke-virtual {v2}, Lcom/huawei/hms/ads/nativead/b;->B()Landroid/view/View;

    move-result-object p1

    instance-of v1, p1, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    if-eqz v1, :cond_70

    move-object v1, p1

    check-cast v1, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    iput-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->F:Lcom/huawei/hms/ads/jt;

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->j:Landroid/view/View$OnClickListener;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->setCoverClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->F:Lcom/huawei/hms/ads/jt;

    nop

    :cond_70
    instance-of v1, p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    if-eqz v1, :cond_80

    check-cast p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->D:Lcom/huawei/hms/ads/ju;

    nop

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->D:Lcom/huawei/hms/ads/ju;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/ju;->setDisplayView(Landroid/view/View;)V

    :cond_80
    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->V(Ljava/util/List;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Z:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I(Ljava/util/List;)V

    :cond_8a
    invoke-direct {p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C()V

    return-void

    :cond_91
    :goto_91
    sget-object p1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string v0, "container view is null, please add a container view first."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void
.end method

.method private Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_5

    goto :goto_42

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->b_()Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    move-result-object v0

    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/utils/c;->Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/m;->aa()Z

    move-result v1

    if-eqz v1, :cond_20

    if-eqz v0, :cond_42

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->U()Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_42

    :cond_20
    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/huawei/hms/ads/by;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    const/4 p1, 0x1

    if-eqz v0, :cond_2d

    iget-object p2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/inter/data/c;->Z(Z)V

    :cond_2d
    iget-object p2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/m;->aa()Z

    move-result p2

    if-eqz p2, :cond_36

    goto :goto_42

    :cond_36
    iget-object p2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->g:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    if-eqz p1, :cond_42

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$e;->B()V

    :cond_42
    :goto_42
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->a:Z

    return p1
.end method

.method private D()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Z:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_22

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_f

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V

    goto :goto_f

    :cond_22
    :goto_22
    return-void
.end method

.method private F()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_22

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_f

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_f

    :cond_22
    :goto_22
    return-void
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/hms/ads/fu;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    return-object p0
.end method

.method private I(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_3a

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_3a

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/huawei/hms/ads/nativead/MediaView;

    const/4 v2, 0x0

    if-eqz v1, :cond_33

    check-cast v0, Lcom/huawei/hms/ads/nativead/MediaView;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/MediaView;->getVideoView()Lcom/huawei/openalliance/ad/views/NativeVideoView;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->j:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->setCoverClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->getPreviewImageView()Landroid/widget/ImageView;

    move-result-object v0

    :goto_2f
    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_33
    if-eqz v0, :cond_d

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    goto :goto_2f

    :cond_3a
    :goto_3a
    return-void
.end method

.method private S()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code()Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    if-nez v0, :cond_b

    goto :goto_1b

    :cond_b
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ab()Z

    move-result v0

    if-nez v0, :cond_1b

    sget-object v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string v1, " maybe report show start."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I()V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    return-object p0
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

    if-eqz p1, :cond_37

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_37

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/huawei/hms/ads/nativead/MediaView;

    if-eqz v1, :cond_34

    check-cast v0, Lcom/huawei/hms/ads/nativead/MediaView;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/MediaView;->getVideoView()Lcom/huawei/openalliance/ad/views/NativeVideoView;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->i:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->setCoverClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->getPreviewImageView()Landroid/widget/ImageView;

    move-result-object v0

    :goto_2e
    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->i:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_34
    if-eqz v0, :cond_d

    goto :goto_2e

    :cond_37
    :goto_37
    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->e:Z

    return p1
.end method

.method public static synthetic Z(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->a:Z

    return p0
.end method


# virtual methods
.method public Code(JI)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/ads/fu;->Code(J)Z

    move-result v0

    if-eqz v0, :cond_21

    iget-boolean v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->b:Z

    if-nez v0, :cond_21

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->b:Z

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    :cond_21
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/nativead/DislikeAdListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->h:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/PPSNativeView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->f:Lcom/huawei/openalliance/ad/views/PPSNativeView$b;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/views/PPSNativeView$e;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->g:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/by;->Code(Lcom/huawei/openalliance/ad/views/PPSNativeView$e;)V

    return-void
.end method

.method public Code(Ljava/lang/Integer;Z)V
    .registers 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fu;->Z()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/fu;->I()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1, p2}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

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

    sget-object v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string v1, "onClose keyWords"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/by;->Code(Ljava/util/List;)V

    const/4 p1, 0x3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Ljava/lang/Integer;Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->F:Lcom/huawei/hms/ads/jt;

    if-eqz p1, :cond_1c

    invoke-interface {p1}, Lcom/huawei/hms/ads/jt;->S()V

    :cond_1c
    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->h:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    if-eqz p1, :cond_21

    nop

    :cond_21
    invoke-virtual {p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->unregister()V

    return-void
.end method

.method public Code()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->d()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public I()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->b:Z

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v2, :cond_49

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/inter/data/m;->B(Z)V

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/inter/data/c;->Z(Z)V

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/inter/data/m;->C(Z)V

    iget-boolean v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->e:Z

    if-eqz v2, :cond_2a

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->g:Lcom/huawei/openalliance/ad/views/PPSNativeView$e;

    if-eqz v2, :cond_2a

    iput-boolean v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->e:Z

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/views/PPSNativeView$e;->Z()V

    :cond_2a
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->Y()Z

    move-result v0

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/inter/data/m;->V(Z)V

    :cond_37
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/by;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->F:Lcom/huawei/hms/ads/jt;

    if-eqz v0, :cond_43

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/jt;->Code(Ljava/lang/String;)V

    :cond_43
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    invoke-interface {v0}, Lcom/huawei/hms/ads/by;->Code()V

    return-void

    :cond_49
    sget-object v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string v1, "nativeAd is null, please register first"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public V(JI)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_d

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/m;->C(Z)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/by;->Code(JI)V

    return-void
.end method

.method public Z()V
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string v1, "onClose"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Ljava/util/List;)V

    return-void
.end method

.method public a_()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_12

    new-instance v1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$4;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$4;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->c:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_12
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->D()V

    :cond_7
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    sget-object p1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string v0, "onDetachedFromWindow"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->L()V

    :cond_e
    return-void
.end method

.method public setNativeAd(Lcom/huawei/hms/ads/nativead/NativeAd;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->d:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    if-nez p1, :cond_14

    sget-object p1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code:Ljava/lang/String;

    const-string v0, "nativeAd is null, can\'t set the nativeAd now."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    instance-of v0, p1, Lcom/huawei/hms/ads/bw;

    if-eqz v0, :cond_1e

    move-object v0, p1

    check-cast v0, Lcom/huawei/hms/ads/bw;

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/bw;->Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V

    :cond_1e
    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/hms/ads/nativead/NativeAd;)V

    return-void
.end method

.method public unregister()V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->d:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->c:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/m;->C(Z)V

    :cond_12
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1a
    iput-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->L:Lcom/huawei/openalliance/ad/inter/data/m;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->S:Lcom/huawei/hms/ads/fu;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fu;->V()V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C:Lcom/huawei/hms/ads/by;

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/by;->Code(Lcom/huawei/openalliance/ad/inter/data/m;)V

    iput-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->h:Lcom/huawei/hms/ads/nativead/DislikeAdListener;

    invoke-direct {p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->F()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->D()V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->F:Lcom/huawei/hms/ads/jt;

    if-eqz v0, :cond_33

    nop

    :cond_33
    iput-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->F:Lcom/huawei/hms/ads/jt;

    return-void
.end method

###### Class com.huawei.hms.ads.nativead.NativeAdMonitor.AnonymousClass1 (com.huawei.hms.ads.nativead.NativeAdMonitor$1)
.class Lcom/huawei/hms/ads/nativead/NativeAdMonitor$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->V(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_19

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/hms/ads/fu;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->a()V

    :cond_19
    return-void
.end method

###### Class com.huawei.hms.ads.nativead.NativeAdMonitor.AnonymousClass2 (com.huawei.hms.ads.nativead.NativeAdMonitor$2)
.class Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Z(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;Z)Z

    invoke-static {}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onClick"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->V(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;Z)Z

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/openalliance/ad/views/PPSNativeView$b;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->B(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/openalliance/ad/views/PPSNativeView$b;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView$b;->Code(Landroid/view/View;)V

    :cond_2f
    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {p1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->C(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/hms/ads/by;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/hms/ads/by;->V()Z

    iget-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0, v1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Ljava/lang/Integer;Z)V

    new-instance p1, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2$1;

    invoke-direct {p1, p0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2$1;-><init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;)V

    const-wide/16 v0, 0x1f4

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method

###### Class com.huawei.hms.ads.nativead.NativeAdMonitor.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.nativead.NativeAdMonitor$2$1)
.class Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2$1;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$2;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;Z)Z

    return-void
.end method

###### Class com.huawei.hms.ads.nativead.NativeAdMonitor.AnonymousClass3 (com.huawei.hms.ads.nativead.NativeAdMonitor$3)
.class Lcom/huawei/hms/ads/nativead/NativeAdMonitor$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$3;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.hms.ads.nativead.NativeAdMonitor.AnonymousClass4 (com.huawei.hms.ads.nativead.NativeAdMonitor$4)
.class Lcom/huawei/hms/ads/nativead/NativeAdMonitor$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$4;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$4;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v0}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/openalliance/ad/inter/data/m;

    move-result-object v0

    if-eqz v0, :cond_25

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$4;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/c;->s()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/nativead/NativeAdMonitor$4;->Code:Lcom/huawei/hms/ads/nativead/NativeAdMonitor;

    invoke-static {v2}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->I(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;)Lcom/huawei/hms/ads/fu;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/ads/fu;->I()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v1, v0, v2, v3, v4}, Lcom/huawei/hms/ads/nativead/NativeAdMonitor;->Code(Lcom/huawei/hms/ads/nativead/NativeAdMonitor;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    :cond_25
    return-void
.end method
