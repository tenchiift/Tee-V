###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton)
.class public Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;
.super Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;


# static fields
.field private static final c:Ljava/lang/String; = "AppDownloadButton"


# instance fields
.field private A:Z

.field private B:Z

.field private C:Ljava/lang/String;

.field private D:Z

.field private E:Z

.field private F:I

.field private G:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

.field private d:I

.field private e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private f:Lcom/huawei/openalliance/ad/ppskit/views/a;

.field private g:Z

.field private h:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

.field private i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;

.field private j:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;

.field private k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field private l:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

.field private m:I

.field private n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private o:Z

.field private p:I

.field private q:I

.field private r:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;",
            ">;"
        }
    .end annotation
.end field

.field private s:Z

.field private t:Ljava/lang/String;

.field private u:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private v:Ljava/lang/String;

.field private w:Z

.field private x:Lcom/huawei/openalliance/ad/ppskit/yr;

.field private y:Landroid/view/View$OnClickListener;

.field private z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d:I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    const/4 v3, 0x2

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->q:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->s:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->B:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->D:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->E:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->F:I

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 7

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d:I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    const/4 v3, 0x2

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->q:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->s:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->B:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->D:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->E:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->F:I

    invoke-virtual {p0, p1, p2, v1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 8

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d:I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    const/4 v3, 0x2

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->q:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->s:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->B:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->D:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->E:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->F:I

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 9

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d:I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/4 v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o:Z

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    const/4 v3, 0x2

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->q:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->s:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->B:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->D:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->E:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->F:I

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method private A()V
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_38

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v0, v1, :cond_38

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->z:Z

    if-eqz v0, :cond_38

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A:Z

    if-eqz v0, :cond_38

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iu;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/iu;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$9;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->a(Lcom/huawei/openalliance/ad/ppskit/it$a;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->B:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getLeftSize()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/iu;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V

    return-void

    :cond_38
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->i()V

    return-void
.end method

.method private B()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_21

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->a(Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.huawei.appmarket"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->m(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const v1, 0x5fa760c

    if-lt v0, v1, :cond_21

    const/4 v0, 0x1

    return v0

    :cond_21
    const/4 v0, 0x0

    return v0
.end method

.method private C()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;-><init>()V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a(Z)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask$a;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_ae

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Ljava/lang/Integer;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->q:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->c(Ljava/lang/Integer;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->C:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v1, :cond_8f

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->e(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->h(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aE()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->i(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->j(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->k(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->b(I)V

    :cond_8f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->g(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->f(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->w()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "AppDownloadButton"

    const-string v3, " new allowedNonWifiNetwork=%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_ae
    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->F:I

    return p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
    .registers 9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getStatus()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object p2, v2, v1

    const-string p2, "AppDownloadButton"

    const-string v4, "refreshStatus, downloadStatus:%s, packageName:%s"

    invoke-static {p2, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    packed-switch v0, :pswitch_data_6c

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p1

    :pswitch_1e
    if-nez p3, :cond_37

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p3, v1, v3

    const-string p3, " hasInstalled=%s"

    invoke-static {p2, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/b;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;)Z

    return-object v0

    :cond_37
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p1

    :pswitch_3a
    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    :goto_3c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getProgress()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    return-object p2

    :pswitch_43
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getProgress()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    if-lez p1, :cond_4e

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->PAUSE:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p1

    :cond_4e
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p1

    :pswitch_51
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALL:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p1

    :pswitch_54
    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOADING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    goto :goto_3c

    :pswitch_57
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->x()I

    move-result p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getProgress()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    if-nez p2, :cond_69

    if-lez p1, :cond_66

    goto :goto_69

    :cond_66
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p1

    :cond_69
    :goto_69
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->PAUSE:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p1

    :pswitch_data_6c
    .packed-switch 0x0
        :pswitch_57
        :pswitch_54
        :pswitch_54
        :pswitch_51
        :pswitch_43
        :pswitch_3a
        :pswitch_1e
    .end packed-switch
.end method

.method private a(ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Ljava/lang/String;
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->r:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return-object v1

    :cond_a
    const/4 v0, 0x1

    if-eq p1, v0, :cond_f

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x2

    :goto_10
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)I

    move-result p2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->c()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->r:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v4, v1

    move-object v5, v4

    :cond_20
    :goto_20
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;

    if-nez v6, :cond_2f

    goto :goto_20

    :cond_2f
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->a()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-array v8, v0, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v7, v8, v9

    const-string v7, "AppDownloadButton"

    const-string v9, "state.getShowPosition() is %s"

    invoke-static {v7, v9, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->a()I

    move-result v7

    if-ne p1, v7, :cond_20

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->b()I

    move-result v7

    if-ne p2, v7, :cond_71

    new-instance v7, Ljava/util/Locale;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->c()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_67

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->d()Ljava/lang/String;

    move-result-object v1

    goto :goto_7c

    :cond_67
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->e()I

    move-result v7

    if-ne v0, v7, :cond_71

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->d()Ljava/lang/String;

    move-result-object v4

    :cond_71
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->b()I

    move-result v7

    if-nez v7, :cond_20

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/TextState;->d()Ljava/lang/String;

    move-result-object v5

    goto :goto_20

    :cond_7c
    :goto_7c
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_83

    goto :goto_84

    :cond_83
    move-object v4, v1

    :goto_84
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_8b

    goto :goto_8c

    :cond_8b
    move-object v5, v4

    :goto_8c
    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_60

    if-eqz p2, :cond_60

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v0, :cond_9

    goto :goto_60

    :cond_9
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p2, v0, p2

    packed-switch p2, :pswitch_data_64

    const/4 p1, 0x0

    return-object p1

    :pswitch_16
    const p2, 0x7f13025f

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1e
    const p2, 0x7f13025e

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_26
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->F:I

    invoke-static {p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/o;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_2f
    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    const/16 v0, 0xb

    if-ne p2, v0, :cond_3d

    const p2, 0x7f13025a

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3d
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {}, Ljava/text/NumberFormat;->getPercentInstance()Ljava/text/NumberFormat;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_51
    const p2, 0x7f130262

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_59
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/o;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_60
    :goto_60
    const-string p1, ""

    return-object p1

    nop

    :pswitch_data_64
    .packed-switch 0x1
        :pswitch_59
        :pswitch_51
        :pswitch_2f
        :pswitch_26
        :pswitch_1e
        :pswitch_16
    .end packed-switch
.end method

.method private a(Landroid/content/Context;)V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-direct {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void
.end method

.method private a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 6

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "configtext "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppDownloadButton"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Ljava/lang/CharSequence;ZLcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void

    :cond_26
    const/4 p1, 0x0

    invoke-virtual {p0, p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Ljava/lang/CharSequence;ZLcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Landroid/content/Context;)V
    .registers 4

    if-eqz p1, :cond_9

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALL:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    :cond_9
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->y()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object p0

    return-object p0
.end method

.method private b(I)V
    .registers 11

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p1, :cond_5a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    if-nez p1, :cond_12

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d:I

    const/4 v0, 0x4

    if-eq p1, v0, :cond_12

    goto :goto_5a

    :cond_12
    const-string p1, "AppDownloadButton"

    const-string v0, "rpt show for missing imp."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    if-eqz p1, :cond_36

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->g()J

    move-result-wide v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->h()I

    move-result p1

    goto :goto_3a

    :cond_36
    const-wide/16 v0, 0x1f4

    const/16 p1, 0x32

    :goto_3a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 p1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/d;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "0,0"

    invoke-static/range {v2 .. v8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    :cond_5a
    :goto_5a
    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->f:Lcom/huawei/openalliance/ad/ppskit/views/a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;I)Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    move-result-object v0

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->b:I

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setTextColor(I)V

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Landroid/content/Context;)V
    .registers 4

    if-eqz p1, :cond_9

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    :cond_9
    return-void
.end method

.method private b(Ljava/lang/String;I)V
    .registers 5

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(I)Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(I)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;-><init>()V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/d;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->G:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/view/View;)[I

    move-result-object v1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a()Lcom/huawei/openalliance/ad/ppskit/ul;

    move-result-object v0

    invoke-static {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[ILcom/huawei/openalliance/ad/ppskit/ul;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->G:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    :cond_3f
    return-void
.end method

.method private b(Z)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f130282

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->u()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o:Z

    if-eqz v0, :cond_37

    if-eqz p1, :cond_37

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$7;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    return-void

    :cond_37
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->z()V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p0
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->l:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v2, :cond_10

    const/4 v2, 0x0

    goto :goto_14

    :cond_10
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    :goto_14
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const-string v0, "AppDownloadButton"

    const-string v1, "processStatus, status:%s, preStatus:%s, packageName:%s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_27
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->l()Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-eq v0, v1, :cond_39

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void

    :cond_39
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-nez v1, :cond_43

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    :cond_43
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->f:Lcom/huawei/openalliance/ad/ppskit/views/a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {v2, v3, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/views/a;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;I)Lcom/huawei/openalliance/ad/ppskit/views/a$a;

    move-result-object v2

    iget v3, v2, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->b:I

    invoke-virtual {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setTextColor(I)V

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    const/4 v4, -0x1

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/views/a$a;->a:Landroid/graphics/drawable/Drawable;

    if-eq v3, v4, :cond_5f

    invoke-virtual {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->a(Landroid/graphics/drawable/Drawable;I)V

    goto :goto_62

    :cond_5f
    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    :goto_62
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/16 v2, 0xb

    packed-switch v1, :pswitch_data_ae

    goto :goto_a4

    :pswitch_73
    if-eqz p1, :cond_a4

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Landroid/content/Context;)V

    return-void

    :pswitch_79
    if-eqz p1, :cond_a4

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Landroid/content/Context;)V

    return-void

    :pswitch_7f
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;)V

    return-void

    :pswitch_83
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOADING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-direct {p0, v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    if-eq p1, v2, :cond_a4

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setProgress(I)V

    return-void

    :pswitch_94
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->PAUSE:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-direct {p0, v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    if-eq p1, v2, :cond_a4

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m:I

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setProgress(I)V

    :cond_a4
    :goto_a4
    return-void

    :pswitch_a5
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-direct {p0, v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    return-void

    nop

    :pswitch_data_ae
    .packed-switch 0x1
        :pswitch_a5
        :pswitch_94
        :pswitch_83
        :pswitch_7f
        :pswitch_79
        :pswitch_73
    .end packed-switch
.end method

.method private c(I)Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v0, 0x1

    if-ne p1, v0, :cond_a

    return v0

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    if-eqz p1, :cond_13

    return v0

    :cond_13
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p1

    const/4 v2, 0x7

    if-ne p1, v2, :cond_1d

    return v0

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p1

    const/16 v2, 0xc

    if-ne p1, v2, :cond_30

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Lcom/huawei/openalliance/ad/ppskit/activity/InterstitialAdActivity;

    if-eqz p1, :cond_30

    return v0

    :cond_30
    return v1
.end method

.method private d(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_9

    goto :goto_11

    :cond_9
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void

    :cond_11
    :goto_11
    const-string p1, "AppDownloadButton"

    const-string v0, "installApk, appinfo or content record is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->x()Z

    move-result p0

    return p0
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->z()V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A()V

    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->h:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    return-object p0
.end method

.method private getLeftSize()J
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_7

    return-wide v1

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getFileSize()J

    move-result-wide v3

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->u()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v5, v6, v7

    const-string v5, "AppDownloadButton"

    const-string v7, " filesize=%s"

    invoke-static {v5, v7, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getFileSize()J

    move-result-wide v5

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getDownloadedSize()J

    move-result-wide v7

    sub-long/2addr v5, v7

    cmp-long v0, v5, v1

    if-gtz v0, :cond_38

    goto :goto_39

    :cond_38
    return-wide v5

    :cond_39
    :goto_39
    return-wide v3
.end method

.method private getTask()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_ab

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v1, :cond_68

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->d(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->W()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->e(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->h(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aE()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aG()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->i(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aH()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->j(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->b(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->k(Ljava/lang/String;)V

    :cond_68
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->h()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const-string v1, "AppDownloadButton"

    const-string v5, "task.getCallerPackageName()=%s"

    invoke-static {v1, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v3, v2, v4

    const-string v3, "callerPackageName %s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->h()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_99

    :goto_8e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->f(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->t:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->g(Ljava/lang/String;)V

    return-object v0

    :cond_99
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->h()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_ab

    const-string v2, "change caller package"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8e

    :cond_ab
    return-object v0
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->l:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object p0
.end method

.method private k()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;
    .registers 6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALL:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->l:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object v2

    :cond_e
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v1

    const/4 v3, 0x0

    if-eqz v1, :cond_26

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    goto :goto_33

    :cond_26
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v2

    if-eqz v2, :cond_31

    invoke-direct {p0, v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v1

    goto :goto_33

    :cond_31
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    :goto_33
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iput-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->l:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v3

    const/4 v1, 0x1

    aput-object v0, v4, v1

    const-string v0, "AppDownloadButton"

    const-string v1, "refreshAppStatus, status:%s, packageName:%s"

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v2
.end method

.method private l()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->h(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_28

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_28

    const-string v2, "6"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    const/4 v0, 0x1

    return v0

    :cond_28
    return v1
.end method

.method private m()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_10

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v()V

    const-string v0, "AppDownloadButton"

    const-string v2, "appInfo is empty"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_10
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_18

    return v4

    :cond_18
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_23

    return v4

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->a(Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :cond_32

    return v4

    :cond_32
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->h(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_76

    const-string v2, "7"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->l()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_55

    return v4

    :cond_55
    const-string v2, "9"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_76

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->B()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_76

    return v4

    :cond_76
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v()V

    return v1
.end method

.method private n()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->h(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->l()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3f

    const-string v1, "7"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uriaction/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uriaction/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/b;->a()Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string v0, "appmarket"

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Ljava/lang/String;I)V

    const/4 v0, 0x1

    return v0

    :cond_3c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v()V

    :cond_3f
    const/4 v0, 0x0

    return v0
.end method

.method private o()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->h(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_43

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_43

    const-string v1, "6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uriaction/m;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uriaction/m;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/m;->a(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->C:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/uriaction/m;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/m;->a()Z

    const-string v0, "appminimarket"

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Ljava/lang/String;I)V

    const/4 v0, 0x1

    return v0

    :cond_43
    const/4 v0, 0x0

    return v0
.end method

.method private p()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->h(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "9"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->B()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4a

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/uriaction/h;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/uriaction/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Z)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/h;->a()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->d()Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-direct {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Ljava/lang/String;I)V

    return v1

    :cond_47
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v()V

    :cond_4a
    const/4 v0, 0x0

    return v0
.end method

.method private q()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_42

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_42

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->C()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_42

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->u:Ljava/util/Map;

    invoke-static {v2, v3, v4, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/d;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;ZLjava/util/List;)Lcom/huawei/openalliance/ad/ppskit/xe;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->a()Z

    move-result v0

    if-eqz v0, :cond_3f

    const-string v0, "web"

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Ljava/lang/String;I)V

    const/4 v0, 0x1

    return v0

    :cond_3f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v()V

    :cond_42
    :goto_42
    return v1
.end method

.method private r()V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onClick, status:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppDownloadButton"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_50

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4b

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3d

    const/4 v1, 0x4

    if-eq v0, v1, :cond_39

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2f

    goto :goto_6f

    :cond_2f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_6f

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void

    :cond_39
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->s()V

    return-void

    :cond_3d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_6f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    return-void

    :cond_4b
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Z)V

    return-void

    :cond_50
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a()Z

    move-result v0

    if-nez v0, :cond_5d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->x()Z

    move-result v0

    if-eqz v0, :cond_5d

    goto :goto_6f

    :cond_5d
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->s:Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Z)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w:Z

    if-nez v0, :cond_6f

    const-string v0, "download"

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-direct {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Ljava/lang/String;I)V

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w:Z

    :cond_6f
    :goto_6f
    return-void
.end method

.method private s()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->u()Z

    move-result v0

    if-eqz v0, :cond_19

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->F:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_19

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->t()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    const-wide/16 v1, 0x258

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V

    return-void

    :cond_19
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->x()Z

    return-void
.end method

.method private t()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->C()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v1

    if-eqz v0, :cond_14

    if-nez v1, :cond_d

    goto :goto_14

    :cond_d
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/f;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/local/f;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/f;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    :cond_14
    :goto_14
    return-void
.end method

.method private u()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tf;->E(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/o;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method private v()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->x:Lcom/huawei/openalliance/ad/ppskit/yr;

    if-eqz v0, :cond_7

    invoke-interface {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/yr;->a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    :cond_7
    return-void
.end method

.method private w()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->x:Lcom/huawei/openalliance/ad/ppskit/yr;

    if-eqz v0, :cond_7

    invoke-interface {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/yr;->b(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->y:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_e

    invoke-interface {v0, p0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_e
    return-void
.end method

.method private x()Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/n;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/n;-><init>()V

    goto :goto_25

    :cond_20
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/b;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/b;-><init>()V

    :goto_25
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v0, v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/download/app/h;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Integer;)Z

    move-result v0

    if-eqz v0, :cond_5d

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w:Z

    const/4 v1, 0x1

    if-nez v0, :cond_47

    const-string v0, "app"

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-direct {p0, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Ljava/lang/String;I)V

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w:Z

    :cond_47
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.huawei.hms.pps.action.OPEN_IN_ADREWARD"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->notifyMessage(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V

    :cond_5d
    return v1
.end method

.method private y()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m()Z

    move-result v0

    const-string v1, "AppDownloadButton"

    if-nez v0, :cond_e

    const-string v0, "click action invalid."

    :goto_a
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p()Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "open harmony service"

    goto :goto_a

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v0, v2, :cond_24

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->r()V

    return-void

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n()Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string v0, "open Ag detail"

    goto :goto_a

    :cond_2d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o()Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v0, "open Ag mini detail"

    goto :goto_a

    :cond_36
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->D:Z

    if-eqz v0, :cond_43

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->q()Z

    move-result v0

    if-eqz v0, :cond_43

    const-string v0, "open Gp detail"

    goto :goto_a

    :cond_43
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->z()V

    return-void
.end method

.method private z()V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f130282

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1a
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getLeftSize()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;

    if-eqz v2, :cond_38

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-interface {v2, v3, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;J)Z

    move-result v0

    if-eqz v0, :cond_37

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A()V

    :cond_37
    return-void

    :cond_38
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g()V

    return-void

    :cond_3c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A()V

    return-void
.end method


# virtual methods
.method public a(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(J)V

    :cond_7
    return-void
.end method

.method public a(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/a;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/views/a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->f:Lcom/huawei/openalliance/ad/ppskit/views/a;

    const/4 p1, 0x0

    invoke-super {p0, p1, p1, p1, p1}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$b;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setCancelBtnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->g()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v1, :cond_10

    const/4 v1, 0x0

    goto :goto_14

    :cond_10
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    :goto_14
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getProgress()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const-string v0, "AppDownloadButton"

    const-string v1, "onProgressChanged, taskId:%s, packageName %s, progress:%s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_49

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->g()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_49

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_49
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/CharSequence;ZLcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->j:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;

    if-eqz v0, :cond_e

    if-eqz p2, :cond_e

    invoke-interface {v0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;->a(Ljava/lang/CharSequence;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_e
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v0, :cond_c

    const/4 v0, 0x0

    goto :goto_10

    :cond_c
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :goto_10
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "AppDownloadButton"

    const-string v2, "onStatusChanged, packageName:%s, packageName %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_36

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$11;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$11;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_36
    return-void
.end method

.method public a(Ljava/lang/String;I)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p1, v1, v0

    const-string p1, "AppDownloadButton"

    const-string v0, "status %s, packageName:%s"

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/o;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)Z

    move-result p1

    if-eqz p1, :cond_2a

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$3;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;I)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_2a
    return-void
.end method

.method public a(Z)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->e(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f130282

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->u()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o:Z

    if-eqz v0, :cond_37

    if-eqz p1, :cond_37

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    return-void

    :cond_37
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->y()V

    return-void
.end method

.method public a(ZLjava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->D:Z

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->u:Ljava/util/Map;

    return-void
.end method

.method public b()V
    .registers 1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->i()V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->g()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v1, :cond_10

    const/4 v1, 0x0

    goto :goto_14

    :cond_10
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    :goto_14
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->getStatus()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    const-string v0, "AppDownloadButton"

    const-string v1, "onStatusChanged, taskId:%s, packageName %s, status:%s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_49

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->g()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_49

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$10;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$10;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_49
    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_18

    if-eqz p1, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_18
    return-void
.end method

.method public c()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Ljava/lang/String;)V

    return-void
.end method

.method public d()V
    .registers 3

    const-string v0, "AppDownloadButton"

    const-string v1, "on user cancel download."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c()V

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-object v0
.end method

.method public f()V
    .registers 3

    const-string v0, "download"

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Ljava/lang/String;I)V

    return-void
.end method

.method public g()V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->B()Z

    move-result v0

    if-nez v0, :cond_23

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/iv;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/iv;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$8;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->a(Lcom/huawei/openalliance/ad/ppskit/it$a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getLeftSize()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/iv;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V

    return-void

    :cond_23
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A()V

    return-void
.end method

.method public getCallerPackageName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v:Ljava/lang/String;

    return-object v0
.end method

.method public getClickActionListener()Lcom/huawei/openalliance/ad/ppskit/yr;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->x:Lcom/huawei/openalliance/ad/ppskit/yr;

    return-object v0
.end method

.method public getClickInfo()Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->G:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    return-object v0
.end method

.method public getRoundRadius()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getStyle()Lcom/huawei/openalliance/ad/ppskit/views/a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/a;->f()I

    move-result v0

    return v0
.end method

.method public getSdkVersion()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->t:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-nez v0, :cond_6

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    :cond_6
    return-object v0
.end method

.method public getStyle()Lcom/huawei/openalliance/ad/ppskit/views/a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->f:Lcom/huawei/openalliance/ad/ppskit/views/a;

    return-object v0
.end method

.method public h()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->B:Z

    return v0
.end method

.method public i()V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "AppDownloadButton"

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "downloadApp, status:%s"

    invoke-static {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-eq v0, v4, :cond_1f

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->PAUSE:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne v0, v4, :cond_69

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_69

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_5e

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Ljava/lang/Integer;)V

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->q:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->c(Ljava/lang/Integer;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->C:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;->a(Ljava/lang/String;)V

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g:Z

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->setAllowedMobileNetowrk(Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->c(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/base/LocalDownloadTask;->w()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, " allowedNonWifiNetwork= %s"

    invoke-static {v3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_5e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->C()Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    :cond_69
    return-void
.end method

.method public j()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->s:Z

    return v0
.end method

.method public onAttachedToWindow()V
    .registers 7

    const-string v0, "AppDownloadButton"

    const-string v1, "onAttachedToWindow appinfo is "

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->E:Z

    :try_start_a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_26

    const-string v1, "onAttachedToWindow, packageName:%s"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v3, :cond_19

    move-object v3, v4

    goto :goto_1d

    :cond_19
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    :goto_1d
    new-array v2, v2, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3b

    :cond_26
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3b
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V

    invoke-virtual {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;)V
    :try_end_47
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_47} :catch_4e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_47} :catch_48

    return-void

    :catch_48
    const-string v1, "onAttachedToWindow Exception"

    :goto_4a
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_51

    :catch_4e
    const-string v1, "onAttachedToWindow RuntimeException"

    goto :goto_4a

    :goto_51
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->a()Z

    move-result p1

    const-string v0, "AppDownloadButton"

    if-eqz p1, :cond_e

    const-string p1, "fast click"

    :goto_a
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->m()Z

    move-result p1

    if-nez p1, :cond_17

    const-string p1, "click action invalid."

    goto :goto_a

    :cond_17
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->w()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p()Z

    move-result p1

    if-eqz p1, :cond_23

    const-string p1, "open harmony service"

    goto :goto_a

    :cond_23
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    if-ne p1, v1, :cond_2d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->r()V

    return-void

    :cond_2d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n()Z

    move-result p1

    if-eqz p1, :cond_36

    const-string p1, "open Ag detail"

    goto :goto_a

    :cond_36
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o()Z

    move-result p1

    if-eqz p1, :cond_3f

    const-string p1, "open Ag mini detail"

    goto :goto_a

    :cond_3f
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->D:Z

    if-eqz p1, :cond_4c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->q()Z

    move-result p1

    if-eqz p1, :cond_4c

    const-string p1, "open Gp detail"

    goto :goto_a

    :cond_4c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->r()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 6

    const-string v0, "AppDownloadButton"

    const-string v1, "onDetachedFromWindow appinfo is "

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->E:Z

    :try_start_a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    if-eqz v3, :cond_25

    const-string v1, "onDetachedFromWindow, packageName:%s"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez v3, :cond_18

    const/4 v3, 0x0

    goto :goto_1c

    :cond_18
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    :goto_1c
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3a

    :cond_25
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3a
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V
    :try_end_43
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_43} :catch_4a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_43} :catch_44

    return-void

    :catch_44
    const-string v1, "onDetachedFromWindow Exception"

    :goto_46
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4d

    :catch_4a
    const-string v1, "onDetachedFromWindow RuntimeException"

    goto :goto_46

    :goto_4d
    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->k:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "AppDownloadButton"

    const-string v2, "onVisibilityChanged, status:%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->E:Z

    if-nez p1, :cond_1c

    const-string p1, "not attached to window, return."

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1c
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;)V

    return-void
.end method

.method public setAllowedNonWifiNetwork(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g:Z

    return-void
.end method

.method public setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/ppskit/views/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->f:Lcom/huawei/openalliance/ad/ppskit/views/a;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;)V

    return-void
.end method

.method public setAppInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setAppInfo appInfo is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->c(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppDownloadButton"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz p1, :cond_22

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a()Lcom/huawei/openalliance/ad/ppskit/download/local/d;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/download/local/d;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/local/base/e;)V

    :cond_22
    return-void
.end method

.method public setButtonTextWatcher(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->j:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;

    return-void
.end method

.method public setCallerPackageName(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->v:Ljava/lang/String;

    return-void
.end method

.method public setClickActionListener(Lcom/huawei/openalliance/ad/ppskit/yr;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->x:Lcom/huawei/openalliance/ad/ppskit/yr;

    return-void
.end method

.method public setClickInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->G:Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;

    return-void
.end method

.method public setContentRecord(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    const-string v0, "AppDownloadButton"

    if-eqz p1, :cond_33

    :try_start_4
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v1

    if-eqz v1, :cond_16

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAppInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->isPermPromptForLanding()Z

    move-result v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setShowPermissionDialog(Z)V

    :cond_16
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d(Ljava/lang/String;)V

    const/4 v1, 0x2

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->U()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->r:Ljava/util/List;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/tf;->k(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->z:Z

    return-void

    :cond_33
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAppInfo(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->n:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    :try_end_39
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_39} :catch_40
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_39} :catch_3a

    return-void

    :catch_3a
    const-string p1, "setAdLandingPageData error"

    :goto_3c
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_43

    :catch_40
    const-string p1, "setAdLandingPageData IllegalArgumentException"

    goto :goto_3c

    :goto_43
    return-void
.end method

.method public setLinkedCoverClickListener(Landroid/view/View$OnClickListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->y:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setNeedShowConfirmDialog(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->A:Z

    return-void
.end method

.method public setNeedShowPermision(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->s:Z

    return-void
.end method

.method public setOnDownloadStatusChangedListener(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->h:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    return-void
.end method

.method public setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->i:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;

    return-void
.end method

.method public setPadding(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->a(IIII)V

    return-void
.end method

.method public setPaddingRelative(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->b(IIII)V

    return-void
.end method

.method public setPosition(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d:I

    return-void
.end method

.method public setSdkVersion(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->t:Ljava/lang/String;

    return-void
.end method

.method public setShowPermissionDialog(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->o:Z

    return-void
.end method

.method public setSource(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->p:I

    return-void
.end method

.method public setVenusExt(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->C:Ljava/lang/String;

    return-void
.end method

.method public setVisibility(I)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownBtnContainer;->setVisibilityInner(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$10)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$10;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass11 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$11)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$11;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass12 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$12)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->h(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v1

    if-eq v0, v1, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$12;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    :cond_2a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->g(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$3;->a:I

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;I)I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e()Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$4)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->values()[Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOAD:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->PAUSE:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->DOWNLOADING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLED:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALL:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$4;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;->INSTALLING:Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$5)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->b(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass5.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$5$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5$1;->a:Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->a(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;Lcom/huawei/openalliance/ad/ppskit/download/local/AppLocalDownloadTask;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;

    if-eqz v1, :cond_18

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$5;->b:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->c(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;->a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V

    :cond_18
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$6)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$6;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$7)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$7;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->e(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$8)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$8;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/it$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setAllowedNonWifiNetwork(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$8;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->f(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$9)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/it$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$9;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$9;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$9;->a:Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->i()V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.a (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/CharSequence;Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)Ljava/lang/CharSequence;
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.b (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$b)
.class Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$b;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string p1, "AppDownloadButton"

    const-string v0, "on cancel btn click."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$b;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton;->d()V

    :cond_14
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.c (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$c)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.d (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$d)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;J)Z
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.AppDownloadButton.e (com.huawei.openalliance.ad.ppskit.views.AppDownloadButton$e)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/views/AppDownloadButton$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/download/app/AppStatus;)V
.end method
