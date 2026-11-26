###### Class com.huawei.openalliance.ad.ppskit.wc (com.huawei.openalliance.ad.ppskit.wc)
.class public Lcom/huawei/openalliance/ad/ppskit/wc;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# static fields
.field private static final a:Ljava/lang/String; = "InlineHandle"


# instance fields
.field private b:Ljava/lang/String;

.field private c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

.field private d:Lorg/xmlpull/v1/XmlPullParser;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->b:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    if-eqz v0, :cond_ea

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_ea

    :cond_12
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "InlineHandle"

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->b:Ljava/lang/String;

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v0, v4, v1

    const-string v0, "handle: %s"

    invoke-static {v3, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, -0x1

    sparse-switch v4, :sswitch_data_ec

    goto :goto_76

    :sswitch_35
    const-string v4, "Impression"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    goto :goto_76

    :cond_3e
    const/4 v5, 0x5

    goto :goto_76

    :sswitch_40
    const-string v4, "Advertiser"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49

    goto :goto_76

    :cond_49
    const/4 v5, 0x4

    goto :goto_76

    :sswitch_4b
    const-string v4, "AdTitle"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54

    goto :goto_76

    :cond_54
    const/4 v5, 0x3

    goto :goto_76

    :sswitch_56
    const-string v4, "Description"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5f

    goto :goto_76

    :cond_5f
    const/4 v5, 0x2

    goto :goto_76

    :sswitch_61
    const-string v4, "AdSystem"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6a

    goto :goto_76

    :cond_6a
    const/4 v5, 0x1

    goto :goto_76

    :sswitch_6c
    const-string v4, "Creatives"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_75

    goto :goto_76

    :cond_75
    const/4 v5, 0x0

    :goto_76
    packed-switch v5, :pswitch_data_106

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->b:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v1

    const-string v0, "unsupported tag: %s"

    invoke-static {v3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :pswitch_85
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "id"

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Impression;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/Impression;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/Impression;)V

    return-void

    :pswitch_a0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->g(Ljava/lang/String;)V

    return-void

    :pswitch_ac
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->e(Ljava/lang/String;)V

    return-void

    :pswitch_b8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->f(Ljava/lang/String;)V

    return-void

    :pswitch_c4
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/constant/fw;->H:Ljava/lang/String;

    const-string v2, "version"

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->c(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->d(Ljava/lang/String;)V

    return-void

    :pswitch_df
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->c:Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wc;->d:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/vx;->c(Lorg/xmlpull/v1/XmlPullParser;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;->b(Ljava/util/List;)V

    :cond_ea
    :goto_ea
    return-void

    nop

    :sswitch_data_ec
    .sparse-switch
        -0x64e1597c -> :sswitch_6c
        -0x616317ae -> :sswitch_61
        -0x360d424 -> :sswitch_56
        0x1deadbd5 -> :sswitch_4b
        0x7b1db94b -> :sswitch_40
        0x7e026e29 -> :sswitch_35
    .end sparse-switch

    :pswitch_data_106
    .packed-switch 0x0
        :pswitch_df
        :pswitch_c4
        :pswitch_b8
        :pswitch_ac
        :pswitch_a0
        :pswitch_85
    .end packed-switch
.end method
