###### Class com.huawei.hms.ads.fx (com.huawei.hms.ads.fx)
.class public abstract Lcom/huawei/hms/ads/fx;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.implements Landroid/view/ViewTreeObserver$OnScrollChangedListener;


# static fields
.field private static final Code:Ljava/lang/String; = "ViewMonitor"

.field private static final V:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/huawei/hms/ads/fx;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private B:Z

.field private C:J

.field private D:Z

.field private F:Landroid/graphics/Rect;

.field private I:Ljava/lang/String;

.field private L:Landroid/content/BroadcastReceiver;

.field private S:I

.field private Z:Landroid/view/View;

.field private a:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/fx;->V:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ViewMonitor"

    iput-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/fx;->F:Landroid/graphics/Rect;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fx;->D:Z

    new-instance v0, Lcom/huawei/hms/ads/fx$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/fx$1;-><init>(Lcom/huawei/hms/ads/fx;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/fx;->L:Landroid/content/BroadcastReceiver;

    iput-object p1, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->V()V

    return-void
.end method

.method private B()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "unregisterObservers"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    if-nez v0, :cond_c

    return-void

    :cond_c
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    :cond_1c
    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->a:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->a:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/BroadcastReceiver;)V

    iput-object v1, p0, Lcom/huawei/hms/ads/fx;->a:Landroid/content/BroadcastReceiver;

    :cond_37
    sget-object v0, Lcom/huawei/hms/ads/fx;->V:Ljava/util/Map;

    iget-object v1, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private C()V
    .registers 6

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fx;->D:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->F:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    mul-int v3, v3, v2

    if-eqz v0, :cond_49

    if-lez v3, :cond_49

    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->F:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget-object v4, p0, Lcom/huawei/hms/ads/fx;->F:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    mul-int v4, v4, v2

    mul-int/lit8 v4, v4, 0x64

    div-int/2addr v4, v3

    iget v2, p0, Lcom/huawei/hms/ads/fx;->S:I

    if-le v4, v2, :cond_43

    iput v4, p0, Lcom/huawei/hms/ads/fx;->S:I

    :cond_43
    invoke-virtual {p0, v4}, Lcom/huawei/hms/ads/fx;->Code(I)V

    if-gtz v4, :cond_49

    goto :goto_4a

    :cond_49
    move v1, v0

    :goto_4a
    if-eqz v1, :cond_50

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fx;->b()V

    return-void

    :cond_50
    invoke-virtual {p0}, Lcom/huawei/hms/ads/fx;->c()V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fx;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    return-object p0
.end method

.method private I()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "registerObservers"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    if-nez v0, :cond_c

    return-void

    :cond_c
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/fx;->V:Ljava/util/Map;

    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/hms/ads/fx;

    if-eqz v2, :cond_28

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_28

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->removeOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    :cond_28
    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-interface {v1, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnScrollChangedListener(Landroid/view/ViewTreeObserver$OnScrollChangedListener;)V

    :cond_39
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/fx;->L:Landroid/content/BroadcastReceiver;

    iput-object v1, p0, Lcom/huawei/hms/ads/fx;->a:Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/HiAd;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->a:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/inter/HiAd;->Code(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fx;->D:Z

    return-void
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/fx;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->C()V

    return-void
.end method

.method private V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ViewMonitor"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    :cond_14
    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/fx;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->Z()V

    return-void
.end method

.method private Z()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Landroid/content/Context;)Z

    move-result v1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_16

    if-nez v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    iput-boolean v0, p0, Lcom/huawei/hms/ads/fx;->D:Z

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/huawei/hms/ads/fx;->D:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v2

    const-string v1, "checkScreenState screen available: %s "

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_30
    return-void
.end method


# virtual methods
.method public Code()V
    .registers 1

    return-void
.end method

.method public Code(I)V
    .registers 2

    return-void
.end method

.method public Code(JI)V
    .registers 4

    return-void
.end method

.method public D()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "onViewAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->I()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->C()V

    return-void
.end method

.method public L()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "onViewDetachedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->B()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fx;->c()V

    return-void
.end method

.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "onViewVisibilityChanged"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->C()V

    return-void
.end method

.method public b()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fx;->B:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "onViewShown"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fx;->B:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/fx;->C:J

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fx;->Code()V

    return-void
.end method

.method public c()V
    .registers 8

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fx;->B:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "onViewHidden"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fx;->B:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/huawei/hms/ads/fx;->C:J

    sub-long/2addr v1, v3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v3

    if-eqz v3, :cond_35

    iget-object v3, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    iget v4, p0, Lcom/huawei/hms/ads/fx;->S:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v0

    const/4 v4, 0x1

    aput-object v5, v6, v4

    const-string v4, "max physical visible area percentage: %d duration: %d"

    invoke-static {v3, v4, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_35
    iget v3, p0, Lcom/huawei/hms/ads/fx;->S:I

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/hms/ads/fx;->Code(JI)V

    iput v0, p0, Lcom/huawei/hms/ads/fx;->S:I

    return-void
.end method

.method public d()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fx;->B:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public e()I
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fx;->D:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->F:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/view/View;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 v0, 0x1

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    iget-object v2, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/huawei/hms/ads/fx;->Z:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    mul-int v3, v3, v2

    if-eqz v0, :cond_3d

    if-lez v3, :cond_3d

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->F:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fx;->F:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int v1, v1, v0

    mul-int/lit8 v1, v1, 0x64

    div-int/2addr v1, v3

    :cond_3d
    return v1
.end method

.method public onGlobalLayout()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "onGlobalLayout"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->C()V

    return-void
.end method

.method public onScrollChanged()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/fx;->I:Ljava/lang/String;

    const-string v1, "onScrollChanged"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-direct {p0}, Lcom/huawei/hms/ads/fx;->C()V

    return-void
.end method

###### Class com.huawei.hms.ads.fx.AnonymousClass1 (com.huawei.hms.ads.fx$1)
.class Lcom/huawei/hms/ads/fx$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fx;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fx;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fx$1;->Code:Lcom/huawei/hms/ads/fx;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-nez p2, :cond_3

    goto :goto_31

    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/hms/ads/fx$1;->Code:Lcom/huawei/hms/ads/fx;

    invoke-static {p2}, Lcom/huawei/hms/ads/fx;->Code(Lcom/huawei/hms/ads/fx;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "receive screen state: %s"

    invoke-static {p2, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string p2, "android.intent.action.SCREEN_ON"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_32

    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_32

    const-string p2, "android.intent.action.USER_PRESENT"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_32

    :cond_31
    :goto_31
    return-void

    :cond_32
    :goto_32
    iget-object p1, p0, Lcom/huawei/hms/ads/fx$1;->Code:Lcom/huawei/hms/ads/fx;

    invoke-static {p1}, Lcom/huawei/hms/ads/fx;->V(Lcom/huawei/hms/ads/fx;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fx$1;->Code:Lcom/huawei/hms/ads/fx;

    invoke-static {p1}, Lcom/huawei/hms/ads/fx;->I(Lcom/huawei/hms/ads/fx;)V

    return-void
.end method
