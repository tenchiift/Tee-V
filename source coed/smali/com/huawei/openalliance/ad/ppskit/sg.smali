###### Class com.huawei.openalliance.ad.ppskit.sg (com.huawei.openalliance.ad.ppskit.sg)
.class public Lcom/huawei/openalliance/ad/ppskit/sg;
.super Lcom/huawei/openalliance/ad/ppskit/nx;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/sr;


# static fields
.field private static final b:Ljava/lang/String; = "RewardAdPresenter"

.field private static final c:I = 0x1388

.field private static final d:I = 0x19


# instance fields
.field private e:Landroid/content/Context;

.field private f:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

.field private g:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;

.field private h:Lcom/huawei/openalliance/ad/ppskit/ao;

.field private i:Lcom/huawei/openalliance/ad/ppskit/aw;

.field private j:Z

.field private k:Z

.field private l:I

.field private m:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/yf;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->j:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->k:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Lcom/huawei/openalliance/ad/ppskit/nz;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->h:Lcom/huawei/openalliance/ad/ppskit/ao;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->i:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/xe;ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xe;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;->f()Lcom/huawei/openalliance/ad/ppskit/nz;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Lcom/huawei/openalliance/ad/ppskit/nz;)[I

    move-result-object p3

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a()Lcom/huawei/openalliance/ad/ppskit/ul;

    move-result-object v0

    invoke-static {p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[ILcom/huawei/openalliance/ad/ppskit/ul;)V

    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/sg;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    return-object p0
.end method

.method private d(Ljava/lang/String;)Z
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v2, 0x1

    const/4 v3, -0x1

    sparse-switch v0, :sswitch_data_46

    goto :goto_40

    :sswitch_15
    const-string v0, "130"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    goto :goto_40

    :cond_1e
    const/4 v3, 0x3

    goto :goto_40

    :sswitch_20
    const-string v0, "129"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    goto :goto_40

    :cond_29
    const/4 v3, 0x2

    goto :goto_40

    :sswitch_2b
    const-string v0, "128"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34

    goto :goto_40

    :cond_34
    const/4 v3, 0x1

    goto :goto_40

    :sswitch_36
    const-string v0, "127"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3f

    goto :goto_40

    :cond_3f
    const/4 v3, 0x0

    :goto_40
    packed-switch v3, :pswitch_data_58

    return v1

    :pswitch_44
    return v2

    nop

    :sswitch_data_46
    .sparse-switch
        0xbe36 -> :sswitch_36
        0xbe37 -> :sswitch_2b
        0xbe38 -> :sswitch_20
        0xbe4e -> :sswitch_15
    .end sparse-switch

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_44
        :pswitch_44
        :pswitch_44
        :pswitch_44
    .end packed-switch
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)I
    .registers 8

    const/4 v0, 0x2

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    if-eqz v1, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->E()I

    move-result v1

    goto :goto_13

    :cond_12
    const/4 v1, 0x2

    :goto_13
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sg;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v2

    if-nez v2, :cond_1a

    return v0

    :cond_1a
    const/4 v2, 0x1

    if-lt v1, v2, :cond_56

    const/4 v3, 0x5

    if-le v1, v3, :cond_21

    goto :goto_56

    :cond_21
    if-eq v1, v2, :cond_25

    if-ne v1, v3, :cond_3c

    :cond_25
    if-eqz p1, :cond_56

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v3

    if-eqz v3, :cond_56

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getIconUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3c

    goto :goto_56

    :cond_3c
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v3, v2, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const-string p1, "RewardAdPresenter"

    const-string v4, "request orientation %s"

    invoke-static {p1, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(I)Z

    move-result p1

    if-nez p1, :cond_55

    if-eq v1, v2, :cond_55

    return v0

    :cond_55
    return v1

    :cond_56
    :goto_56
    return v0
.end method

.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;-><init>()V

    const-string v1, "web"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;->f()Lcom/huawei/openalliance/ad/ppskit/nz;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Lcom/huawei/openalliance/ad/ppskit/nz;)[I

    move-result-object v1

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a()Lcom/huawei/openalliance/ad/ppskit/ul;

    move-result-object v0

    invoke-static {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[ILcom/huawei/openalliance/ad/ppskit/ul;)V

    return-void
.end method

.method public a(JI)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;)V

    return-void
.end method

.method public a(JIII)V
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tg;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/tg;-><init>()V

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/tg;->b(Ljava/lang/Integer;)V

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/tg;->a(Ljava/lang/Integer;)V

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p4, p5, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/tg;)V

    return-void
.end method

.method public a(JILjava/lang/Integer;)V
    .registers 12

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;->g()Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->s()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->c()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v6, v2, v0

    const-string v0, "RewardAdPresenter"

    const-string v1, "slotId: %s, contentId: %s, slot pos: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v5, ""

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/c;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->g:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v3

    if-eqz v3, :cond_2b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->f(Z)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->b(Z)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->a(J)V

    :cond_2b
    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/sg;->a(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v3

    if-eqz v3, :cond_45

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(J)V

    :cond_45
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v3

    if-eqz v3, :cond_59

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getEndCardView()Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardEndCardView;->a(J)V

    :cond_59
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/sg;->c()V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 7

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    if-nez p1, :cond_5

    goto :goto_4b

    :cond_5
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->c(Z)V

    const-string p1, "RewardAdPresenter"

    const-string v1, "begin to deal click"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->v()Ljava/lang/String;

    move-result-object v1

    const-string v2, "appId"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->f:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->w()Ljava/lang/String;

    move-result-object v1

    const-string v2, "thirdId"

    invoke-virtual {p1, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v1, v2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/uriaction/p;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Z)Lcom/huawei/openalliance/ad/ppskit/xe;

    move-result-object p1

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/uriaction/j;

    if-eqz v0, :cond_3b

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->b(Z)V

    :cond_3b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xe;->a()Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sg;->a(Lcom/huawei/openalliance/ad/ppskit/xe;ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->g:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;

    if-eqz p1, :cond_4b

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/g;->b()V

    :cond_4b
    :goto_4b
    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->h:Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 4

    const/4 v0, 0x7

    invoke-virtual {p0, p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sg;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V

    return-void
.end method

.method public a(Z)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IILjava/util/List;Ljava/lang/Boolean;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x()I

    move-result p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bn;->a(I)Z

    move-result p1

    return p1
.end method

.method public a(Ljava/lang/String;I)Z
    .registers 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_25

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_25

    :cond_e
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->l:I

    const/4 v0, 0x1

    if-ne p1, p2, :cond_19

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->m:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->m:I

    goto :goto_1d

    :cond_19
    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->m:I

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->l:I

    :goto_1d
    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->m:I

    const/16 p2, 0x19

    if-le p1, p2, :cond_24

    return v0

    :cond_24
    return v1

    :cond_25
    :goto_25
    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->m:I

    return v1
.end method

.method public b()V
    .registers 1

    return-void
.end method

.method public b(JI)V
    .registers 7

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->j:Z

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->k:Z

    if-eqz v0, :cond_9

    goto :goto_1f

    :cond_9
    const/4 v0, -0x2

    const/4 v1, 0x1

    if-ne p3, v0, :cond_10

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->k:Z

    goto :goto_12

    :cond_10
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->j:Z

    :goto_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->h:Lcom/huawei/openalliance/ad/ppskit/ao;

    if-eqz v0, :cond_1f

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v2, :cond_1f

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->j:Z

    invoke-virtual {v0, v2, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JI)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sg;->d(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "RewardAdPresenter"

    if-nez v0, :cond_e

    const-string p1, "invalid parameter"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "report Type is "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->i:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method public b(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_28

    :cond_a
    const-string v1, "1"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aa()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->A()Ljava/lang/String;

    move-result-object p1

    const-string v1, "4"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_28

    const/4 p1, 0x1

    return p1

    :cond_28
    :goto_28
    return v0
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg;->e:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_15

    :cond_d
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sg$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sg$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/sg;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    :cond_15
    :goto_15
    return-void
.end method

.method public d()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sg$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sg$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sg;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sg.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.sg$1)
.class Lcom/huawei/openalliance/ad/ppskit/sg$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sg;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sg;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg$1;->a:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sg$1;->a:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sg;->a(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "RewardAdPresenter"

    const-string v6, "online stream error, cache file:%s"

    invoke-static {v2, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/ix;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->d()I

    move-result v9

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->j()I

    move-result v2

    if-nez v2, :cond_33

    const/4 v10, 0x1

    goto :goto_34

    :cond_33
    const/4 v10, 0x0

    :goto_34
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->h()Ljava/lang/String;

    move-result-object v11

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sg$1;->a:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sg;->b(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v15

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sg$1;->a:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sg;->c(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x7

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x1

    invoke-direct/range {v7 .. v18}, Lcom/huawei/openalliance/ad/ppskit/ix;-><init>(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/Integer;ZILjava/lang/String;Ljava/lang/String;IZ)V

    const-string v1, "insre"

    invoke-virtual {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/ix;->a(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sg$1;->a:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sg;->d(Lcom/huawei/openalliance/ad/ppskit/sg;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;

    move-result-object v1

    invoke-virtual {v1, v7}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/ix;)Lcom/huawei/openalliance/ad/ppskit/ja;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sg.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.sg$2)
.class Lcom/huawei/openalliance/ad/ppskit/sg$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sg;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sg;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->b:Lcom/huawei/openalliance/ad/ppskit/sg;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->a:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_2e

    :cond_e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->b:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sg;->e(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    if-nez v1, :cond_18

    const/4 v1, 0x0

    goto :goto_22

    :cond_18
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->b:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sg;->f(Lcom/huawei/openalliance/ad/ppskit/sg;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v1

    :goto_22
    if-eqz v1, :cond_2f

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/lang/String;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2f

    :goto_2e
    return-void

    :cond_2f
    const-string v0, "RewardAdPresenter"

    const-string v1, "delete invalid cacheFile."

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->b:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sg;->d(Lcom/huawei/openalliance/ad/ppskit/sg;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->a:Ljava/lang/String;

    const-string v2, "normal"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->b:Lcom/huawei/openalliance/ad/ppskit/sg;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sg;->d(Lcom/huawei/openalliance/ad/ppskit/sg;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sg$2;->a:Ljava/lang/String;

    const-string v2, "insre"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
