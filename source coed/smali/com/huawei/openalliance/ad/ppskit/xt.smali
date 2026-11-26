###### Class com.huawei.openalliance.ad.ppskit.xt (com.huawei.openalliance.ad.ppskit.xt)
.class public Lcom/huawei/openalliance/ad/ppskit/xt;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/xs;->a()Lcom/huawei/openalliance/ad/ppskit/utils/be;

    move-result-object v0

    sget v1, Lha/q;->a:I

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->aY()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    :cond_14
    invoke-interface {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/be;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method
