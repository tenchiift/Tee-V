###### Class com.huawei.opendevice.open.OobeOaidDataProvider (com.huawei.opendevice.open.OobeOaidDataProvider)
.class public Lcom/huawei/opendevice/open/OobeOaidDataProvider;
.super Lcom/huawei/opendevice/open/OaidDataProvider;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/opendevice/open/OaidDataProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public final c()Ljava/lang/String;
    .registers 2

    const-string v0, "com.huawei.hwid.oobe.pps.oaid"

    return-object v0
.end method
