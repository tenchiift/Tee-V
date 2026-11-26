###### Class com.huawei.openalliance.ad.ppskit.rd (com.huawei.openalliance.ad.ppskit.rd)
.class public Lcom/huawei/openalliance/ad/ppskit/rd;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qq;


# static fields
.field private static a:Z


# instance fields
.field private final b:Z

.field private final c:Z

.field private final d:Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

.field private final e:Lcom/huawei/openalliance/ad/ppskit/rc;

.field private f:Ljava/lang/Float;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "com.iab.omid.library.huawei.adsession.media.VastProperties"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/qf;->a(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rd;->a:Z

    return-void
.end method

.method private constructor <init>(FZLcom/huawei/openalliance/ad/ppskit/rc;Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->b:Z

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->f:Ljava/lang/Float;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->f:Ljava/lang/Float;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->c:Z

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->e:Lcom/huawei/openalliance/ad/ppskit/rc;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->d:Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    return-void
.end method

.method private constructor <init>(ZLcom/huawei/openalliance/ad/ppskit/rc;Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->b:Z

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->f:Ljava/lang/Float;

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->c:Z

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->e:Lcom/huawei/openalliance/ad/ppskit/rc;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->d:Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    return-void
.end method

.method public static a(FZLcom/huawei/openalliance/ad/ppskit/rc;)Lcom/huawei/openalliance/ad/ppskit/rd;
    .registers 5

    if-eqz p2, :cond_13

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/rd;->a()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/rc;->a(Lcom/huawei/openalliance/ad/ppskit/rc;)Lcom/iab/omid/library/huawei/adsession/media/Position;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-static {p0, p1, v0}, Lcom/iab/omid/library/huawei/adsession/media/VastProperties;->createVastPropertiesForSkippableMedia(FZLcom/iab/omid/library/huawei/adsession/media/Position;)Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    move-result-object v0

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/rd;

    invoke-direct {v1, p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/rd;-><init>(FZLcom/huawei/openalliance/ad/ppskit/rc;Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V

    return-object v1
.end method

.method public static a(ZLcom/huawei/openalliance/ad/ppskit/rc;)Lcom/huawei/openalliance/ad/ppskit/rd;
    .registers 4

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rd;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    if-eqz p1, :cond_17

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/rc;->a()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/rc;->a(Lcom/huawei/openalliance/ad/ppskit/rc;)Lcom/iab/omid/library/huawei/adsession/media/Position;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-static {p0, v0}, Lcom/iab/omid/library/huawei/adsession/media/VastProperties;->createVastPropertiesForNonSkippableMedia(ZLcom/iab/omid/library/huawei/adsession/media/Position;)Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    move-result-object v1

    :cond_17
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/rd;

    invoke-direct {v0, p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/rd;-><init>(ZLcom/huawei/openalliance/ad/ppskit/rc;Lcom/iab/omid/library/huawei/adsession/media/VastProperties;)V

    return-object v0

    :cond_1d
    return-object v1
.end method

.method public static a()Z
    .registers 1

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/rd;->a:Z

    return v0
.end method


# virtual methods
.method public b()Lcom/iab/omid/library/huawei/adsession/media/VastProperties;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rd;->d:Lcom/iab/omid/library/huawei/adsession/media/VastProperties;

    return-object v0
.end method
