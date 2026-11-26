###### Class com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiAdData (com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiAdData)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;
.super Ljava/lang/Object;


# instance fields
.field private atp:I

.field private cid:Ljava/lang/String;

.field private crid:Ljava/lang/String;

.field private crt:I

.field private cts:Ljava/lang/String;

.field private edt:Ljava/lang/Long;

.field private ldt:I

.field private lpwl:Ljava/lang/String;

.field private mt:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiMonitor;",
            ">;"
        }
    .end annotation
.end field

.field private mtd:Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiMetaData;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private pkg:Ljava/lang/String;

.field private ps:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

.field private stid:Ljava/lang/String;

.field private tkid:Ljava/lang/String;

.field private tkif:Ljava/lang/String;

.field private tt:Ljava/lang/Long;

.field private wcg:Ljava/lang/String;

.field private wxid:Ljava/lang/String;

.field private wxl:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->cid:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->atp:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiMetaData;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->mtd:Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiMetaData;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->ps:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->edt:Ljava/lang/Long;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->cid:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiMonitor;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->mt:Ljava/util/List;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->crid:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->crt:I

    return-void
.end method

.method public b(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->tt:Ljava/lang/Long;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->crid:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->atp:I

    return v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->ldt:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->stid:Ljava/lang/String;

    return-void
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->crt:I

    return v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->tkid:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->stid:Ljava/lang/String;

    return-object v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->wcg:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->edt:Ljava/lang/Long;

    return-object v0
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->cts:Ljava/lang/String;

    return-void
.end method

.method public g()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->ps:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    return-object v0
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->tkif:Ljava/lang/String;

    return-void
.end method

.method public h()Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiMetaData;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->mtd:Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiMetaData;

    return-object v0
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->lpwl:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->tkid:Ljava/lang/String;

    return-object v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->pkg:Ljava/lang/String;

    return-void
.end method

.method public j()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiMonitor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->mt:Ljava/util/List;

    return-object v0
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->wxl:Ljava/lang/String;

    return-void
.end method

.method public k()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->ldt:I

    return v0
.end method

.method public k(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->wxid:Ljava/lang/String;

    return-void
.end method

.method public l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->wcg:Ljava/lang/String;

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->cts:Ljava/lang/String;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->tkif:Ljava/lang/String;

    return-object v0
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->lpwl:Ljava/lang/String;

    return-object v0
.end method

.method public p()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->tt:Ljava/lang/Long;

    return-object v0
.end method

.method public q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->pkg:Ljava/lang/String;

    return-object v0
.end method

.method public r()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->wxl:Ljava/lang/String;

    return-object v0
.end method

.method public s()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiAdData;->wxid:Ljava/lang/String;

    return-object v0
.end method
