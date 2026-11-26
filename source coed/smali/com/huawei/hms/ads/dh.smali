###### Class com.huawei.hms.ads.dh (com.huawei.hms.ads.dh)
.class public abstract Lcom/huawei/hms/ads/dh;
.super Ljava/lang/Object;


# static fields
.field private static final I:[B

.field private static V:Lcom/huawei/openalliance/ad/inter/data/m;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/dh;->I:[B

    return-void
.end method

.method public static Code()Lcom/huawei/openalliance/ad/inter/data/m;
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/dh;->I:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/dh;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static Code(Lcom/huawei/openalliance/ad/inter/data/m;)V
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/dh;->I:[B

    monitor-enter v0

    if-nez p0, :cond_12

    :try_start_5
    const-string p0, "GlobalDataShare"

    const-string v1, "set native ad null"

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    sput-object p0, Lcom/huawei/hms/ads/dh;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    goto :goto_14

    :catchall_10
    move-exception p0

    goto :goto_16

    :cond_12
    sput-object p0, Lcom/huawei/hms/ads/dh;->V:Lcom/huawei/openalliance/ad/inter/data/m;

    :goto_14
    monitor-exit v0

    return-void

    :goto_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_5 .. :try_end_17} :catchall_10

    throw p0
.end method
