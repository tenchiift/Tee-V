###### Class com.huawei.hms.ads.fo (com.huawei.hms.ads.fo)
.class public abstract Lcom/huawei/hms/ads/fo;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fs;


# instance fields
.field private A:Z

.field protected B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field protected C:Lcom/huawei/hms/ads/ec;

.field protected D:Z

.field private E:Z

.field protected F:J

.field private G:Lcom/huawei/hms/ads/jn;

.field protected I:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/kc;",
            ">;"
        }
    .end annotation
.end field

.field protected L:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field protected S:Z

.field protected Z:Lcom/huawei/openalliance/ad/constant/b;

.field protected a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

.field protected b:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

.field protected c:I

.field protected d:Ljava/lang/String;

.field protected e:Landroid/content/Context;

.field private h:Lcom/huawei/hms/ads/ha;

.field private i:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/ka;",
            ">;"
        }
    .end annotation
.end field

.field private j:Lcom/huawei/openalliance/ad/inter/listeners/b;

.field private k:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

.field private l:Z

.field private m:Z

.field private n:Z

.field private o:Z

.field private final p:Ljava/lang/String;

.field private q:Z

.field private r:Z

.field private s:Z

.field private t:Lcom/huawei/openalliance/ad/inter/listeners/a;

.field private u:Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;

.field private v:Landroid/os/CountDownTimer;

.field private w:Ljava/lang/String;

.field private x:J

.field private y:J

.field private z:I


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ka;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/go;

    invoke-direct {v0}, Lcom/huawei/hms/ads/go;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->l:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->m:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->n:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->S:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->o:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "load_timeout_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/fo;->p:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->q:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->r:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->s:Z

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/huawei/hms/ads/fo;->x:J

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lcom/huawei/hms/ads/fo;->y:J

    iput-wide v1, p0, Lcom/huawei/hms/ads/fo;->F:J

    iput v0, p0, Lcom/huawei/hms/ads/fo;->z:I

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->D:Z

    new-instance v1, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;-><init>()V

    iput-object v1, p0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->A:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->E:Z

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/fo;->i:Ljava/lang/ref/WeakReference;

    invoke-interface {p1}, Lcom/huawei/hms/ads/ka;->getAdType()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/fo;->c:I

    invoke-interface {p1}, Lcom/huawei/hms/ads/ka;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-direct {p0}, Lcom/huawei/hms/ads/fo;->n()V

    return-void
.end method

.method private B(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 7

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->S:Z

    if-eqz v0, :cond_35

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->o:Z

    if-nez v0, :cond_9

    goto :goto_35

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    if-nez v0, :cond_e

    goto :goto_35

    :cond_e
    const-string v0, "AdMediator"

    const-string v1, "reportSplashCostTime"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->o:Z

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->d()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    iget-wide v1, p0, Lcom/huawei/hms/ads/fo;->x:J

    iget-wide v3, p0, Lcom/huawei/hms/ads/fo;->F:J

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->V(JJ)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->w:Ljava/lang/String;

    iget v2, p0, Lcom/huawei/hms/ads/fo;->c:I

    iget-object v3, p0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-static {v0, v1, v2, p1, v3}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Ljava/lang/String;ILcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;)V

    :cond_35
    :goto_35
    return-void
.end method

.method public static synthetic B(Lcom/huawei/hms/ads/fo;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/fo;->o:Z

    return p0
.end method

.method private C(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_18

    :cond_3
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->m()V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    if-eqz v0, :cond_18

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    const-string v1, "updateContentOnAdLoad"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    :cond_18
    :goto_18
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fo;)Lcom/huawei/hms/ads/jn;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/fo;->G:Lcom/huawei/hms/ads/jn;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fo;Lcom/huawei/hms/ads/jn;)Lcom/huawei/hms/ads/jn;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->G:Lcom/huawei/hms/ads/jn;

    return-object p1
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fo;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->w:Ljava/lang/String;

    return-object p1
.end method

.method private Code(IILcom/huawei/openalliance/ad/uriaction/q;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)V
    .registers 17

    const/4 v0, 0x1

    invoke-direct {p0, p4, v0, v0}, Lcom/huawei/hms/ads/fo;->Code(Ljava/lang/Long;IZ)V

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/utils/bb;->V(Lcom/huawei/hms/ads/gb;)[I

    move-result-object v9

    move v3, p1

    move v4, p2

    move-object v7, p5

    move/from16 v6, p6

    invoke-static/range {v1 .. v9}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    iget-boolean p1, p0, Lcom/huawei/hms/ads/fo;->A:Z

    if-eqz p1, :cond_30

    const-string p1, "AdMediator"

    const-string p2, "onDoActionSucc hasShowFinish"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_30
    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->A:Z

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->S()V

    return-void
.end method

.method private Code(ILjava/lang/String;Ljava/lang/Long;)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p3, p1, v0}, Lcom/huawei/hms/ads/fo;->Code(Ljava/lang/Long;IZ)V

    iget-boolean p1, p0, Lcom/huawei/hms/ads/fo;->A:Z

    if-eqz p1, :cond_e

    const-string p1, "AdMediator"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fo;->A:Z

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;)V

    return-void
.end method

