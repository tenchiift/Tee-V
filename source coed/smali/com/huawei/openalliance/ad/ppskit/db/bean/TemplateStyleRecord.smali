###### Class com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord (com.huawei.openalliance.ad.ppskit.db.bean.TemplateStyleRecord)
.class public Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;
.super Lcom/huawei/openalliance/ad/ppskit/db/bean/a;


# static fields
.field public static final APP_PKG:Ljava/lang/String; = "appPkg"

.field private static final H5_TEMPLATE_TAG:Ljava/lang/String; = "js"

.field private static final H5_TEMPLATE_TAG_VALUE:I = 0x1

.field public static final SLOT_ID:Ljava/lang/String; = "slotId"

.field public static final STYLE:Ljava/lang/String; = "style"

.field public static final STYLE_VER:Ljava/lang/String; = "styleVer"

.field public static final TAG:Ljava/lang/String; = "tag"

.field public static final TEMPLATE_ID:Ljava/lang/String; = "templateId"

.field public static final TMP_TYPE:Ljava/lang/String; = "tmpType"


# instance fields
.field private appPkg:Ljava/lang/String;

.field private slotId:Ljava/lang/String;

.field private style:Ljava/lang/String;

.field private styleVer:I

.field private tag:Ljava/lang/String;

.field private templateId:Ljava/lang/String;

.field private tmpType:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->appPkg:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->slotId:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->templateId:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->c()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->style:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->b()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->styleVer:I

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->d()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->tag:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->d()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->f(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;I)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->appPkg:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->slotId:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->templateId:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->c()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->style:Ljava/lang/String;

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->b()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->styleVer:I

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TemplateConfig;->d()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->tag:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->tmpType:I

    return-void
.end method

.method private f(Ljava/lang/String;)V
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_43

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const-string v3, "tag"

    const-string v4, "tag: %s"

    invoke-static {v3, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-array v1, v0, [Ljava/lang/Class;

    const-class v4, Ljava/lang/Integer;

    aput-object v4, v1, v2

    const-class v2, Ljava/util/Map;

    invoke-static {p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_2d

    const-string p1, "tag is null"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2d
    const-string v1, "js"

    invoke-interface {p1, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_43

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->tmpType:I

    :cond_43
    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->appPkg:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->styleVer:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->appPkg:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->slotId:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->tmpType:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->slotId:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->templateId:Ljava/lang/String;

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->templateId:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->style:Ljava/lang/String;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->style:Ljava/lang/String;

    return-void
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->styleVer:I

    return v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->tag:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public g()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateStyleRecord;->tmpType:I

    return v0
.end method
