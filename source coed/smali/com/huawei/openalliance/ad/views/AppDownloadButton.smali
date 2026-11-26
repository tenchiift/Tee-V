###### Class com.huawei.openalliance.ad.views.AppDownloadButton (com.huawei.openalliance.ad.views.AppDownloadButton)
.class public Lcom/huawei/openalliance/ad/views/AppDownloadButton;
.super Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;

# interfaces
.implements Lcom/huawei/hms/ads/js;
.implements Lcom/huawei/openalliance/ad/download/g;


# instance fields
.field private B:Lcom/huawei/openalliance/ad/inter/data/m;

.field private C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

.field private D:Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

.field private F:Z

.field private L:Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;

.field private S:Lcom/huawei/openalliance/ad/views/a;

.field private a:Lcom/huawei/openalliance/ad/views/AppDownloadButton$d;

.field private b:Lcom/huawei/openalliance/ad/download/app/k;

.field private c:Lcom/huawei/openalliance/ad/download/app/k;

.field private d:I

.field private e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private f:Z

.field private g:I

.field private final h:I

.field private i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/beans/metadata/TextState;",
            ">;"
        }
    .end annotation
.end field

.field private j:Lcom/huawei/hms/ads/jy;

.field private final k:Z

.field private l:Z

.field private m:Z

.field private n:Z

.field private o:Lcom/huawei/hms/ads/kn;

.field private p:Z

.field private q:I

.field private r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

.field private s:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;-><init>(Landroid/content/Context;)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->f:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    const/4 v2, 0x2

    iput v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->h:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->n:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->q:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->s:Z

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->f:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    const/4 v2, 0x2

    iput v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->h:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->n:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->q:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->s:Z

    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->f:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    const/4 v2, 0x2

    iput v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->h:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->n:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->q:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->s:Z

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 8

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->f:Z

    iput v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    const/4 v2, 0x2

    iput v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->h:I

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m:Z

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->n:Z

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->q:I

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->s:Z

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/inter/data/AppInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/AppDownloadButton;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->q:I

    return p1
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/download/app/k;
    .registers 9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->B()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object p2, v2, v1

    const-string p2, "AppDownBtn"

    const-string v4, "refreshStatus, dwnStatus:%s, pkg:%s"

    invoke-static {p2, v4, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    packed-switch v0, :pswitch_data_6c

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :pswitch_1e
    if-nez p3, :cond_37

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p3, v1, v3

    const-string p3, " hasInstalled=%s"

    invoke-static {p2, p3, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/download/b;->I(Lcom/huawei/openalliance/ad/download/DownloadTask;)Z

    return-object v0

    :cond_37
    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :pswitch_3a
    sget-object p2, Lcom/huawei/openalliance/ad/download/app/k;->D:Lcom/huawei/openalliance/ad/download/app/k;

    :goto_3c
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->S()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    return-object p2

    :pswitch_43
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->S()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    if-lez p1, :cond_4e

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :cond_4e
    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :pswitch_51
    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :pswitch_54
    sget-object p2, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    goto :goto_3c

    :pswitch_57
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->D()I

    move-result p2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->S()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    if-nez p2, :cond_69

    if-lez p1, :cond_66

    goto :goto_69

    :cond_66
    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p1

    :cond_69
    :goto_69
    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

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

.method private Code(ILcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->i:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    return-object v1

    :cond_a
    const/4 v0, 0x1

    if-ne v0, p1, :cond_f

    const/4 p1, 0x2

    goto :goto_10

    :cond_f
    const/4 p1, 0x1

    :goto_10
    invoke-static {p2}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->Code(Lcom/huawei/openalliance/ad/download/app/k;)I

    move-result p2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/d;->V()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->i:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v4, v1

    move-object v5, v4

    :cond_20
    :goto_20
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_67

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/huawei/openalliance/ad/beans/metadata/TextState;

    if-eqz v6, :cond_20

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->Code()I

    move-result v7

    if-ne p1, v7, :cond_20

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->V()I

    move-result v7

    if-ne p2, v7, :cond_5c

    new-instance v7, Ljava/util/Locale;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->I()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_52

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->Z()Ljava/lang/String;

    move-result-object v1

    goto :goto_67

    :cond_52
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->B()I

    move-result v7

    if-ne v0, v7, :cond_5c

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->Z()Ljava/lang/String;

    move-result-object v4

    :cond_5c
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->V()I

    move-result v7

    if-nez v7, :cond_20

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/beans/metadata/TextState;->Z()Ljava/lang/String;

    move-result-object v5

    goto :goto_20

    :cond_67
    :goto_67
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_6e

    goto :goto_6f

    :cond_6e
    move-object v4, v1

    :goto_6f
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_76

    goto :goto_77

    :cond_76
    move-object v5, v4

    :goto_77
    invoke-static {v5}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_4b

    if-nez p2, :cond_5

    goto :goto_4b

    :cond_5
    sget-object v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    aget p2, v0, p2

    packed-switch p2, :pswitch_data_4e

    const/4 p1, 0x0

    return-object p1

    :pswitch_12
    sget p2, Lcom/huawei/hms/ads/nativead/R$string;->hiad_download_installing:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_19
    sget p2, Lcom/huawei/hms/ads/nativead/R$string;->hiad_download_install:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_20
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    iget v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->q:I

    invoke-static {p1, p2, v0}, Lcom/huawei/hms/ads/ch;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_29
    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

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

    :pswitch_3d
    sget p2, Lcom/huawei/hms/ads/nativead/R$string;->hiad_download_resume:I

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_44
    iget-object p2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ch;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4b
    :goto_4b
    const-string p1, ""

    return-object p1

    :pswitch_data_4e
    .packed-switch 0x1
        :pswitch_44
        :pswitch_3d
        :pswitch_29
        :pswitch_20
        :pswitch_19
        :pswitch_12
    .end packed-switch
.end method

.method private Code(Landroid/content/Context;)V
    .registers 4

    iget v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/download/app/k;)V

    return-void
.end method

.method private Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/download/app/k;)V
    .registers 7

    invoke-direct {p0, p2, p3}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(ILcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_13

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2, p3}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Ljava/lang/CharSequence;ZLcom/huawei/openalliance/ad/download/app/k;)V

    return-void

    :cond_13
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->s:Z

    if-eqz p1, :cond_3b

    if-ne p2, v2, :cond_3b

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne p3, p1, :cond_3b

    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {v0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/text/NumberFormat;->getPercentInstance()Ljava/text/NumberFormat;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3b
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1, p3}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Ljava/lang/CharSequence;ZLcom/huawei/openalliance/ad/download/app/k;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Landroid/content/Context;)V
    .registers 4

    if-eqz p1, :cond_9

    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/download/app/k;)V

    :cond_9
    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/g$a;)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/g$a;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/download/app/k;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->S:Lcom/huawei/openalliance/ad/views/a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/views/a;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/openalliance/ad/views/a$a;

    move-result-object v0

    iget v1, v0, Lcom/huawei/openalliance/ad/views/a$a;->V:I

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setTextColor(I)V

    iget-object v0, v0, Lcom/huawei/openalliance/ad/views/a$a;->Code:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/download/app/k;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/AppDownloadButton;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Z)V

    return-void
