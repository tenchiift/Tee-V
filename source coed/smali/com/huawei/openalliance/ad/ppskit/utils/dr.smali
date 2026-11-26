###### Class com.huawei.openalliance.ad.ppskit.utils.dr (com.huawei.openalliance.ad.ppskit.utils.dr)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/dr;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "dr"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;J)Z
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dr;->a:Ljava/lang/String;

    const-string p1, "file path is empty"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_f
    const-string v0, "normal"

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_18

    return v1

    :cond_18
    invoke-static {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;J)Z

    move-result p0

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/dr;->a:Ljava/lang/String;

    const-string p1, "file path is empty"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_f
    const-string v0, "normal"

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_18

    return v1

    :cond_18
    invoke-static {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/lang/String;Ljava/io/File;)Z

    move-result p0

    return p0
.end method
