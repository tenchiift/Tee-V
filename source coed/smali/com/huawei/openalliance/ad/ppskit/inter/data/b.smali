###### Class com.huawei.openalliance.ad.ppskit.inter.data.b (com.huawei.openalliance.ad.ppskit.inter.data.b)
.class public Lcom/huawei/openalliance/ad/ppskit/inter/data/b;
.super Ljava/lang/Object;


# static fields
.field private static final c:I = -0x1


# instance fields
.field protected final a:Ljava/lang/String;

.field protected b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private g:Z

.field private h:Z

.field private i:Z

.field private j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;",
            ">;"
        }
    .end annotation
.end field

.field private n:J

.field private o:Z

.field private p:Z

.field private q:Ljava/lang/String;

.field private r:Ljava/lang/String;

.field private s:Ljava/lang/String;

.field private t:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;",
            ">;"
        }
    .end annotation
.end field

.field private u:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->a:Ljava/lang/String;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->g:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->h:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->i:Z

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->n:J

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->o:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->p:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->s:Ljava/lang/String;

    if-eqz p1, :cond_25

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->t(Ljava/lang/String;)V

    :cond_25
    return-void
.end method

.method public static a(Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_26

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_26

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    invoke-direct {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_26
    return-object v0
.end method


# virtual methods
.method public A()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v0, :cond_2c

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object v1

    if-eqz v1, :cond_2c

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-direct {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->q()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->k(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->s(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->B()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->j(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    :cond_2c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    return-object v0
.end method

.method public B()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->D()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public C()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->g:Z

    return v0
.end method

.method public D()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->h:Z

    return v0
.end method

.method public E()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->i:Z

    return v0
.end method

.method public F()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    if-nez v0, :cond_15

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_15

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->j:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    return-object v0
.end method

.method public G()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->w()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x2

    return v0
.end method

.method public H()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public I()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->J()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public J()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->Q()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const-string v0, "3"

    return-object v0
.end method

.method public K()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->k:Ljava/lang/String;

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->k:Ljava/lang/String;

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->k:Ljava/lang/String;

    return-object v0
.end method

.method public L()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->l:Ljava/lang/String;

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->d()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->l:Ljava/lang/String;

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->l:Ljava/lang/String;

    return-object v0
.end method

.method public M()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->m:Ljava/util/List;

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->m:Ljava/util/List;

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->m:Ljava/util/List;

    return-object v0
.end method

.method public N()J
    .registers 6

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->n:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->w()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->n:J

    :cond_14
    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->n:J

    return-wide v0
.end method

.method public O()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->o:Z

    return v0
.end method

.method public P()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->q:Ljava/lang/String;

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->x()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->q:Ljava/lang/String;

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->q:Ljava/lang/String;

    return-object v0
.end method

.method public Q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r:Ljava/lang/String;

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->y()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r:Ljava/lang/String;

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r:Ljava/lang/String;

    return-object v0
.end method

.method public R()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ap()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ap()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_15
    const/4 v0, 0x0

    return v0
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->p:Z

    return-void
.end method

.method public a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->p:Z

    return v0
.end method

.method public b(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Z)V

    :cond_7
    return-void
.end method

.method public b()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->P()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->d:Ljava/lang/String;

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->d:Ljava/lang/String;

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->d:Ljava/lang/String;

    return-object v0
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->g:Z

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->i()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->h:Z

    return-void
.end method

.method public e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/CtrlExt;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public e(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->i:Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 5

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->hashCode()I

    move-result v2

    if-ne v0, v2, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->d()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_23

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->d()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    return p1

    :cond_23
    return v1
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->s:Ljava/lang/String;

    return-object v0
.end method

.method public f(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->o:Z

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->r()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const-string v0, "2"

    return-object v0
.end method

.method public h()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->E()I

    move-result v0

    return v0

    :cond_b
    const/4 v0, 0x2

    return v0
.end method

.method public hashCode()I
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->d()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_c

    :cond_b
    const/4 v0, -0x1

    :goto_c
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    and-int/2addr v0, v1

    return v0
.end method

.method public i()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->y()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->j()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const-string v0, ""

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->e:Ljava/lang/String;

    if-nez v0, :cond_14

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->e:Ljava/lang/String;

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->e:Ljava/lang/String;

    return-object v0
.end method

.method public l()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->t:Ljava/util/List;

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->I()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->t:Ljava/util/List;

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->t:Ljava/util/List;

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->u:Ljava/lang/String;

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->E()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->u:Ljava/lang/String;

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->u:Ljava/lang/String;

    return-object v0
.end method

.method public n()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->n()J

    move-result-wide v0

    return-wide v0

    :cond_9
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public o()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->m()J

    move-result-wide v0

    return-wide v0

    :cond_9
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public p()Z
    .registers 6

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->o()J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public q()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->l()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const-string v0, ""

    return-object v0
.end method

.method public r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public s()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    return-object v0
.end method

.method public t()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->h()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public u()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->w()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public v()J
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->g()J

    move-result-wide v0

    return-wide v0

    :cond_b
    const-wide/16 v0, 0x1f4

    return-wide v0
.end method

.method public w()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->h()I

    move-result v0

    return v0

    :cond_b
    const/16 v0, 0x32

    return v0
.end method

.method public x()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->k()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const-string v0, ""

    return-object v0
.end method

.method public y()Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->r()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->j()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const-string v0, ""

    return-object v0
.end method

.method public z()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->a:Ljava/lang/String;

    return-object v0
.end method
