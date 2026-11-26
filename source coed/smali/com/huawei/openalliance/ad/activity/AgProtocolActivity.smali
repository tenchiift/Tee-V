###### Class com.huawei.openalliance.ad.activity.AgProtocolActivity (com.huawei.openalliance.ad.activity.AgProtocolActivity)
.class public Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;
.super Lcom/huawei/openalliance/ad/activity/c;


# static fields
.field public static final B:I = 0x3ed

.field public static final C:Ljava/lang/String; = "agd.extra.autofinish"

.field public static final Code:I = 0x3e9

.field public static final D:Ljava/lang/String; = "agd.extra.bundle.binder"

.field public static final F:Ljava/lang/String; = "agd.extra.bundle.requestcode"

.field public static final I:I = 0x3eb

.field public static final L:I = 0x1

.field public static final S:Ljava/lang/String; = "agd.extra.bundle"

.field public static final V:I = 0x3ea

.field public static final Z:I = 0x3ec

.field private static final d:I = 0x64

.field private static final e:I = 0x65

.field private static final f:I = 0x66

.field private static final g:Ljava/lang/String; = "resolution"

.field private static final h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field a:Ljava/lang/String;

.field b:I

.field c:Ljava/lang/String;

.field private final i:Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->h:Ljava/util/List;

    const-string v1, "com.huawei.intelligent"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/c;-><init>()V

    new-instance v0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;-><init>(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->i:Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    return-void
.end method

.method public static synthetic Code()Ljava/util/List;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->h:Ljava/util/List;

    return-object v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->V()V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;)Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->i:Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    return-object p0
.end method

.method private V()V
    .registers 6

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->b:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->c:Ljava/lang/String;

    const-string v4, "openAgProtocolActivity"

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 6

    invoke-super {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/activity/c;->onActivityResult(IILandroid/content/Intent;)V

    const-string p3, "resultCode="

    const-string v0, " appPackageName="

    const-string v1, "requestCode="

    invoke-static {v1, p1, p3, p2, v0}, Landroidx/appcompat/widget/z;->f(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->a:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "resolution"

    invoke-static {v0, p3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p3, 0x64

    const/4 v1, 0x0

    if-ne p3, p1, :cond_40

    const/16 p1, 0x3e9

    if-ne p1, p2, :cond_31

    const-string p2, "AG agree protocol"

    invoke-static {v0, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->a:Ljava/lang/String;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->c:Ljava/lang/String;

    invoke-static {p0, p1, p2, p3, v1}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    goto :goto_6f

    :cond_31
    const-string p1, "AG disagree protocol"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->a:Ljava/lang/String;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->c:Ljava/lang/String;

    const/16 p3, 0x3ea

    :goto_3c
    invoke-static {p0, p3, p1, p2, v1}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Ljava/lang/Class;)V

    goto :goto_6f

    :cond_40
    const/16 p3, 0x65

    if-ne p3, p1, :cond_50

    const-string p1, "syncAgResolutionStatus:101"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->a:Ljava/lang/String;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->c:Ljava/lang/String;

    const/16 p3, 0x3eb

    goto :goto_3c

    :cond_50
    const/16 p3, 0x66

    if-ne p3, p1, :cond_6f

    const/4 p1, -0x1

    if-ne p2, p1, :cond_63

    const-string p1, "install hiapp"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->a:Ljava/lang/String;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->c:Ljava/lang/String;

    const/16 p3, 0x3ec

    goto :goto_3c

    :cond_63
    const-string p1, "install hiapp, user cancel"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->a:Ljava/lang/String;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->c:Ljava/lang/String;

    const/16 p3, 0x3ed

    goto :goto_3c

    :cond_6f
    :goto_6f
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/activity/c;->onCreate(Landroid/os/Bundle;)V

    new-instance p1, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;-><init>(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.activity.AgProtocolActivity.AnonymousClass1 (com.huawei.openalliance.ad.activity.AgProtocolActivity$1)
.class Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    const-string v1, "resolution"

    const-string v0, "resolution type="

    iget-object v2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/activity/c;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_c2

    :try_start_c
    const-string v3, "pendingIntent"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Landroid/app/PendingIntent;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    const-string v5, "pendingIntent.type"

    const/4 v6, 0x6

    invoke-virtual {v2, v5, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    iput v5, v4, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->b:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    const-string v5, "task.pkg"

    invoke-virtual {v2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->a:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    const-string v5, "ag_action_name"

    invoke-virtual {v2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->c:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->Code(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    iget v2, v2, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->b:I

    if-ne v2, v6, :cond_43

    const/16 v2, 0x65

    const/16 v6, 0x65

    goto :goto_50

    :cond_43
    const/16 v4, 0x22b8

    if-ne v2, v4, :cond_4c

    const/16 v2, 0x66

    const/16 v6, 0x66

    goto :goto_50

    :cond_4c
    const/16 v2, 0x64

    const/16 v6, 0x64

    :goto_50
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7}, Landroid/content/Intent;-><init>()V

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v4, "agd.extra.bundle.binder"

    iget-object v5, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->V(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;)Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult;

    move-result-object v5

    invoke-interface {v5}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    const-string v4, "agd.extra.bundle.requestcode"

    invoke-virtual {v2, v4, v6}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    const-string v4, "agd.extra.bundle"

    invoke-virtual {v7, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->Code()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    const-string v2, "agd.extra.autofinish"

    const/4 v4, 0x1

    invoke-virtual {v7, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    goto :goto_8c

    :catchall_8a
    move-exception v0

    goto :goto_ac

    :cond_8c
    :goto_8c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    iget v0, v0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->b:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    invoke-virtual {v3}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v5

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v10}, Landroid/app/Activity;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;III)V
    :try_end_ab
    .catchall {:try_start_c .. :try_end_ab} :catchall_8a

    return-void

    :goto_ac
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "startIntentSenderForResult error:e="

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$1;->Code:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V

    :cond_c2
    return-void
.end method

###### Class com.huawei.openalliance.ad.activity.AgProtocolActivity.a (com.huawei.openalliance.ad.activity.AgProtocolActivity$a)
.class Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;
.super Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private V:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/appmarket/service/externalservice/activityresult/IActivityResult$a;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;->V:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;)Ljava/lang/ref/WeakReference;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;->V:Ljava/lang/ref/WeakReference;

    return-object p0
.end method


# virtual methods
.method public onActivityCancel(I)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onActivityCancel requestCode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "resolution"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a$1;-><init>(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.activity.AgProtocolActivity.a.AnonymousClass1 (com.huawei.openalliance.ad.activity.AgProtocolActivity$a$1)
.class Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a$1;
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

.field final synthetic V:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a$1;->V:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;

    iput p2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a$1;->Code:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a$1;->V:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;->Code(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    move-object v0, v1

    goto :goto_17

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a$1;->V:Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;->Code(Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a;)Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;

    :goto_17
    if-eqz v0, :cond_1f

    iget v2, p0, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity$a$1;->Code:I

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/activity/AgProtocolActivity;->onActivityResult(IILandroid/content/Intent;)V

    :cond_1f
    return-void
.end method
