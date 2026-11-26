###### Class com.huawei.openalliance.ad.provider.PPSECProvider (com.huawei.openalliance.ad.provider.PPSECProvider)
.class public Lcom/huawei/openalliance/ad/provider/PPSECProvider;
.super Landroid/content/ContentProvider;


# static fields
.field private static final B:I = 0x1

.field private static final C:I = 0x2

.field private static final Code:Ljava/lang/String; = "PPSATProvider"

.field private static final D:I = 0x5

.field private static final F:I = 0x4

.field private static final I:Ljava/lang/String; = "errcode"

.field private static final S:I = 0x3

.field private static final V:Ljava/lang/String; = "getAccessToken"

.field private static final Z:I


# instance fields
.field private final L:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/provider/a;",
            ">;"
        }
    .end annotation
.end field

.field private final a:Lcom/huawei/openalliance/ad/provider/a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/provider/PPSECProvider;->L:Ljava/util/Map;

    new-instance v0, Lcom/huawei/openalliance/ad/provider/PPSECProvider$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/provider/PPSECProvider$1;-><init>(Lcom/huawei/openalliance/ad/provider/PPSECProvider;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/provider/PPSECProvider;->a:Lcom/huawei/openalliance/ad/provider/a;

    return-void
.end method


# virtual methods
.method public call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "call method: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PPSATProvider"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/provider/PPSECProvider;->L:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/provider/a;

    if-eqz p1, :cond_22

    invoke-interface {p1, p2, p3}, Lcom/huawei/openalliance/ad/provider/a;->Code(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    return-object p1

    :cond_22
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "errcode"

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object p1
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 3

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/provider/PPSECProvider;->L:Ljava/util/Map;

    const-string v1, "getAccessToken"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/provider/PPSECProvider;->a:Lcom/huawei/openalliance/ad/provider/a;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 6

    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.provider.PPSECProvider.AnonymousClass1 (com.huawei.openalliance.ad.provider.PPSECProvider$1)
.class Lcom/huawei/openalliance/ad/provider/PPSECProvider$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/provider/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/provider/PPSECProvider;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/provider/PPSECProvider;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/provider/PPSECProvider$1;->Code:Lcom/huawei/openalliance/ad/provider/PPSECProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 7

    const-string p1, "PPSATProvider"

    const-string p2, "errcode"

    const-string v0, "callingPackage "

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    :try_start_b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/provider/PPSECProvider$1;->Code:Lcom/huawei/openalliance/ad/provider/PPSECProvider;

    invoke-virtual {v2}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/an;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_31

    const/4 v0, 0x2

    invoke-virtual {v1, p2, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v1

    :catchall_2f
    move-exception v0

    goto :goto_64

    :cond_31
    iget-object v0, p0, Lcom/huawei/openalliance/ad/provider/PPSECProvider$1;->Code:Lcom/huawei/openalliance/ad/provider/PPSECProvider;

    invoke-virtual {v0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/utils/f;->C(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    const/4 v0, 0x3

    invoke-virtual {v1, p2, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v1

    :cond_42
    invoke-static {}, Lcom/huawei/openalliance/ad/inter/b;->Code()Lcom/huawei/openalliance/ad/inter/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/b;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5a

    const-string v0, "at is null."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x4

    invoke-virtual {v1, p2, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v1

    :cond_5a
    const-string v2, "accessToken"

    invoke-virtual {v1, v2, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {v1, p2, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V
    :try_end_63
    .catchall {:try_start_b .. :try_end_63} :catchall_2f

    return-object v1

    :goto_64
    const/4 v2, 0x5

    invoke-virtual {v1, p2, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "getAccessToken exception: "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method
