###### Class com.huawei.openalliance.ad.ppskit.views.SixElementsView (com.huawei.openalliance.ad.ppskit.views.SixElementsView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;
.super Landroid/widget/LinearLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final a:Ljava/lang/String; = "SixElementsView"

.field private static final b:I = 0xc8

.field private static final c:I = 0x10

.field private static final d:D = 0.35

.field private static final e:D = 0.18

.field private static final f:Ljava/lang/String; = "bo-cn"

.field private static final g:Ljava/lang/String; = "\uff5c"

.field private static final h:I = 0x0

.field private static final i:I = 0x1

.field private static final k:I = 0x0

.field private static final l:I = 0x1


# instance fields
.field private A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field private j:I

.field private m:I

.field private n:F

.field private o:Landroid/content/Context;

.field private p:Landroid/view/View;

.field private q:Landroid/widget/TextView;

.field private r:Landroid/widget/TextView;

.field private s:Landroid/widget/TextView;

.field private t:Landroid/widget/TextView;

.field private u:Landroid/widget/TextView;

.field private v:Landroid/widget/TextView;

.field private w:Landroid/widget/TextView;

.field private x:Landroid/widget/TextView;

.field private y:Landroid/widget/TextView;

.field private z:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->m:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->n:F

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->m:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->n:F

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j:I

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->m:I

    const/4 p3, 0x0

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->n:F

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->b(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->s:Landroid/widget/TextView;

    return-object p0
.end method

.method private a(Landroid/text/SpannableString;Ljava/lang/String;)V
    .registers 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_20

    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const v4, 0xff5c

    if-ne v3, v4, :cond_1d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_20
    :goto_20
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge v1, p2, :cond_56

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$2;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0701a6

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-direct {p2, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    const/16 v4, 0x21

    invoke-virtual {p1, p2, v2, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    :cond_56
    return-void
.end method

.method private a(Landroid/text/SpannableString;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;)V
    .registers 6

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;

    invoke-direct {v0, p0, p4}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;)V

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    add-int/2addr p3, p2

    const/16 p4, 0x21

    invoke-virtual {p1, v0, p2, p3, p4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method private a(Landroid/widget/TextView;I)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    int-to-float p2, p2

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->t:Landroid/widget/TextView;

    return-object p0
.end method

.method private b()V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->n:F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->q:Landroid/widget/TextView;

    const/4 v1, 0x0

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->n:F

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_11
    const/4 v0, 0x1

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j:I

    if-eq v0, v1, :cond_1e

    const-string v0, "SixElementsView"

    const-string v1, "supportElderly is not 0, do not adaptation."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->h()Z

    move-result v0

    const v1, 0x7f070103

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->z:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    return-void

    :cond_2d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->r:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->s:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->t:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->u:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->v:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->w:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->x:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->y:Landroid/widget/TextView;

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/widget/TextView;I)V

    return-void
.end method

.method private b(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->h()Z

    move-result p2

    if-eqz p2, :cond_21

    const p2, 0x7f0d01bd

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a109b

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->z:Landroid/widget/TextView;

    goto/16 :goto_9d

    :cond_21
    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->m:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_30

    const p2, 0x7f0d01bc

    :goto_29
    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    goto :goto_34

    :cond_30
    const p2, 0x7f0d01be

    goto :goto_29

    :goto_34
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a109c

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->s:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a1096

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->t:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a109a

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->u:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a1099

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->v:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a12ea

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->w:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a0edd

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->x:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a0e3d

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->y:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->setTextMaxWidth(Landroid/view/View;)V

    :goto_9d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a1098

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->q:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    const p2, 0x7f0a1097

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->r:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->b()V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->u:Landroid/widget/TextView;

    return-object p0
.end method

.method private c()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getVersionName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->s:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_37

    :cond_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->s:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->s:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getVersionName()Ljava/lang/String;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v5, v6, v3

    const v5, 0x7f130216

    invoke-virtual {v4, v5, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_37
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->s:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_41

    const/4 v0, 0x1

    goto :goto_42

    :cond_41
    const/4 v0, 0x0

    :goto_42
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->i()Z

    move-result v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->t:Landroid/widget/TextView;

    if-eqz v4, :cond_4c

    const/4 v6, 0x0

    goto :goto_4e

    :cond_4c
    const/16 v6, 0x8

    :goto_4e
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->w:Landroid/widget/TextView;

    and-int v6, v4, v0

    if-eqz v6, :cond_59

    const/4 v6, 0x0

    goto :goto_5b

    :cond_59
    const/16 v6, 0x8

    :goto_5b
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    if-nez v4, :cond_65

    if-eqz v0, :cond_63

    goto :goto_65

    :cond_63
    const/4 v0, 0x0

    goto :goto_66

    :cond_65
    :goto_65
    const/4 v0, 0x1

    :goto_66
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->k()Z

    move-result v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->u:Landroid/widget/TextView;

    if-eqz v4, :cond_70

    const/4 v6, 0x0

    goto :goto_72

    :cond_70
    const/16 v6, 0x8

    :goto_72
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->x:Landroid/widget/TextView;

    and-int v6, v4, v0

    if-eqz v6, :cond_7d

    const/4 v6, 0x0

    goto :goto_7f

    :cond_7d
    const/16 v6, 0x8

    :goto_7f
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    if-nez v4, :cond_88

    if-eqz v0, :cond_87

    goto :goto_88

    :cond_87
    const/4 v1, 0x0

    :cond_88
    :goto_88
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j()Z

    move-result v0

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->v:Landroid/widget/TextView;

    if-eqz v0, :cond_92

    const/4 v5, 0x0

    goto :goto_94

    :cond_92
    const/16 v5, 0x8

    :goto_94
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->y:Landroid/widget/TextView;

    and-int/2addr v0, v1

    if-eqz v0, :cond_9d

    const/4 v2, 0x0

    :cond_9d
    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->v:Landroid/widget/TextView;

    return-object p0
.end method

.method private d()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getVersionName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const v1, 0x7f130216

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f130274

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1302a0

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f130219

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getVersionName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_54

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_54
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->i()Z

    move-result v0

    const-string v5, "\uff5c"

    if-eqz v0, :cond_62

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_62
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->k()Z

    move-result v6

    if-eqz v6, :cond_6e

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j()Z

    move-result v7

    if-eqz v7, :cond_7a

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7a
    new-instance v5, Landroid/text/SpannableString;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v8}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    if-eqz v0, :cond_8e

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v8, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-direct {p0, v5, v0, v1, v8}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/text/SpannableString;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;)V

    :cond_8e
    if-eqz v6, :cond_99

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-direct {p0, v5, v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/text/SpannableString;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;)V

    :cond_99
    if-eqz v7, :cond_a4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->c:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-direct {p0, v5, v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/text/SpannableString;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;)V

    :cond_a4
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v5, v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Landroid/text/SpannableString;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->z:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->z:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->z:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060123

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHighlightColor(I)V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    return-object p0
.end method

.method private e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->M()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "SixElementsView"

    const-string v1, "privacyUrl is empty."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->M()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method

.method private f()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->N()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->N()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Ljava/lang/String;)Z

    return-void

    :cond_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->g()V

    return-void
.end method

.method private g()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->O()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_23

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_23
    :goto_23
    const-string v0, "SixElementsView"

    const-string v1, "start landing detail activity landingPageData detail url is empty."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->f()V

    return-void
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->e()V

    return-void
.end method

.method private h()Z
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j:I

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->o:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method private i()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->O()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method private j()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->N()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->u()Z

    move-result v0

    if-eqz v0, :cond_18

    :cond_16
    const/4 v0, 0x1

    return v0

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method private k()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ah()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_28

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->M()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_28

    const/4 v0, 0x1

    return v0

    :cond_28
    :goto_28
    return v1
.end method

.method private setTextMaxWidth(Landroid/view/View;)V
    .registers 5

    if-nez p1, :cond_a

    const-string p1, "SixElementsView"

    const-string v0, "rootView is null.."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;Landroid/view/View;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->h()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->p:Landroid/view/View;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->setTextMaxWidth(Landroid/view/View;)V

    return-void
.end method

.method public a(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    const-string v0, "SixElementsView"

    if-nez p2, :cond_a

    const-string p1, "attrs is null.."

    :goto_6
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    sget-object v1, Lga/d;->g:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    if-nez p2, :cond_15

    const-string p1, "typedArray null.."

    goto :goto_6

    :cond_15
    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_17
    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j:I

    invoke-virtual {p2, v1, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->m:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->j:I

    const/high16 v2, 0x41800000    # 16.0f

    if-ne v1, v0, :cond_31

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result p1

    :goto_2d
    int-to-float p1, p1

    goto :goto_36

    :catchall_2f
    move-exception p1

    goto :goto_41

    :cond_31
    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d(Landroid/content/Context;F)I

    move-result p1

    goto :goto_2d

    :goto_36
    const/4 v0, 0x2

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->n:F
    :try_end_3d
    .catchall {:try_start_17 .. :try_end_3d} :catchall_2f

    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :goto_41
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    throw p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    const-string v0, "SixElementsView"

    if-nez p1, :cond_a

    const-string p1, "landingPageData is null."

    :goto_6
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->A:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    if-nez p1, :cond_17

    const-string p1, "appInfo is null."

    goto :goto_6

    :cond_17
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->q:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppName()Ljava/lang/String;

    move-result-object p1

    goto :goto_30

    :cond_2a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppDesc()Ljava/lang/String;

    move-result-object p1

    :goto_30
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->r:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->B:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getDeveloperName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->h()Z

    move-result p1

    if-eqz p1, :cond_48

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->d()V

    return-void

    :cond_48
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->c()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0a109a

    if-ne p1, v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->e()V

    return-void

    :cond_d
    const v0, 0x7f0a1099

    if-ne p1, v0, :cond_16

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->f()V

    return-void

    :cond_16
    const v0, 0x7f0a1096

    if-ne p1, v0, :cond_1e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->g()V

    :cond_1e
    return-void
.end method

.method public setTitleTextVisibility(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->q:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.SixElementsView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.SixElementsView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/View;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->a:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    const-string v1, "SixElementsView"

    if-nez v0, :cond_10

    const-string v0, "do not get screen width."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    int-to-double v2, v0

    const-wide v4, 0x3fd6666666666666L    # 0.35

    mul-double v4, v4, v2

    double-to-int v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    const-string v4, "larger detail width is %d"

    invoke-static {v1, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide v8, 0x3fc70a3d70a3d70aL    # 0.18

    mul-double v2, v2, v8

    double-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v3, v4, v7

    const-string v3, "small detail width is %d"

    invoke-static {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->b(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->c(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->d(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->e(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/Object;

    aput-object v0, v2, v7

    const-string v3, " languageCode=%s"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string v1, "bo-cn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->a(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->b(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->c(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$1;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->d(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    :cond_a8
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.SixElementsView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.views.SixElementsView$2)
.class Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$2;
.super Landroid/text/style/AbsoluteSizeSpan;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-direct {p0, p2}, Landroid/text/style/AbsoluteSizeSpan;-><init>(I)V

    return-void
.end method


# virtual methods
.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/text/style/AbsoluteSizeSpan;->updateDrawState(Landroid/text/TextPaint;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$2;->a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->e(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600a9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.SixElementsView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.views.SixElementsView$3)
.class Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;
.super Landroid/text/style/ClickableSpan;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$4;->a:[I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;->a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_20

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1a

    const/4 v0, 0x3

    if-eq p1, v0, :cond_14

    return-void

    :cond_14
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->h(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)V

    return-void

    :cond_1a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->g(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)V

    return-void

    :cond_20
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->f(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)V

    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/text/style/ClickableSpan;->updateDrawState(Landroid/text/TextPaint;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$3;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;->e(Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600ac

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setUnderlineText(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.SixElementsView.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.views.SixElementsView$4)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$4;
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

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->values()[Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$4;->a:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$4;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->c:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$4;->a:[I

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.SixElementsView.a (com.huawei.openalliance.ad.ppskit.views.SixElementsView$a)
.class final enum Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

.field private static final synthetic d:[Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    const-string v1, "DESC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->a:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    const-string v3, "PRIVACY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->b:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    const-string v5, "PERMISSION"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->c:Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->d:[Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->d:[Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/views/SixElementsView$a;

    return-object v0
.end method
