###### Class com.huawei.openalliance.ad.ppskit.views.PPSWebView (com.huawei.openalliance.ad.ppskit.views.PPSWebView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yq;


# static fields
.field private static final D:I = 0x3e9

.field private static final E:I = 0x64

.field private static final H:F = 0.75f

.field public static final a:I = 0x3e9

.field public static final b:I = 0x2

.field private static final g:Ljava/lang/String; = "PPSWebView"


# instance fields
.field private A:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

.field private B:Landroid/widget/RelativeLayout;

.field private C:Lcom/huawei/openalliance/ad/ppskit/yc;

.field private F:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$b;

.field private G:Z

.field private I:Landroid/os/Handler;

.field private J:Landroid/view/View$OnKeyListener;

.field private K:Landroid/view/View$OnTouchListener;

.field protected c:Lcom/huawei/openalliance/ad/ppskit/sv;

.field protected d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field public e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

.field public f:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

.field private h:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;

.field private i:Landroid/webkit/WebView;

.field private j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

.field private k:Landroid/view/View;

.field private l:Landroid/app/ActionBar;

.field private m:Lcom/huawei/openalliance/ad/ppskit/views/k;

.field private n:Landroid/view/View;

.field private o:I

.field private p:Z

.field private q:Z

.field private r:Z

.field private s:I

.field private t:I

.field private u:I

.field private v:Ljava/lang/String;

.field private w:Z

.field private x:Lcom/huawei/openalliance/ad/ppskit/aj;

.field private y:Z

