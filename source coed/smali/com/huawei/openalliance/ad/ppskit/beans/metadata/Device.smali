###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.Device (com.huawei.openalliance.ad.ppskit.beans.metadata.Device)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;
.super Ljava/lang/Object;


# static fields
.field private static final TAG:Ljava/lang/String; = "Device"


# instance fields
.field private aaid:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private adEncodingMode:Ljava/lang/Integer;

.field private adsLoc:Ljava/lang/Integer;

.field private agCountryCode:Ljava/lang/String;

.field private agcAaid:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/g;
    .end annotation
.end field

.field private androidid:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private appList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;",
            ">;"
        }
    .end annotation
.end field

.field private belongCountry:Ljava/lang/String;

.field private brand:Ljava/lang/String;

.field private brandCust:Ljava/lang/String;

.field private buildVersion:Ljava/lang/String;

.field private clientTime:Ljava/lang/String;

.field private dpi:I

.field private emuiSdkInt:Ljava/lang/Integer;

.field private emuiVer:Ljava/lang/String;

.field private encodingMode:Ljava/lang/Integer;

.field private ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

.field private freeDiskSize:Ljava/lang/Long;

.field private freeSdcardSize:Ljava/lang/Long;

.field private gaid:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/g;
    .end annotation
.end field

.field private gaidTrackingEnabled:Ljava/lang/String;

.field private gpsOn:Ljava/lang/Integer;

.field private groupId:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private height:I

.field private hmSdkInt:Ljava/lang/Integer;

.field private hmVer:Ljava/lang/String;

.field private hmftype:Ljava/lang/Integer;

.field private hmsGpsOn:Ljava/lang/Integer;

.field private insApps:Ljava/util/List;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private isChinaROM:Z

.field private isTrackingEnabled:Ljava/lang/String;

.field private language:Ljava/lang/String;

.field private localeCountry:Ljava/lang/String;

.field private magicUIVer:Ljava/lang/String;

.field private maker:Ljava/lang/String;

.field private model:Ljava/lang/String;

.field private oaid:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/g;
    .end annotation
.end field

.field private os:Ljava/lang/String;

.field private partnerChannel:Ljava/lang/String;

.field private pxratio:F

.field private reqSource:Ljava/lang/Integer;

.field private roLocale:Ljava/lang/String;

.field private roLocaleCountry:Ljava/lang/String;

.field private routerCountry:Ljava/lang/String;

.field private script:Ljava/lang/String;

.field private sdkType:Ljava/lang/Integer;

.field private simCountryIso:Ljava/lang/String;

.field private totalDiskSize:Ljava/lang/Long;

.field private totalSdcardSize:Ljava/lang/Long;

.field private tvModel:Ljava/lang/String;

.field private type:I

.field private udid:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/g;
    .end annotation
.end field

.field private useragent:Ljava/lang/String;

.field private uuid:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/g;
    .end annotation
.end field

.field private vendor:Ljava/lang/String;

.field private vendorCountry:Ljava/lang/String;

.field private verCodeOfAG:Ljava/lang/String;

.field private verCodeOfHms:Ljava/lang/String;

.field private verCodeOfHsf:Ljava/lang/String;

.field private version:Ljava/lang/String;

