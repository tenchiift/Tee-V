###### Class com.huawei.openalliance.ad.ppskit.gx (com.huawei.openalliance.ad.ppskit.gx)
.class public Lcom/huawei/openalliance/ad/ppskit/gx;
.super Lcom/huawei/openalliance/ad/ppskit/gt;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "rptClickEvent"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gt;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Class;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-static {p4, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->G()Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_13

    const/4 v1, 0x0

    goto :goto_1b

    :cond_13
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->G()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_1b
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->H()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_22

    goto :goto_2a

    :cond_22
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->H()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_2a
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->I()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_32

    const/4 v2, 0x1

    goto :goto_3a

    :cond_32
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->I()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_3a
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/gt;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/ve;

    move-result-object p1

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-direct {p2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;-><init>()V

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->m()I

    move-result p3

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->n()I

    move-result v3

    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->b(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->o()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->f()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_6a

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->f()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_6b

    :cond_6a
    const/4 v3, 0x7

    :goto_6b
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object v3

    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->z()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-virtual {p3, v1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->c(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->d(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->Z()Z

    move-result p4

    invoke-virtual {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Z)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p3

    invoke-virtual {p3, v2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->e(I)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a()Lcom/huawei/openalliance/ad/ppskit/ul;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Lcom/huawei/openalliance/ad/ppskit/ul;)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method