.end method

.method private Code(Z)V
    .registers 6

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "AppDownBtn"

    const-string v3, "processDownload, needShowPermissionDialog = %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/al;->Z(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_29

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/nativead/R$string;->hiad_network_no_available:I

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    :cond_29
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->t()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->f:Z

    if-eqz v0, :cond_46

    if-eqz p1, :cond_46

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    new-instance v1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$7;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$7;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/download/app/j;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/j$a;)V

    return-void

    :cond_46
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/al;->I(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_68

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getLeftSize()J

    move-result-wide v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->L:Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;

    if-eqz p1, :cond_64

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-interface {p1, v2, v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;J)Z

    move-result p1

    if-eqz p1, :cond_63

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B()V

    :cond_63
    return-void

    :cond_64
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Z()V

    return-void

    :cond_68
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B()V

    return-void
.end method

.method private Code(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 14

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->D()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, p2, v3}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    const/4 v10, 0x0

    if-nez v9, :cond_6c

    const-string v3, "handClick, openAppIntent fail"

    const-string v5, "AppDownBtn"

    invoke-static {v5, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_20

    const/4 v1, 0x2

    :cond_20
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v7, "intentFail"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v3, v6, v7, v2, v1}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/utils/f;->I(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_66

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-static {p1, v1, v2}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Integer;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget v5, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Landroid/view/View;)[I

    move-result-object v8

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "app"

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    iput-object v10, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p()V

    return v9

    :cond_66
    const-string v0, "handClick, openAppMainPage fail"

    invoke-static {v5, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v9

    :cond_6c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const-string v3, "intentSuccess"

    invoke-static {p1, v1, v3, v2, v10}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget v5, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    iget-object v6, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Landroid/view/View;)[I

    move-result-object v8

    const/4 v2, 0x0

    const/4 v3, 0x0

    const-string v4, "app"

    move-object v0, p1

    invoke-static/range {v0 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    iput-object v10, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p()V

    return v9
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->n()Z

    move-result p0

    return p0
.end method

.method private D()Z
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d()Z

    move-result v0

    const-string v1, "AppDownBtn"

    const/4 v2, 0x1

    if-eqz v0, :cond_f

    const-string v0, "open harmony service"

    :goto_b
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    sget-object v3, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne v0, v3, :cond_19

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g()V

    return v2

    :cond_19
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->L()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->a()Z

    move-result v0

    return v0

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->c()Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string v0, "open Ag detail"

    goto :goto_b

    :cond_2d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e()Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v0, "open Ag mini detail"

    goto :goto_b

    :cond_36
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->f()Z

    move-result v0

    if-eqz v0, :cond_3f

    const-string v0, "open Gp detail"

    goto :goto_b

    :cond_3f
    const/4 v0, 0x0

    return v0
.end method

.method private F()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->x()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_26

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_26

    const-string v2, "6"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, 0x1

    return v0

    :cond_26
    return v1
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0
.end method

.method private I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 7

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->c:Lcom/huawei/openalliance/ad/download/app/k;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-nez v2, :cond_10

    const/4 v2, 0x0

    goto :goto_14

    :cond_10
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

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

    const-string v0, "AppDownBtn"

    const-string v1, "processStatus, status:%s, preStatus:%s, packageName:%s"

    invoke-static {v0, v1, v3}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_27
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->F()Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    if-eq v0, v1, :cond_39

    sget-object p1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Lcom/huawei/openalliance/ad/download/app/k;)V

    return-void

    :cond_39
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->S:Lcom/huawei/openalliance/ad/views/a;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/views/a;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/download/app/k;)Lcom/huawei/openalliance/ad/views/a$a;

    move-result-object v1

    iget v2, v1, Lcom/huawei/openalliance/ad/views/a$a;->V:I

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setTextColor(I)V

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p:Z

    if-eqz v2, :cond_60

    iget v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    const/4 v3, -0x1

    iget-object v1, v1, Lcom/huawei/openalliance/ad/views/a$a;->Code:Landroid/graphics/drawable/Drawable;

    if-eq v2, v3, :cond_5d

    invoke-virtual {p0, v1, v2}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(Landroid/graphics/drawable/Drawable;I)V

    goto :goto_60

    :cond_5d
    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_60
    :goto_60
    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->V(Lcom/huawei/openalliance/ad/download/app/k;)V

    sget-object v1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_a2

    return-void

    :pswitch_73
    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Landroid/content/Context;)V

    return-void

    :pswitch_77
    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Landroid/content/Context;)V

    return-void

    :pswitch_7b
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;)V

    return-void

    :pswitch_7f
    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/download/app/k;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setProgress(I)V

    return-void

    :pswitch_8c
    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/download/app/k;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->d:I

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setProgress(I)V

    return-void

    :pswitch_99
    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v0, p1, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/download/app/k;)V

    return-void

    nop

    :pswitch_data_a2
    .packed-switch 0x1
        :pswitch_99
        :pswitch_8c
        :pswitch_7f
        :pswitch_7b
        :pswitch_77
        :pswitch_73
    .end packed-switch
