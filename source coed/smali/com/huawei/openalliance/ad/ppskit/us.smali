###### Class com.huawei.openalliance.ad.ppskit.us (com.huawei.openalliance.ad.ppskit.us)
.class public Lcom/huawei/openalliance/ad/ppskit/us;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "MultiEventReporter"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/wz;)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "MultiEventReporter"

    const-string v1, "reportAllEventsWhenConnect"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const/4 v0, 0x1

    invoke-static {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/us;->b(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/wz;Z)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/wz;Z)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "MultiEventReporter"

    const-string v1, "reportAllEvents"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/us;->b(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/wz;Z)V

    :cond_1c
    return-void
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/wz;Z)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ur;

    invoke-direct {v0, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ur;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uo;

    invoke-direct {v0, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/uo;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ut;

    invoke-direct {v0, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ut;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/um;

    invoke-direct {v0, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/um;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/un;->a(Ljava/lang/String;)V

    if-eqz p3, :cond_2a

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/uu;

    invoke-direct {p3, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/uu;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/uu;->a(Ljava/lang/String;)V

    :cond_2a
    return-void
.end method