.field private z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->p:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->q:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->s:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->t:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->y:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->G:Z

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->I:Landroid/os/Handler;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->J:Landroid/view/View$OnKeyListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->K:Landroid/view/View$OnTouchListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/app/ActionBar;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;ZZ)V
    .registers 11

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->p:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->q:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->s:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->t:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->y:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->G:Z

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    invoke-direct {v1, v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->I:Landroid/os/Handler;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->J:Landroid/view/View$OnKeyListener;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->K:Landroid/view/View$OnTouchListener;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b(Landroid/content/Context;)V

    iput-boolean p6, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->w:Z

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->l:Landroid/app/ActionBar;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-direct {p2, p1, p3, p0}, Lcom/huawei/openalliance/ad/ppskit/sl;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/yq;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-direct {p0, p1, p5, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Landroid/content/Context;ZZ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->p:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->q:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->s:I

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->t:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->y:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->G:Z

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    invoke-direct {p2, v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->I:Landroid/os/Handler;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->J:Landroid/view/View$OnKeyListener;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->K:Landroid/view/View$OnTouchListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->p:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->q:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->s:I

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->t:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->y:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->G:Z

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    invoke-direct {p2, p3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->I:Landroid/os/Handler;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->J:Landroid/view/View$OnKeyListener;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->K:Landroid/view/View$OnTouchListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->p:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->q:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->s:I

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->t:I

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->y:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->G:Z

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p3

    new-instance p4, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;

    invoke-direct {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    invoke-direct {p2, p3, p4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->I:Landroid/os/Handler;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->J:Landroid/view/View$OnKeyListener;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->K:Landroid/view/View$OnTouchListener;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->s:I

    return p1
.end method

.method private a()V
    .registers 4

    const v0, 0x7f0a09cb

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0801c9

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c()Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_23
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-direct {v1, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/sl;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/yq;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->u:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b(Landroid/content/Context;)V

    const/4 v1, 0x0

    :try_start_18
    invoke-direct {p0, p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Landroid/content/Context;ZZ)V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    return-void

    :catchall_1c
    const-string p1, "PPSWebView"

    const-string v0, "init webview error"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;ZZ)V
    .registers 12

    const/4 v0, 0x1

    :try_start_1
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    goto :goto_11

    :catchall_9
    move-exception v1

    const-string v2, "PPSWebView"

    const-string v3, "fail to config cookie manager "

    invoke-static {v3, v2, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_11
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    new-instance v3, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p1, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v2, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c(Landroid/content/Context;)V

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    const/4 v5, 0x0

    const/16 v6, 0xa

    if-nez v4, :cond_a1

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->l:Landroid/app/ActionBar;

    if-nez v4, :cond_a1

    new-instance v4, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v4, v2, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    invoke-direct {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;-><init>(Landroid/content/Context;Z)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    const/16 p2, 0x3e9

    invoke-virtual {v2, p2}, Landroid/view/View;->setId(I)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    const/4 v2, 0x3

    invoke-virtual {v1, v2, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->w:Z

    if-nez p2, :cond_58

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    invoke-virtual {p0, p2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_58
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;

    invoke-virtual {p2, v4}, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->setCallBack(Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz p2, :cond_66

    invoke-virtual {p0, p2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_66
    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    if-eqz p2, :cond_8b

    new-instance p2, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    sget v1, Lga/c;->Widget_Emui_HwProgressBar_Horizontal:I

    invoke-direct {p2, p1, v5, v1}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    move-object v1, p2

    check-cast v1, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v4, Lga/b;->hwprogressbar_horizontal_emui:I

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    check-cast p2, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    invoke-virtual {p2, v0}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setFlickerEnable(Z)V

    goto :goto_92

    :cond_8b
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    :goto_92
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    invoke-virtual {v3, v2, p2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    :goto_9b
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    invoke-virtual {p0, p2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_dc

    :cond_a1
    invoke-virtual {v1, v6, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz p2, :cond_ab

    invoke-virtual {p0, p2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_ab
    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r:Z

    if-nez p2, :cond_dc

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    if-eqz p2, :cond_d4

    new-instance p2, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    sget v1, Lga/c;->Widget_Emui_HwProgressBar_Horizontal:I

    invoke-direct {p2, p1, v5, v1}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    move-object v1, p2

    check-cast v1, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lga/b;->hwprogressbar_horizontal_emui:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    check-cast p2, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    invoke-virtual {p2, v0}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setFlickerEnable(Z)V

    goto :goto_9b

    :cond_d4
    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    goto :goto_9b

    :cond_dc
    :goto_dc
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0d00cf

    const/4 v0, 0x0

    invoke-virtual {p1, p2, p0, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Landroid/view/View;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->m:Lcom/huawei/openalliance/ad/ppskit/views/k;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    invoke-virtual {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/view/View;Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->m:Lcom/huawei/openalliance/ad/ppskit/views/k;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Lcom/huawei/openalliance/ad/ppskit/sv;)V

    if-eqz p3, :cond_100

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h()V

    :cond_100
    return-void
.end method

.method private a(Landroid/view/View;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->n:Landroid/view/View;

    if-eqz v0, :cond_7

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_7
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->n:Landroid/view/View;

    if-eqz p1, :cond_29

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    if-eqz v0, :cond_1d

    const/4 v1, 0x3

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->n:Landroid/view/View;

    invoke-virtual {p0, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->n:Landroid/view/View;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_29
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a()V

    return-void
.end method

.method private a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->F:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$b;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$b;->a(Z)V

    :cond_7
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->p()Z

    move-result p0

    return p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->t:I

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/webkit/WebView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    return-object p0
.end method

.method private b(Landroid/content/Context;)V
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->x:Lcom/huawei/openalliance/ad/ppskit/aj;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->y:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->x:Lcom/huawei/openalliance/ad/ppskit/aj;

    const-string v2, "com.huawei.uikit.phone.hwprogressbar.widget.HwProgressBar"

    invoke-interface {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/aj;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1c

    const/4 p1, 0x1

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->y:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v0

    aput-object v2, v3, v1

    const-string p1, "PPSWebView"

    const-string v0, "isHmOS: %s, useHmProgressBar: %s"

    invoke-static {p1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)I
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o:I

    return v0
.end method

.method private c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->n:Landroid/view/View;

    if-eqz v0, :cond_c

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c
    return-void
.end method

.method private c(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz p1, :cond_37

    const v0, 0x7f0a0a1e

    invoke-virtual {p1, v0}, Landroid/view/View;->setId(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/k;-><init>(Lcom/huawei/openalliance/ad/ppskit/yq;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->m:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->J:Landroid/view/View$OnKeyListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->K:Landroid/view/View$OnTouchListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_37
    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->s:I

    return p0
.end method

.method private d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->n:Landroid/view/View;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz v0, :cond_11

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_11
    return-void
.end method

.method private d(Landroid/content/Context;)V
    .registers 5

    const-string v0, "PPSWebView"

    const-string v1, "createWebview android sdk: "

    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_30

    const/16 v2, 0x17

    if-le v1, v2, :cond_41

    :try_start_19
    invoke-virtual {p1}, Landroid/content/Context;->isDeviceProtectedStorage()Z

    move-result v1

    if-eqz v1, :cond_32

    const-string v1, "createCredentialProtectedStorageContext"

    const/4 v2, 0x0

    invoke-static {p1, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;-><init>(Landroid/content/Context;)V

    :goto_2d
    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    goto :goto_4e

    :catchall_30
    move-exception p1

    goto :goto_49

    :cond_32
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;-><init>(Landroid/content/Context;)V
    :try_end_37
    .catch Ljava/lang/IllegalArgumentException; {:try_start_19 .. :try_end_37} :catch_3e
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_37} :catch_38
    .catchall {:try_start_19 .. :try_end_37} :catchall_30

    goto :goto_2d

    :catch_38
    :try_start_38
    const-string p1, "createWebview Exception"

    :goto_3a
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4e

    :catch_3e
    const-string p1, "createWebview IllegalArgumentException"

    goto :goto_3a

    :cond_41
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;
    :try_end_48
    .catchall {:try_start_38 .. :try_end_48} :catchall_30

    goto :goto_4e

    :goto_49
    const-string v1, "fail to create webview, "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_4e
    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->t:I

    return p0
.end method

.method private e()V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d00ce

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, 0x7f0a015b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const v1, 0x7f0a09c0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    const v1, 0x7f0a09bf

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->A:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    const v1, 0x7f0a015c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->B:Landroid/widget/RelativeLayout;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getButtonRadius()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    if-eqz v1, :cond_67

    if-lez v0, :cond_67

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "PPSWebView"

    const-string v3, "got button radius: %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;->setRadius(I)V

    :cond_67
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->m(Landroid/content/Context;)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float v1, v1, v2

    float-to-int v1, v1

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setLayoutParamsInner(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    if-nez v0, :cond_95

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setPosition(I)V

    :cond_95
    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->u:I

    return p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d()V

    return-void
.end method

.method private getButtonRadius()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getRoundRadius()I

    move-result v0

    return v0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/view/View;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->z:Z

    return p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    return-object p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/app/ActionBar;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->l:Landroid/app/ActionBar;

    return-object p0
.end method

.method private o()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_1e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->w(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->C:Lcom/huawei/openalliance/ad/ppskit/yc;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->A:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->x(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->A:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->C:Lcom/huawei/openalliance/ad/ppskit/yc;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f:Lcom/huawei/openalliance/ad/ppskit/views/ScanningRelativeLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->A:Lcom/huawei/openalliance/ad/ppskit/views/ParticleRelativeLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_3a
    return-void
.end method

.method private p()Z
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->q()Z

    move-result v0

    return v0
.end method

.method private q()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->C:Lcom/huawei/openalliance/ad/ppskit/yc;

    if-nez v0, :cond_a

    goto :goto_1f

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-nez v0, :cond_f

    return v1

    :cond_f
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-eq v0, v2, :cond_1d

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v0, v2, :cond_1c

    goto :goto_1d

    :cond_1c
    return v1

    :cond_1d
    :goto_1d
    const/4 v0, 0x1

    return v0

    :cond_1f
    :goto_1f
    return v1
.end method

.method private r()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_2f

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->Y()Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;

    move-result-object v0

    if-eqz v0, :cond_22

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EncryptionField;->a(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_24

    :cond_22
    const-string v0, ""

    :goto_24
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_2f
    :goto_2f
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 4
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "JavascriptInterface"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p1, "PPSWebView"

    const-string v0, "load page url is empty."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Landroid/webkit/WebView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Ljava/lang/String;Landroid/webkit/WebView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->v:Ljava/lang/String;

    :cond_22
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 1

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->v:Ljava/lang/String;

    return-void
.end method

.method public f()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sv;->b(J)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->p:Z

    if-nez v0, :cond_15

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->p:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/sv;->a()V

    :cond_15
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->I:Landroid/os/Handler;

    if-eqz v0, :cond_26

    const/16 v1, 0x3e9

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_26
    return-void
.end method

.method public g()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->o:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(I)V

    return-void
.end method

.method public getAppDownloadButton()Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    return-object v0
.end method

.method public getCurrentPageUrl()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->v:Ljava/lang/String;

    return-object v0
.end method

.method public getCustomEmuiActionBar()Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    return-object v0
.end method

.method public getSettings()Landroid/webkit/WebSettings;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public getWebDetailPresenter()Lcom/huawei/openalliance/ad/ppskit/sv;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    return-object v0
.end method

.method public getWebHasShownTime()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/sv;->i()J

    move-result-wide v0

    return-wide v0
.end method

.method public getWebView()Landroid/webkit/WebView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    return-object v0
.end method

.method public h()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Landroid/webkit/WebView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Ljava/lang/String;Landroid/webkit/WebView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->v:Ljava/lang/String;

    :cond_20
    return-void
.end method

.method public i()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->n:Landroid/view/View;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz v0, :cond_10

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    if-eqz v0, :cond_19

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_19
    return-void
.end method

.method public j()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz v0, :cond_9

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k:Landroid/view/View;

    if-eqz v0, :cond_12

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_12
    return-void
.end method

.method public k()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    :cond_7
    return-void
.end method

.method public l()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->y:Z

    if-eqz v1, :cond_16

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/j;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/j;-><init>(Landroid/content/Context;)V

    :goto_12
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/ppskit/views/a;)V

    goto :goto_20

    :cond_16
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/i;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/i;-><init>(Landroid/content/Context;)V

    goto :goto_12

    :goto_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-void
.end method

.method public m()V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->l()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->C:Lcom/huawei/openalliance/ad/ppskit/yc;

    if-nez v0, :cond_8

    return-void

    :cond_8
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/yc;->setAutoRepeat(Z)V

    const-string v0, "start animation."

    const-string v2, "PPSWebView"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->C:Lcom/huawei/openalliance/ad/ppskit/yc;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->B:Landroid/widget/RelativeLayout;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/yc;->a(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    :try_end_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_1d

    return-void

    :catchall_1d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v1, v3

    const-string v0, "start animation error: %s"

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public n()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->C:Lcom/huawei/openalliance/ad/ppskit/yc;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/yc;->c()Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "PPSWebView"

    const-string v1, "stop animation."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->C:Lcom/huawei/openalliance/ad/ppskit/yc;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/yc;->b()V

    :cond_16
    return-void
.end method

.method public setAdLandingPageData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_36

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSRewardActivity;

    if-nez v0, :cond_20

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity;

    if-eqz v0, :cond_36

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->l:Landroid/app/ActionBar;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Landroid/app/ActionBar;->hide()V

    :cond_27
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->G:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->r()Z

    move-result v0

    if-nez v0, :cond_32

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e()V

    :cond_32
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b()V

    goto :goto_39

    :cond_36
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->G:Z

    :goto_39
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz v0, :cond_52

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setContentRecord(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setNeedShowPermision(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->l()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setOnDownloadStatusChangedListener(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;)V

    :cond_52
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    if-eqz p1, :cond_60

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_60
    return-void
.end method

.method public setErrorPageView(Landroid/view/View;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Landroid/view/View;)V

    return-void
.end method

.method public setOnShowCloseCallBck(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->F:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$b;

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->G:Z

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Z)V

    return-void
.end method

.method public setPPSWebEventCallback(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;)V

    return-void
.end method

.method public setRealOpenTime(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sv;->c(J)V

    return-void
.end method

.method public setScrollListener(Landroid/view/View$OnScrollChangeListener;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz v0, :cond_d

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    :cond_d
    return-void
.end method

.method public setVisibility(I)V
    .registers 5

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    if-nez p1, :cond_10

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->I:Landroid/os/Handler;

    if-eqz p1, :cond_10

    const/16 v0, 0x3e9

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_10
    return-void
.end method

.method public setVmallWebViewClient(Landroid/webkit/WebViewClient;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->m:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/k;->a(Landroid/webkit/WebViewClient;)V

    return-void
.end method

.method public setWebChromeClient(Landroid/webkit/WebChromeClient;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i:Landroid/webkit/WebView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    :cond_7
    return-void
.end method

.method public setWebViewClient(Landroid/webkit/WebViewClient;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->m:Lcom/huawei/openalliance/ad/ppskit/views/k;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/k;->b(Landroid/webkit/WebViewClient;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSWebView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSWebView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_a

    return v0

    :cond_a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->m()V

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSWebView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.PPSWebView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 4

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_38

    const/4 p1, 0x4

    if-ne p2, p1, :cond_38

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/webkit/WebView;

    move-result-object p1

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V

    const/4 p1, 0x1

    return p1

    :cond_38
    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSWebView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.PPSWebView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    if-eqz p2, :cond_21

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_21

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;I)I

    :cond_21
    const/4 p1, 0x0

    if-eqz p2, :cond_70

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_70

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    float-to-int p2, p2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->e(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)I

    move-result v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->f(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)I

    move-result v4

    invoke-static {v2, v3, v0, p2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(IIIII)Z

    move-result v2

    if-nez v2, :cond_70

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v2

    if-eqz v2, :cond_69

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, p1

    aput-object v3, v4, v1

    const-string v1, "PPSWebView"

    const-string v2, "touch up download area x=%d, y=%d"

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_69
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->c:Lcom/huawei/openalliance/ad/ppskit/sv;

    invoke-interface {v1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sv;->a(II)V

    :cond_70
    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSWebView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.PPSWebView$4)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->g(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$4;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSWebView.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.views.PPSWebView$5)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string v1, "PPSWebView"

    const-string v2, "onStatusChanged: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v1, v0, :cond_1e

    return-void

    :cond_1e
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-eq p1, v0, :cond_26

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne p1, v0, :cond_34

    :cond_26
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Z

    move-result p1

    if-eqz p1, :cond_34

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->m()V

    return-void

    :cond_34
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->n()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSWebView.a (com.huawei.openalliance.ad.ppskit.views.PPSWebView$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;
.super Landroid/webkit/WebChromeClient;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_4e

    const/16 v0, 0x64

    const/16 v1, 0x8

    if-ne p2, v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4e

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, v1, :cond_2e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->i(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Z

    move-result v0

    if-eqz v0, :cond_43

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Lcom/huawei/uikit/phone/hwprogressbar/widget/HwProgressBar;->setProgress(IZ)V

    goto :goto_4e

    :cond_43
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->h(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/HiProgressBar;->setProgress(I)V

    :cond_4e
    :goto_4e
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 7

    const-string v0, " "

    if-nez p2, :cond_12

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f130245

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    goto :goto_1b

    :cond_12
    const-string v1, "about:blank"

    invoke-static {p2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1b

    move-object p2, v0

    :cond_1b
    :goto_1b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v2, 0x0

    if-eqz v1, :cond_2a

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->L()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2a

    const/4 v2, 0x1

    :cond_2a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    move-result-object v1

    if-eqz v1, :cond_45

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->a(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->j(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;->setTitle(Ljava/lang/String;)V

    goto :goto_59

    :cond_45
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/app/ActionBar;

    move-result-object v1

    if-eqz v1, :cond_59

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->k(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)Landroid/app/ActionBar;

    move-result-object v1

    if-eqz v2, :cond_56

    move-object v0, p2

    :cond_56
    invoke-virtual {v1, v0}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    :cond_59
    :goto_59
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSWebView.b (com.huawei.openalliance.ad.ppskit.views.PPSWebView$b)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Z)V
.end method
