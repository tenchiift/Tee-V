###### Class com.huawei.openalliance.ad.ppskit.activity.AgProtocolActivity (com.huawei.openalliance.ad.ppskit.activity.AgProtocolActivity)
.class public Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;
.super Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;


# static fields
.field public static final a:I = 0x3e9

.field public static final b:I = 0x3ea

.field public static final c:I = 0x3eb

.field public static final d:I = 0x3ec

.field public static final e:I = 0x3ed

.field public static final f:Ljava/lang/String; = "agd.extra.autofinish"

.field public static final g:Ljava/lang/String; = "agd.extra.bundle"

.field public static final h:Ljava/lang/String; = "agd.extra.bundle.requestcode"

.field public static final i:Ljava/lang/String; = "agd.extra.bundle.binder"

.field public static final j:I = 0x1

.field private static final n:I = 0x64

.field private static final o:I = 0x65

.field private static final p:I = 0x66

.field private static final q:Ljava/lang/String; = "resolution"

.field private static final r:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field k:Ljava/lang/String;

.field l:I

.field m:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->r:Ljava/util/List;

    const-string v1, "com.huawei.intelligent"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;-><init>()V

    return-void
.end method

.method public static synthetic a()Ljava/util/List;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->r:Ljava/util/List;

    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->b()V

    return-void
.end method

.method private b()V
    .registers 6

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->l:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->k:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->m:Ljava/lang/String;

    const-string v4, "openAgProtocolActivity"

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/an;->a(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    invoke-super {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onActivityResult(IILandroid/content/Intent;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "requestCode="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "resultCode="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "resolution"

    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p3, 0x64

    const/4 v1, 0x0

    if-ne p3, p1, :cond_43

    const/16 p1, 0x3e9

    if-ne p1, p2, :cond_34

    const-string p2, "AG agree protocol"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->k:Ljava/lang/String;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->m:Ljava/lang/String;

    invoke-static {p0, p1, p2, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    goto :goto_61

    :cond_34
    const-string p1, "AG disagree protocol"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->k:Ljava/lang/String;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->m:Ljava/lang/String;

    const/16 p3, 0x3ea

    :goto_3f
    invoke-static {p0, p3, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/download/local/a;->a(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    goto :goto_61

    :cond_43
    const/16 p3, 0x65

    if-ne p3, p1, :cond_4e

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->k:Ljava/lang/String;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->m:Ljava/lang/String;

    const/16 p3, 0x3eb

    goto :goto_3f

    :cond_4e
    const/16 p3, 0x66

    if-ne p3, p1, :cond_61

    const/4 p1, -0x1

    const/16 p3, 0x3ed

    if-ne p2, p1, :cond_5c

    const-string p1, "install hiapp"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->k:Ljava/lang/String;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->m:Ljava/lang/String;

    goto :goto_3f

    :cond_61
    :goto_61
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->onCreate(Landroid/os/Bundle;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.activity.AgProtocolActivity.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.activity.AgProtocolActivity$1)
.class Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    const-string v1, "resolution"

    const-string v0, "resolution type="

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    :try_start_a
    const-string v3, "pendingIntent"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/app/PendingIntent;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    const-string v5, "pendingIntent.type"

    const/4 v6, 0x6

    invoke-virtual {v2, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    iput v5, v4, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->l:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    const-string v5, "task.pkg"

    invoke-virtual {v2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->k:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    const-string v5, "ag_action_name"

    invoke-virtual {v2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->m:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->a(Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    iget v2, v2, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->l:I

    if-ne v2, v6, :cond_41

    const/16 v2, 0x65

    const/16 v6, 0x65

    goto :goto_4e

    :cond_41
    const/16 v4, 0x22b8

    if-ne v2, v4, :cond_4a

    const/16 v2, 0x66

    const/16 v6, 0x66

    goto :goto_4e

    :cond_4a
    const/16 v2, 0x64

    const/16 v6, 0x64

    :goto_4e
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v4, "agd.extra.bundle.requestcode"

    invoke-virtual {v2, v4, v6}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v4, "agd.extra.bundle"

    invoke-virtual {v7, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->a()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7b

    const-string v2, "agd.extra.autofinish"

    const/4 v4, 0x1

    invoke-virtual {v7, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_7b

    :catchall_79
    move-exception v0

    goto :goto_9b

    :cond_7b
    :goto_7b
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    iget v0, v0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;->l:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity$1;->a:Lcom/huawei/openalliance/ad/ppskit/activity/AgProtocolActivity;

    invoke-virtual {v3}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v10}, Landroid/app/Activity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;III)V
    :try_end_9a
    .catchall {:try_start_a .. :try_end_9a} :catchall_79

    return-void

    :goto_9b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, " startIntentSenderForResult error:e="

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
