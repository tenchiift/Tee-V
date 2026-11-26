###### Class com.huawei.hms.ads.ex (com.huawei.hms.ads.ex)
.class public abstract Lcom/huawei/hms/ads/ex;
.super Ljava/lang/Object;


# static fields
.field private static Code:Lcom/huawei/hms/ads/ey;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/hms/ads/ey;

    invoke-direct {v0}, Lcom/huawei/hms/ads/ey;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static B()Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ey;->Code(I)Z

    move-result v0

    return v0
.end method

.method public static Code(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    invoke-virtual {v0, p0, p1, p2}, Lcom/huawei/hms/ads/ey;->Code(ILjava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\n============================================================================\n====== "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/hms/ads/ex;->V()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n====== Brand: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " Model: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " Release: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " API: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\n============================================================================"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lcom/huawei/hms/ads/ey;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/huawei/hms/ads/ey;->Code(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static Code(ILjava/lang/Throwable;)V
    .registers 4

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const-string v1, ""

    invoke-virtual {v0, p0, v1, p1}, Lcom/huawei/hms/ads/ey;->Code(ILjava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static Code(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p0, p1}, Lcom/huawei/hms/ads/ey;->V(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static varargs Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_12

    if-nez p1, :cond_9

    goto :goto_12

    :cond_9
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method public static Code()Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ey;->Code(I)Z

    move-result v0

    return v0
.end method

.method public static I(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const/4 v1, 0x5

    invoke-virtual {v0, v1, p0, p1}, Lcom/huawei/hms/ads/ey;->V(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static varargs I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Z()Z

    move-result v0

    if-eqz v0, :cond_12

    if-nez p1, :cond_9

    goto :goto_12

    :cond_9
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method private static I()Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ey;->Code(I)Z

    move-result v0

    return v0
.end method

.method private static V()Ljava/lang/String;
    .registers 1

    const-string v0, "HiAd-13.4.66.300"

    return-object v0
.end method

.method public static V(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p0, p1}, Lcom/huawei/hms/ads/ey;->V(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static varargs V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->I()Z

    move-result v0

    if-eqz v0, :cond_12

    if-nez p1, :cond_9

    goto :goto_12

    :cond_9
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method public static Z(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p0, p1}, Lcom/huawei/hms/ads/ey;->V(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static varargs Z(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->B()Z

    move-result v0

    if-eqz v0, :cond_12

    if-nez p1, :cond_9

    goto :goto_12

    :cond_9
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method private static Z()Z
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/ex;->Code:Lcom/huawei/hms/ads/ey;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ey;->Code(I)Z

    move-result v0

    return v0
.end method
