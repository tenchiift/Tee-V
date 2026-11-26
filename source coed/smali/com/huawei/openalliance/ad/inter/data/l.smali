###### Class com.huawei.openalliance.ad.inter.data.l (com.huawei.openalliance.ad.inter.data.l)
.class public Lcom/huawei/openalliance/ad/inter/data/l;
.super Lcom/huawei/openalliance/ad/inter/data/c;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/data/f;


# instance fields
.field private B:I

.field private C:I

.field private D:Ljava/lang/String;

.field private E:I

.field private F:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

.field private G:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private H:Z

.field private J:Ljava/lang/String;

.field private K:Ljava/lang/String;

.field private L:Ljava/lang/String;

.field private Q:Ljava/lang/String;

.field private R:Z

.field private S:Ljava/lang/String;

.field private T:Ljava/lang/String;

.field private W:Z

.field private aa:Z

.field private ab:Ljava/lang/String;

.field private ad:Ljava/lang/String;

.field private b:I

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:I

.field private g:I

.field private h:Ljava/lang/String;

.field private i:Z

.field private j:Z

.field private k:I

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:J

.field private t:I

.field private u:Ljava/lang/String;

.field private v:Ljava/lang/String;

.field private w:Lcom/huawei/openalliance/ad/inter/data/u;

.field private x:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private y:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/data/c;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->i:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->j:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->H:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->R:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->W:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->aa:Z

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->K:Ljava/lang/String;

    return-object v0
.end method

.method public B(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->t:I

    return-void
.end method

.method public B(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->h:Ljava/lang/String;

    return-void
.end method

.method public B(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->H:Z

    return-void
.end method

.method public C()Lcom/huawei/openalliance/ad/inter/data/u;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->w:Lcom/huawei/openalliance/ad/inter/data/u;

    return-object v0
.end method

.method public C(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->E:I

    return-void
.end method

.method public C(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->d:Ljava/lang/String;

    return-void
.end method

.method public C(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->R:Z

    return-void
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->b:I

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/metadata/MetaData;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->F:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/u;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->w:Lcom/huawei/openalliance/ad/inter/data/u;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->i:Z

    return-void
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->D:Ljava/lang/String;

    return-object v0
.end method

.method public D(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->m:Ljava/lang/String;

    return-void
.end method

.method public F(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->C:I

    return-void
.end method

.method public F(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->aa:Z

    return-void
.end method

.method public I(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->g:I

    return-void
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/c;->V:Ljava/lang/String;

    return-void
.end method

.method public I(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->y:Ljava/util/List;

    return-void
.end method

.method public I()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->i:Z

    return v0
.end method

.method public L()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->S:Ljava/lang/String;

    return-object v0
.end method

.method public L(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->n:Ljava/lang/String;

    return-void
.end method

.method public O()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->V:Ljava/lang/String;

    return-object v0
.end method

.method public S(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->B:I

    return-void
.end method

.method public S(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->e:Ljava/lang/String;

    return-void
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->f:I

    return-void
.end method

.method public V(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->s:J

    return-void
.end method

.method public V(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->x:Ljava/util/List;

    return-void
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->j:Z

    return-void
.end method

.method public Z(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->k:I

    return-void
.end method

.method public Z(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->c:Ljava/lang/String;

    return-void
.end method

.method public Z(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->G:Ljava/util/List;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->r:Ljava/lang/String;

    return-void
.end method

.method public aB()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->aa:Z

    return v0
.end method

.method public aD()Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object v0
.end method

.method public aG()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/AdvertiserInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aK()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ab()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->h:Ljava/lang/String;

    return-object v0
.end method

.method public al()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->u:Ljava/lang/String;

    return-object v0
.end method

.method public am()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->v:Ljava/lang/String;

    return-object v0
.end method

.method public aq()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->H:Z

    return v0
.end method

.method public av()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->R:Z

    return v0
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->C:I

    return v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->u:Ljava/lang/String;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->v:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->L:Ljava/lang/String;

    return-object v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->J:Ljava/lang/String;

    return-void
.end method

.method public f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->K:Ljava/lang/String;

    return-void
.end method

.method public h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->F:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    return-object v0
.end method

.method public i(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->Q:Ljava/lang/String;

    return-void
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->T:Ljava/lang/String;

    return-void
.end method

.method public m(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->ab:Ljava/lang/String;

    return-void
.end method

.method public n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->Q:Ljava/lang/String;

    return-object v0
.end method

.method public n(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->S:Ljava/lang/String;

    return-void
.end method

.method public o(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->D:Ljava/lang/String;

    return-void
.end method

.method public p()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->ab:Ljava/lang/String;

    return-object v0
.end method

.method public p(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->L:Ljava/lang/String;

    return-void
.end method

.method public q(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/l;->ad:Ljava/lang/String;

    return-void
.end method

.method public s()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->s:J

    return-wide v0
.end method

.method public t()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->t:I

    return v0
.end method

.method public w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/l;->z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    return-object v0
.end method
