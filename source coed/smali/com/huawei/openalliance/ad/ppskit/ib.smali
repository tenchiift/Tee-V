###### Class com.huawei.openalliance.ad.ppskit.ib (com.huawei.openalliance.ad.ppskit.ib)
.class public Lcom/huawei/openalliance/ad/ppskit/ib;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static final a:Ljava/lang/String; = "InstallCallbackRunner"


# direct methods
.method public constructor <init>(Lcom/huawei/android/hms/ppskit/c;ZI)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v0, "InstallCallbackRunner"

    const-string v1, "callback install result"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
