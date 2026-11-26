###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.DefaultTemplate (com.huawei.openalliance.ad.ppskit.beans.metadata.DefaultTemplate)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final INVALID_ID:Ljava/lang/String; = "-1"

.field private static final serialVersionUID:J = 0x2c4fd391b091d4b5L


# instance fields
.field private defTptId:Ljava/lang/String;

.field private tptFcCtl:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;->defTptId:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;->tptFcCtl:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;->defTptId:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;->tptFcCtl:Ljava/lang/Integer;

    return-object v0
.end method

.method public c()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;->defTptId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "-1"

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DefaultTemplate;->defTptId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x1

    return v0

    :cond_15
    :goto_15
    const/4 v0, 0x0

    return v0
.end method
