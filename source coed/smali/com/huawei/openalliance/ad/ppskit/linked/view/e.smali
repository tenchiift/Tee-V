###### Class com.huawei.openalliance.ad.ppskit.linked.view.e (com.huawei.openalliance.ad.ppskit.linked.view.e)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/e;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nh;
.implements Lcom/huawei/openalliance/ad/ppskit/ni;
.implements Lcom/huawei/openalliance/ad/ppskit/nk;
.implements Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;
.implements Lcom/huawei/openalliance/ad/ppskit/views/VideoView$h;


# static fields
.field private static final a:I = 0x0

.field private static final b:I = 0x1

.field private static final c:I = 0x2

.field private static final d:I = 0xc8

.field private static final e:I = 0xbb8

.field private static final f:Ljava/lang/String; = "hPlT"

.field private static final g:Ljava/lang/String; = "hBPlT"

.field private static final h:Ljava/lang/String; = "aPT"

.field private static final i:I = 0x3e8

.field private static final j:Ljava/lang/String; = "e"


# instance fields
.field private A:Landroid/view/View;

.field private B:Landroid/view/View;

.field private C:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

.field private D:Lcom/huawei/openalliance/ad/ppskit/lq;

.field private E:Z

.field private F:Z

.field private G:I

.field private H:Z

.field private I:I

.field private J:I

.field private K:Z

.field private L:I

.field private M:I

.field private N:I

.field private O:I

.field private P:I

.field private Q:Lcom/huawei/openalliance/ad/ppskit/lm;

.field private R:Ljava/lang/String;

.field private S:Z

.field private final T:Ljava/lang/Runnable;

.field private U:Landroid/view/View$OnClickListener;

.field private V:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

.field private W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

.field private final X:Ljava/lang/Runnable;

.field private final Y:Ljava/lang/Runnable;

.field private final Z:Landroid/view/View$OnClickListener;

.field private aa:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;

.field private ab:Z

.field private final ac:Landroid/view/View$OnClickListener;

.field private final ad:Landroid/view/View$OnClickListener;

.field private ae:Landroid/widget/SeekBar$OnSeekBarChangeListener;

.field private af:Z

.field private final k:Ljava/lang/String;

.field private final l:Ljava/lang/String;

.field private final m:Ljava/lang/String;

.field private n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

.field private o:Landroid/widget/SeekBar;

.field private p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

.field private q:Landroid/widget/ImageView;

.field private r:Landroid/widget/ImageView;

.field private s:Landroid/widget/ImageView;

.field private t:Landroid/widget/ImageView;

.field private u:Landroid/widget/TextView;

.field private v:Landroid/widget/TextView;

.field private w:Landroid/content/Context;

.field private x:I

.field private y:Landroid/view/View;

.field private z:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hPlT"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hBPlT"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "aPT"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->m:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->F:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->K:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->M:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->O:I

    const-string v1, "n"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->S:Z

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->T:Ljava/lang/Runnable;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$4;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->X:Ljava/lang/Runnable;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$5;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Y:Ljava/lang/Runnable;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$6;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Z:Landroid/view/View$OnClickListener;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ab:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$7;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ac:Landroid/view/View$OnClickListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ad:Landroid/view/View$OnClickListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ae:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w:Landroid/content/Context;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V

    return-void
.end method

.method public static synthetic D()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    return-object v0
.end method

.method private E()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->l()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->y:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->p()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->n()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    if-eqz v0, :cond_26

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->m()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    if-eqz v0, :cond_38

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$9;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_38
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_44

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$10;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$10;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_44
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->K()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->J()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    return-void
.end method

.method private F()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->m:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G()V

    :cond_19
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Z)V

    return-void
.end method

.method private G()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    if-nez v0, :cond_5

    goto :goto_25

    :cond_5
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    const-string v1, "showPreviewView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Landroid/view/animation/Animation;->cancel()V

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/View;Z)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_25

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_25
    :goto_25
    return-void
.end method

