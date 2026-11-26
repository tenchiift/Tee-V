###### Class com.huawei.hms.ads.ig (com.huawei.hms.ads.ig)
.class public abstract Lcom/huawei/hms/ads/ig;
.super Lcom/huawei/hms/ads/fz;

# interfaces
.implements Lcom/huawei/hms/ads/iw;


# instance fields
.field private B:Landroid/os/CountDownTimer;

.field private C:Z

.field protected V:Landroid/content/Context;

.field private Z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/hms/ads/kc;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "TV;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/huawei/hms/ads/fz;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ig;->C:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/ig;->V:Landroid/content/Context;

    invoke-virtual {p0, p2}, Lcom/huawei/hms/ads/fz;->Code(Lcom/huawei/hms/ads/gb;)V

    return-void
.end method

.method private I(Ljava/lang/String;)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    if-eqz v0, :cond_a

    const-string v0, "PPSBaseViewPresenter"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ig;->C()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ig;->Code()V

    return-void
.end method


# virtual methods
.method public C()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ig;->C:Z

    if-eqz v0, :cond_b

    const-string v0, "PPSBaseViewPresenter"

    const-string v1, "already reset"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ig;->C:Z

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kc;

    invoke-interface {v0}, Lcom/huawei/hms/ads/km;->destroyView()V

    :cond_1d
    return-void
.end method

.method public Code()V
    .registers 3

    const-string v0, "PPSBaseViewPresenter"

    const-string v1, "cancelDisplayDurationCountTask"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ig;->B:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/ig;->B:Landroid/os/CountDownTimer;

    :cond_11
    return-void
.end method

.method public Code(I)V
    .registers 9

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSBaseViewPresenter"

    const-string v2, "startDisplayDurationCountTask duration: %d"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ig;->B:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    :cond_18
    new-instance v1, Lcom/huawei/hms/ads/ig$1;

    int-to-long v3, p1

    const-wide/16 v5, 0x1f4

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/huawei/hms/ads/ig$1;-><init>(Lcom/huawei/hms/ads/ig;JJ)V

    iput-object v1, v2, Lcom/huawei/hms/ads/ig;->B:Landroid/os/CountDownTimer;

    invoke-virtual {v1}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method public Code(IILcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)V
    .registers 16

    const-string v0, "onTouch"

    const-string v1, "PPSBaseViewPresenter"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kc;

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object v2

    if-eqz v2, :cond_32

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move v8, p6

    invoke-interface/range {v2 .. v8}, Lcom/huawei/hms/ads/fs;->Code(IILcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;I)Z

    move-result p1

    if-eqz p1, :cond_32

    iget-boolean p1, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    if-eqz p1, :cond_29

    const-string p1, "onDoActionSucc hasShowFinish"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_29
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ig;->C()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ig;->Code()V

    :cond_32
    return-void
.end method

.method public Code(IILjava/lang/Long;)V
    .registers 5

    iget-boolean p1, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 p2, 0x1

    new-array p3, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p3, v0

    const-string p1, "PPSBaseViewPresenter"

    const-string v0, "skip ad - hasShowFinish: %s"

    invoke-static {p1, v0, p3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean p1, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    if-eqz p1, :cond_18

    return-void

    :cond_18
    iput-boolean p2, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ig;->C()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ig;->Code()V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/fz;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/fz;->Code(Ljava/lang/String;)V

    const-string v0, "PPSBaseViewPresenter"

    if-nez p1, :cond_25

    const-string p1, "loadAdMaterial contentRecord is null"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/kc;

    const/4 v0, -0x7

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/kc;->Code(I)V

    return-void

    :cond_25
    const-string v1, "loadAdMaterial"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/huawei/hms/ads/ig;->V(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ig;->V:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/e;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kc;

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/huawei/hms/ads/fs;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V

    :cond_f
    return-void
.end method

.method public Code(Ljava/lang/Long;)V
    .registers 2

    const-string p1, "onWhyThisAd hasShowFinish"

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ig;->I(Ljava/lang/String;)V

    return-void
.end method

.method public V()V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "PPSBaseViewPresenter"

    const-string v3, "onDisplayTimeUp hasShowFinish: %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    if-eqz v0, :cond_18

    goto :goto_2c

    :cond_18
    iput-boolean v1, p0, Lcom/huawei/hms/ads/ig;->Z:Z

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ig;->C()V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kc;

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object v0

    if-eqz v0, :cond_2c

    invoke-interface {v0}, Lcom/huawei/hms/ads/fs;->j()V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kc;

    invoke-interface {v0}, Lcom/huawei/hms/ads/kc;->getAdMediator()Lcom/huawei/hms/ads/fs;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/fs;->Z(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_f
    return-void
.end method

.method public V(Ljava/lang/Long;)V
    .registers 2

    const-string p1, "feedback hasShowFinish"

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ig;->I(Ljava/lang/String;)V

    return-void
.end method

.method public abstract V(Ljava/lang/String;)V
.end method

###### Class com.huawei.hms.ads.ig.AnonymousClass1 (com.huawei.hms.ads.ig$1)
.class Lcom/huawei/hms/ads/ig$1;
.super Landroid/os/CountDownTimer;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/ig;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ig;JJ)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/hms/ads/ig$1;->Code:Lcom/huawei/hms/ads/ig;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ig$1;->Code:Lcom/huawei/hms/ads/ig;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/kc;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/huawei/hms/ads/kc;->I(I)V

    iget-object v0, p0, Lcom/huawei/hms/ads/ig$1;->Code:Lcom/huawei/hms/ads/ig;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ig;->V()V

    return-void
.end method

.method public onTick(J)V
    .registers 7

    long-to-float v0, p1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    aput-object p2, v2, v1

    const-string p1, "PPSBaseViewPresenter"

    const-string p2, "count down time: %d seconds: %d"

    invoke-static {p1, p2, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ig$1;->Code:Lcom/huawei/hms/ads/ig;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fz;->I()Lcom/huawei/hms/ads/gb;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/kc;

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/kc;->I(I)V

    return-void
.end method
