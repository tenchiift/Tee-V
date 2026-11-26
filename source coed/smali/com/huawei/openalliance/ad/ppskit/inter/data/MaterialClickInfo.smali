###### Class com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo (com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
    }
.end annotation


# instance fields
.field private clickX:Ljava/lang/Integer;

.field private clickY:Ljava/lang/Integer;

.field private creativeSize:Ljava/lang/String;

.field private density:Ljava/lang/Float;

.field private sld:Ljava/lang/Integer;

.field private upX:Ljava/lang/Integer;

.field private upY:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->clickX:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->clickY:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->c(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->creativeSize:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->d(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->sld:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->e(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->density:Ljava/lang/Float;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->f(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->upX:Ljava/lang/Integer;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->g(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->upY:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->clickX:Ljava/lang/Integer;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->clickY:Ljava/lang/Integer;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->creativeSize:Ljava/lang/String;

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->C()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->D()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->b(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->E()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->V()Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->a(Ljava/lang/Float;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->S()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->c(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->T()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->d(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdEventReport;->U()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->e(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->a()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->sld:Ljava/lang/Integer;

    return-object v0
.end method

.method public a(Ljava/lang/Float;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->density:Ljava/lang/Float;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->sld:Ljava/lang/Integer;

    return-void
.end method

.method public b()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->upX:Ljava/lang/Integer;

    return-object v0
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->upX:Ljava/lang/Integer;

    return-void
.end method

.method public c()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->upY:Ljava/lang/Integer;

    return-object v0
.end method

.method public c(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->upY:Ljava/lang/Integer;

    return-void
.end method

.method public d()Ljava/lang/Float;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->density:Ljava/lang/Float;

    return-object v0
.end method

.method public e()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->clickX:Ljava/lang/Integer;

    return-object v0
.end method

.method public f()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->clickY:Ljava/lang/Integer;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->creativeSize:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MaterialClickInfo{clickX="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->clickX:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", clickY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->clickY:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", creativeSize=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->creativeSize:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', sld="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->sld:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", density="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->density:Ljava/lang/Float;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", upX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->upX:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", upY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;->upY:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo.a (com.huawei.openalliance.ad.ppskit.inter.data.MaterialClickInfo$a)
.class public final Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/Integer;

.field private b:Ljava/lang/Integer;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/Integer;

.field private e:Ljava/lang/Integer;

.field private f:Ljava/lang/Integer;

.field private g:Ljava/lang/Float;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->a:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->b:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->d:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Float;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->g:Ljava/lang/Float;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->e:Ljava/lang/Integer;

    return-object p0
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)Ljava/lang/Integer;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->f:Ljava/lang/Integer;

    return-object p0
.end method


# virtual methods
.method public a(Ljava/lang/Float;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->g:Ljava/lang/Float;

    return-object p0
.end method

.method public a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->a:Ljava/lang/Integer;

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;-><init>(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;)V

    return-object v0
.end method

.method public b(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->b:Ljava/lang/Integer;

    return-object p0
.end method

.method public c(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->d:Ljava/lang/Integer;

    return-object p0
.end method

.method public d(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->e:Ljava/lang/Integer;

    return-object p0
.end method

.method public e(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo$a;->f:Ljava/lang/Integer;

    return-object p0
.end method