.end method

.method private L()Z
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-nez v0, :cond_a

    goto :goto_15

    :cond_a
    const-string v1, "21"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Q()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_15
    :goto_15
    const/4 v0, 0x0

    return v0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->D:Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    return-object p0
.end method

.method private V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Landroid/content/Context;)V
    .registers 4

    if-eqz p1, :cond_9

    iget p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->D:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/download/app/k;)V

    :cond_9
    return-void
.end method

.method private V(Landroid/content/Context;)Z
    .registers 13

    new-instance v0, Lcom/huawei/openalliance/ad/uriaction/g;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {v0, p1, v1}, Lcom/huawei/openalliance/ad/uriaction/g;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/g;->Code()Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o()V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget v7, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    iget-object v8, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Landroid/view/View;)[I

    move-result-object v10

    const/4 v4, 0x0

    const/4 v5, 0x0

    const-string v6, "harmonyApp"

    move-object v2, p1

    invoke-static/range {v2 .. v10}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p()V

    :cond_35
    return v0
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->c:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0
.end method

.method private Z(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_9

    goto :goto_11

    :cond_9
    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void

    :cond_11
    :goto_11
    const-string p1, "AppDownBtn"

    const-string v0, "installApk, appinfo or content record is null"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/m;->ak()Ljava/util/Map;

    move-result-object v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    new-instance v1, Lcom/huawei/openalliance/ad/uriaction/j;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/huawei/openalliance/ad/uriaction/j;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;ZLjava/util/Map;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/uriaction/j;->Code()Z

    move-result v0

    if-eqz v0, :cond_30

    const-string v1, "AppDownBtn"

    const-string v2, "list page btn openLandingPage"

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "web"

    iget v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-virtual {p0, v1, v2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Ljava/lang/String;I)V

    :cond_30
    return v0
.end method

.method private b()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_10

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k()V

    const-string v0, "AppDownBtn"

    const-string v2, "appInfo is empty"

    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_10
    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    sget-object v3, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_18

    return v4

    :cond_18
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->u()Z

    move-result v0

    if-eqz v0, :cond_1f

    return v4

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->x()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_61

    const-string v2, "7"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_40

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->j()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_40

    return v4

    :cond_40
    const-string v2, "9"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_61

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->y()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_61

    return v4

    :cond_61
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6e

    return v4

    :cond_6e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k()V

    return v1
.end method

.method private c()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->x()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_40

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->j()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_40

    const-string v1, "7"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    new-instance v0, Lcom/huawei/openalliance/ad/uriaction/b;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/uriaction/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/b;->Code()Z

    move-result v0

    if-eqz v0, :cond_3d

    const-string v0, "appmarket"

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Ljava/lang/String;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m()V

    const/4 v0, 0x1

    return v0

    :cond_3d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k()V

    :cond_40
    const/4 v0, 0x0

    return v0
.end method

.method private d()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->x()Ljava/lang/String;

    move-result-object v0

    const-string v1, "9"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->y()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_48

    new-instance v0, Lcom/huawei/openalliance/ad/uriaction/h;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/uriaction/h;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/h;->Code()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->I()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Ljava/lang/String;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m()V

    const/4 v0, 0x1

    return v0

    :cond_45
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k()V

    :cond_48
    const/4 v0, 0x0

    return v0
.end method

.method private e()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->x()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3f

    const-string v1, "6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    new-instance v0, Lcom/huawei/openalliance/ad/uriaction/m;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {v0, v1, v2}, Lcom/huawei/openalliance/ad/uriaction/m;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/uriaction/m;->Code(I)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/m;->Code()Z

    const-string v0, "appminimarket"

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Ljava/lang/String;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m()V

    const/4 v0, 0x1

    return v0

    :cond_3f
    const/4 v0, 0x0

    return v0
.end method

.method private f()Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->z()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_55

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/ads/er;->Code()V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/m;->ak()Ljava/util/Map;

    move-result-object v4

    invoke-static {v2, v3, v4, v0}, Lcom/huawei/openalliance/ad/uriaction/d;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/util/Map;Ljava/util/List;)Lcom/huawei/openalliance/ad/uriaction/q;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/uriaction/q;->Code()Z

    move-result v0

    if-eqz v0, :cond_52

    const-string v0, "web"

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Ljava/lang/String;I)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m()V

    const/4 v0, 0x1

    return v0

    :cond_52
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->k()V

    :cond_55
    return v1
