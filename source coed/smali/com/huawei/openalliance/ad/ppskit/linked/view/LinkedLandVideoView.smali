###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;
.super Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/linked/view/b;
.implements Lcom/huawei/openalliance/ad/ppskit/yp;


# static fields
.field private static final g:Ljava/lang/String; = "LinkedLandVideoView"


# instance fields
.field private A:J

.field private B:J

.field private final C:Lcom/huawei/openalliance/ad/ppskit/nk;

.field private D:Lcom/huawei/openalliance/ad/ppskit/nh;

.field private final E:Lcom/huawei/openalliance/ad/ppskit/ni;

.field private F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

.field private G:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

.field public a:Landroid/view/View;

.field private h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

.field private i:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

.field private j:Z

.field private k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

.field private l:Lcom/huawei/openalliance/ad/ppskit/ll;

.field private m:Lcom/huawei/openalliance/ad/ppskit/lo;

.field private n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field private o:Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

.field private p:Z

.field private q:J

.field private r:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

.field private s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

.field private t:Lcom/huawei/openalliance/ad/ppskit/linked/view/a;

.field private u:Landroid/content/Context;

.field private v:Z

.field private w:Lcom/huawei/openalliance/ad/ppskit/nv;

.field private final x:Lcom/huawei/openalliance/ad/ppskit/nj;

.field private final y:Lcom/huawei/openalliance/ad/ppskit/nl;

.field private final z:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->j:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->p:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->v:Z

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->x:Lcom/huawei/openalliance/ad/ppskit/nj;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->y:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->z:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->C:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->D:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->j:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->p:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->v:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->x:Lcom/huawei/openalliance/ad/ppskit/nj;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->y:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->z:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->C:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->D:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->j:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->p:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->v:Z

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->x:Lcom/huawei/openalliance/ad/ppskit/nj;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->y:Lcom/huawei/openalliance/ad/ppskit/nl;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->z:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->C:Lcom/huawei/openalliance/ad/ppskit/nk;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->D:Lcom/huawei/openalliance/ad/ppskit/nh;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/ni;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Landroid/content/Context;)V

    return-void
.end method

.method private A()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;->b()V

    :cond_7
    return-void
.end method

.method private B()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;->c()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->i:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;->a()V

    :cond_e
    return-void
.end method

.method private C()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoPlayMode()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ll;->S()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_23

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v1, "realMediaPath is valid"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_23
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2e

    return v1

    :cond_2e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->x()Z

    move-result v0

    if-nez v0, :cond_35

    return v1

    :cond_35
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getAutoPlayNetwork()I

    move-result v0

    if-ne v0, v2, :cond_3e

    return v2

    :cond_3e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getAutoPlayNetwork()I

    move-result v0

    if-nez v0, :cond_51

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_51

    return v2

    :cond_51
    return v1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->B:J

    return-wide p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    return-object p0
.end method

