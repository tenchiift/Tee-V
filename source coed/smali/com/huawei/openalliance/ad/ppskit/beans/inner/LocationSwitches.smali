###### Class com.huawei.openalliance.ad.ppskit.beans.inner.LocationSwitches (com.huawei.openalliance.ad.ppskit.beans.inner.LocationSwitches)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;
.super Ljava/lang/Object;


# static fields
.field public static final SWITCH_OFF:I = 0x0

.field public static final SWITCH_ON:I = 0x1


# instance fields
.field private adsLoc:I

.field private gpsOn:I

.field private locationAvailable:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->adsLoc:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->adsLoc:I

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->locationAvailable:Z

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->gpsOn:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->gpsOn:I

    return-void
.end method

.method public c()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->locationAvailable:Z

    return v0
.end method