.end method

.method private g()V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "doClickAction, status:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppDownBtn"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_50

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4b

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3d

    const/4 v1, 0x4

    if-eq v0, v1, :cond_39

    const/4 v1, 0x5

    if-eq v0, v1, :cond_2f

    goto :goto_4a

    :cond_2f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_4a

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Z(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void

    :cond_39
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->h()V

    return-void

    :cond_3d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_4a

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    :cond_4a
    :goto_4a
    return-void

    :cond_4b
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Z)V

    return-void

    :cond_50
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/f;->Code()Z

    move-result v0

    if-nez v0, :cond_62

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->n()Z

    move-result v0

    if-eqz v0, :cond_62

    const-string v0, "not allowed"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_62
    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Z)V

    const-string v0, "download"

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Ljava/lang/String;I)V

    return-void
.end method

.method private getLeftSize()J
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_7

    return-wide v1

    :cond_7
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->B()J

    move-result-wide v3

    if-eqz v0, :cond_24

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->B()J

    move-result-wide v5

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Z()J

    move-result-wide v7

    sub-long/2addr v5, v7

    cmp-long v0, v5, v1

    if-gtz v0, :cond_23

    goto :goto_24

    :cond_23
    return-wide v5

    :cond_24
    :goto_24
    return-wide v3
.end method

