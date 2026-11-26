###### Class com.huawei.hms.ads.AppInfo (com.huawei.hms.ads.AppInfo)
.class public Lcom/huawei/hms/ads/AppInfo;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/b;


# annotations
.annotation build Lcom/huawei/openalliance/ad/annotations/DataKeep;
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "AppInfo"


# instance fields
.field private appDesc:Ljava/lang/String;

.field private appDetailsUrl:Ljava/lang/String;

.field private appIconUrl:Ljava/lang/String;

.field private appName:Ljava/lang/String;

.field private checkSha256:Z

.field private developerName:Ljava/lang/String;

.field private downloadText:Ljava/lang/String;

.field private downloadUrl:Ljava/lang/String;

.field private fileSize:J

.field private intentUri:Ljava/lang/String;

.field private openText:Ljava/lang/String;

.field private permPromptForCard:Z

.field private permPromptForLanding:Z

.field private permisions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/AppPermision;",
            ">;"
        }
    .end annotation
.end field

.field private permissionUrl:Ljava/lang/String;

.field private pkgName:Ljava/lang/String;

.field private privacyUrl:Ljava/lang/String;

.field private realPkgName:Ljava/lang/String;

.field private safeDownloadUrl:Ljava/lang/String;

.field private sha256:Ljava/lang/String;

.field private uniqueId:Ljava/lang/String;

.field private versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/AppInfo;->permPromptForCard:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/AppInfo;->permPromptForLanding:Z

    if-eqz p1, :cond_bb

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->pkgName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->P()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->realPkgName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->L()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->appName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->I()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->appIconUrl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->downloadUrl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->s()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->appDetailsUrl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->r()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->permissionUrl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->p()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->privacyUrl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->f()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->developerName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->g()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->versionName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->F()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->safeDownloadUrl:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->B()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/AppInfo;->fileSize:J

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->C()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->sha256:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->S()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/AppInfo;->checkSha256:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->D()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->intentUri:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->c()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/AppInfo;->permPromptForCard:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->d()Z

    move-result v0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/AppInfo;->permPromptForLanding:Z

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->e()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->uniqueId:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->a()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->appDesc:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->l()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->downloadText:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->m()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->openText:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->b()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_bb

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->b()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;

    new-instance v2, Lcom/huawei/hms/ads/AppPermision;

    invoke-direct {v2, v1}, Lcom/huawei/hms/ads/AppPermision;-><init>(Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a4

    :cond_b9
    iput-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->permisions:Ljava/util/List;

    :cond_bb
    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/AppInfo;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/AppInfo;->privacyUrl:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/AppInfo;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/AppInfo;->permissionUrl:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->privacyUrl:Ljava/lang/String;

    return-object v0
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/AppInfo;->privacyUrl:Ljava/lang/String;

    return-void
.end method

.method public getAppDesc()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->appDesc:Ljava/lang/String;

    return-object v0
.end method

.method public getAppDetailUrl()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->appDetailsUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getAppIconUrl()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->appIconUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getAppName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->appName:Ljava/lang/String;

    return-object v0
.end method

.method public getAppPermissions()Ljava/util/List;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/AppPermision;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->permisions:Ljava/util/List;

    return-object v0
.end method

.method public getCta(Z)Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/huawei/hms/ads/AppInfo;->openText:Ljava/lang/String;

    return-object p1

    :cond_5
    iget-object p1, p0, Lcom/huawei/hms/ads/AppInfo;->downloadText:Ljava/lang/String;

    return-object p1
.end method

.method public getDeveloperName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->developerName:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""

    :cond_6
    return-object v0
.end method

.method public getDownloadUrl()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->downloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getFileSize()J
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-wide v0, p0, Lcom/huawei/hms/ads/AppInfo;->fileSize:J

    return-wide v0
.end method

.method public getIntentUri()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->intentUri:Ljava/lang/String;

    return-object v0
.end method

.method public getPermissionUrl()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->permissionUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getPkgName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->pkgName:Ljava/lang/String;

    return-object v0
.end method

.method public getPrivacyLink()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->privacyUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getRealPkgName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->realPkgName:Ljava/lang/String;

    return-object v0
.end method

.method public getSafeDownloadUrl()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->safeDownloadUrl:Ljava/lang/String;

    return-object v0
.end method

.method public getSha256()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->sha256:Ljava/lang/String;

    return-object v0
.end method

.method public getUniqueId()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->uniqueId:Ljava/lang/String;

    return-object v0
.end method

.method public getVersionName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->versionName:Ljava/lang/String;

    if-nez v0, :cond_6

    const-string v0, ""

    :cond_6
    return-object v0
.end method

.method public isCheckSha256()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/hms/ads/AppInfo;->checkSha256:Z

    return v0
.end method

.method public isPermPromptForCard()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/hms/ads/AppInfo;->permPromptForCard:Z

    return v0
.end method

.method public isPermPromptForLanding()Z
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-boolean v0, p0, Lcom/huawei/hms/ads/AppInfo;->permPromptForLanding:Z

    return v0
.end method

.method public showPermissionPage(Landroid/content/Context;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->permissionUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p1, "AppInfo"

    const-string v0, "load privacy link is empty."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    new-instance v0, Lcom/huawei/hms/ads/AppInfo$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/AppInfo$2;-><init>(Lcom/huawei/hms/ads/AppInfo;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

.method public showPrivacyPolicy(Landroid/content/Context;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo;->privacyUrl:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p1, "AppInfo"

    const-string v0, "load privacy link is empty."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    new-instance v0, Lcom/huawei/hms/ads/AppInfo$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/AppInfo$1;-><init>(Lcom/huawei/hms/ads/AppInfo;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.AppInfo.AnonymousClass1 (com.huawei.hms.ads.AppInfo$1)
.class Lcom/huawei/hms/ads/AppInfo$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/hms/ads/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/AppInfo;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/AppInfo$1;->V:Lcom/huawei/hms/ads/AppInfo;

    iput-object p2, p0, Lcom/huawei/hms/ads/AppInfo$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo$1;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/AppInfo$1;->V:Lcom/huawei/hms/ads/AppInfo;

    invoke-static {v1}, Lcom/huawei/hms/ads/AppInfo;->Code(Lcom/huawei/hms/ads/AppInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method

###### Class com.huawei.hms.ads.AppInfo.AnonymousClass2 (com.huawei.hms.ads.AppInfo$2)
.class Lcom/huawei/hms/ads/AppInfo$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/hms/ads/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/AppInfo;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/AppInfo$2;->V:Lcom/huawei/hms/ads/AppInfo;

    iput-object p2, p0, Lcom/huawei/hms/ads/AppInfo$2;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/AppInfo$2;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/AppInfo$2;->V:Lcom/huawei/hms/ads/AppInfo;

    invoke-static {v1}, Lcom/huawei/hms/ads/AppInfo;->V(Lcom/huawei/hms/ads/AppInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    return-void
.end method