.method private H()Ljava/lang/String;
    .registers 8

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->N:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    rsub-int/lit8 v2, v2, 0x64

    mul-int v2, v2, v0

    div-int/lit8 v2, v2, 0x64

    int-to-long v2, v2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v4, v5, v6

    const-string v4, " left data is %s"

    invoke-static {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-nez v0, :cond_27

    return-object v1

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w:Landroid/content/Context;

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private I()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_1b

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setSurfaceListener(Lcom/huawei/openalliance/ad/ppskit/views/VideoView$h;)V

    :cond_1b
    return-void
.end method

.method private J()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->i()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->t:Landroid/widget/ImageView;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ad:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_f
    return-void
.end method

.method private K()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    if-nez v0, :cond_5

    goto :goto_12

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->g()Landroid/widget/ImageView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->s:Landroid/widget/ImageView;

    if-eqz v0, :cond_12

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ac:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_12
    :goto_12
    return-void
.end method

.method private L()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez v0, :cond_5

    goto :goto_32

    :cond_5
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->m:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result v1

    if-eqz v1, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    return-void

    :cond_25
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D:Lcom/huawei/openalliance/ad/ppskit/lq;

    if-eqz v1, :cond_32

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->K:Z

    invoke-interface {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lq;->a(IZ)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k(I)V

    :cond_32
    :goto_32
    return-void
.end method

.method private M()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->U:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    invoke-interface {v0, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_9
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->C()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R()V

    return-void
.end method

.method private N()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->U:Landroid/view/View$OnClickListener;

    invoke-interface {v1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->C()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R()V

    :cond_f
    return-void
.end method

.method private O()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->X:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k:Ljava/lang/String;

    const-wide/16 v2, 0xc8

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private P()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez v0, :cond_5

    goto :goto_2f

    :cond_5
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G()V

    :cond_17
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->E:Z

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->H:Z

    if-nez v0, :cond_24

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Z)V

    return-void

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result v0

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    :cond_2f
    :goto_2f
    return-void
.end method

.method private Q()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c()V

    :cond_14
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k()V

    return-void
.end method

.method private R()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Y:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l:Ljava/lang/String;

    const-wide/16 v2, 0xbb8

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method private S()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Q()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    return-object p0
.end method

.method private a(ILjava/lang/String;Z)V
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->O:I

    const/16 v1, 0x3e8

    if-ge v0, v1, :cond_c

    if-eqz v0, :cond_c

    if-eqz p3, :cond_b

    goto :goto_c

    :cond_b
    return-void

    :cond_c
    :goto_c
    sget-object p3, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set progress from linked view "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x0

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->O:I

    new-instance p3, Landroid/content/Intent;

    const-string v0, "com.huawei.hms.pps.action.LINKED_AD_STATUS_CHANGED"

    invoke-direct {p3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v0, "linked_ad_played_in_linked"

    const/4 v1, 0x1

    invoke-virtual {p3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v0, "linked_ad_play_progress"

    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "linked_ad_sound_switch"

    invoke-virtual {p3, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Q:Lcom/huawei/openalliance/ad/ppskit/lm;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/lm;->u()Ljava/lang/String;

    move-result-object p1

    const-string p2, "caller_package"

    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_5b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Q:Lcom/huawei/openalliance/ad/ppskit/lm;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/lm;->u()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w:Landroid/content/Context;

    invoke-virtual {p1, p3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void

    :cond_5b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Q:Lcom/huawei/openalliance/ad/ppskit/lm;

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/lm;->u()Ljava/lang/String;

    move-result-object p2

    const-string v0, "linked_landing_status_receive"

    invoke-static {p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/c;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method

.method private a(IZZ)V
    .registers 6

    const/4 v0, 0x0

    if-nez p3, :cond_10

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_10

    :cond_c
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    goto :goto_14

    :cond_10
    :goto_10
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    :goto_14
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f()V

    if-eqz p3, :cond_1d

    const/4 p1, 0x0

    :cond_1d
    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    if-eqz p1, :cond_3c

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->a()I

    move-result p1

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->a()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    :cond_3c
    if-nez p2, :cond_44

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G()V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l(Z)V

    :cond_44
    if-nez p3, :cond_49

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    :cond_49
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->s()V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->E()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k(I)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k(Z)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    return-void
.end method

.method private a(ZZ)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez v0, :cond_6

    goto/16 :goto_74

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_74

    :cond_d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "currentState %s"

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p2, :cond_32

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/mi$a;->i:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v2

    if-eqz v2, :cond_32

    goto :goto_74

    :cond_32
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a()Z

    move-result v0

    if-nez v0, :cond_3b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G()V

    :cond_3b
    if-nez p1, :cond_42

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->m:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    :cond_42
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->H:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    aput-object v0, v2, v5

    const-string v0, "playVideo, viewPaused is %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->E:Z

    if-nez v0, :cond_57

    if-eqz p2, :cond_68

    :cond_57
    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->H:Z

    if-nez p2, :cond_68

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Z)V

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    :goto_61
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->s()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R()V

    return-void

    :cond_68
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result p1

    if-nez p1, :cond_74

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    goto :goto_61

    :cond_74
    :goto_74
    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->o()Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->C:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    if-eqz p1, :cond_10

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_10
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->E:Z

    return p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ab:Z

    return p1
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->f()Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->r:Landroid/widget/ImageView;

    if-eqz p1, :cond_12

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->x()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->r:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Z:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_12
    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->K:Z

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->K:Z

    return p1
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/lq;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D:Lcom/huawei/openalliance/ad/ppskit/lq;

    return-object p0
.end method

.method private d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->h()Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->u()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ae:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    :cond_12
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->j()Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->u:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->k()Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->v:Landroid/widget/TextView;

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->af:Z

    return p1
.end method

.method private e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->e()Landroid/widget/ImageView;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    if-eqz p1, :cond_2d

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setClickable(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->a()I

    move-result p1

    if-lez p1, :cond_2a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->a()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    :cond_2a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    :cond_2d
    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->ab:Z

    return p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->aa:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/d;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R()V

    return-void
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->x:I

    return p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->V:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    return-object p0
.end method

.method private j(I)V
    .registers 9

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->L:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, " currentProgress is %s"

    const/16 v4, 0x64

    if-eqz v0, :cond_1d

    mul-int/lit8 p1, p1, 0x64

    div-int/2addr p1, v0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_42

    :cond_1d
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->M:I

    if-eqz v0, :cond_42

    sget-object v5, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v0, v6, v2

    const-string v0, "calculateCurrentProgress defaultVideoDuration %s"

    invoke-static {v5, v0, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    mul-int/lit8 p1, p1, 0x64

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->M:I

    div-int/2addr p1, v0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    aput-object p1, v0, v2

    invoke-static {v5, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_42
    :goto_42
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    if-lt p1, v4, :cond_4f

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    const-string v0, "progress bigger than 100, play from start."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    :cond_4f
    return-void
.end method

.method private j(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->V:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->a(Z)V

    :cond_7
    return-void
.end method

.method private k(I)V
    .registers 7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "strategyMode is %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eq p1, v2, :cond_34

    const/16 v0, 0x65

    if-eq p1, v0, :cond_30

    const/16 v0, 0x66

    if-eq p1, v0, :cond_2c

    const/16 v0, 0xc9

    if-eq p1, v0, :cond_28

    const/16 v0, 0xca

    if-eq p1, v0, :cond_24

    return-void

    :cond_24
    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o(Z)V

    return-void

    :cond_28
    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o(Z)V

    return-void

    :cond_2c
    invoke-direct {p0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(ZZ)V

    return-void

    :cond_30
    invoke-direct {p0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(ZZ)V

    return-void

    :cond_34
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->S()V

    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->L()V

    return-void
.end method

.method private k(Z)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "switchSound: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez v0, :cond_18

    goto :goto_38

    :cond_18
    if-eqz p1, :cond_22

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f()V

    const-string p1, "y"

    :goto_1f
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R:Ljava/lang/String;

    goto :goto_28

    :cond_22
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e()V

    const-string p1, "n"

    goto :goto_1f

    :goto_28
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result p1

    if-eqz p1, :cond_38

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->O()V

    :cond_38
    :goto_38
    return-void
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->M()V

    return-void
.end method

.method private l(Z)V
    .registers 2

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->F:Z

    return-void
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->N()V

    return-void
.end method

.method private m(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->V:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->a(ZI)V

    :cond_13
    return-void
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->C:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    return-object p0
.end method

.method private n(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->V:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b()I

    move-result v1

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->b(ZI)V

    :cond_13
    return-void
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w:Landroid/content/Context;

    return-object p0
.end method

.method private o(Z)V
    .registers 6

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez p1, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object p1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/mi;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "currentState %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->g:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c()V

    goto :goto_38

    :cond_28
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mi$a;->e:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/mi;->a(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result p1

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G()V

    :cond_38
    :goto_38
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j()V

    return-void
.end method


# virtual methods
.method public A()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    const-string v1, "hidePlayButton"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/view/View;)V

    return-void
.end method

.method public B()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    const-string v1, "hideAllControlPanelDirectly"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->r()V

    return-void
.end method

.method public C()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->s()V

    return-void
.end method

.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->y:Landroid/view/View;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->y:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    :cond_13
    return-void
.end method

.method public a(I)V
    .registers 2

    return-void
.end method

.method public a(II)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->af:Z

    if-nez v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    if-eqz v0, :cond_12

    if-lez p2, :cond_12

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->u:Landroid/widget/TextView;

    invoke-virtual {p0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/widget/TextView;I)V

    :cond_12
    if-lez p2, :cond_22

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->O:I

    add-int/lit16 p1, p1, 0xc8

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->O:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(ILjava/lang/String;Z)V

    :cond_22
    return-void
.end method

.method public a(J)V
    .registers 7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "autoPlay - delayMs: %d"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->m:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->E:Z

    if-eqz v1, :cond_44

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v1, :cond_44

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result v1

    if-eqz v1, :cond_38

    const-string p1, "autoPlay - video is playing"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D:Lcom/huawei/openalliance/ad/ppskit/lq;

    if-eqz p1, :cond_44

    const/4 p2, 0x2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->K:Z

    invoke-interface {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lq;->a(IZ)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k(I)V

    return-void

    :cond_38
    const-string v1, "autoPlay - start delay runnable"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->T:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->m:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    :cond_44
    return-void
.end method

.method public a(Landroid/graphics/Bitmap;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_7
    return-void
.end method

.method public a(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_7
    return-void
.end method

.method public a(Landroid/view/View$OnClickListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->U:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public a(Landroid/view/View;)V
    .registers 3

    if-eqz p1, :cond_7

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_7
    return-void
.end method

.method public a(Landroid/widget/TextView;I)V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DefaultLocale"
        }
    .end annotation

    if-nez p1, :cond_3

    return-void

    :cond_3
    div-int/lit16 p2, p2, 0x3e8

    rem-int/lit16 v0, p2, 0xe10

    div-int/lit8 v0, v0, 0x3c

    rem-int/lit8 p2, p2, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p2, v1, v0

    const-string p2, "%02d:%02d"

    invoke-static {p2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->aa:Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/linked/view/d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->V:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/lm;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->Q:Lcom/huawei/openalliance/ad/ppskit/lm;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/lq;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D:Lcom/huawei/openalliance/ad/ppskit/lq;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    if-eqz p1, :cond_17

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->b()I

    move-result p1

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->b()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_17
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->S:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h()V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->F:Z

    if-eqz v0, :cond_2c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    goto :goto_2f

    :cond_2c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->O()V

    :goto_2f
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->s()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R:Ljava/lang/String;

    invoke-direct {p0, p2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(ILjava/lang/String;Z)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 5

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(IZZ)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez v0, :cond_9

    goto :goto_c

    :cond_9
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setVideoFileUrl(Ljava/lang/String;)V

    :cond_c
    :goto_c
    return-void
.end method

.method public a(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_34

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(Z)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->x:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_10

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    if-nez v0, :cond_23

    :cond_10
    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    if-eqz v1, :cond_23

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(I)V

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->c()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setPreferStartPlayTime(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Z)V

    :cond_34
    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->y:Landroid/view/View;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->y:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_11
    return-void
.end method

.method public b(I)V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "setPreferStartPlayTime %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G:I

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_1d

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setPreferStartPlayTime(I)V

    :cond_1d
    return-void
.end method

.method public b(Landroid/view/View;)V
    .registers 3

    if-eqz p1, :cond_6

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(IZZ)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->setNonWifiAlertMsg(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->C:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    const v0, 0x7f13023f

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->setText(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    :cond_1d
    return-void
.end method

.method public b(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D:Lcom/huawei/openalliance/ad/ppskit/lq;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_21

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->S:Z

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    if-eqz v0, :cond_21

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D:Lcom/huawei/openalliance/ad/ppskit/lq;

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->K:Z

    invoke-interface {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lq;->a(ZZ)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k(I)V

    :cond_21
    return-void
.end method

.method public c()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    const-string v1, "setForImageOnly"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/views/VideoView;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l(Z)V

    return-void
.end method

.method public c(I)V
    .registers 3

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->L:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setDefaultDuration(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->v:Landroid/widget/TextView;

    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/widget/TextView;I)V

    :cond_e
    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 6

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "onMediaStop playtime is %s"

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0, p2, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(IZZ)V

    return-void
.end method

.method public c(Z)V
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "setCanAutoPlay %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->E:Z

    return-void
.end method

.method public d()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->M:I

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 6

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    const-string v0, "onMediaCompletion"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->S:Z

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(IZZ)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->b()Z

    move-result v1

    const/4 v2, 0x2

    if-eqz v1, :cond_26

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->a()V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->s()V

    goto :goto_2c

    :cond_26
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e()V

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    :goto_2c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R:Ljava/lang/String;

    invoke-direct {p0, p2, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(ILjava/lang/String;Z)V

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->I:I

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D:Lcom/huawei/openalliance/ad/ppskit/lq;

    if-eqz p1, :cond_3d

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/lq;->b()V

    :cond_3d
    return-void
.end method

.method public d(Z)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "toggleMute: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    if-nez v0, :cond_1c

    goto :goto_33

    :cond_1c
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e(Z)V

    if-eqz p1, :cond_2b

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e()V

    const-string p1, "n"

    :goto_28
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->R:Ljava/lang/String;

    return-void

    :cond_2b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f()V

    const-string p1, "y"

    goto :goto_28

    :cond_33
    :goto_33
    return-void
.end method

.method public e()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_d

    :cond_a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    :cond_d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i(Z)V

    :cond_18
    return-void
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->N:I

    return-void
.end method

.method public e(Z)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMuteBtn: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->f()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_2a

    const/4 v1, 0x1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(ZZ)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    xor-int/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setSelected(Z)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    :cond_2a
    return-void
.end method

.method public f()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->m:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    return-void
.end method

.method public f(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->f()Landroid/widget/ImageView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_b
    return-void
.end method

.method public f(Z)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_17

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v3, "setPlayBtn: %s"

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    if-nez v0, :cond_1c

    return-void

    :cond_1c
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v1

    const-string v1, "isDetailViewVisible %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void

    :cond_3d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method public g()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b()V

    :cond_7
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G()V

    return-void
.end method

.method public g(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->J:I

    return-void
.end method

.method public g(Z)V
    .registers 3

    if-eqz p1, :cond_13

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(I)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(I)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(I)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/graphics/Bitmap;)V

    :cond_13
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z()V

    return-void
.end method

.method public h()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    const/16 v1, 0x8

    const/16 v2, 0x12c

    invoke-static {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ds;->a(Landroid/view/View;III)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_16

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_16
    return-void
.end method

.method public h(I)V
    .registers 7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "updateButtonState: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->x:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->t:Landroid/widget/ImageView;

    if-nez v0, :cond_18

    goto :goto_1f

    :cond_18
    if-eqz p1, :cond_35

    if-eq p1, v2, :cond_2d

    const/4 v1, 0x2

    if-eq p1, v1, :cond_20

    :goto_1f
    return-void

    :cond_20
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->c()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->t:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    return-void

    :cond_2d
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->b()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    :cond_35
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->a()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->t:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/widget/ImageView;)V

    return-void
.end method

.method public h(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->K:Z

    return-void
.end method

.method public i()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/view/View;)V

    return-void
.end method

.method public i(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->P:I

    return-void
.end method

.method public i(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    if-eqz v0, :cond_1f

    if-eqz p1, :cond_10

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->u()V

    return-void

    :cond_10
    if-nez p1, :cond_1f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_1f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->t()V

    :cond_1f
    return-void
.end method

.method public j()V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    if-eqz v1, :cond_4d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->H()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_21

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v0

    const v0, 0x7f13023b

    invoke-virtual {v2, v0, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2e

    :cond_21
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f13023a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_2e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->setNonWifiAlertMsg(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->C:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    const v1, 0x7f13023f

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->setText(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->c()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->g()V

    :cond_4d
    return-void
.end method

.method public k()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->a()V

    :cond_d
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->x:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_16

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(I)V

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    const v1, 0x7f130280

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->setNonWifiAlertMsg(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->C:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    const v1, 0x7f130233

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->setText(I)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    return-void
.end method

.method public l()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_1d

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->S:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D:Lcom/huawei/openalliance/ad/ppskit/lq;

    if-eqz v0, :cond_1d

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/lq;->a()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k(I)V

    :cond_1d
    return-void
.end method

.method public m()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->z:Landroid/widget/ImageView;

    return-object v0
.end method

.method public n()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->G()V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l(Z)V

    return-void
.end method

.method public o()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->c()V

    :cond_7
    return-void
.end method

.method public p()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->H:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->p()V

    :cond_a
    return-void
.end method

.method public q()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->H:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->q()V

    :cond_a
    return-void
.end method

.method public r()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->t()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->v()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->y()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void
.end method

.method public s()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->r()V

    return-void

    :cond_e
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->x:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_16

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->u()V

    :cond_16
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->w()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->x()V

    return-void
.end method

.method public t()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->u:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->v:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/view/View;)V

    return-void
.end method

.method public u()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j:Ljava/lang/String;

    const-string v1, "showProgressControlPanel: "

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o:Landroid/widget/SeekBar;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->u:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->v:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    return-void
.end method

.method public v()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->t:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/view/View;)V

    return-void
.end method

.method public w()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->t:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    return-void
.end method

.method public x()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->r:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    return-void
.end method

.method public y()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->r:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/view/View;)V

    return-void
.end method

.method public z()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->B:Landroid/view/View;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->y:Landroid/view/View;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->W:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void

    :cond_28
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q:Landroid/widget/ImageView;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Landroid/view/View;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.linked.view.e$1)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    move-result-object v0

    if-eqz v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_25

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/lq;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Z

    move-result v2

    const/4 v3, 0x2

    invoke-interface {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lq;->a(IZ)I

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;I)V

    :cond_25
    :goto_25
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.linked.view.e$10)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$10;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$10;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$10;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->m(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass11 (com.huawei.openalliance.ad.ppskit.linked.view.e$11)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->n(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f13023f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_25

    :cond_24
    const/4 v0, 0x0

    :goto_25
    if-eqz v0, :cond_44

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_44

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    move-result-object p1

    if-eqz p1, :cond_44

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->a()V

    :cond_44
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/lq;

    move-result-object p1

    if-eqz p1, :cond_60

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/lq;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$11;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Z

    move-result v1

    const/4 v2, 0x1

    invoke-interface {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lq;->a(IZ)I

    move-result v0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;I)V

    :cond_60
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.linked.view.e$2)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/mi;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string p1, "onClick, currentState %s"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->d()Z

    move-result p1

    if-eqz p1, :cond_33

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->c()V

    goto :goto_3c

    :cond_33
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->b()V

    :goto_3c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.linked.view.e$3)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 6

    if-eqz p3, :cond_1e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->D()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p3, v0, v1

    const-string p3, "onProgressChanged %s"

    invoke-static {p1, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(I)V

    :cond_1e
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)Z

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.linked.view.e$4)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.linked.view.e$5)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$5;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$5;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->r()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$5;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.linked.view.e$6)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$6;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$6;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p1}, Landroid/view/View;->isSelected()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.linked.view.e$7)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$7;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$7;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$7;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;

    move-result-object p1

    if-eqz p1, :cond_22

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$7;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$7;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;->a(Z)V

    :cond_22
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.linked.view.e$8)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->g(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    move-result-object p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->g(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result p1

    if-eqz p1, :cond_1d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->g(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->c()V

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->s()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)I

    move-result p1

    if-eqz p1, :cond_4b

    const/4 v0, 0x1

    if-eq p1, v0, :cond_41

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->d()V

    goto :goto_54

    :cond_41
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->c()V

    goto :goto_54

    :cond_4b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->j(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;->b()V

    :goto_54
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$8;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.linked.view.e$9)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/e$9;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$9;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e$9;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->l(Lcom/huawei/openalliance/ad/ppskit/linked/view/e;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.e.a (com.huawei.openalliance.ad.ppskit.linked.view.e$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract a(Z)V
.end method

.method public abstract a(ZI)V
.end method

.method public abstract b()V
.end method

.method public abstract b(ZI)V
.end method

.method public abstract c()V
.end method

.method public abstract d()V
.end method
