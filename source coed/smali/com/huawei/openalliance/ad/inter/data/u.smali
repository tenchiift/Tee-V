###### Class com.huawei.openalliance.ad.inter.data.u (com.huawei.openalliance.ad.inter.data.u)
.class public Lcom/huawei/openalliance/ad/inter/data/u;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final Code:J = 0x1d015dcL


# instance fields
.field private B:Ljava/lang/String;

.field private C:I

.field private D:Ljava/lang/String;

.field private F:I

.field private I:I

.field private L:I

.field private S:Ljava/lang/String;

.field private V:Ljava/lang/String;

.field private Z:I

.field private a:Ljava/lang/String;

.field private b:I

.field private c:Z

.field private d:I

.field private e:I

.field private f:I

.field private g:Ljava/lang/Float;

.field private h:Z

.field private i:Z

.field private j:F


# direct methods
.method public constructor <init>()V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "y"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->B:Ljava/lang/String;

    const-string v0, "n"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->S:Ljava/lang/String;

    const/16 v1, 0xc8

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->F:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->L:I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->a:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->b:I

    const/16 v2, 0x64

    iput v2, p0, Lcom/huawei/openalliance/ad/inter/data/u;->d:I

    const/16 v2, 0x5a

    iput v2, p0, Lcom/huawei/openalliance/ad/inter/data/u;->e:I

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->f:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->h:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->i:Z

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "y"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->B:Ljava/lang/String;

    const-string v1, "n"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->S:Ljava/lang/String;

    const/16 v2, 0xc8

    iput v2, p0, Lcom/huawei/openalliance/ad/inter/data/u;->F:I

    const/4 v2, 0x0

    iput v2, p0, Lcom/huawei/openalliance/ad/inter/data/u;->L:I

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->a:Ljava/lang/String;

    const/4 v3, 0x1

    iput v3, p0, Lcom/huawei/openalliance/ad/inter/data/u;->b:I

    const/16 v4, 0x64

    iput v4, p0, Lcom/huawei/openalliance/ad/inter/data/u;->d:I

    const/16 v4, 0x5a

    iput v4, p0, Lcom/huawei/openalliance/ad/inter/data/u;->e:I

    iput v2, p0, Lcom/huawei/openalliance/ad/inter/data/u;->f:I

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/inter/data/u;->h:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/inter/data/u;->i:Z

    if-eqz p1, :cond_ca

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->Code()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/inter/data/u;->V:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->I()I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/inter/data/u;->I:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->Z()I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/inter/data/u;->Z:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->B()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "a"

    if-nez v4, :cond_53

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->B()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_50

    goto :goto_53

    :cond_50
    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->B:Ljava/lang/String;

    goto :goto_55

    :cond_53
    :goto_53
    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->B:Ljava/lang/String;

    :goto_55
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->C()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->S:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->S()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->F:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->F()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->D:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->D()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->b:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->S:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->a:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->L()I

    move-result v1

    if-nez v1, :cond_79

    const/4 v1, 0x1

    goto :goto_7a

    :cond_79
    const/4 v1, 0x0

    :goto_7a
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->c:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->a()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_8c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->a()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->d:I

    :cond_8c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->b()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_9c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->b()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->e:I

    :cond_9c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->c()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/inter/data/u;->I(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->B()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_b0

    iput v3, p0, Lcom/huawei/openalliance/ad/inter/data/u;->C:I

    goto :goto_b2

    :cond_b0
    iput v2, p0, Lcom/huawei/openalliance/ad/inter/data/u;->C:I

    :goto_b2
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->h:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->d()Ljava/lang/Float;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(Ljava/lang/Float;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->f()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/inter/data/u;->Code(F)V

    :cond_ca
    return-void
.end method

.method private Code(Ljava/lang/Float;)V
    .registers 4

    if-nez p1, :cond_6

    const/4 p1, 0x0

    :goto_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->g:Ljava/lang/Float;

    return-void

    :cond_6
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_12

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->g:Ljava/lang/Float;

    return-void

    :cond_12
    const p1, 0x3fe38e39

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    goto :goto_3
.end method

.method private I(I)V
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->f:I

    return-void

    :cond_6
    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->f:I

    return-void
.end method


# virtual methods
.method public B()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->B:Ljava/lang/String;

    return-object v0
.end method

.method public C()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->S:Ljava/lang/String;

    return-object v0
.end method

.method public Code(F)V
    .registers 3

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_a

    const/high16 p1, 0x40600000    # 3.5f

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->j:F

    return-void

    :cond_a
    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->j:F

    return-void
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->L:I

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->a:Ljava/lang/String;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->i:Z

    return-void
.end method

.method public Code()Z
    .registers 4

    const/4 v0, 0x2

    iget v1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->b:I

    const/4 v2, 0x1

    if-eq v0, v1, :cond_1e

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->i:Z

    if-eqz v0, :cond_b

    goto :goto_1e

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->V:Ljava/lang/String;

    if-eqz v0, :cond_1c

    sget-object v1, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    return v2

    :cond_1c
    const/4 v0, 0x0

    return v0

    :cond_1e
    :goto_1e
    return v2
.end method

.method public D()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->b:I

    return v0
.end method

.method public F()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->D:Ljava/lang/String;

    return-object v0
.end method

.method public I()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->I:I

    return v0
.end method

.method public L()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->L:I

    return v0
.end method

.method public S()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->F:I

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->V:Ljava/lang/String;

    return-object v0
.end method

.method public V(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->I:I

    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/u;->V:Ljava/lang/String;

    return-void
.end method

.method public Z()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->Z:I

    return v0
.end method

.method public a()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->a:Ljava/lang/String;

    return-object v0
.end method

.method public b()Z
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->c:Z

    return v0
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->d:I

    return v0
.end method

.method public d()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->e:I

    return v0
.end method

.method public e()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->f:I

    return v0
.end method

.method public f()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->C:I

    return v0
.end method

.method public g()Ljava/lang/Float;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->g:Ljava/lang/Float;

    return-object v0
.end method

.method public h()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->i:Z

    return v0
.end method

.method public i()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->h:Z

    return v0
.end method

.method public j()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/inter/data/u;->j:F

    return v0
.end method
