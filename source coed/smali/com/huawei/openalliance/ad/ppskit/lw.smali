###### Class com.huawei.openalliance.ad.ppskit.lw (com.huawei.openalliance.ad.ppskit.lw)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/lw;
.super Ljava/lang/Object;


# static fields
.field private static final a:Lcom/huawei/openalliance/ad/ppskit/ly;

.field private static final b:Ljava/lang/String; = "TAG"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ly;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ly;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    invoke-virtual {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(ILjava/lang/String;Ljava/lang/String;)V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\n============================================================================\n====== "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->e()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n====== Brand: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " Model: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->g()Ljava/lang/String;

    move-result-object p1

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

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p2, p0}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static a(ILjava/lang/String;Ljava/lang/Throwable;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    invoke-virtual {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(ILjava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static a(ILjava/lang/Throwable;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const-string v1, ""

    invoke-virtual {v0, p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(ILjava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ly;->b(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static varargs a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_12

    if-nez p1, :cond_9

    goto :goto_12

    :cond_9
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method public static a()Z
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(I)Z

    move-result v0

    return v0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ly;->b(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static varargs b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->b()Z

    move-result v0

    if-eqz v0, :cond_12

    if-nez p1, :cond_9

    goto :goto_12

    :cond_9
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method public static b()Z
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(I)Z

    move-result v0

    return v0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const-string v0, "TAG"

    :try_start_2
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const/4 v2, 0x5

    invoke-virtual {v1, v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ly;->b(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_8} :catch_b
    .catchall {:try_start_2 .. :try_end_8} :catchall_9

    return-void

    :catchall_9
    move-exception p0

    goto :goto_d

    :catch_b
    move-exception p0

    goto :goto_1f

    :goto_d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "log w ex: "

    :goto_17
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2a

    :goto_1f
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "log w "

    goto :goto_17

    :goto_2a
    return-void
.end method

.method public static varargs c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->c()Z

    move-result v0

    if-eqz v0, :cond_12

    if-nez p1, :cond_9

    goto :goto_12

    :cond_9
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method public static c()Z
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(I)Z

    move-result v0

    return v0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const/4 v1, 0x6

    invoke-virtual {v0, v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ly;->b(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static varargs d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->d()Z

    move-result v0

    if-eqz v0, :cond_12

    if-nez p1, :cond_9

    goto :goto_12

    :cond_9
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12
    :goto_12
    return-void
.end method

.method public static d()Z
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/lw;->a:Lcom/huawei/openalliance/ad/ppskit/ly;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ly;->a(I)Z

    move-result v0

    return v0
.end method

.method private static e()Ljava/lang/String;
    .registers 1

    const-string v0, "HiAd-3.4.66.300"

    return-object v0
.end method
