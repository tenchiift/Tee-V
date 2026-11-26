###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.TemplateConfig (com.huawei.openalliance.ad.ppskit.beans.metadata.TemplateConfig)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;
.super Ljava/lang/Object;


# instance fields
.field private style:Ljava/lang/String;

.field private styleVer:I

.field private tag:Ljava/lang/String;

.field private templateId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->templateId:Ljava/lang/String;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->styleVer:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->templateId:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->tag:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->templateId:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->styleVer:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->templateId:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->styleVer:I

    return v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->style:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->style:Ljava/lang/String;

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->tag:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->tag:Ljava/lang/String;

    return-object v0
.end method
