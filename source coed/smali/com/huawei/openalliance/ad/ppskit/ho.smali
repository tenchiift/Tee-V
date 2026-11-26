###### Class com.huawei.openalliance.ad.ppskit.ho (com.huawei.openalliance.ad.ppskit.ho)
.class public Lcom/huawei/openalliance/ad/ppskit/ho;
.super Lcom/huawei/openalliance/ad/ppskit/hp;


# static fields
.field private static final a:Ljava/lang/String; = "AppDayFcRule"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/kl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/hp;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ho;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Z
    .registers 5

    const-string v0, "yyyy-MM-dd"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ho;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->j(Ljava/lang/String;)I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ho;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    if-lez v1, :cond_2b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ho;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->u(Ljava/lang/String;)I

    move-result v0

    if-lt v0, v1, :cond_2b

    const-string p1, "AppDayFcRule"

    const-string v0, "disturb is triggered"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_2b
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/hp;->b(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