.method private a(IZ)V
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    const/4 v3, 0x0

    if-eqz v2, :cond_11

    if-eqz p2, :cond_d

    const/4 v4, 0x0

    goto :goto_e

    :cond_d
    move v4, v1

    :goto_e
    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e(I)V

    :cond_11
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->w:Lcom/huawei/openalliance/ad/ppskit/nv;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/nv;->c()V

    iget-boolean v2, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->j:Z

    if-eqz v2, :cond_3f

    iput-boolean v3, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->j:Z

    if-eqz p2, :cond_2d

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/lo;

    iget-wide v5, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->A:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    iget-wide v9, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->B:J

    int-to-long v11, v1

    invoke-interface/range {v4 .. v12}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(JJJJ)V

    return-void

    :cond_2d
    iget-object v13, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/lo;

    iget-wide v14, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->A:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    iget-wide v2, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->B:J

    int-to-long v4, v1

    move-wide/from16 v18, v2

    move-wide/from16 v20, v4

    invoke-interface/range {v13 .. v21}, Lcom/huawei/openalliance/ad/ppskit/lo;->b(JJJJ)V

    :cond_3f
    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 5

    :try_start_0
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->u:Landroid/content/Context;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_f

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v1, "init LinkedLandVideoView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/nv;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/nv;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->w:Lcom/huawei/openalliance/ad/ppskit/nv;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ln;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/ln;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/linked/view/b;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/lo;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d00d8

    invoke-virtual {v0, v1, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a:Landroid/view/View;

    const v0, 0x7f0a09d0

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const v0, 0x7f0a09dd

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    const v0, 0x7f0a09dc

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->G:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setStandalone(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setScreenOnWhilePlaying(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setAutoScaleResizeLayoutOnVideoSizeChange(Z)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-direct {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/d;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->z:Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->C:Lcom/huawei/openalliance/ad/ppskit/nk;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nk;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->D:Lcom/huawei/openalliance/ad/ppskit/nh;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nh;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->y:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->x:Lcom/huawei/openalliance/ad/ppskit/nj;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nj;)V
    :try_end_98
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_98} :catch_a1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_98} :catch_99

    return-void

    :catch_99
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v0, "init error"

    :goto_9d
    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a6

    :catch_a1
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v0, "init RuntimeException"

    goto :goto_9d

    :goto_a6
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getHeight()I

    move-result v0

    if-lez v0, :cond_1c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/lo;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(IZ)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(ZI)V

    return-void
.end method

.method private a(ZI)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;->a(ZI)V

    :cond_7
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    if-nez p1, :cond_9

    return v1

    :cond_9
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10

    return v1

    :cond_10
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v0

    const-string v2, "diskcache://"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2d

    goto :goto_2e

    :cond_2d
    return v1

    :cond_2e
    :goto_2e
    const/4 p1, 0x1

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->v:Z

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->A:J

    return-wide p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(ZI)V

    return-void
.end method

.method private b(ZI)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;->b(ZI)V

    :cond_7
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->j:Z

    return p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/lo;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->A:J

    return-wide v0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->B:J

    return-wide v0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    return-object p0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->w:Lcom/huawei/openalliance/ad/ppskit/nv;

    return-object p0
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->u:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->j:Z

    return p0
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->y()V

    return-void
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->A()V

    return-void
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->z()V

    return-void
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->B()V

    return-void
.end method

.method public static synthetic o(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->i:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    return-object p0
.end method

.method public static synthetic r()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    return-object v0
.end method

.method private s()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v1, "setInnerListener"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->y:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->a(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->w()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Z)V

    return-void
.end method

.method private t()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    if-nez v0, :cond_5

    goto :goto_1f

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ll;->L()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1f

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    if-eqz v0, :cond_1f

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method private u()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ll;->F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_dd

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getSoundSwitch()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoRatio()Ljava/lang/Float;

    move-result-object v0

    if-nez v0, :cond_23

    const v0, 0x3fe38e39

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    :cond_23
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;->setRatio(Ljava/lang/Float;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/lp;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->u:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lp;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/lm;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/lq;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoPlayMode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->w()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->getContinuePlayTime()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getAutoPlayNetwork()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->g(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->i(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->u:Landroid/content/Context;

    const-string v1, "normal"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->u:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/ll;->S()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_ca

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoFileSize()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e(I)V

    if-lez v0, :cond_b9

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoFileSize()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const v1, 0x7f130239

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c4

    :cond_b9
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f13023a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_c4
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->setNonWifiAlertMsg(Ljava/lang/String;)V

    goto :goto_d5

    :cond_ca
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ll;->S()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->a(Ljava/lang/String;)V

    :goto_d5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/lo;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    return-void

    :cond_dd
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c()V

    return-void
.end method

.method private v()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->p:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->g(Z)V

    return-void
.end method

.method private w()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getSoundSwitch()Ljava/lang/String;

    move-result-object v0

    const-string v1, "y"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private x()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoAutoPlay()Ljava/lang/String;

    move-result-object v0

    const-string v1, "y"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method private y()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;->a()V

    :cond_7
    return-void
.end method

.method private z()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;->d()V

    :cond_7
    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->g()V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;Landroid/graphics/Bitmap;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    if-eqz v0, :cond_19

    if-eqz p1, :cond_19

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/graphics/Bitmap;)V

    :cond_19
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    if-eqz v0, :cond_19

    if-eqz p1, :cond_19

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/graphics/drawable/Drawable;)V

    :cond_19
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Z)V
    .registers 8

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "onCheckVideoResult: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p2, :cond_5d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    if-eqz v1, :cond_5d

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ll;->o()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v1

    if-eqz v1, :cond_5d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ll;->o()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ap()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_5d

    if-eqz p1, :cond_5d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ll;->o()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ap()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_57

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ll;->o()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ap()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x5

    if-ne v1, v3, :cond_5d

    :cond_57
    const-string p2, "jssdk request type allow play http link video url when video mode is CACHE_MODE"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    :cond_5d
    if-eqz p2, :cond_ad

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)Z

    move-result p2

    if-eqz p2, :cond_ad

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->p:Z

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Ljava/lang/String;)V

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    if-eqz p2, :cond_b5

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->getContinuePlayTime()I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->x()Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v4

    const-string v1, "onCheckVideoResult - full shown, autoPlay: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(Z)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->q:J

    sub-long/2addr v0, v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getTimeBeforeVideoAutoPlay()I

    move-result p1

    int-to-long p1, p1

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_a7

    move-wide p1, v0

    :cond_a7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(J)V

    return-void

    :cond_ad
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->i:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    if-eqz p1, :cond_b5

    const/4 p2, 0x0

    invoke-interface {p1, p2, v4, v4, v4}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;->a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    :cond_b5
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/lo;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(Ljava/lang/String;)V

    return-void
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->G:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v2, "customToggleVideoMute %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_14

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e(Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method public c()Lcom/huawei/openalliance/ad/ppskit/views/VideoView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    return-object v0
.end method

.method public d()Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    return-object v0
.end method

.method public e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a:Landroid/view/View;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_20

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v1, "removeSelf removeView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void

    :cond_20
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v1, "removeSelf GONE"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public f()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->A()V

    return-void

    :cond_e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->q:J

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s()V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->p:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "onViewFullShown hashCheckSuccess: %s"

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->p:Z

    if-eqz v2, :cond_5e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->x()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v4

    const-string v3, "onViewFullShown autoplay: %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->getContinuePlayTime()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getTimeBeforeVideoAutoPlay()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(J)V

    :cond_5e
    return-void
.end method

.method public g()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v1, "onViewPartialHidden"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->getContinuePlayTime()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(I)V

    :cond_29
    return-void
.end method

.method public getAspectRatio()F
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoRatio()Ljava/lang/Float;

    move-result-object v0

    if-nez v0, :cond_d

    return v1

    :cond_d
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public getAutoPlayAreaPercentageThresshold()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getAutoPlayAreaRatio()I

    move-result v0

    return v0

    :cond_9
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->getAutoPlayAreaPercentageThresshold()I

    move-result v0

    return v0
.end method

.method public getContinuePlayTime()I
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b()I

    move-result v0

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v1, "getContinuePlayTime %s"

    invoke-static {v2, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_1a
    return v1
.end method

.method public getHiddenAreaPercentageThreshhold()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getAutoStopPlayAreaRatio()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x64

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_10
    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->getHiddenAreaPercentageThreshhold()I

    move-result v0

    return v0
.end method

.method public getLinkedNativeAd()Lcom/huawei/openalliance/ad/ppskit/lm;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    return-object v0
.end method

.method public getPreviewImageView()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedNativeViewControlPanel;->m()Landroid/widget/ImageView;

    move-result-object v0

    return-object v0
.end method

.method public getSoundSwtich()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getSoundSwitch()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const-string v0, "n"

    return-object v0
.end method

.method public h()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->d()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f(Z)V

    return-void

    :cond_f
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v1, "onViewShownBetweenFullAndPartial"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->getContinuePlayTime()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->b(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f(Z)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s()V

    return-void
.end method

.method public i()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->e()V

    return-void
.end method

.method public j()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->f()V

    return-void
.end method

.method public k()V
    .registers 3

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->k()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setNeedPauseOnSurfaceDestory(Z)V

    return-void
.end method

.method public l()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->E:Lcom/huawei/openalliance/ad/ppskit/ni;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/ni;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->y:Lcom/huawei/openalliance/ad/ppskit/nl;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->b(Lcom/huawei/openalliance/ad/ppskit/nl;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->l()V

    return-void
.end method

.method public m()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Z)V

    return-void
.end method

.method public n()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-eqz v0, :cond_17

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    if-nez v1, :cond_d

    goto :goto_17

    :cond_d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getTimeBeforeVideoAutoPlay()I

    move-result v0

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(J)V

    :cond_17
    :goto_17
    return-void
.end method

.method public o()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->o()V

    return-void
.end method

.method public p()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->p()V

    return-void
.end method

.method public q()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->q()V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v1, "resumeView"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->d:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->f:Lcom/huawei/openalliance/ad/ppskit/nw;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->onGlobalLayout()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setNeedPauseOnSurfaceDestory(Z)V

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->setAudioFocusType(I)V

    return-void
.end method

.method public setCoverClickListener(Landroid/view/View$OnClickListener;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->G:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->setVideoCoverClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setLinkedLandView(Lcom/huawei/openalliance/ad/ppskit/linked/view/a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->t:Lcom/huawei/openalliance/ad/ppskit/linked/view/a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->G:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V

    return-void
.end method

.method public setLinkedNativeAd(Lcom/huawei/openalliance/ad/ppskit/ll;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->F:Lcom/huawei/openalliance/ad/ppskit/linked/view/d;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->a(Lcom/huawei/openalliance/ad/ppskit/ll;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->s:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentState()Lcom/huawei/openalliance/ad/ppskit/mi;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    if-ne v1, p1, :cond_29

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->c:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v1

    if-eqz v1, :cond_29

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/mi$a;->b:Lcom/huawei/openalliance/ad/ppskit/mi$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/mi;->b(Lcom/huawei/openalliance/ad/ppskit/mi$a;)Z

    move-result v0

    if-eqz v0, :cond_29

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g:Ljava/lang/String;

    const-string v0, "setLinkedNativeAd - has the same ad"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_29
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/lm;)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->setLinkedNativeAd(Lcom/huawei/openalliance/ad/ppskit/ll;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->v()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m:Lcom/huawei/openalliance/ad/ppskit/lo;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(Lcom/huawei/openalliance/ad/ppskit/ll;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l:Lcom/huawei/openalliance/ad/ppskit/ll;

    if-eqz p1, :cond_4a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->t()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->u()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->f(Z)V

    return-void

    :cond_4a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->d(Z)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    return-void
.end method

.method public setNotShowDataUsageAlert(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->h(Z)V

    return-void
.end method

.method public setPlayModeChangeListener(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k:Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->a(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;)V

    :cond_7
    return-void
.end method

.method public setVideoEventListener(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    return-void
.end method

.method public setVideoReleaseListener(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->i:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView$1)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nj;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->c(I)V

    return-void
.end method

.method public b(I)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView$2)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onMute"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    const-string v2, "n"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(Z)V

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    move-result-object v0

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;->a(Z)V

    :cond_40
    return-void
.end method

.method public b()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onUnmute"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object v0

    const-string v2, "y"

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(Z)V

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->e(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView$3)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/linked/view/e$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/lo;->c()V

    :cond_11
    return-void
.end method

.method public a(Z)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "doRealPlay, auto:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nv;->a()V

    return-void
.end method

.method public a(ZI)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;ZI)V

    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/lo;->d()V

    :cond_11
    return-void
.end method

.method public b(ZI)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;ZI)V

    return-void
.end method

.method public c()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    if-eqz v0, :cond_10

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    :cond_10
    return-void
.end method

.method public d()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/lo;->e()V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.AnonymousClass3.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView$3$1)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->f(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)J

    move-result-wide v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->g(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/VideoView;->getCurrentPosition()I

    move-result v0

    int-to-long v8, v0

    invoke-interface/range {v1 .. v9}, Lcom/huawei/openalliance/ad/ppskit/lo;->c(JJJJ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView$4)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nk;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(II)V
    .registers 11

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object p1

    if-eqz p1, :cond_30

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object p1

    if-nez p1, :cond_14

    const-wide/16 v0, 0x0

    :goto_12
    move-wide v6, v0

    goto :goto_20

    :cond_14
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result p1

    int-to-long v0, p1

    goto :goto_12

    :goto_20
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->i(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Landroid/content/Context;

    move-result-object v3

    int-to-long v4, p2

    invoke-interface/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(Landroid/content/Context;JJ)V

    :cond_30
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 10

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_19

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "onMediaStart: %s"

    invoke-static {p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_19
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->j(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Z

    move-result p1

    if-eqz p1, :cond_27

    return-void

    :cond_27
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;Z)Z

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    int-to-long v0, p2

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;J)J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->k(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object p1

    if-lez p2, :cond_4c

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/lo;->b()V

    return-void

    :cond_4c
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/lo;->a()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nv;->e()J

    move-result-wide v1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nv;->d()J

    move-result-wide v3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)J

    move-result-wide v5

    invoke-interface/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(JJJ)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->l(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    return-void
.end method

.method public c(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->m(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    return-void
.end method

.method public d(Lcom/huawei/openalliance/ad/ppskit/mh;I)V
    .registers 9

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;IZ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object p1

    if-eqz p1, :cond_24

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/lo;

    move-result-object v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$4;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->i(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Landroid/content/Context;

    move-result-object v1

    int-to-long v2, p2

    move-wide v4, v2

    invoke-interface/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/lo;->a(Landroid/content/Context;JJ)V

    :cond_24
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView$5)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nh;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->r()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onBufferingStart"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$5;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->h(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/nv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nv;->b()V

    return-void
.end method

.method public a(I)V
    .registers 2

    return-void
.end method

.method public b()V
    .registers 1

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView$6)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ni;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    const/4 v1, 0x0

    invoke-static {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;IZ)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->o(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    move-result-object v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->o(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;->a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V

    :cond_17
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    iget-boolean p2, p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedMediaView;->e:Z

    if-nez p2, :cond_30

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_30

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$6;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/e;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/e;->k()V

    :cond_30
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView.a (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandVideoView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView$a;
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
