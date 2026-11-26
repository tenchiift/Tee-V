###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.KitDevice (com.huawei.openalliance.ad.ppskit.beans.metadata.KitDevice)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;
.super Ljava/lang/Object;


# instance fields
.field private agCountryCode:Ljava/lang/String;

.field private brand:Ljava/lang/String;

.field private emuiSdkInt:Ljava/lang/Integer;

.field private hmVer:Ljava/lang/String;

.field private language:Ljava/lang/String;

.field private os:Ljava/lang/String;

.field private roLocale:Ljava/lang/String;

.field private roLocaleCountry:Ljava/lang/String;

.field private script:Ljava/lang/String;

.field private type:Ljava/lang/Integer;

.field private vendor:Ljava/lang/String;

.field private vendorCountry:Ljava/lang/String;

.field private verCodeOfAG:Ljava/lang/String;

.field private verCodeOfHms:Ljava/lang/String;

.field private verCodeOfHsf:Ljava/lang/String;

.field private version:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "android"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->os:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->version:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->language:Ljava/lang/String;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->script:Ljava/lang/String;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->g()Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->emuiSdkInt:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->verCodeOfHsf:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->verCodeOfHms:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->verCodeOfAG:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->agCountryCode:Ljava/lang/String;

    const-string v1, "ro.product.locale.region"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->roLocaleCountry:Ljava/lang/String;

    const-string v1, "ro.product.locale"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->roLocale:Ljava/lang/String;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->vendorCountry:Ljava/lang/String;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->j()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->k(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->vendor:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->G(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->brand:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->A(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->type:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/KitDevice;->hmVer:Ljava/lang/String;

    return-void
.end method
