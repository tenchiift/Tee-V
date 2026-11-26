###### Class com.huawei.hms.ads.fb (com.huawei.hms.ads.fb)
.class public abstract Lcom/huawei/hms/ads/fb;
.super Ljava/lang/Object;


# static fields
.field public static final Code:I = 0x3

.field public static final I:I = 0x5

.field public static final V:I = 0x4

.field public static final Z:I = 0x6


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x4

    if-eq p0, v0, :cond_17

    const/4 v0, 0x5

    if-eq p0, v0, :cond_14

    const/4 v0, 0x6

    if-eq p0, v0, :cond_11

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    const-string p0, "E"

    return-object p0

    :cond_14
    const-string p0, "W"

    return-object p0

    :cond_17
    const-string p0, "I"

    return-object p0

    :cond_1a
    const-string p0, "D"

    return-object p0
.end method
