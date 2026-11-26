###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.CtrlExt (com.huawei.openalliance.ad.ppskit.beans.metadata.CtrlExt)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field public static final DEF_MAX_DELAY_CLICK_TIME:I = 0x7d0

.field public static final DEF_MIN_DELAY_CLICK_TIME:I = 0x0

.field public static final SMART:Ljava/lang/String; = "1"

.field public static final UNSMART:Ljava/lang/String; = "0"

.field private static final serialVersionUID:J = 0x1d0d92cL


# instance fields
.field private impSmartCtrl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;->impSmartCtrl:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;->impSmartCtrl:Ljava/lang/String;

    return-void
.end method