.method private getTask()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_5f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v1, :cond_5f

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Z(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->v()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->B(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->as()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->S(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->at()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->D(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->a(Ljava/lang/String;)V

    :cond_5f
    return-object v0
.end method

.method private h()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->j()Z

    move-result v0

    if-eqz v0, :cond_19

    iget v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->q:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_19

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->i()V

    new-instance v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$6;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    const-wide/16 v1, 0x258

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void

    :cond_19
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->n()Z

    return-void
.end method

.method private i()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v1

    if-eqz v0, :cond_14

    if-nez v1, :cond_d

    goto :goto_14

    :cond_d
    invoke-static {v0}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/download/app/b;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/b;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    :cond_14
    :goto_14
    return-void
.end method

.method private j()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/jf;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {v0}, Lcom/huawei/hms/ads/ch;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method private k()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o:Lcom/huawei/hms/ads/kn;

    if-eqz v0, :cond_7

    invoke-interface {v0, p0}, Lcom/huawei/hms/ads/kn;->Code(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    :cond_7
    return-void
.end method

.method private l()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o:Lcom/huawei/hms/ads/kn;

    if-eqz v0, :cond_7

    invoke-interface {v0, p0}, Lcom/huawei/hms/ads/kn;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    :cond_7
    return-void
.end method

.method private m()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o:Lcom/huawei/hms/ads/kn;

    if-eqz v0, :cond_7

    invoke-interface {v0, p0}, Lcom/huawei/hms/ads/kn;->I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    :cond_7
    return-void
.end method

.method private n()Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/utils/u;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Landroid/content/Context;)Z

    move-result v1

    :cond_1a
    if-nez v1, :cond_21

    invoke-direct {p0, v0, v2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_21
    return v1
.end method

.method private o()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->j:Lcom/huawei/hms/ads/jy;

    if-eqz v0, :cond_d

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/huawei/hms/ads/jy;->Code(Ljava/lang/Integer;Z)V

    :cond_d
    return-void
.end method

.method private p()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->j:Lcom/huawei/hms/ads/jy;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/jy;->D()V

    :cond_7
    return-void
.end method

.method private q()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->u()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.huawei.appmarket"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/f;->Z(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const v1, 0x5fa760c

    if-lt v0, v1, :cond_1b

    const/4 v0, 0x1

    return v0

    :cond_1b
    const/4 v0, 0x0

    return v0
.end method

.method private r()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;-><init>()V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->F:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code(Z)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask$a;->Code()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-nez v0, :cond_19

    const/4 v0, 0x0

    return-object v0

    :cond_19
    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Code(Ljava/lang/Integer;)V

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Ljava/lang/Integer;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v1, :cond_82

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->v()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->B(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Z(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->F()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->as()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->S(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->at()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->K()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->D(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aD()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aE()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->C(I)V

    :cond_82
    return-object v0
.end method


# virtual methods
.method public B()V
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_34

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getStatus()Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v1

    sget-object v2, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne v1, v2, :cond_34

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->l:Z

    if-eqz v1, :cond_34

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m:Z

    if-eqz v1, :cond_34

    new-instance v1, Lcom/huawei/hms/ads/dl;

    invoke-direct {v1, v0}, Lcom/huawei/hms/ads/dl;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$9;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$9;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-virtual {v1, v0}, Lcom/huawei/hms/ads/dk;->Code(Lcom/huawei/hms/ads/dk$a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->n:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getLeftSize()J

    move-result-wide v3

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/huawei/hms/ads/dl;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V

    return-void

    :cond_34
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->S()V

    return-void
.end method

.method public Code(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z(J)V

    :cond_7
    return-void
.end method

.method public Code(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    new-instance p2, Lcom/huawei/openalliance/ad/views/a;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/views/a;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->S:Lcom/huawei/openalliance/ad/views/a;

    const/4 p1, 0x0

    invoke-super {p0, p1, p1, p1, p1}, Landroid/widget/RelativeLayout;->setPadding(IIII)V

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$b;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$b;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setCancelBtnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_1a
    return-void
.end method

.method public Code(Ljava/lang/CharSequence;ZLcom/huawei/openalliance/ad/download/app/k;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->a:Lcom/huawei/openalliance/ad/views/AppDownloadButton$d;

    if-eqz v0, :cond_e

    if-eqz p2, :cond_e

    invoke-interface {v0, p1, p3}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$d;->Code(Ljava/lang/CharSequence;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_e
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 5

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-nez v0, :cond_c

    const/4 v0, 0x0

    goto :goto_10

    :cond_c
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    :goto_10
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "AppDownBtn"

    const-string v2, "onStatusChanged, packageName:%s, packageName %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_36

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_36
    return-void
.end method

.method public Code(Ljava/lang/String;I)V
    .registers 6

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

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

    const-string p1, "AppDownBtn"

    const-string v0, "status %s, packageName:%s"

    invoke-static {p1, v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1a
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {p1}, Lcom/huawei/hms/ads/ch;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result p1

    if-eqz p1, :cond_2a

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$3;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$3;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;I)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_2a
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/g;)Z
    .registers 7

    const-string v0, "setNativeAd ex"

    const-string v1, "AppDownBtn"

    const/4 v2, 0x0

    if-nez p1, :cond_10

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setAppInfo(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    return v2

    :cond_10
    instance-of v3, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v3, :cond_19

    move-object v3, p1

    check-cast v3, Lcom/huawei/openalliance/ad/inter/data/m;

    iput-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    :cond_19
    const/4 v3, 0x1

    :try_start_1a
    iput v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/c;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setAppInfo(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v4, :cond_47

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v4

    if-eqz v4, :cond_3b

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->h()Ljava/util/List;

    move-result-object v4

    iput-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->i:Ljava/util/List;

    :cond_3b
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/inter/data/c;->A()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/hms/ads/jf;->B(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->l:Z

    :cond_47
    if-eqz p1, :cond_54

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->c()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setShowPermissionDialog(Z)V
    :try_end_50
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_50} :catch_51
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_50} :catch_51

    return v3

    :catch_51
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    :cond_54
    return v2
.end method

.method public I()Lcom/huawei/openalliance/ad/download/app/k;
    .registers 7

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v1, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->c:Lcom/huawei/openalliance/ad/download/app/k;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    goto :goto_3a

    :cond_f
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v4

    if-eqz v4, :cond_26

    sget-object v0, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    goto :goto_30

    :cond_26
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v3

    if-eqz v3, :cond_30

    invoke-direct {p0, v3, v1, v2}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;Ljava/lang/String;Z)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v0

    :cond_30
    :goto_30
    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    iput-object v4, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->c:Lcom/huawei/openalliance/ad/download/app/k;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    move-object v3, v1

    :goto_3a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object v3, v1, v0

    const-string v0, "AppDownBtn"

    const-string v2, "refreshStatus, status:%s, pkg:%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    return-object v0
.end method

.method public I(Ljava/lang/String;)V
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Ljava/lang/String;)V

    return-void
.end method

.method public S()V
    .registers 4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "AppDownBtn"

    const-string v2, "downloadApp, status:%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    if-eq v0, v1, :cond_1f

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne v0, v1, :cond_52

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_52

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getTask()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_47

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->Code(Ljava/lang/Integer;)V

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->I(Ljava/lang/Integer;)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->F:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->Code(Z)V

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/download/app/g;->I(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    return-void

    :cond_47
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r()Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V

    :cond_52
    return-void
.end method

.method public V()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Lcom/huawei/openalliance/ad/download/app/g$a;)V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onStatusChanged, taskId:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", packageName"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-nez v1, :cond_19

    const/4 v1, 0x0

    goto :goto_1d

    :cond_19
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    :goto_1d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", status:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->B()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppDownBtn"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;->F()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4f

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$10;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$10;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_4f
    return-void
.end method

.method public V(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_18

    if-eqz p1, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_18

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$2;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_18
    return-void
.end method

.method public V(Ljava/lang/String;I)V
    .registers 14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_3e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o()V

    const/4 v0, 0x1

    if-eq p2, v0, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z()I

    move-result v0

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z()I

    move-result v0

    const/16 v1, 0xc

    if-ne v0, v1, :cond_3e

    :cond_1d
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    iget-object v8, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Landroid/view/View;)[I

    move-result-object v10

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p1

    move v7, p2

    invoke-static/range {v2 .. v10}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;IILjava/lang/String;ILcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;Ljava/lang/String;[I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p()V

    :cond_3e
    return-void
.end method

.method public Z()V
    .registers 6

    const-string v0, "downloadInMobileData"

    const-string v1, "AppDownBtn"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->q()Z

    move-result v0

    if-nez v0, :cond_2f

    const-string v0, "not useAgMobileDataTipsDialog"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/hms/ads/do;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/do;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$8;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$8;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/dk;->Code(Lcom/huawei/hms/ads/dk$a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->getLeftSize()J

    move-result-wide v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/huawei/hms/ads/do;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;J)V

    return-void

    :cond_2f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B()V

    return-void
.end method

.method public Z(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->e:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I(Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public cancel()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Lcom/huawei/openalliance/ad/download/app/g$a;)V

    return-void
.end method

.method public continueDownload()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b()Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "AppDownBtn"

    const-string v1, "click action invalid."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->l()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->D()Z

    move-result v0

    if-eqz v0, :cond_18

    return-void

    :cond_18
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->S()V

    return-void
.end method

.method public getClickActionListener()Lcom/huawei/hms/ads/kn;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o:Lcom/huawei/hms/ads/kn;

    return-object v0
.end method

.method public getStatus()Lcom/huawei/openalliance/ad/download/app/k;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    return-object v0
.end method

.method public getStyle()Lcom/huawei/openalliance/ad/views/a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->S:Lcom/huawei/openalliance/ad/views/a;

    return-object v0
.end method

.method public onAttachedToWindow()V
    .registers 7

    const-string v0, "attach ex"

    const-string v1, "AppDownBtn"

    const-string v2, "attach appinfo is "

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    :try_start_9
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v3

    if-eqz v3, :cond_25

    const-string v2, "attach, pkg:%s"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-nez v3, :cond_17

    const/4 v3, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v3

    :goto_1b
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-static {v1, v2, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3a

    :cond_25
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3a
    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v2, v3, p0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/g;)V

    new-instance v2, Lcom/huawei/openalliance/ad/views/AppDownloadButton$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$1;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V
    :try_end_4b
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_4b} :catch_4c
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_4b} :catch_4c

    return-void

    :catch_4c
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string p1, "onClick"

    const-string v0, "AppDownBtn"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code()Z

    move-result p1

    if-eqz p1, :cond_13

    const-string p1, "fast click"

    :goto_f
    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_13
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b()Z

    move-result p1

    if-nez p1, :cond_1c

    const-string p1, "click action invalid."

    goto :goto_f

    :cond_1c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->l()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->D()Z

    move-result p1

    if-eqz p1, :cond_26

    return-void

    :cond_26
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->g()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 7

    const-string v0, "detach ex"

    const-string v1, "AppDownBtn"

    const-string v2, "detach appinfo is "

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    :try_start_9
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v3

    if-eqz v3, :cond_25

    const-string v2, "detach, pkg:%s"

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-nez v3, :cond_17

    const/4 v3, 0x0

    goto :goto_1b

    :cond_17
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v3

    :goto_1b
    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    invoke-static {v1, v2, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_3a

    :cond_25
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3a
    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v2, v3, p0}, Lcom/huawei/openalliance/ad/download/app/g;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/g;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/hms/ads/er;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/er;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/hms/ads/er;->V()V
    :try_end_4e
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_4e} :catch_4f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_4e} :catch_4f

    return-void

    :catch_4f
    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onVisibilityChanged, status:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->b:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppDownBtn"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$5;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$5;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public setAfDlBtnText(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_f

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->S(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method public setAllowedNonWifiNetwork(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->F:Z

    return-void
.end method

.method public setAppDownloadButtonStyle(Lcom/huawei/openalliance/ad/views/a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->S:Lcom/huawei/openalliance/ad/views/a;

    return-void
.end method

.method public setAppInfo(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setAppInfo appInfo is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppDownBtn"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->C:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz p1, :cond_22

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/g;)V

    :cond_22
    return-void
.end method

.method public setButtonTextWatcher(Lcom/huawei/openalliance/ad/views/AppDownloadButton$a;)V
    .registers 2

    return-void
.end method

.method public setButtonTextWatcherInner(Lcom/huawei/openalliance/ad/views/AppDownloadButton$d;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->a:Lcom/huawei/openalliance/ad/views/AppDownloadButton$d;

    return-void
.end method

.method public setClickActionListener(Lcom/huawei/hms/ads/kn;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->o:Lcom/huawei/hms/ads/kn;

    return-void
.end method

.method public setClickInfo(Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->r:Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    return-void
.end method

.method public setIsSetProgressDrawable(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->p:Z

    return-void
.end method

.method public setNeedAppendProgress(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->s:Z

    return-void
.end method

.method public setNeedShowConfirmDialog(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->m:Z

    return-void
.end method

.method public setOnDownloadStatusChangedListener(Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->D:Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    return-void
.end method

.method public setOnNonWifiDownloadListener(Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->L:Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;

    return-void
.end method

.method public setPadding(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->Code(IIII)V

    return-void
.end method

.method public setPaddingRelative(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->V(IIII)V

    return-void
.end method

.method public setPpsNativeView(Lcom/huawei/hms/ads/jy;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->j:Lcom/huawei/hms/ads/jy;

    return-void
.end method

.method public setShowPermissionDialog(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->f:Z

    return-void
.end method

.method public setVisibility(I)V
    .registers 2

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/AppDownBtnContainer;->setVisibilityInner(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass1 (com.huawei.openalliance.ad.views.AppDownloadButton$1)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass10 (com.huawei.openalliance.ad.views.AppDownloadButton$10)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$10;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$10;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$10;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$10;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$10;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;->Code(Lcom/huawei/openalliance/ad/download/app/k;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass11 (com.huawei.openalliance.ad.views.AppDownloadButton$11)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Z(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v1

    if-eq v0, v1, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$11;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;->Code(Lcom/huawei/openalliance/ad/download/app/k;)V

    :cond_2a
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass12 (com.huawei.openalliance.ad.views.AppDownloadButton$12)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Z(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v1

    if-eq v0, v1, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$12;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;->Code(Lcom/huawei/openalliance/ad/download/app/k;)V

    :cond_2a
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass2 (com.huawei.openalliance.ad.views.AppDownloadButton$2)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$2;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$2;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$2;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$2;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$2;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;->Code(Lcom/huawei/openalliance/ad/download/app/k;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass3 (com.huawei.openalliance.ad.views.AppDownloadButton$3)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:I

.field final synthetic V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$3;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iput p2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$3;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$3;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    iget v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$3;->Code:I

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Lcom/huawei/openalliance/ad/views/AppDownloadButton;I)I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$3;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass4 (com.huawei.openalliance.ad.views.AppDownloadButton$4)
.class synthetic Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic Code:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/k;->values()[Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    :try_start_9
    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$4;->Code:[I

    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->D:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass5 (com.huawei.openalliance.ad.views.AppDownloadButton$5)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$5;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$5;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->I()Lcom/huawei/openalliance/ad/download/app/k;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass6 (com.huawei.openalliance.ad.views.AppDownloadButton$6)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$6;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$6;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass7 (com.huawei.openalliance.ad.views.AppDownloadButton$7)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/download/app/j$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$7;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$7;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$7;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->Code(Lcom/huawei/openalliance/ad/views/AppDownloadButton;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass8 (com.huawei.openalliance.ad.views.AppDownloadButton$8)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$8;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/dk$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$8;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$8;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setAllowedNonWifiNetwork(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$8;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$8;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B()V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.AnonymousClass9 (com.huawei.openalliance.ad.views.AppDownloadButton$9)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/dk$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$9;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$9;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->setNeedShowConfirmDialog(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$9;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->S()V

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.a (com.huawei.openalliance.ad.views.AppDownloadButton$a)
.class public interface abstract Lcom/huawei/openalliance/ad/views/AppDownloadButton$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.b (com.huawei.openalliance.ad.views.AppDownloadButton$b)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/AppDownloadButton;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$b;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string p1, "AppDownBtn"

    const-string v0, "on cancel btn click."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$b;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V()V

    :cond_14
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.c (com.huawei.openalliance.ad.views.AppDownloadButton$c)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/download/app/g$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/views/AppDownloadButton;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public Code(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    if-eqz p1, :cond_1c

    if-nez v0, :cond_d

    goto :goto_1c

    :cond_d
    const-string p1, "AppDownBtn"

    const-string v1, "cancelTask success"

    invoke-static {p1, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;-><init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    :cond_1c
    :goto_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.c.AnonymousClass1 (com.huawei.openalliance.ad.views.AppDownloadButton$c$1)
.class Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;Lcom/huawei/openalliance/ad/views/AppDownloadButton;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;->V:Lcom/huawei/openalliance/ad/views/AppDownloadButton$c;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/download/app/PPSAppDownloadManager;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->V(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/AppDownloadButton$c$1;->Code:Lcom/huawei/openalliance/ad/views/AppDownloadButton;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton;->B(Lcom/huawei/openalliance/ad/views/AppDownloadButton;)Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_26
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.d (com.huawei.openalliance.ad.views.AppDownloadButton$d)
.class public interface abstract Lcom/huawei/openalliance/ad/views/AppDownloadButton$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract Code(Ljava/lang/CharSequence;Lcom/huawei/openalliance/ad/download/app/k;)Ljava/lang/CharSequence;
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.e (com.huawei.openalliance.ad.views.AppDownloadButton$e)
.class public interface abstract Lcom/huawei/openalliance/ad/views/AppDownloadButton$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract Code(Lcom/huawei/openalliance/ad/download/app/k;)V
.end method

.method public abstract Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
.end method

###### Class com.huawei.openalliance.ad.views.AppDownloadButton.f (com.huawei.openalliance.ad.views.AppDownloadButton$f)
.class public interface abstract Lcom/huawei/openalliance/ad/views/AppDownloadButton$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation


# virtual methods
.method public abstract Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;J)Z
.end method
