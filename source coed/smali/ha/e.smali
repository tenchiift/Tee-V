###### Class ha.e (ha.e)
.class public final Lha/e;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lha/e;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 7

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onCheckedChanged: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "OAIDMoreSettingActivity"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget p1, Lha/q;->a:I

    iget-object p1, p0, Lha/e;->a:Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;

    const-string v0, "OaidAccessUtil"

    if-nez p1, :cond_21

    const-string v1, "disableOaidCollection context is null"

    :goto_1d
    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_46

    :cond_21
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "disable_collection"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    const-string v2, "/oaid_disable_collection/switch"

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->f(Landroid/content/Context;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v3

    if-nez v3, :cond_3e

    const-string v1, "provider uri invalid."

    goto :goto_1d

    :cond_3e
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    :goto_46
    sget v0, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->k0:I

    const-string v0, "53"

    invoke-virtual {p1, p1, v0, p2}, Lcom/huawei/opendevice/open/OAIDMoreSettingActivity;->S(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method