.field private width:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->type:I

    const-string v0, "android"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->os:Ljava/lang/String;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIIZ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->type:I

    const-string v0, "android"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->os:Ljava/lang/String;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->isChinaROM:Z

    invoke-direct {p0, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a(Landroid/content/Context;Z)V

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a(Landroid/content/Context;III)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->type:I

    const-string v0, "android"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->os:Ljava/lang/String;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->isChinaROM:Z

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->a(Landroid/content/Context;Z)V

    return-void
.end method

.method private a(Landroid/content/Context;Z)V
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->dpi:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;)F

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->pxratio:F

    const-string v0, "ro.product.locale"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->roLocale:Ljava/lang/String;

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->version:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->maker:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->G(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->brand:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->H(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->model:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->h()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->buildVersion:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->useragent:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfHsf:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->d()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->emuiVer:Ljava/lang/String;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->h()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->magicUIVer:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfHms:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfAG:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->r(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->brandCust:Ljava/lang/String;

    const-string v1, "ro.build.2b2c.partner.ext_channel"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->partnerChannel:Ljava/lang/String;

    if-eqz p2, :cond_7c

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->isChinaROM:Z

    if-eqz v1, :cond_7c

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_7c

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bh;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->androidid:Ljava/lang/String;

    :cond_7c
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->isChinaROM:Z

    if-eqz v1, :cond_8f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8f

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;->a(Ljava/lang/String;)V

    :cond_8f
    if-eqz p2, :cond_9d

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->udid:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->uuid:Ljava/lang/String;

    :cond_9d
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->k()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->vendorCountry:Ljava/lang/String;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->j()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->vendor:Ljava/lang/String;

    const-string p2, "ro.product.locale.region"

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->roLocaleCountry:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->y(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->aaid:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->y(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->sdkType:Ljava/lang/Integer;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->b(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->c(Landroid/content/Context;)V

    return-void
.end method

.method private b(Landroid/content/Context;)V
    .registers 2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmVer:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->c()Z

    move-result p1

    if-eqz p1, :cond_19

    const/4 p1, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmftype:Ljava/lang/Integer;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->b()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->os:Ljava/lang/String;

    :cond_19
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->d()Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmSdkInt:Ljava/lang/Integer;

    return-void
.end method

.method private c(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_16

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->totalDiskSize:Ljava/lang/Long;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->freeDiskSize:Ljava/lang/Long;

    :cond_16
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2c

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->totalSdcardSize:Ljava/lang/Long;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->freeSdcardSize:Ljava/lang/Long;

    :cond_2c
    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->clientTime:Ljava/lang/String;

    return-object v0
.end method

.method public A(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->routerCountry:Ljava/lang/String;

    return-void
.end method

.method public B()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->gaid:Ljava/lang/String;

    return-object v0
.end method

.method public B(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->roLocale:Ljava/lang/String;

    return-void
.end method

.method public C()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->gaidTrackingEnabled:Ljava/lang/String;

    return-object v0
.end method

.method public C(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->agCountryCode:Ljava/lang/String;

    return-void
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->uuid:Ljava/lang/String;

    return-object v0
.end method

.method public D(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->vendor:Ljava/lang/String;

    return-void
.end method

.method public E()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->vendorCountry:Ljava/lang/String;

    return-object v0
.end method

.method public E(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->aaid:Ljava/lang/String;

    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->roLocaleCountry:Ljava/lang/String;

    return-object v0
.end method

.method public F(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->script:Ljava/lang/String;

    return-void
.end method

.method public G()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->routerCountry:Ljava/lang/String;

    return-object v0
.end method

.method public G(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->brand:Ljava/lang/String;

    return-void
.end method

.method public H()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->roLocale:Ljava/lang/String;

    return-object v0
.end method

.method public H(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->brandCust:Ljava/lang/String;

    return-void
.end method

.method public I()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->agCountryCode:Ljava/lang/String;

    return-object v0
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->partnerChannel:Ljava/lang/String;

    return-void
.end method

.method public J()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->freeDiskSize:Ljava/lang/Long;

    return-object v0
.end method

.method public J(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmVer:Ljava/lang/String;

    return-void
.end method

.method public K()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->totalDiskSize:Ljava/lang/Long;

    return-object v0
.end method

.method public K(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->agcAaid:Ljava/lang/String;

    return-void
.end method

.method public L()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->totalSdcardSize:Ljava/lang/Long;

    return-object v0
.end method

.method public L(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->groupId:Ljava/lang/String;

    return-void
.end method

.method public M()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->freeSdcardSize:Ljava/lang/Long;

    return-object v0
.end method

.method public N()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->vendor:Ljava/lang/String;

    return-object v0
.end method

.method public O()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->aaid:Ljava/lang/String;

    return-object v0
.end method

.method public P()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->gpsOn:Ljava/lang/Integer;

    return-object v0
.end method

.method public Q()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->adsLoc:Ljava/lang/Integer;

    return-object v0
.end method

.method public R()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->script:Ljava/lang/String;

    return-object v0
.end method

.method public S()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->brand:Ljava/lang/String;

    return-object v0
.end method

.method public T()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->emuiSdkInt:Ljava/lang/Integer;

    return-object v0
.end method

.method public U()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->appList:Ljava/util/List;

    return-object v0
.end method

.method public V()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmsGpsOn:Ljava/lang/Integer;

    return-object v0
.end method

.method public W()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->brandCust:Ljava/lang/String;

    return-object v0
.end method

.method public X()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->partnerChannel:Ljava/lang/String;

    return-object v0
.end method

.method public Y()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->insApps:Ljava/util/List;

    return-object v0
.end method

.method public Z()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->encodingMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public a()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->aaid:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->udid:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->uuid:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->appList:Ljava/util/List;

    return-void
.end method

.method public a(F)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->pxratio:F

    return-void
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->type:I

    return-void
.end method

.method public a(Landroid/content/Context;)V
    .registers 4

    sget-object v0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->version:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->F(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->maker:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->G(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->brand:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->H(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->model:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->language:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->script:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->d()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->emuiVer:Ljava/lang/String;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->g()Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->emuiSdkInt:Ljava/lang/Integer;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->h()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->magicUIVer:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfHsf:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfHms:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfAG:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->agCountryCode:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->localeCountry:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->k(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->simCountryIso:Ljava/lang/String;

    const-string v1, "ro.product.locale.region"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->roLocaleCountry:Ljava/lang/String;

    const-string v1, "ro.product.locale"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->roLocale:Ljava/lang/String;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->vendorCountry:Ljava/lang/String;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->j()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->vendor:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->A(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->type:I

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->y(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->sdkType:Ljava/lang/Integer;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->b(Landroid/content/Context;)V

    return-void
.end method

.method public final a(Landroid/content/Context;III)V
    .registers 5

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->width:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->height:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->language:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->script:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->type:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dm;->f()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->clientTime:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->b()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->localeCountry:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->k(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->simCountryIso:Ljava/lang/String;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/CountryCodeBean;->a()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->routerCountry:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_43

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/content/Context;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmsGpsOn:Ljava/lang/Integer;

    :cond_43
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->V()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;->a(Ljava/util/List;)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->isChinaROM:Z

    if-eqz p1, :cond_63

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->l()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_63

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;->b(Ljava/lang/String;)V

    :cond_63
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->gpsOn:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->freeDiskSize:Ljava/lang/Long;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->os:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->appList:Ljava/util/List;

    return-void
.end method

.method public aa()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmVer:Ljava/lang/String;

    return-object v0
.end method

.method public ab()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmftype:Ljava/lang/Integer;

    return-object v0
.end method

.method public ac()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmSdkInt:Ljava/lang/Integer;

    return-object v0
.end method

.method public ad()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->agcAaid:Ljava/lang/String;

    return-object v0
.end method

.method public ae()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->ext:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DeviceExt;

    return-object v0
.end method

.method public af()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->adEncodingMode:Ljava/lang/Integer;

    return-object v0
.end method

.method public ag()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->groupId:Ljava/lang/String;

    return-object v0
.end method

.method public ah()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->sdkType:Ljava/lang/Integer;

    return-object v0
.end method

.method public ai()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->reqSource:Ljava/lang/Integer;

    return-object v0
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->type:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->width:I

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->adsLoc:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->totalDiskSize:Ljava/lang/Long;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->version:Ljava/lang/String;

    return-void
.end method

.method public b(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->insApps:Ljava/util/List;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->os:Ljava/lang/String;

    return-object v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->height:I

    return-void
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->emuiSdkInt:Ljava/lang/Integer;

    return-void
.end method

.method public c(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->totalSdcardSize:Ljava/lang/Long;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->maker:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->version:Ljava/lang/String;

    return-object v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->dpi:I

    return-void
.end method

.method public d(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmsGpsOn:Ljava/lang/Integer;

    return-void
.end method

.method public d(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->freeSdcardSize:Ljava/lang/Long;

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->model:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->maker:Ljava/lang/String;

    return-object v0
.end method

.method public e(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->encodingMode:Ljava/lang/Integer;

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->language:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->model:Ljava/lang/String;

    return-object v0
.end method

.method public f(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmftype:Ljava/lang/Integer;

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->androidid:Ljava/lang/String;

    return-void
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->width:I

    return v0
.end method

.method public g(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->hmSdkInt:Ljava/lang/Integer;

    return-void
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->buildVersion:Ljava/lang/String;

    return-void
.end method

.method public h()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->height:I

    return v0
.end method

.method public h(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->adEncodingMode:Ljava/lang/Integer;

    return-void
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->tvModel:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->language:Ljava/lang/String;

    return-object v0
.end method

.method public i(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->sdkType:Ljava/lang/Integer;

    return-void
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->useragent:Ljava/lang/String;

    return-void
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->androidid:Ljava/lang/String;

    return-object v0
.end method

.method public j(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->reqSource:Ljava/lang/Integer;

    return-void
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->udid:Ljava/lang/String;

    return-void
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->buildVersion:Ljava/lang/String;

    return-object v0
.end method

.method public k(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->oaid:Ljava/lang/String;

    return-void
.end method

.method public l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->tvModel:Ljava/lang/String;

    return-object v0
.end method

.method public l(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->isTrackingEnabled:Ljava/lang/String;

    return-void
.end method

.method public m()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->dpi:I

    return v0
.end method

.method public m(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfHsf:Ljava/lang/String;

    return-void
.end method

.method public n()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->pxratio:F

    return v0
.end method

.method public n(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->emuiVer:Ljava/lang/String;

    return-void
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->useragent:Ljava/lang/String;

    return-object v0
.end method

.method public o(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->magicUIVer:Ljava/lang/String;

    return-void
.end method

.method public p()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->udid:Ljava/lang/String;

    return-object v0
.end method

.method public p(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfHms:Ljava/lang/String;

    return-void
.end method

.method public q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->oaid:Ljava/lang/String;

    return-object v0
.end method

.method public q(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfAG:Ljava/lang/String;

    return-void
.end method

.method public r()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->isTrackingEnabled:Ljava/lang/String;

    return-object v0
.end method

.method public r(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->belongCountry:Ljava/lang/String;

    return-void
.end method

.method public s()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfHsf:Ljava/lang/String;

    return-object v0
.end method

.method public s(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->localeCountry:Ljava/lang/String;

    return-void
.end method

.method public t()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->emuiVer:Ljava/lang/String;

    return-object v0
.end method

.method public t(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->simCountryIso:Ljava/lang/String;

    return-void
.end method

.method public u()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->magicUIVer:Ljava/lang/String;

    return-object v0
.end method

.method public u(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->clientTime:Ljava/lang/String;

    return-void
.end method

.method public v()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfHms:Ljava/lang/String;

    return-object v0
.end method

.method public v(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->gaid:Ljava/lang/String;

    return-void
.end method

.method public w()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->verCodeOfAG:Ljava/lang/String;

    return-object v0
.end method

.method public w(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->gaidTrackingEnabled:Ljava/lang/String;

    return-void
.end method

.method public x()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->belongCountry:Ljava/lang/String;

    return-object v0
.end method

.method public x(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->uuid:Ljava/lang/String;

    return-void
.end method

.method public y()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->localeCountry:Ljava/lang/String;

    return-object v0
.end method

.method public y(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->vendorCountry:Ljava/lang/String;

    return-void
.end method

.method public z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->simCountryIso:Ljava/lang/String;

    return-object v0
.end method

.method public z(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->roLocaleCountry:Ljava/lang/String;

    return-void
.end method
