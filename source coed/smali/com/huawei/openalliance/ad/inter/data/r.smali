###### Class com.huawei.openalliance.ad.inter.data.r (com.huawei.openalliance.ad.inter.data.r)
.class public Lcom/huawei/openalliance/ad/inter/data/r;
.super Lcom/huawei/openalliance/ad/inter/data/a;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/data/i;


# instance fields
.field private B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

.field private C:Z

.field private D:Z

.field private transient F:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

.field private L:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

.field private transient S:Lcom/huawei/openalliance/ad/inter/listeners/g;

.field private c:Lcom/huawei/openalliance/ad/inter/listeners/h;

.field private d:I

.field private e:Z

.field private f:Z


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/data/a;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->C:Z

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->d:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->e:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->f:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->M()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->N()I

    move-result v0

    if-eqz v0, :cond_28

    new-instance v0, Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->M()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->N()I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/inter/data/RewardItem;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->L:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    :cond_28
    return-void
.end method

.method private Code(Landroid/app/Activity;)V
    .registers 7

    const-string v0, "RewardAd"

    const-string v1, "startRewardViaActivity"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.huawei.hms.pps.action.PPS_REWARD"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->Z(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "content_id"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "slotid"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->n()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "sdk_version"

    const-string v2, "13.4.66.300"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "request_id"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->i_()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "audio_focus_type"

    iget v2, p0, Lcom/huawei/openalliance/ad/inter/data/r;->d:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "is_mute"

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/inter/data/r;->e:Z

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "show_id"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->p()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "mobile_data_alert_switch"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/r;->aa()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "custom_data_key"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->G()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "user_id_key"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->H()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/r;->F:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

    if-eqz v1, :cond_9b

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/data/r;->ab()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v1

    if-eqz v1, :cond_86

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/data/r;->F:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->Z()I

    move-result v1

    int-to-long v3, v1

    invoke-interface {v2, v3, v4}, Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;->Code(J)Z

    move-result v1

    const-string v2, "reward_key_nonwifi_action_play"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :cond_86
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    if-eqz v1, :cond_9b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/data/r;->F:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->B()J

    move-result-wide v3

    invoke-interface {v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;J)Z

    move-result v1

    const-string v2, "reward_key_nonwifi_action_download"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :cond_9b
    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Landroid/content/Context;Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v1

    if-eqz v1, :cond_b7

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b7

    const-string v2, "unique_id"

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_b7
    sget-object v1, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private Code(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/w;->B(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1f

    if-eqz v0, :cond_1f

    invoke-static {v0}, Lcom/huawei/hms/ads/jf;->F(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1f

    const/high16 p1, 0x10080000

    invoke-virtual {p2, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string p1, "add_flag_activity_new_task"

    const/4 v0, 0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :cond_1f
    return-void
.end method

.method private V(Landroid/content/Context;)V
    .registers 9

    const-string v0, "startRewardViaAidl"

    const-string v1, "RewardAd"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_c
    const-string v2, "content_id"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->L()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "slotid"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->n()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "sdk_version"

    const-string v3, "13.4.66.300"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "request_id"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->i_()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "audio_focus_type"

    iget v3, p0, Lcom/huawei/openalliance/ad/inter/data/r;->d:I

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "is_mute"

    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/inter/data/r;->e:Z

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "show_id"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->p()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "custom_data_key"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->G()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "mobile_data_alert_switch"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/r;->aa()Z

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v2, "user_id_key"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->H()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/data/r;->F:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

    if-eqz v2, :cond_92

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/inter/data/r;->ab()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v2

    if-eqz v2, :cond_7d

    const-string v3, "reward_key_nonwifi_action_play"

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/data/r;->F:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;->Z()I

    move-result v2

    int-to-long v5, v2

    invoke-interface {v4, v5, v6}, Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;->Code(J)Z

    move-result v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto :goto_7d

    :catch_7b
    move-exception p1

    goto :goto_ba

    :cond_7d
    :goto_7d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v2

    if-eqz v2, :cond_92

    const-string v3, "reward_key_nonwifi_action_download"

    iget-object v4, p0, Lcom/huawei/openalliance/ad/inter/data/r;->F:Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->B()J

    move-result-wide v5

    invoke-interface {v4, v2, v5, v6}, Lcom/huawei/openalliance/ad/inter/listeners/INonwifiActionListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;J)Z

    move-result v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    :cond_92
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v2

    if-eqz v2, :cond_ab

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_ab

    const-string v3, "unique_id"

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_ab
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p1

    const-string v2, "showReward"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v0, v3, v3}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_b9
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_b9} :catch_7b

    return-void

    :goto_ba
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "startRewardViaAidl, e:"

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/listeners/g;)V
    .registers 6

    const-string v0, "showAd"

    const-string v1, "RewardAd"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_a

    return-void

    :cond_a
    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Lcom/huawei/openalliance/ad/inter/listeners/g;)V

    invoke-static {p1}, Lcom/huawei/hms/ads/di;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/di;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/hms/ads/di;->Code()V

    invoke-static {p0}, Lcom/huawei/hms/ads/dg;->Code(Lcom/huawei/openalliance/ad/inter/data/i;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p2

    if-eqz p2, :cond_4a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "appName:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->L()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", uniqueId:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", appuniqueId:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4a
    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_5c

    move-object p2, p1

    check-cast p2, Landroid/app/Activity;

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/inter/data/r;->Code(Landroid/app/Activity;)V

    invoke-static {p1}, Lcom/huawei/hms/ads/je;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/je;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/hms/ads/je;->V(Landroid/content/Context;)V

    return-void

    :cond_5c
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/inter/data/r;->V(Landroid/content/Context;)V

    return-void
.end method

.method private ab()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    if-nez v0, :cond_10

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/c;->h_()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->V()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    return-object v0
.end method


# virtual methods
.method public B()Lcom/huawei/openalliance/ad/inter/data/RewardItem;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->L:Lcom/huawei/openalliance/ad/inter/data/RewardItem;

    return-object v0
.end method

.method public C()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->D:Z

    return v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/inter/data/r;->d:I

    return-void
.end method

.method public Code(Landroid/app/Activity;Lcom/huawei/openalliance/ad/inter/listeners/g;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/r;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/listeners/g;)V

    return-void
.end method

.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/listeners/g;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/inter/data/r;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/listeners/g;)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/g;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/r;->S:Lcom/huawei/openalliance/ad/inter/listeners/g;

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/h;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/r;->c:Lcom/huawei/openalliance/ad/inter/listeners/h;

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/r;->D:Z

    return-void
.end method

.method public I()Lcom/huawei/openalliance/ad/inter/listeners/h;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->c:Lcom/huawei/openalliance/ad/inter/listeners/h;

    return-object v0
.end method

.method public V(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/r;->C:Z

    return-void
.end method

.method public V()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/c;->Code:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->s()Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->B:Lcom/huawei/openalliance/ad/beans/metadata/VideoInfo;

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public Y()Lcom/huawei/openalliance/ad/inter/listeners/g;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->S:Lcom/huawei/openalliance/ad/inter/listeners/g;

    return-object v0
.end method

.method public Z()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->C:Z

    return v0
.end method

.method public a_(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/r;->e:Z

    return-void
.end method

.method public aa()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/inter/data/r;->f:Z

    return v0
.end method

.method public b_(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/inter/data/r;->f:Z

    return-void
.end method
