###### Class com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo (com.huawei.openalliance.ad.ppskit.inter.data.VideoInfo)
.class public Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final a:J = 0x1d015dcL


# instance fields
.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:I

.field private e:I

.field private f:Ljava/lang/String;

.field private g:I

.field private h:Ljava/lang/String;

.field private i:I

.field private j:Ljava/lang/String;

.field private k:I

.field private l:Ljava/lang/String;

.field private m:I

.field private n:Z

.field private o:Z

.field private p:Z

.field private q:I

.field private r:I

.field private s:I

.field private t:Ljava/lang/Float;

.field private u:Z

.field private v:Z

.field private w:F


# direct methods
.method public constructor <init>()V
    .registers 4
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "y"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->f:Ljava/lang/String;

    const-string v0, "n"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->h:Ljava/lang/String;

    const/16 v1, 0xc8

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->i:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->k:I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->l:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->m:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->o:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->p:Z

    const/16 v2, 0x64

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->q:I

    const/16 v2, 0x5a

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->r:I

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->s:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->u:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->v:Z

    return-void
.end method

.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "y"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->f:Ljava/lang/String;

    const-string v1, "n"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->h:Ljava/lang/String;

    const/16 v2, 0xc8

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->i:I

    const/4 v2, 0x0

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->k:I

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->l:Ljava/lang/String;

    const/4 v3, 0x1

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->m:I

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->o:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->p:Z

    const/16 v4, 0x64

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->q:I

    const/16 v4, 0x5a

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->r:I

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->s:I

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->u:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->v:Z

    if-eqz p1, :cond_d4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->c:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->c()I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->d:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->d()I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->e()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "a"

    if-nez v4, :cond_5d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->e()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_5a

    goto :goto_5d

    :cond_5a
    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->f:Ljava/lang/String;

    goto :goto_5f

    :cond_5d
    :goto_5d
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->f:Ljava/lang/String;

    :goto_5f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->f()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->h:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->g()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->i:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->h()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->j:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->i()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->m:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->h:Ljava/lang/String;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->l:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->j()I

    move-result v1

    if-nez v1, :cond_83

    const/4 v1, 0x1

    goto :goto_84

    :cond_83
    const/4 v1, 0x0

    :goto_84
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->n:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->k()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_96

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->k()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->q:I

    :cond_96
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->l()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_a6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->l()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->r:I

    :cond_a6
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->m()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->h(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_ba

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g:I

    goto :goto_bc

    :cond_ba
    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g:I

    :goto_bc
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->n()Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->a(Ljava/lang/Float;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->o()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->u:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->p()F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->a(F)V

    :cond_d4
    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    const/high16 v0, 0xc800000

    return v0
.end method

.method public a(F)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->w:F

    return-void
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->d:I

    return-void
.end method

.method public a(Ljava/lang/Float;)V
    .registers 4

    if-nez p1, :cond_6

    const/4 p1, 0x0

    :goto_3
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->t:Ljava/lang/Float;

    return-void

    :cond_6
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_12

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->t:Ljava/lang/Float;

    return-void

    :cond_12
    const p1, 0x3fe38e39

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    goto :goto_3
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->n:Z

    return-void
.end method

.method public a(Landroid/content/Context;)Z
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->m:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v2, v0, :cond_1d

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->v:Z

    if-eqz v2, :cond_b

    goto :goto_1d

    :cond_b
    if-ne v1, v0, :cond_1b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->a()I

    move-result v2

    int-to-long v2, v2

    invoke-static {p1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dr;->a(Landroid/content/Context;Ljava/lang/String;J)Z

    move-result p1

    if-eqz p1, :cond_1b

    return v1

    :cond_1b
    const/4 p1, 0x0

    return p1

    :cond_1d
    :goto_1d
    return v1
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->k:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->f:Ljava/lang/String;

    return-void
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->o:Z

    return-void
.end method

.method public b(Landroid/content/Context;)Z
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->m:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v2, v0, :cond_2b

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->v:Z

    if-eqz v2, :cond_b

    goto :goto_2b

    :cond_b
    if-ne v1, v0, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->a()I

    move-result v2

    int-to-long v2, v2

    invoke-static {p1, v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dr;->a(Landroid/content/Context;Ljava/lang/String;J)Z

    move-result v0

    if-eqz v0, :cond_29

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->n:Z

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->j:Ljava/lang/String;

    invoke-static {p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dr;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_29

    :cond_28
    return v1

    :cond_29
    const/4 p1, 0x0

    return p1

    :cond_2b
    :goto_2b
    return v1
.end method

.method public c(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->i:I

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->h:Ljava/lang/String;

    return-void
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->p:Z

    return-void
.end method

.method public c()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->o:Z

    return v0
.end method

.method public d(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->m:I

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->j:Ljava/lang/String;

    return-void
.end method

.method public d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->u:Z

    return-void
.end method

.method public d()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->u:Z

    return v0
.end method

.method public e(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->k:I

    return-void
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->l:Ljava/lang/String;

    return-void
.end method

.method public e(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->v:Z

    return-void
.end method

.method public e()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->v:Z

    return v0
.end method

.method public f()F
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->w:F

    return v0
.end method

.method public f(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->q:I

    return-void
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->c:Ljava/lang/String;

    return-object v0
.end method

.method public g(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->r:I

    return-void
.end method

.method public getAutoPlayAreaRatio()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->q:I

    return v0
.end method

.method public getAutoPlayNetwork()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g:I

    return v0
.end method

.method public getAutoStopPlayAreaRatio()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->r:I

    return v0
.end method

.method public getDownloadNetwork()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->s:I

    return v0
.end method

.method public getSha256()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getSoundSwitch()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->l:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeBeforeVideoAutoPlay()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->i:I

    return v0
.end method

.method public getVideoAutoPlay()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoAutoPlayWithSound()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoDownloadUrl()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b:Ljava/lang/String;

    return-object v0
.end method

.method public getVideoDuration()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->d:I

    return v0
.end method

.method public getVideoFileSize()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->e:I

    return v0
.end method

.method public getVideoPlayMode()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->m:I

    return v0
.end method

.method public getVideoRatio()Ljava/lang/Float;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->t:Ljava/lang/Float;

    return-object v0
.end method

.method public h(I)V
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_6

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->s:I

    return-void

    :cond_6
    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->s:I

    return-void
.end method

.method public i(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->g:I

    return-void
.end method

.method public isBackFromFullScreen()Z
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->p:Z

    return v0
.end method

.method public isCheckSha256()Z
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->n:Z

    return v0
.end method
