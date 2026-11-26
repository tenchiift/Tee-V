###### Class com.huawei.openalliance.ad.ppskit.wd (com.huawei.openalliance.ad.ppskit.wd)
.class public Lcom/huawei/openalliance/ad/ppskit/wd;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vx$a;


# static fields
.field private static final a:Ljava/lang/String; = "NonLinearTagHandle"


# instance fields
.field private b:Ljava/lang/String;

.field private c:Lorg/xmlpull/v1/XmlPullParser;

.field private d:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;Lorg/xmlpull/v1/XmlPullParser;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->b:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->d:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->c:Lorg/xmlpull/v1/XmlPullParser;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->d:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    if-eqz v0, :cond_98

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->c:Lorg/xmlpull/v1/XmlPullParser;

    if-eqz v0, :cond_98

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->b:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_98

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->b:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "NonLinearTagHandle"

    const-string v4, "handle: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->b:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, -0x1

    sparse-switch v4, :sswitch_data_9a

    goto :goto_5a

    :sswitch_2f
    const-string v4, "HTMLResource"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_38

    goto :goto_5a

    :cond_38
    const/4 v5, 0x3

    goto :goto_5a

    :sswitch_3a
    const-string v4, "StaticResource"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_43

    goto :goto_5a

    :cond_43
    const/4 v5, 0x2

    goto :goto_5a

    :sswitch_45
    const-string v4, "NonLinearClickThrough"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4e

    goto :goto_5a

    :cond_4e
    const/4 v5, 0x1

    goto :goto_5a

    :sswitch_50
    const-string v4, "IFrameResource"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    goto :goto_5a

    :cond_59
    const/4 v5, 0x0

    :goto_5a
    packed-switch v5, :pswitch_data_ac

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->b:Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v3

    const-string v2, "unsupported tag: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :pswitch_69
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->d:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->c:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->c(Ljava/lang/String;)V

    return-void

    :pswitch_75
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->d:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->c:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->b(Lorg/xmlpull/v1/XmlPullParser;)Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;)V

    return-void

    :pswitch_81
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->d:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->c:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->d(Ljava/lang/String;)V

    return-void

    :pswitch_8d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->d:Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/wd;->c:Lorg/xmlpull/v1/XmlPullParser;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/vx;->a(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/vast/NonLinear;->b(Ljava/lang/String;)V

    :cond_98
    :goto_98
    return-void

    nop

    :sswitch_data_9a
    .sparse-switch
        -0x165f3d2e -> :sswitch_50
        0x1cc4656f -> :sswitch_45
        0x285474bc -> :sswitch_3a
        0x72ef4cd9 -> :sswitch_2f
    .end sparse-switch

    :pswitch_data_ac
    .packed-switch 0x0
        :pswitch_8d
        :pswitch_81
        :pswitch_75
        :pswitch_69
    .end packed-switch
.end method
