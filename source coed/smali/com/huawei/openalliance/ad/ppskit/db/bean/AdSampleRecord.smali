###### Class com.huawei.openalliance.ad.ppskit.db.bean.AdSampleRecord (com.huawei.openalliance.ad.ppskit.db.bean.AdSampleRecord)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;
.super Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;
    }
.end annotation


# instance fields
.field private metaData:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/e;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)Landroid/content/ContentValues;
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->d()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->metaData:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "BFE_KS_ALIAS"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_12
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->b(Ljava/lang/String;)V

    goto :goto_1d

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->metaData:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_12

    :goto_1d
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object p1

    return-object p1
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->metaData:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->f()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_31

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->d()Z

    move-result v0

    if-eqz v0, :cond_20

    const-string v0, "BFE_KS_ALIAS"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_24

    :cond_20
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->f()Ljava/lang/String;

    move-result-object v0

    :goto_24
    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->metaData:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    :cond_31
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->metaData:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    if-nez v0, :cond_3a

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;-><init>()V

    :cond_3a
    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->metaData:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.db.bean.AdSampleRecord.MetaData (com.huawei.openalliance.ad.ppskit.db.bean.AdSampleRecord$MetaData)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MetaData"
.end annotation


# instance fields
.field private adType:I

.field private appPkgName:Ljava/lang/String;

.field private clickSuccessDestination:Ljava/lang/String;

.field private clientAdRequestId:Ljava/lang/String;

.field private closeReason:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private contentId:Ljava/lang/String;

.field private countryCode:Ljava/lang/String;

.field private creativeType:I

.field private description:Ljava/lang/String;

.field private deviceType:I

.field private encryptL:Ljava/lang/String;

.field private encryptP:Ljava/lang/String;

.field private impSource:Ljava/lang/String;

.field private isHarmony:Ljava/lang/String;

.field private limitAdTracking:Ljava/lang/Integer;

.field private maxShowRatio:Ljava/lang/Integer;

.field private nonPersonalizedAd:Ljava/lang/Integer;

.field private orientation:Ljava/lang/Integer;

.field private parentCtrlUser:Ljava/lang/Integer;

.field private promotedAppPkg:Ljava/lang/String;

.field private screenX:Ljava/lang/Integer;

.field private screenY:Ljava/lang/Integer;

.field private showId:Ljava/lang/String;

.field private showTimeDuration:Ljava/lang/Long;

.field private title:Ljava/lang/String;

.field private videoDuration:Ljava/lang/Long;

.field private videoPlayEndProgress:Ljava/lang/Integer;

.field private videoPlayEndTime:Ljava/lang/Long;

.field private videoPlayStartProgress:Ljava/lang/Integer;

.field private videoPlayStartTime:Ljava/lang/Long;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->adType:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->creativeType:I

    const/4 v0, 0x4

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->deviceType:I

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->maxShowRatio:Ljava/lang/Integer;

    return-object v0
.end method

.method public B()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->impSource:Ljava/lang/String;

    return-object v0
.end method

.method public C()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->encryptP:Ljava/lang/String;

    return-object v0
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->promotedAppPkg:Ljava/lang/String;

    return-object v0
.end method

.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->adType:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->adType:I

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->screenX:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoDuration:Ljava/lang/Long;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->clientAdRequestId:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->closeReason:Ljava/util/List;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->clientAdRequestId:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->creativeType:I

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->screenY:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoPlayStartTime:Ljava/lang/Long;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->contentId:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->contentId:Ljava/lang/String;

    return-object v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->deviceType:I

    return-void
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->orientation:Ljava/lang/Integer;

    return-void
.end method

.method public c(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoPlayEndTime:Ljava/lang/Long;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->appPkgName:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->appPkgName:Ljava/lang/String;

    return-object v0
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoPlayStartProgress:Ljava/lang/Integer;

    return-void
.end method

.method public d(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->showTimeDuration:Ljava/lang/Long;

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->title:Ljava/lang/String;

    return-void
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->creativeType:I

    return v0
.end method

.method public e(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoPlayEndProgress:Ljava/lang/Integer;

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->description:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->title:Ljava/lang/String;

    return-object v0
.end method

.method public f(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->parentCtrlUser:Ljava/lang/Integer;

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->clickSuccessDestination:Ljava/lang/String;

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->description:Ljava/lang/String;

    return-object v0
.end method

.method public g(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->limitAdTracking:Ljava/lang/Integer;

    return-void
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->encryptL:Ljava/lang/String;

    return-void
.end method

.method public h()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->screenX:Ljava/lang/Integer;

    return-object v0
.end method

.method public h(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->nonPersonalizedAd:Ljava/lang/Integer;

    return-void
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->isHarmony:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->screenY:Ljava/lang/Integer;

    return-object v0
.end method

.method public i(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->maxShowRatio:Ljava/lang/Integer;

    return-void
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->countryCode:Ljava/lang/String;

    return-void
.end method

.method public j()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->orientation:Ljava/lang/Integer;

    return-object v0
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->showId:Ljava/lang/String;

    return-void
.end method

.method public k()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->closeReason:Ljava/util/List;

    return-object v0
.end method

.method public k(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->impSource:Ljava/lang/String;

    return-void
.end method

.method public l()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoDuration:Ljava/lang/Long;

    return-object v0
.end method

.method public l(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->encryptP:Ljava/lang/String;

    return-void
.end method

.method public m()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoPlayStartTime:Ljava/lang/Long;

    return-object v0
.end method

.method public m(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->promotedAppPkg:Ljava/lang/String;

    return-void
.end method

.method public n()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoPlayEndTime:Ljava/lang/Long;

    return-object v0
.end method

.method public o()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoPlayStartProgress:Ljava/lang/Integer;

    return-object v0
.end method

.method public p()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->videoPlayEndProgress:Ljava/lang/Integer;

    return-object v0
.end method

.method public q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->clickSuccessDestination:Ljava/lang/String;

    return-object v0
.end method

.method public r()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->encryptL:Ljava/lang/String;

    return-object v0
.end method

.method public s()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->parentCtrlUser:Ljava/lang/Integer;

    return-object v0
.end method

.method public t()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->limitAdTracking:Ljava/lang/Integer;

    return-object v0
.end method

.method public u()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->nonPersonalizedAd:Ljava/lang/Integer;

    return-object v0
.end method

.method public v()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->isHarmony:Ljava/lang/String;

    return-object v0
.end method

.method public w()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->countryCode:Ljava/lang/String;

    return-object v0
.end method

.method public x()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->showId:Ljava/lang/String;

    return-object v0
.end method

.method public y()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->deviceType:I

    return v0
.end method

.method public z()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->showTimeDuration:Ljava/lang/Long;

    return-object v0
.end method
