###### Class com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiApkInfo (com.huawei.openalliance.ad.ppskit.beans.apidesign.ApiApkInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;
.super Ljava/lang/Object;


# instance fields
.field private ac:Ljava/lang/String;

.field private adbt:Ljava/lang/String;

.field private ade:Ljava/lang/String;

.field private apic:Ljava/lang/String;

.field private apnm:Ljava/lang/String;

.field private chif:Ljava/lang/String;

.field private cisl:I

.field private dbt:Ljava/lang/String;

.field private deu:Ljava/lang/String;

.field private dpnm:Ljava/lang/String;

.field private fs:Ljava/lang/Long;

.field private fsnf:Ljava/lang/Integer;

.field private fsnft:Ljava/lang/String;

.field private hsh:Ljava/lang/String;

.field private hspr:I

.field private ianbt:Ljava/lang/String;

.field private ianc:Ljava/lang/Integer;

.field private icg:Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;

.field private itnt:Ljava/lang/String;

.field private itpk:Ljava/lang/String;

.field private natm:I

.field private niw:Ljava/lang/String;

.field private peru:Ljava/lang/String;

.field private piw:Ljava/lang/String;

.field private pkg:Ljava/lang/String;

.field private ppfc:Ljava/lang/String;

.field private ppfl:Ljava/lang/String;

.field private ppnf:I

.field private puain:I

.field private puait:Ljava/lang/String;

.field private trd:I

.field private u:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private vcd:Ljava/lang/String;

.field private vnm:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->niw:Ljava/lang/String;

    return-object v0
.end method

.method public B()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ac:Ljava/lang/String;

    return-object v0
.end method

.method public C()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->fsnf:Ljava/lang/Integer;

    return-object v0
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->fsnft:Ljava/lang/String;

    return-object v0
.end method

.method public E()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ianbt:Ljava/lang/String;

    return-object v0
.end method

.method public F()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ianc:Ljava/lang/Integer;

    return-object v0
.end method

.method public G()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->peru:Ljava/lang/String;

    return-object v0
.end method

.method public H()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->deu:Ljava/lang/String;

    return-object v0
.end method

.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->u:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->cisl:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->icg:Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->fsnf:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->fs:Ljava/lang/Long;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->u:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->vcd:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->natm:I

    return-void
.end method

.method public b(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ianc:Ljava/lang/Integer;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->vcd:Ljava/lang/String;

    return-void
.end method

.method public c()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->fs:Ljava/lang/Long;

    return-object v0
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->trd:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->hsh:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->hsh:Ljava/lang/String;

    return-object v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->puain:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->pkg:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->pkg:Ljava/lang/String;

    return-object v0
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ppnf:I

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->apnm:Ljava/lang/String;

    return-void
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->apnm:Ljava/lang/String;

    return-object v0
.end method

.method public f(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->hspr:I

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->piw:Ljava/lang/String;

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->piw:Ljava/lang/String;

    return-object v0
.end method

.method public g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ppfc:Ljava/lang/String;

    return-void
.end method

.method public h()Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->icg:Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiInstallConfig;

    return-object v0
.end method

.method public h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ppfl:Ljava/lang/String;

    return-void
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ppfc:Ljava/lang/String;

    return-object v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->vnm:Ljava/lang/String;

    return-void
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ppfl:Ljava/lang/String;

    return-object v0
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->dpnm:Ljava/lang/String;

    return-void
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->vnm:Ljava/lang/String;

    return-object v0
.end method

.method public k(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->chif:Ljava/lang/String;

    return-void
.end method

.method public l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->dpnm:Ljava/lang/String;

    return-object v0
.end method

.method public l(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ade:Ljava/lang/String;

    return-void
.end method

.method public m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->chif:Ljava/lang/String;

    return-object v0
.end method

.method public m(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->apic:Ljava/lang/String;

    return-void
.end method

.method public n()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->cisl:I

    return v0
.end method

.method public n(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->puait:Ljava/lang/String;

    return-void
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ade:Ljava/lang/String;

    return-object v0
.end method

.method public o(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->dbt:Ljava/lang/String;

    return-void
.end method

.method public p()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->apic:Ljava/lang/String;

    return-object v0
.end method

.method public p(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->adbt:Ljava/lang/String;

    return-void
.end method

.method public q()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->natm:I

    return v0
.end method

.method public q(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->itnt:Ljava/lang/String;

    return-void
.end method

.method public r()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->trd:I

    return v0
.end method

.method public r(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->itpk:Ljava/lang/String;

    return-void
.end method

.method public s()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->puain:I

    return v0
.end method

.method public s(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->niw:Ljava/lang/String;

    return-void
.end method

.method public t()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ppnf:I

    return v0
.end method

.method public t(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ac:Ljava/lang/String;

    return-void
.end method

.method public u()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->puait:Ljava/lang/String;

    return-object v0
.end method

.method public u(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->fsnft:Ljava/lang/String;

    return-void
.end method

.method public v()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->hspr:I

    return v0
.end method

.method public v(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->ianbt:Ljava/lang/String;

    return-void
.end method

.method public w()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->dbt:Ljava/lang/String;

    return-object v0
.end method

.method public w(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->peru:Ljava/lang/String;

    return-void
.end method

.method public x()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->adbt:Ljava/lang/String;

    return-object v0
.end method

.method public x(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->deu:Ljava/lang/String;

    return-void
.end method

.method public y()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->itnt:Ljava/lang/String;

    return-object v0
.end method

.method public z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/apidesign/ApiApkInfo;->itpk:Ljava/lang/String;

    return-object v0
.end method