.method private Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 9

    const-string v0, "AdMediator"

    new-instance v1, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    if-nez p5, :cond_e

    new-instance p5, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;-><init>()V

    :cond_e
    iget v2, p0, Lcom/huawei/hms/ads/fo;->c:I

    invoke-virtual {p5, v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->d(I)V

    invoke-virtual {v1, p5}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(I)V

    invoke-virtual {v1, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->F(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(I)V

    const/4 p2, 0x1

    const/4 p3, 0x0

    :try_start_3a
    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p4

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->V(I)V
    :try_end_41
    .catch Ljava/lang/NumberFormatException; {:try_start_3a .. :try_end_41} :catch_42

    goto :goto_54

    :catch_42
    move-exception p4

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p4

    new-array p5, p2, [Ljava/lang/Object;

    aput-object p4, p5, p3

    const-string p4, "setShowMode error%s"

    invoke-static {v0, p4, p5}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_54
    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->b()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object p4

    if-eqz p4, :cond_80

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->b()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object p4

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code()Ljava/util/List;

    move-result-object p4

    if-eqz p4, :cond_80

    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p5

    if-nez p5, :cond_80

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p5

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p5, p2, p3

    const-string p5, "setSlotId: %s"

    invoke-static {v0, p5, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p4, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Z(Ljava/lang/String;)V

    :cond_80
    if-eqz p1, :cond_90

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p1

    const-string p2, "rptSplashFailedEvt"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p3, p4, p4}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    :cond_90
    return-void
.end method

.method private Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->Code(I)V

    if-eqz p2, :cond_2c

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->S(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->F(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->C(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/beans/inner/AnalysisEventReport;->I(I)V

    :cond_2c
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p1

    const-string p2, "rptStartSpareSplashAd"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x0

    invoke-virtual {p1, p2, p3, v0, v0}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fo;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;->S(I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fo;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/hms/ads/fo;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;->C(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    return-void
.end method

.method private Code(Lcom/huawei/hms/ads/kc;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/ka;)V
    .registers 7

    const-string v0, "AdMediator"

    if-eqz p2, :cond_1d

    if-eqz p1, :cond_1d

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    if-eqz v1, :cond_1d

    const-string v1, "initOmsdkResource"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    const/4 v2, 0x1

    invoke-interface {v0, v1, p2, p3, v2}, Lcom/huawei/hms/ads/ha;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/gk;Z)V

    iget-object p2, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/kc;->Code(Lcom/huawei/hms/ads/ha;)V

    return-void

    :cond_1d
    const-string p1, "there is no splash ad or adView is null"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;)V
    .registers 4

    new-instance v0, Lcom/huawei/hms/ads/fo$4;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/hms/ads/fo$4;-><init>(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;)V

    sget-object p1, Lcom/huawei/openalliance/ad/utils/g$a;->C:Lcom/huawei/openalliance/ad/utils/g$a;

    const/4 p2, 0x0

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;Lcom/huawei/openalliance/ad/utils/g$a;Z)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 6

    if-eqz p1, :cond_29

    const-string v0, "AdMediator"

    const-string v1, "use spare ad"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->S:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/hms/ads/fo;->w:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/huawei/hms/ads/fo;->F:J

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fo;->S(I)V

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S(Z)V

    new-instance v0, Lcom/huawei/hms/ads/fo$6;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/hms/ads/fo$6;-><init>(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/fo;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_29
    return-void
.end method

.method private Code(Ljava/lang/Long;IZ)V
    .registers 8

    if-eqz p1, :cond_10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    const/16 v0, 0x64

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/huawei/hms/ads/fo;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/fo;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fo;->l:Z

    return p1
.end method

.method private F(I)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->L:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_1e

    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/hms/ads/fo;->w:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->d()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/huawei/hms/ads/fo;->L:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-object v1, p0

    move v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/huawei/hms/ads/fo;->Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object p1, v1, Lcom/huawei/hms/ads/fo;->j:Lcom/huawei/openalliance/ad/inter/listeners/b;

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/listeners/m;

    if-eqz v0, :cond_1f

    const/4 v0, -0x6

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/inter/listeners/b;->Code(I)V

    return-void

    :cond_1e
    move-object v1, p0

    :cond_1f
    return-void
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/fo;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/hms/ads/fo;->l:Z

    return p0
.end method

.method private S(I)V
    .registers 15

    const/4 v0, -0x6

    if-ne p1, v0, :cond_13

    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/hms/ads/fo;->w:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->d()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/huawei/hms/ads/fo;->L:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-object v1, p0

    move v3, p1

    invoke-direct/range {v1 .. v6}, Lcom/huawei/hms/ads/fo;->Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    goto :goto_24

    :cond_13
    move-object v1, p0

    move v3, p1

    iget-object v8, v1, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v10, v1, Lcom/huawei/hms/ads/fo;->w:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->d()Ljava/lang/String;

    move-result-object v11

    iget-object v12, v1, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-object v7, v1

    move v9, v3

    invoke-direct/range {v7 .. v12}, Lcom/huawei/hms/ads/fo;->Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :goto_24
    invoke-virtual {p0, v3}, Lcom/huawei/hms/ads/fo;->B(I)V

    return-void
.end method

.method private S(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    if-nez v0, :cond_5

    goto :goto_32

    :cond_5
    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_1d

    const/4 p1, 0x1

    sget-object v0, Lcom/huawei/hms/ads/hy;->Z:Lcom/huawei/hms/ads/hy;

    const/4 v1, 0x0

    invoke-static {v1, p1, v0}, Lcom/huawei/hms/ads/hz;->Code(FZLcom/huawei/hms/ads/hy;)Lcom/huawei/hms/ads/hz;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/hv;->Code(Lcom/huawei/hms/ads/hz;)V

    return-void

    :cond_1d
    if-eqz p1, :cond_32

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_32

    :cond_2d
    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    invoke-interface {p1}, Lcom/huawei/hms/ads/hq;->L()V

    :cond_32
    :goto_32
    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/fo;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/hms/ads/fo;->x:J

    return-wide v0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;->B(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method private V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fo;->q:Z

    return-void
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/fo;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fo;->o:Z

    return p1
.end method

.method public static synthetic Z(Lcom/huawei/hms/ads/fo;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/fo;->p:Ljava/lang/String;

    return-object p0
.end method

.method private n()V
    .registers 2

    new-instance v0, Lcom/huawei/hms/ads/fo$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/fo$1;-><init>(Lcom/huawei/hms/ads/fo;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method private o()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Lcom/huawei/hms/ads/gb;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private p()V
    .registers 6

    iget-wide v0, p0, Lcom/huawei/hms/ads/fo;->y:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_9

    goto :goto_d

    :cond_9
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    :goto_d
    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v2, v0, v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z(J)V

    return-void
.end method

.method private q()V
    .registers 7

    new-instance v0, Lcom/huawei/hms/ads/fo$7;

    const-wide/16 v2, 0x7d0

    const-wide/16 v4, 0x1f4

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/huawei/hms/ads/fo$7;-><init>(Lcom/huawei/hms/ads/fo;JJ)V

    iput-object v0, v1, Lcom/huawei/hms/ads/fo;->v:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method private r()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->q:Z

    return v0
.end method

.method private s()V
    .registers 6

    const-string v0, "AdMediator"

    const-string v1, "onAdEnd"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    :try_start_8
    iget-boolean v3, p0, Lcom/huawei/hms/ads/fo;->E:Z

    if-eqz v3, :cond_14

    const-string v1, "already end"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_12
    move-exception v1

    goto :goto_2d

    :cond_14
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v2, p0, Lcom/huawei/hms/ads/fo;->E:Z

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->G:Lcom/huawei/hms/ads/jn;

    if-eqz v1, :cond_20

    invoke-virtual {v1}, Lcom/huawei/hms/ads/jn;->V()V

    :cond_20
    invoke-static {}, Lcom/huawei/hms/ads/g;->V()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v1

    if-eqz v1, :cond_2c

    iget v3, p0, Lcom/huawei/hms/ads/fo;->c:I

    const/4 v4, 0x0

    invoke-interface {v1, v3, v4}, Lcom/huawei/hms/ads/uiengine/d;->V(ILandroid/os/Bundle;)V
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_12

    :cond_2c
    return-void

    :goto_2d
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "end err: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public B()V
    .registers 4

    iget-wide v0, p0, Lcom/huawei/hms/ads/fo;->F:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v1, 0xa

    const-string v2, "onWhyThisAd hasShowFinish"

    invoke-direct {p0, v1, v2, v0}, Lcom/huawei/hms/ads/fo;->Code(ILjava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->h()Lcom/huawei/hms/ads/kc;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->F()V

    :cond_16
    return-void
.end method

.method public B(I)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->o:Z

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->I(I)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;->B(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public C()V
    .registers 4

    iget-wide v0, p0, Lcom/huawei/hms/ads/fo;->F:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/16 v1, 0xb

    const-string v2, "feedback hasShowFinish"

    invoke-direct {p0, v1, v2, v0}, Lcom/huawei/hms/ads/fo;->Code(ILjava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->h()Lcom/huawei/hms/ads/kc;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->D()V

    :cond_16
    return-void
.end method

.method public C(I)V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/ka;->I(I)V

    :cond_9
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/ka;)Lcom/huawei/hms/ads/kc;
    .registers 7

    if-eqz p1, :cond_47

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v0

    invoke-interface {p2, v0}, Lcom/huawei/hms/ads/ka;->V(I)Lcom/huawei/hms/ads/kc;

    move-result-object v0

    if-eqz v0, :cond_46

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/kc;->setAdContent(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-interface {v0, p0}, Lcom/huawei/hms/ads/kc;->setAdMediator(Lcom/huawei/hms/ads/fs;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_20

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_43

    :cond_20
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aq()I

    move-result v1

    if-lez v1, :cond_2b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aq()I

    move-result v1

    goto :goto_2c

    :cond_2b
    const/4 v1, 0x0

    :goto_2c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ar()I

    move-result v2

    const/16 v3, 0x7d0

    if-lt v2, v3, :cond_39

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ar()I

    move-result v2

    goto :goto_3f

    :cond_39
    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/ec;->V()I

    move-result v2

    :goto_3f
    add-int/2addr v1, v2

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/kc;->setDisplayDuration(I)V

    :cond_43
    invoke-direct {p0, v0, p1, p2}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/kc;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/ka;)V

    :cond_46
    return-object v0

    :cond_47
    const/4 p1, 0x0

    return-object p1
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/hms/ads/fo;->z:I

    return-void
.end method

.method public Code(II)V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->h()Lcom/huawei/hms/ads/kc;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/kc;->Code(II)V

    :cond_9
    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->A:Z

    if-eqz v0, :cond_e

    return-void

    :cond_e
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->A:Z

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v2, 0x0

    invoke-static {v0, v1, p1, p2, v2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/util/List;)V

    iget-wide p1, p0, Lcom/huawei/hms/ads/fo;->F:J

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x3

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/hms/ads/fo;->Code(Ljava/lang/Long;IZ)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void
.end method

.method public Code(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/hms/ads/fo;->y:J

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->b:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->u:Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->k:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 9

    new-instance v0, Lcom/huawei/hms/ads/fo$3;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/fo$3;-><init>(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v1

    const/4 v0, 0x0

    if-eqz v1, :cond_58

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->b()I

    move-result v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    if-nez v4, :cond_20

    const/4 v4, 0x1

    goto :goto_21

    :cond_20
    const/4 v4, 0x0

    :goto_21
    invoke-interface {v1, v3, v4}, Lcom/huawei/hms/ads/ka;->Code(IZ)V

    invoke-interface {v1}, Lcom/huawei/hms/ads/ka;->V()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_58

    iget-object v3, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->F()I

    move-result v3

    invoke-interface {v1, p1, v3}, Lcom/huawei/hms/ads/ka;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/hms/ads/jf;->C(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/hms/ads/jf;->S(Ljava/lang/String;)I

    move-result v4

    move v6, v2

    move v2, v3

    move v3, v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->au()Ljava/lang/String;

    move-result-object v4

    if-ne v5, v6, :cond_50

    goto :goto_51

    :cond_50
    const/4 v5, 0x0

    :goto_51
    invoke-interface {v1, p1}, Lcom/huawei/hms/ads/ka;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface/range {v1 .. v6}, Lcom/huawei/hms/ads/ka;->Code(IILjava/lang/String;ZLjava/lang/Integer;)V

    :cond_58
    sget-object p1, Lcom/huawei/openalliance/ad/constant/b;->I:Lcom/huawei/openalliance/ad/constant/b;

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->Z:Lcom/huawei/openalliance/ad/constant/b;

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->v:Landroid/os/CountDownTimer;

    if-eqz p1, :cond_63

    invoke-virtual {p1}, Landroid/os/CountDownTimer;->cancel()V

    :cond_63
    const-string p1, "AdMediator"

    const-string v1, "ad loaded"

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/huawei/hms/ads/fo;->F:J

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->j:Lcom/huawei/openalliance/ad/inter/listeners/b;

    if-eqz p1, :cond_77

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/listeners/b;->Code()V

    :cond_77
    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->k:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    if-eqz p1, :cond_7c

    nop

    :cond_7c
    invoke-direct {p0}, Lcom/huawei/hms/ads/fo;->p()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->L()V

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/ec;->k()Z

    move-result p1

    if-nez p1, :cond_8e

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1, p1, v0}, Lcom/huawei/hms/ads/fo;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    :cond_8e
    const/16 p1, 0xc8

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/fo;->B(I)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V
    .registers 12

    invoke-direct {p0}, Lcom/huawei/hms/ads/fo;->s()V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->k()Z

    move-result v0

    const-string v1, "AdMediator"

    if-nez v0, :cond_13

    const-string p1, "onAdShowEnd - use old adshow event"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_13
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v2, v3, v0

    const-string v2, "onAdShowEnd duration: %d showRatio: %d"

    invoke-static {v1, v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v2, p1, p2, p3, p4}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V

    if-eqz p1, :cond_65

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v2

    if-eqz v2, :cond_5f

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->S()J

    move-result-wide v5

    cmp-long v3, p2, v5

    if-ltz v3, :cond_51

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->F()I

    move-result v2

    if-lt p4, v2, :cond_51

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p0, p1, p2, p3, v4}, Lcom/huawei/hms/ads/fo;->Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V

    return-void

    :cond_51
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object p1

    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v4

    const-string p1, "duration or show ratio is invalid for showId %s"

    invoke-static {v1, p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_5f
    const-string p1, "onAdShowEnd - metaData is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_65
    const-string p1, "onAdShowEnd - content record is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->t:Lcom/huawei/openalliance/ad/inter/listeners/a;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->j:Lcom/huawei/openalliance/ad/inter/listeners/b;

    return-void
.end method

.method public Code(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Z)V
    .registers 13

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->V()Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;

    move-result-object v0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/utils/c;->Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z

    move-result v0

    invoke-direct {p0}, Lcom/huawei/hms/ads/fo;->r()Z

    move-result v1

    const-string v2, "AdMediator"

    if-eqz v1, :cond_24

    if-eqz v0, :cond_1e

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->Code()Z

    move-result v1

    if-eqz v1, :cond_24

    :cond_1e
    const-string p1, "show event already reported before, ignore this"

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_24
    invoke-direct {p0}, Lcom/huawei/hms/ads/fo;->o()Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v4, 0x1

    if-eqz v3, :cond_47

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v3

    iget-object v5, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v3, v6, v7

    aput-object v5, v6, v4

    const/4 v3, 0x2

    aput-object v1, v6, v3

    const-string v3, "slotId: %s, contentId: %s, slot pos: %s"

    invoke-static {v2, v3, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_47
    new-instance v2, Lcom/huawei/hms/ads/jg$a;

    invoke-direct {v2}, Lcom/huawei/hms/ads/jg$a;-><init>()V

    if-eqz p4, :cond_59

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p4

    invoke-virtual {v2, p4}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    :cond_59
    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_62

    invoke-virtual {v2, v1}, Lcom/huawei/hms/ads/jg$a;->I(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    :cond_62
    invoke-virtual {v2, p1}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Long;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/hms/ads/jg$a;->V(Ljava/lang/Integer;)Lcom/huawei/hms/ads/jg$a;

    move-result-object p1

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/b;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/hms/ads/jg$a;->Code(Ljava/lang/String;)Lcom/huawei/hms/ads/jg$a;

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/jg$a;->Code()Lcom/huawei/hms/ads/jg;

    move-result-object p3

    invoke-static {p1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/jg;)V

    if-eqz v0, :cond_89

    invoke-virtual {p0, v4}, Lcom/huawei/hms/ads/fo;->Code(Z)V

    :cond_89
    invoke-direct {p0}, Lcom/huawei/hms/ads/fo;->r()Z

    move-result p1

    if-eqz p1, :cond_90

    goto :goto_a6

    :cond_90
    invoke-direct {p0, v4}, Lcom/huawei/hms/ads/fo;->V(Z)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->t:Lcom/huawei/openalliance/ad/inter/listeners/a;

    if-eqz p1, :cond_9a

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/listeners/a;->Code()V

    :cond_9a
    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->u:Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;

    if-eqz p1, :cond_9f

    nop

    :cond_9f
    iget-object p1, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    if-eqz p1, :cond_a6

    invoke-interface {p1}, Lcom/huawei/hms/ads/hq;->D()V

    :cond_a6
    :goto_a6
    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fo;->r:Z

    return-void
.end method

.method public Code()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->r:Z

    return v0
.end method

.method public Code(IILcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)Z
    .registers 15

    const-string v1, "AdMediator"

    const-string v2, "onTouch"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_1a

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_1c

    :cond_1a
    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    :goto_1c
    new-instance v2, Ljava/util/HashMap;

    const/4 v7, 0x0

    invoke-direct {v2, v7}, Ljava/util/HashMap;-><init>(I)V

    invoke-static {v1, p3, v2}, Lcom/huawei/openalliance/ad/uriaction/r;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v3

    instance-of v2, v3, Lcom/huawei/openalliance/ad/uriaction/e;

    if-eqz v2, :cond_32

    new-instance v2, Lcom/huawei/hms/ads/fo$9;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/fo$9;-><init>(Lcom/huawei/hms/ads/fo;)V

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/uriaction/q;->Code(Lcom/huawei/hms/ads/jq;)V

    :cond_32
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v2

    if-eqz v2, :cond_54

    const/16 v2, 0x12

    if-ne v2, p6, :cond_49

    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_49

    check-cast v1, Landroid/app/Activity;

    sget v2, Lcom/huawei/hms/ads/splash/R$anim;->hiad_open:I

    sget v4, Lcom/huawei/hms/ads/splash/R$anim;->hiad_close:I

    invoke-virtual {v1, v2, v4}, Landroid/app/Activity;->overridePendingTransition(II)V

    :cond_49
    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/huawei/hms/ads/fo;->Code(IILcom/huawei/openalliance/ad/uriaction/q;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)V

    const/4 v1, 0x1

    goto :goto_55

    :cond_54
    const/4 v1, 0x0

    :goto_55
    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/inter/d;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/d;

    move-result-object v2

    invoke-virtual {v2, v7}, Lcom/huawei/openalliance/ad/inter/d;->Code(Z)V

    return v1
.end method

.method public D()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    if-eqz v0, :cond_e

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    const-string v1, "resetDisplayDateAndCount"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    :cond_e
    return-void
.end method

.method public F()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    iget-wide v1, p0, Lcom/huawei/hms/ads/fo;->x:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->I(JJ)V

    return-void
.end method

.method public I()Lcom/huawei/openalliance/ad/inter/listeners/b;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->j:Lcom/huawei/openalliance/ad/inter/listeners/b;

    return-object v0
.end method

.method public I(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ad failed:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AdMediator"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->n:Z

    if-eqz v0, :cond_1d

    const-string p1, "ad is already failed"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1d
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->n:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/fo;->F:J

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->j:Lcom/huawei/openalliance/ad/inter/listeners/b;

    if-eqz v0, :cond_2d

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/inter/listeners/b;->Code(I)V

    :cond_2d
    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->k:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    if-eqz v0, :cond_38

    invoke-static {p1}, Lcom/huawei/hms/ads/ci;->Code(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;->onAdFailedToLoad(I)V

    :cond_38
    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/fo;->s()V

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;->S(I)V

    return-void
.end method

.method public abstract I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
.end method

.method public L()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->s:Z

    if-eqz v0, :cond_5

    goto :goto_16

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->s:Z

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/huawei/hms/ads/hq;->L()V

    :cond_16
    :goto_16
    return-void
.end method

.method public S()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->t:Lcom/huawei/openalliance/ad/inter/listeners/a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/a;->V()V

    :cond_7
    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->u:Lcom/huawei/hms/ads/splash/SplashAdDisplayListener;

    if-eqz v0, :cond_c

    nop

    :cond_c
    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;)V

    return-void
.end method

.method public V()Lcom/huawei/openalliance/ad/constant/b;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->Z:Lcom/huawei/openalliance/ad/constant/b;

    return-object v0
.end method

.method public V(I)V
    .registers 6

    const-string v0, "AdMediator"

    const-string v1, "toShowSpare"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ap()Z

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    if-nez v0, :cond_14

    goto :goto_2f

    :cond_14
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/ec;->I()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/huawei/hms/ads/fo$2;

    invoke-direct {v2, p0, p1}, Lcom/huawei/hms/ads/fo$2;-><init>(Lcom/huawei/hms/ads/fo;I)V

    const-class p1, Ljava/lang/String;

    const-string v3, "getSpareSplashAd"

    invoke-virtual {v0, v3, v1, v2, p1}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void

    :cond_2f
    :goto_2f
    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/fo;->I(I)V

    invoke-interface {p0}, Lcom/huawei/hms/ads/fs;->m()V

    return-void
.end method

.method public V(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/hms/ads/fo;->x:J

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 12

    const-string v0, "showAdContent"

    const-string v1, "AdMediator"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->b:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    if-eqz v0, :cond_22

    const-string v0, "set verifyConfig."

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->b:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getData()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->q(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->b:Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getUserId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r(Ljava/lang/String;)V

    :cond_22
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->D:Z

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_2d

    return v3

    :cond_2d
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v4

    new-array v5, v0, [Ljava/lang/Object;

    aput-object v4, v5, v3

    const-string v4, "showAdContent, getTemplateIdV3 = %s"

    invoke-static {v1, v4, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    if-nez v4, :cond_67

    iput-object v5, p0, Lcom/huawei/hms/ads/fo;->I:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0, p1, v2}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/ka;)Lcom/huawei/hms/ads/kc;

    move-result-object v1

    if-nez v1, :cond_4a

    return v3

    :cond_4a
    iget-object v3, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    if-eqz v3, :cond_51

    invoke-interface {v3}, Lcom/huawei/hms/ads/hl;->Z()V

    :cond_51
    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;->S(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/ka;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, v1, p1}, Lcom/huawei/hms/ads/ka;->Code(Lcom/huawei/hms/ads/kc;Ljava/lang/Integer;)V

    invoke-interface {v1}, Lcom/huawei/hms/ads/kc;->V()V

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/fo;->I:Ljava/lang/ref/WeakReference;

    goto/16 :goto_f5

    :cond_67
    instance-of v4, v2, Lcom/huawei/openalliance/ad/views/PPSSplashView;

    if-nez v4, :cond_71

    const-string p1, "not PPSSplashView"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_71
    iget-object v4, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/hms/ads/g;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/uiengine/IRemoteCreator;

    move-result-object v4

    if-eqz v4, :cond_108

    new-instance v6, Lcom/huawei/hms/ads/cg;

    invoke-interface {v2}, Lcom/huawei/hms/ads/ka;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7, p0, p1}, Lcom/huawei/hms/ads/cg;-><init>(Landroid/content/Context;Lcom/huawei/hms/ads/fs;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v7, "audioFocusType"

    invoke-interface {v2}, Lcom/huawei/hms/ads/ka;->getAudioFocusType()I

    move-result v8

    invoke-virtual {p1, v7, v8}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    move-object v7, v2

    check-cast v7, Lcom/huawei/openalliance/ad/views/PPSSplashView;

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getMediaNameResId()I

    move-result v8

    const-string v9, "mediaNameResId"

    invoke-virtual {p1, v9, v8}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v8, "logoResId"

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/views/PPSSplashView;->getLogoResId()I

    move-result v7

    invoke-virtual {p1, v8, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v7, "content"

    iget-object v8, p0, Lcom/huawei/hms/ads/fo;->d:Ljava/lang/String;

    invoke-virtual {p1, v7, v8}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->b()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v7

    if-eqz v7, :cond_d0

    const-string v8, "orientation"

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V()I

    move-result v9

    invoke-virtual {p1, v8, v9}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->f()Ljava/lang/Integer;

    move-result-object v8

    if-eqz v8, :cond_ca

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->f()Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_cb

    :cond_ca
    const/4 v7, 0x1

    :goto_cb
    const-string v8, "endMode"

    invoke-virtual {p1, v8, v7}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_d0
    :try_start_d0
    invoke-interface {v4, p1, v6}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->newSplashTemplateView(Landroid/os/Bundle;Lcom/huawei/hms/ads/uiengine/ISplashApi;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->unwrap(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    if-nez p1, :cond_e4

    const-string p1, "templateView is null;"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :catchall_e2
    move-exception p1

    goto :goto_f6

    :cond_e4
    iput-object v5, p0, Lcom/huawei/hms/ads/fo;->h:Lcom/huawei/hms/ads/ha;

    invoke-interface {v2, p1}, Lcom/huawei/hms/ads/ka;->Code(Landroid/view/View;)V

    invoke-static {p1}, Lcom/huawei/hms/ads/dynamic/ObjectWrapper;->wrap(Ljava/lang/Object;)Lcom/huawei/hms/ads/dynamic/IObjectWrapper;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->d:Ljava/lang/String;

    invoke-interface {v4, p1, v2}, Lcom/huawei/hms/ads/uiengine/IRemoteCreator;->bindData(Lcom/huawei/hms/ads/dynamic/IObjectWrapper;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/fo;->q()V
    :try_end_f5
    .catchall {:try_start_d0 .. :try_end_f5} :catchall_e2

    :goto_f5
    return v0

    :goto_f6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v3

    const-string p1, "create splashTemplateView err: %s"

    invoke-static {v1, p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v3

    :cond_108
    const-string p1, "Creator is null"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method

.method public Z()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/fo;->z:I

    return v0
.end method

.method public Z(I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fo;->F(I)V

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    :try_start_3
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->I()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->L(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_19

    :cond_12
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object p1

    goto :goto_46

    :catchall_17
    move-exception p1

    goto :goto_4f

    :cond_19
    :goto_19
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "content_id"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "templateId"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "slotid"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "apiVer"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_46
    new-instance v0, Lcom/huawei/hms/ads/fo$8;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/fo$8;-><init>(Lcom/huawei/hms/ads/fo;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V
    :try_end_4e
    .catchall {:try_start_3 .. :try_end_4e} :catchall_17

    return-void

    :goto_4f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "AdMediator"

    const-string v1, "onMaterialLoadFailed err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public a()V
    .registers 4

    const-string v0, "notifyAdDismissed"

    const-string v1, "AdMediator"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->m:Z

    if-eqz v0, :cond_11

    const-string v0, "ad already dismissed"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fo;->m:Z

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->j:Lcom/huawei/openalliance/ad/inter/listeners/b;

    if-eqz v0, :cond_1b

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/listeners/b;->V()V

    :cond_1b
    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->k:Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Lcom/huawei/hms/ads/splash/SplashView$SplashAdLoadListener;->onAdDismissed()V

    :cond_22
    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3a

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/jk;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jk;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/16 v2, -0xa

    invoke-virtual {v0, v1, v2}, Lcom/huawei/hms/ads/jk;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    :cond_3a
    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->h()Lcom/huawei/hms/ads/kc;

    move-result-object v0

    if-eqz v0, :cond_43

    invoke-interface {v0}, Lcom/huawei/hms/ads/km;->destroyView()V

    :cond_43
    return-void
.end method

.method public b()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->g()Lcom/huawei/hms/ads/ka;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    invoke-interface {v0}, Lcom/huawei/hms/ads/ka;->getAdSlotParam()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v0

    if-eqz v0, :cond_17

    iget-object v1, p0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(Ljava/util/List;)V

    :cond_17
    return-object v0
.end method

.method public c()V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->b()Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    invoke-virtual {p0, v1}, Lcom/huawei/hms/ads/fo;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void

    :cond_b
    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    if-nez v2, :cond_10

    goto :goto_18

    :cond_10
    invoke-static {v2}, Lcom/huawei/openalliance/ad/inter/g;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/h;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/inter/h;->I()Ljava/lang/Integer;

    move-result-object v1

    :goto_18
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->I(Ljava/lang/Integer;)V

    new-instance v1, Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;->Code(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/huawei/hms/ads/fo;->x:J

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/beans/inner/BaseAdReqParam;->Code(J)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->B()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/hms/ads/fo;->w:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->V(Ljava/lang/String;)V

    iget v2, p0, Lcom/huawei/hms/ads/fo;->c:I

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;->Code(I)V

    invoke-direct {p0, v0, v1}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;)V

    return-void
.end method

.method public abstract d()Ljava/lang/String;
.end method

.method public e()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->a()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "AdMediator"

    const-string v3, "startAdLoadTimeoutTask - max load time: %d"

    invoke-static {v1, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lcom/huawei/hms/ads/fo$5;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/fo$5;-><init>(Lcom/huawei/hms/ads/fo;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/fo;->p:Ljava/lang/String;

    int-to-long v3, v0

    invoke-static {v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public f()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void
.end method

.method public g()Lcom/huawei/hms/ads/ka;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->i:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/ka;

    return-object v0
.end method

.method public h()Lcom/huawei/hms/ads/kc;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->I:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kc;

    return-object v0
.end method

.method public j()V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->A:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "AdMediator"

    const-string v3, "onDisplayTimeUp hasShowFinish: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fo;->A:Z

    if-eqz v0, :cond_18

    return-void

    :cond_18
    iput-boolean v1, p0, Lcom/huawei/hms/ads/fo;->A:Z

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ba;->V(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fo;->a()V

    return-void
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Y()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass1 (com.huawei.hms.ads.fo$1)
.class Lcom/huawei/hms/ads/fo$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$1;->Code:Lcom/huawei/hms/ads/fo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/fo$1;->Code:Lcom/huawei/hms/ads/fo;

    new-instance v1, Lcom/huawei/hms/ads/jn;

    iget-object v2, v0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/huawei/hms/ads/jn;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Lcom/huawei/hms/ads/jn;)Lcom/huawei/hms/ads/jn;

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$1;->Code:Lcom/huawei/hms/ads/fo;

    invoke-static {v0}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;)Lcom/huawei/hms/ads/jn;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/hms/ads/jn;->Code()V

    invoke-static {}, Lcom/huawei/hms/ads/g;->V()Lcom/huawei/hms/ads/uiengine/d;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$1;->Code:Lcom/huawei/hms/ads/fo;

    iget v1, v1, Lcom/huawei/hms/ads/fo;->c:I

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/uiengine/d;->Code(ILandroid/os/Bundle;)V
    :try_end_23
    .catchall {:try_start_0 .. :try_end_23} :catchall_24

    return-void

    :catchall_24
    move-exception v0

    goto :goto_27

    :cond_26
    return-void

    :goto_27
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "AdMediator"

    const-string v2, "inform err: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass2 (com.huawei.hms.ads.fo$2)
.class Lcom/huawei/hms/ads/fo$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/hms/ads/fo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    iput p2, p0, Lcom/huawei/hms/ads/fo$2;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance p1, Lcom/huawei/hms/ads/fo$2$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/fo$2$1;-><init>(Lcom/huawei/hms/ads/fo$2;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass2.AnonymousClass1 (com.huawei.hms.ads.fo$2$1)
.class Lcom/huawei/hms/ads/fo$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

.field final synthetic V:Lcom/huawei/hms/ads/fo$2;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$2;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iput-object p2, p0, Lcom/huawei/hms/ads/fo$2$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$2$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/hms/ads/fo;->d:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$2$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_5f

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lcom/huawei/hms/ads/fo;->F:J

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v2, v1, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    iget v1, v1, Lcom/huawei/hms/ads/fo$2;->Code:I

    invoke-static {v2, v1}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;I)V

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    iput-object v0, v1, Lcom/huawei/hms/ads/fo;->B:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    new-instance v1, Lcom/huawei/hms/ads/fo$2$1$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/hms/ads/fo$2$1$1;-><init>(Lcom/huawei/hms/ads/fo$2$1;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    invoke-virtual {v1, v0}, Lcom/huawei/hms/ads/fo;->V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v0

    if-nez v0, :cond_5e

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    const/16 v1, 0x1f1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fo;->I(I)V

    :goto_57
    iget-object v0, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->m()V

    :cond_5e
    return-void

    :cond_5f
    iget-object v0, p0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v1, v0, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    iget v0, v0, Lcom/huawei/hms/ads/fo$2;->Code:I

    invoke-virtual {v1, v0}, Lcom/huawei/hms/ads/fo;->I(I)V

    goto :goto_57
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass2.AnonymousClass1.RunnableC01131 (com.huawei.hms.ads.fo$2$1$1)
.class Lcom/huawei/hms/ads/fo$2$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field final synthetic V:Lcom/huawei/hms/ads/fo$2$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$2$1;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$2$1$1;->V:Lcom/huawei/hms/ads/fo$2$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/fo$2$1$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$2$1$1;->V:Lcom/huawei/hms/ads/fo$2$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$2$1;->V:Lcom/huawei/hms/ads/fo$2;

    iget-object v1, v0, Lcom/huawei/hms/ads/fo$2;->V:Lcom/huawei/hms/ads/fo;

    iget-object v2, v1, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/fo$2$1$1;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget v0, v0, Lcom/huawei/hms/ads/fo$2;->Code:I

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass3 (com.huawei.hms.ads.fo$3)
.class Lcom/huawei/hms/ads/fo$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field final synthetic V:Lcom/huawei/hms/ads/fo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$3;->V:Lcom/huawei/hms/ads/fo;

    iput-object p2, p0, Lcom/huawei/hms/ads/fo$3;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$3;->V:Lcom/huawei/hms/ads/fo;

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$3;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass4 (com.huawei.hms.ads.fo$4)
.class Lcom/huawei/hms/ads/fo$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

.field final synthetic I:Lcom/huawei/hms/ads/fo;

.field final synthetic V:Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iput-object p2, p0, Lcom/huawei/hms/ads/fo$4;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    iput-object p3, p0, Lcom/huawei/hms/ads/fo$4;->V:Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object v1, v0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    if-nez v1, :cond_7

    return-void

    :cond_7
    iget-object v3, p0, Lcom/huawei/hms/ads/fo$4;->Code:Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4;->V:Lcom/huawei/openalliance/ad/beans/inner/SplashAdReqParam;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/huawei/hms/ads/fo$4$1;

    invoke-direct {v5, p0}, Lcom/huawei/hms/ads/fo$4$1;-><init>(Lcom/huawei/hms/ads/fo$4;)V

    const-class v6, Ljava/lang/String;

    const-string v2, "reqSplashAd"

    invoke-static/range {v1 .. v6}, Lcom/huawei/hms/ads/jd;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/parameter/AdSlotParam;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass4.AnonymousClass1 (com.huawei.hms.ads.fo$4$1)
.class Lcom/huawei/hms/ads/fo$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fo$4;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$4;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p1, "onDownloaded, loadingTimeout:"

    const-string v0, "AdMediator"

    const-string v1, "onDownloaded"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object v1, v0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-static {v0}, Lcom/huawei/hms/ads/fo;->V(Lcom/huawei/hms/ads/fo;)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Code(JJ)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    monitor-enter v0

    :try_start_1f
    const-string v1, "AdMediator"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-static {p1}, Lcom/huawei/hms/ads/fo;->I(Lcom/huawei/hms/ads/fo;)Z

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-boolean v1, p1, Lcom/huawei/hms/ads/fo;->S:Z

    const/4 v2, 0x1

    if-nez v1, :cond_47

    iput-boolean v2, p1, Lcom/huawei/hms/ads/fo;->S:Z

    goto :goto_47

    :catchall_44
    move-exception p1

    goto/16 :goto_d6

    :cond_47
    :goto_47
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v1, 0xc8

    if-eq p1, v1, :cond_60

    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->V(Ljava/lang/Integer;)V

    :cond_60
    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-static {p1}, Lcom/huawei/hms/ads/fo;->I(Lcom/huawei/hms/ads/fo;)Z

    move-result p1

    if-nez p1, :cond_a1

    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-static {p1, v2}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Z)Z

    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-static {p1}, Lcom/huawei/hms/ads/fo;->Z(Lcom/huawei/hms/ads/fo;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    const-string p1, "AdMediator"

    const-string v1, "cancel loadTimeoutTask"

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object v1, p1, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-static {p1}, Lcom/huawei/hms/ads/fo;->V(Lcom/huawei/hms/ads/fo;)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->Z(JJ)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v1

    new-instance p1, Lcom/huawei/hms/ads/fo$4$1$1;

    invoke-direct {p1, p0, v1, v2, p2}, Lcom/huawei/hms/ads/fo$4$1$1;-><init>(Lcom/huawei/hms/ads/fo$4$1;JLcom/huawei/openalliance/ad/ipc/CallResult;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    goto :goto_b2

    :cond_a1
    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    const/4 v1, -0x2

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->I(I)V

    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-static {p1, v2}, Lcom/huawei/hms/ads/fo;->V(Lcom/huawei/hms/ads/fo;Z)Z

    :goto_b2
    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-static {p1}, Lcom/huawei/hms/ads/fo;->B(Lcom/huawei/hms/ads/fo;)Z

    move-result p1

    if-eqz p1, :cond_d4

    iget-object p1, p0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object p1, p1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    const-class v1, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Class;

    invoke-static {p2, v1, v2}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/fo;->V(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_d4
    monitor-exit v0

    return-void

    :goto_d6
    monitor-exit v0
    :try_end_d7
    .catchall {:try_start_1f .. :try_end_d7} :catchall_44

    throw p1
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass4.AnonymousClass1.RunnableC01141 (com.huawei.hms.ads.fo$4$1$1)
.class Lcom/huawei/hms/ads/fo$4$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:J

.field final synthetic I:Lcom/huawei/hms/ads/fo$4$1;

.field final synthetic V:Lcom/huawei/openalliance/ad/ipc/CallResult;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$4$1;JLcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iput-wide p2, p0, Lcom/huawei/hms/ads/fo$4$1$1;->Code:J

    iput-object p4, p0, Lcom/huawei/hms/ads/fo$4$1$1;->V:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo;->a:Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/huawei/hms/ads/fo$4$1$1;->Code:J

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/beans/metadata/DelayInfo;->D(J)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$4$1$1;->V:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/hms/ads/fo;->d:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1$1;->V:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_44

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Ljava/lang/String;)Ljava/lang/String;

    :cond_44
    if-eqz v0, :cond_50

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    invoke-virtual {v1, v0}, Lcom/huawei/hms/ads/fo;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void

    :cond_50
    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/ec;->I()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/huawei/hms/ads/fo$4$1$1$1;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/fo$4$1$1$1;-><init>(Lcom/huawei/hms/ads/fo$4$1$1;)V

    const-class v3, Ljava/lang/String;

    const-string v4, "getSpareSplashAd"

    invoke-virtual {v0, v4, v1, v2, v3}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass4.AnonymousClass1.RunnableC01141.C01151 (com.huawei.hms.ads.fo$4$1$1$1)
.class Lcom/huawei/hms/ads/fo$4$1$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fo$4$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$4$1$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$4$1$1$1;->Code:Lcom/huawei/hms/ads/fo$4$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance p1, Lcom/huawei/hms/ads/fo$4$1$1$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/fo$4$1$1$1$1;-><init>(Lcom/huawei/hms/ads/fo$4$1$1$1;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass4.AnonymousClass1.RunnableC01141.C01151.RunnableC01161 (com.huawei.hms.ads.fo$4$1$1$1$1)
.class Lcom/huawei/hms/ads/fo$4$1$1$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

.field final synthetic V:Lcom/huawei/hms/ads/fo$4$1$1$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$4$1$1$1;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$4$1$1$1$1;->V:Lcom/huawei/hms/ads/fo$4$1$1$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/fo$4$1$1$1$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1$1$1$1;->V:Lcom/huawei/hms/ads/fo$4$1$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1$1$1;->Code:Lcom/huawei/hms/ads/fo$4$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$4$1$1$1$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, v0, Lcom/huawei/hms/ads/fo;->d:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1$1$1$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_39

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$4$1$1$1$1;->V:Lcom/huawei/hms/ads/fo$4$1$1$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4$1$1$1;->Code:Lcom/huawei/hms/ads/fo$4$1$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    const/16 v2, 0x1ee

    invoke-static {v1, v0, v2}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    return-void

    :cond_39
    iget-object v0, p0, Lcom/huawei/hms/ads/fo$4$1$1$1$1;->V:Lcom/huawei/hms/ads/fo$4$1$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1$1$1;->Code:Lcom/huawei/hms/ads/fo$4$1$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1$1;->I:Lcom/huawei/hms/ads/fo$4$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4$1;->Code:Lcom/huawei/hms/ads/fo$4;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$4;->I:Lcom/huawei/hms/ads/fo;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fo;->I(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass5 (com.huawei.hms.ads.fo$5)
.class Lcom/huawei/hms/ads/fo$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    monitor-enter v0

    :try_start_3
    const-string v1, "AdMediator"

    const-string v2, "on load task timeout, loadingTimeout: %s"

    iget-object v3, p0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    invoke-static {v3}, Lcom/huawei/hms/ads/fo;->I(Lcom/huawei/hms/ads/fo;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    invoke-static {v1, v2, v5}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    invoke-static {v1}, Lcom/huawei/hms/ads/fo;->I(Lcom/huawei/hms/ads/fo;)Z

    move-result v1

    if-nez v1, :cond_4a

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    invoke-static {v1, v4}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Z)Z

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v1

    const-string v2, "getSpareSplashAd"

    iget-object v3, p0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    iget-object v3, v3, Lcom/huawei/hms/ads/fo;->C:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v3}, Lcom/huawei/hms/ads/ec;->I()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/huawei/hms/ads/fo$5$1;

    invoke-direct {v4, p0}, Lcom/huawei/hms/ads/fo$5$1;-><init>(Lcom/huawei/hms/ads/fo$5;)V

    const-class v5, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    goto :goto_4a

    :catchall_48
    move-exception v1

    goto :goto_4c

    :cond_4a
    :goto_4a
    monitor-exit v0

    return-void

    :goto_4c
    monitor-exit v0
    :try_end_4d
    .catchall {:try_start_3 .. :try_end_4d} :catchall_48

    throw v1
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass5.AnonymousClass1 (com.huawei.hms.ads.fo$5$1)
.class Lcom/huawei/hms/ads/fo$5$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fo$5;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$5;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$5$1;->Code:Lcom/huawei/hms/ads/fo$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Lcom/huawei/openalliance/ad/inter/data/AdContentData;",
            ">;)V"
        }
    .end annotation

    new-instance p1, Lcom/huawei/hms/ads/fo$5$1$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/hms/ads/fo$5$1$1;-><init>(Lcom/huawei/hms/ads/fo$5$1;Lcom/huawei/openalliance/ad/ipc/CallResult;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass5.AnonymousClass1.RunnableC01171 (com.huawei.hms.ads.fo$5$1$1)
.class Lcom/huawei/hms/ads/fo$5$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

.field final synthetic V:Lcom/huawei/hms/ads/fo$5$1;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$5$1;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$5$1$1;->V:Lcom/huawei/hms/ads/fo$5$1;

    iput-object p2, p0, Lcom/huawei/hms/ads/fo$5$1$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$5$1$1;->Code:Lcom/huawei/openalliance/ad/ipc/CallResult;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, -0x2

    if-eqz v0, :cond_15

    iget-object v2, p0, Lcom/huawei/hms/ads/fo$5$1$1;->V:Lcom/huawei/hms/ads/fo$5$1;

    iget-object v2, v2, Lcom/huawei/hms/ads/fo$5$1;->Code:Lcom/huawei/hms/ads/fo$5;

    iget-object v2, v2, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    invoke-static {v2, v0, v1}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/hms/ads/fo$5$1$1;->V:Lcom/huawei/hms/ads/fo$5$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$5$1;->Code:Lcom/huawei/hms/ads/fo$5;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fo;->I(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$5$1$1;->V:Lcom/huawei/hms/ads/fo$5$1;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$5$1;->Code:Lcom/huawei/hms/ads/fo$5;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$5;->Code:Lcom/huawei/hms/ads/fo;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fo;->f()V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass6 (com.huawei.hms.ads.fo$6)
.class Lcom/huawei/hms/ads/fo$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field final synthetic I:Lcom/huawei/hms/ads/fo;

.field final synthetic V:I


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$6;->I:Lcom/huawei/hms/ads/fo;

    iput-object p2, p0, Lcom/huawei/hms/ads/fo$6;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput p3, p0, Lcom/huawei/hms/ads/fo$6;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$6;->I:Lcom/huawei/hms/ads/fo;

    iget-object v1, v0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/fo$6;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget v3, p0, Lcom/huawei/hms/ads/fo$6;->V:I

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/hms/ads/fo;->Code(Lcom/huawei/hms/ads/fo;Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass7 (com.huawei.hms.ads.fo$7)
.class Lcom/huawei/hms/ads/fo$7;
.super Landroid/os/CountDownTimer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;JJ)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$7;->Code:Lcom/huawei/hms/ads/fo;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .registers 4

    const-string v0, "AdMediator"

    const-string v1, "onFinish"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$7;->Code:Lcom/huawei/hms/ads/fo;

    iget-object v1, v0, Lcom/huawei/hms/ads/fo;->Z:Lcom/huawei/openalliance/ad/constant/b;

    sget-object v2, Lcom/huawei/openalliance/ad/constant/b;->I:Lcom/huawei/openalliance/ad/constant/b;

    if-eq v1, v2, :cond_19

    const/16 v1, -0xa

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/fo;->I(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$7;->Code:Lcom/huawei/hms/ads/fo;

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->m()V

    :cond_19
    return-void
.end method

.method public onTick(J)V
    .registers 4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "AdMediator"

    const-string v0, "onTick = %s"

    invoke-static {p1, v0, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass8 (com.huawei.hms.ads.fo$8)
.class Lcom/huawei/hms/ads/fo$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic V:Lcom/huawei/hms/ads/fo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$8;->V:Lcom/huawei/hms/ads/fo;

    iput-object p2, p0, Lcom/huawei/hms/ads/fo$8;->Code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    new-instance v0, Lcom/huawei/hms/ads/fo$8$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/fo$8$1;-><init>(Lcom/huawei/hms/ads/fo$8;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass8.AnonymousClass1 (com.huawei.hms.ads.fo$8$1)
.class Lcom/huawei/hms/ads/fo$8$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fo$8;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo$8;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$8$1;->Code:Lcom/huawei/hms/ads/fo$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/fo$8$1;->Code:Lcom/huawei/hms/ads/fo$8;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo$8;->V:Lcom/huawei/hms/ads/fo;

    iget-object v0, v0, Lcom/huawei/hms/ads/fo;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/hms/ads/fo$8$1;->Code:Lcom/huawei/hms/ads/fo$8;

    iget-object v1, v1, Lcom/huawei/hms/ads/fo$8;->Code:Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "delContentById"

    invoke-virtual {v0, v3, v1, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.hms.ads.fo.AnonymousClass9 (com.huawei.hms.ads.fo$9)
.class Lcom/huawei/hms/ads/fo$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/jq;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/fo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/fo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/fo$9;->Code:Lcom/huawei/hms/ads/fo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
