###### Class com.huawei.openalliance.ad.ppskit.lp (com.huawei.openalliance.ad.ppskit.lp)
.class public Lcom/huawei/openalliance/ad/ppskit/lp;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lq;


# static fields
.field private static final i:Ljava/lang/String; = "LinkedAlertAndPlayStrategy"


# instance fields
.field private j:I

.field private k:I

.field private l:I

.field private m:Z

.field private n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

.field private o:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field private p:Lcom/huawei/openalliance/ad/ppskit/lm;

.field private q:I

.field private r:Landroid/content/Context;

.field private s:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/VideoView;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/lm;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->r:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getAutoPlayNetwork()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->l:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getDownloadNetwork()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->j:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoPlayMode()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->k:I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->o:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->m:Z

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->p:Lcom/huawei/openalliance/ad/ppskit/lm;

    invoke-interface {p4}, Lcom/huawei/openalliance/ad/ppskit/lm;->S()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->s:Ljava/lang/String;

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->m:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "LinkedAlertAndPlayStrategy"

    const-string p3, "isDirectReturn %s"

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private a(Z)I
    .registers 6

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "LinkedAlertAndPlayStrategy"

    const-string v3, "switchData, notShowDataUsageAlert is %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_38

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->l:I

    if-ne p1, v1, :cond_18

    goto :goto_38

    :cond_18
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->s:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2d

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->s:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2d

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    add-int/lit8 p1, p1, 0x64

    return p1

    :cond_2d
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    if-nez p1, :cond_33

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    :cond_33
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    add-int/lit16 p1, p1, 0xc8

    return p1

    :cond_38
    :goto_38
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    add-int/lit8 p1, p1, 0x64

    return p1
.end method

.method private c()I
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "LinkedAlertAndPlayStrategy"

    const-string v2, "switchWifi, mManualOrAuto is %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    if-nez v0, :cond_1a

    const/4 v0, 0x2

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    :cond_1a
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    add-int/lit8 v0, v0, 0x64

    return v0
.end method


# virtual methods
.method public a()I
    .registers 3

    const-string v0, "LinkedAlertAndPlayStrategy"

    const-string v1, "switchToNoNetwork"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez v0, :cond_d

    const/4 v0, -0x1

    return v0

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->s:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->s:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    if-nez v0, :cond_24

    const/16 v0, 0x66

    return v0

    :cond_24
    const/4 v0, 0x0

    return v0

    :cond_26
    const/4 v0, 0x1

    return v0
.end method

.method public a(IZ)I
    .registers 7

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "LinkedAlertAndPlayStrategy"

    const-string v3, "startPlayVideo\uff0c mManualOrAuto %s"

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->s:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->s:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    add-int/lit8 p1, p1, 0x64

    return p1

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->r:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2f

    return v1

    :cond_2f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->r:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_46

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->l:I

    if-ne v0, v1, :cond_3c

    goto :goto_46

    :cond_3c
    if-nez p2, :cond_41

    add-int/lit8 p1, p1, 0x64

    return p1

    :cond_41
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    add-int/lit16 p1, p1, 0xc8

    return p1

    :cond_46
    :goto_46
    add-int/lit8 p1, p1, 0x64

    return p1
.end method

.method public a(ZZ)I
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "switchToNetworkConnected, wifi is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", notShowDataUsageAlert is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LinkedAlertAndPlayStrategy"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->n:Lcom/huawei/openalliance/ad/ppskit/views/VideoView;

    if-nez v0, :cond_21

    const/4 p1, -0x1

    return p1

    :cond_21
    if-eqz p1, :cond_28

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/lp;->c()I

    move-result p1

    return p1

    :cond_28
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/lp;->a(Z)I

    move-result p1

    return p1
.end method

.method public b()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/lp;->q:I

    return-void
.end method
