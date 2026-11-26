###### Class com.huawei.openalliance.ad.ppskit.db.bean.TemplateRecord (com.huawei.openalliance.ad.ppskit.db.bean.TemplateRecord)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;
.super Lcom/huawei/openalliance/ad/ppskit/db/bean/a;


# static fields
.field public static final TEMPLATE_ID:Ljava/lang/String; = "templateId"


# instance fields
.field private _id:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/e;
    .end annotation
.end field

.field private appPkgName:Ljava/lang/String;

.field private templateContent:Ljava/lang/String;

.field private templateId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->_id:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->_id:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->templateId:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->templateId:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->templateContent:Ljava/lang/String;

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->templateContent:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->appPkgName:Ljava/lang/String;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;->appPkgName:Ljava/lang/String;

    return-void
.end method
