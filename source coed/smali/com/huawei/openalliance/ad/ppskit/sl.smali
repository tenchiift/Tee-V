###### Class com.huawei.openalliance.ad.ppskit.sl (com.huawei.openalliance.ad.ppskit.sl)
.class public Lcom/huawei/openalliance/ad/ppskit/sl;
.super Lcom/huawei/openalliance/ad/ppskit/nx;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/sv;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/openalliance/ad/ppskit/sl$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/huawei/openalliance/ad/ppskit/nx<",
        "Lcom/huawei/openalliance/ad/ppskit/yq;",
        ">;",
        "Lcom/huawei/openalliance/ad/ppskit/sv<",
        "Lcom/huawei/openalliance/ad/ppskit/yq;",
        ">;"
    }
.end annotation


# static fields
.field private static final b:Ljava/lang/String; = "sl"


# instance fields
.field private c:Landroid/content/Context;

.field private d:Z

.field private e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;

.field private f:Lcom/huawei/openalliance/ad/ppskit/ao;

.field private g:Lcom/huawei/openalliance/ad/ppskit/aw;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/Boolean;

.field private j:J

.field private k:Ljava/lang/Long;

.field private l:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/yq;)V
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->d:Z

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->i:Ljava/lang/Boolean;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->l:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-virtual {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Lcom/huawei/openalliance/ad/ppskit/nz;)V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->f:Lcom/huawei/openalliance/ad/ppskit/ao;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/yq;)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->d:Z

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->i:Ljava/lang/Boolean;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->l:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Lcom/huawei/openalliance/ad/ppskit/nz;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->f:Lcom/huawei/openalliance/ad/ppskit/ao;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/aw;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/aw;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    return-void
.end method

.method private a(Landroid/net/Uri;)Landroid/content/Intent;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "http"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4d

    const-string v2, "https"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_4d

    :cond_16
    const-string v2, "intent"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/content/Intent;->parseUri(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_39

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->setDataAndTypeAndNormalize(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    :cond_39
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setSelector(Landroid/content/Intent;)V

    const-string v1, "android.intent.category.BROWSABLE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    return-object p1

    :cond_45
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_4c
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_4c} :catch_56
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4c} :catch_4e

    return-object v1

    :cond_4d
    :goto_4d
    return-object v0

    :catch_4e
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    const-string v1, "getIntent Exception"

    :goto_52
    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5b

    :catch_56
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    const-string v1, "getIntent RuntimeException"

    goto :goto_52

    :goto_5b
    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sl;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-object p0
.end method

.method private a(Landroid/content/Intent;)Lcom/huawei/openalliance/ad/ppskit/utils/n$a;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Landroid/content/Intent;)Ljava/util/Set;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_30

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_30

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_1f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_30

    :cond_1f
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

    return-object p1

    :cond_30
    :goto_30
    return-object v0
.end method

.method private a(Landroid/webkit/WebView;Lcom/huawei/openalliance/ad/ppskit/utils/n$a;Landroid/content/Intent;)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d00a0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a09fc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    const v2, 0x7f0a09fd

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n$a;->b()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_32

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v4

    if-nez v4, :cond_40

    :cond_32
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    const v4, 0x7f130242

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_40
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    const v3, 0x7f130279

    invoke-virtual {v4, v3, v5}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sl$2;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/sl$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/sl;)V

    invoke-virtual {v1, v2}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sl$3;

    invoke-direct {v0, p0, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/sl$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/sl;Landroid/content/Intent;Lcom/huawei/openalliance/ad/ppskit/utils/n$a;)V

    const p3, 0x7f130249

    invoke-virtual {v1, p3, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/sl$4;

    invoke-direct {p3, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/sl$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/sl;Lcom/huawei/openalliance/ad/ppskit/utils/n$a;)V

    const p2, 0x7f130254

    invoke-virtual {v1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Landroid/app/Activity;

    if-nez p1, :cond_8f

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p3, 0x7d3

    invoke-virtual {p1, p3}, Landroid/view/Window;->setType(I)V

    :cond_8f
    invoke-virtual {p2}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private a(Ljava/lang/Object;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sl$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sl$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sl;Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Landroid/content/Intent;Ljava/util/Set;Ljava/lang/String;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Intent;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_45

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x2

    if-lt v2, v3, :cond_4

    aget-object v2, v0, v1

    invoke-virtual {v2, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2d

    aget-object v1, v0, v1

    const-string v2, "*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_2d
    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "market"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3f

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->i:Ljava/lang/Boolean;

    :cond_3f
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Landroid/content/Intent;)Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

    move-result-object v0

    if-eqz v0, :cond_4

    :cond_45
    return v1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sl;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->d:Z

    return p1
.end method

.method private a(Ljava/lang/String;Landroid/content/Context;)Z
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_20

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->C(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_20

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    const-string p2, "url is blocked"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/sl;->c()V

    const/4 p1, 0x1

    return p1

    :cond_20
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/sl;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    return-object p0
.end method

.method private b(Landroid/content/Intent;)Landroid/content/Intent;
    .registers 6

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v0}, Landroid/content/Intent;->getScheme()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/sl;->j()Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_1a

    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Landroid/content/Intent;Ljava/util/Set;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_34

    :cond_1a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->h:Ljava/lang/String;

    invoke-interface {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->H(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2e

    return-object v3

    :cond_2e
    invoke-direct {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Landroid/content/Intent;Ljava/util/Set;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_35

    :goto_34
    return-object v0

    :cond_35
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->i:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_53

    const-string v1, "market"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_53

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    const-string v1, "com.huawei.appmarket"

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_53

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    return-object v0

    :cond_53
    return-object v3
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/sl;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->d:Z

    return p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/sl;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->h:Ljava/lang/String;

    return-object p0
.end method

.method private j()Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->D()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_1a

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v1

    :cond_1a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    return-object p1
.end method

.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;

    if-eqz v0, :cond_8

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;->a()V

    return-void

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->h(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(I)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_15

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    goto :goto_26

    :cond_15
    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->j:J

    cmp-long v0, v3, v1

    if-lez v0, :cond_25

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->j:J

    sub-long/2addr v3, v5

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->j:J

    goto :goto_26

    :cond_25
    move-wide v3, v1

    :goto_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    const/4 v5, 0x7

    if-ne v0, v5, :cond_34

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->l:Z

    if-nez v0, :cond_34

    goto :goto_35

    :cond_34
    move-wide v1, v3

    :goto_35
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_4c

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "onWebClose, webCloseTime, duration: %s"

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;

    if-eqz v0, :cond_59

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;->a(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;

    invoke-interface {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;->a(IJ)V

    return-void

    :cond_59
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v3, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)V

    return-void
.end method

.method public a(II)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->a(IILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(Landroid/webkit/WebView;)V
    .registers 6

    const-string v0, " HuaweiPPS/3.4.66.300"

    if-nez p1, :cond_5

    goto :goto_58

    :cond_5
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dt;->a(Landroid/webkit/WebView;)V

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Ljava/lang/Object;)V

    :try_start_f
    invoke-virtual {p1}, Landroid/webkit/WebSettings;->getUserAgentString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_29

    const-string v2, "HuaweiPPS"

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_29

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    goto :goto_29

    :catch_25
    move-exception p1

    goto :goto_37

    :catch_27
    move-exception p1

    goto :goto_4b

    :cond_29
    :goto_29
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    const-string v0, "UserAgent:%s"

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    invoke-static {p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_36
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_36} :catch_27
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_36} :catch_25

    return-void

    :goto_37
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "add useragent Exception:"

    :goto_43
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_58

    :goto_4b
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "add useragent RuntimeException:"

    goto :goto_43

    :goto_58
    return-void
.end method

.method public final a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    if-eqz p1, :cond_15

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->h:Ljava/lang/String;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->f:Lcom/huawei/openalliance/ad/ppskit/ao;

    if-eqz v0, :cond_15

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aj()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/String;Landroid/webkit/WebView;)V
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "JavascriptInterface"
        }
    .end annotation

    if-eqz p3, :cond_c

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    const-string v1, "inject js"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method public a(Ljava/lang/String;Landroid/webkit/WebView;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "https://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1a

    const-string v1, "http://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1a

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1a
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1e
    if-eqz p2, :cond_39

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Ljava/lang/String;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2c

    const-string p1, "about:blank"

    :cond_2c
    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/sl$a;

    invoke-direct {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sl$a;-><init>(Landroid/webkit/WebView;)V

    const-wide/16 v0, 0x3e8

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V

    :cond_39
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->f:Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(Landroid/webkit/WebView;Landroid/net/Uri;)Z
    .registers 10

    const-string v0, "shouldOverrideUrlLoading error"

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_23

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->C(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_22

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/sl;->c()V

    return v3

    :cond_22
    return v2

    :cond_23
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p2

    if-eqz p2, :cond_2c

    return v3

    :cond_2c
    :try_start_2c
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/sl;->b(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object p2

    if-eqz p2, :cond_36

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/sl;->d()V

    move-object v1, p2

    :cond_36
    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Landroid/content/Intent;)Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

    move-result-object p2

    if-nez p2, :cond_44

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    const-string p2, "shouldOverrideUrlLoading, queryIntentActivities failed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_44
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/n$a;->a()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_64

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v5

    invoke-interface {v5, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->B(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_64

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    const-string p2, "shouldOverrideUrlLoading, whilelist check failed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_64
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v5

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->h:Ljava/lang/String;

    invoke-interface {v5, v6, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    sget-object v5, Lcom/huawei/openalliance/ad/ppskit/constant/aw;->ko:Landroid/content/ClipData;

    invoke-virtual {v1, v5}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    if-eqz v4, :cond_83

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_82

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-virtual {p1, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_82
    return v3

    :cond_83
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->h:Ljava/lang/String;

    invoke-interface {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/kl;->F(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_95

    invoke-direct {p0, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Landroid/webkit/WebView;Lcom/huawei/openalliance/ad/ppskit/utils/n$a;Landroid/content/Intent;)V

    goto :goto_9a

    :cond_95
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    invoke-virtual {p1, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_9a
    .catch Ljava/lang/RuntimeException; {:try_start_2c .. :try_end_9a} :catch_9b
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_9a} :catch_9b

    :goto_9a
    return v3

    :catch_9b
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->e:Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;

    if-eqz v0, :cond_8

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;->b()V

    return-void

    :cond_8
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_15

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    const-string v1, "onWebloadFinish"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    if-nez v0, :cond_23

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    :cond_23
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->c:Landroid/content/Context;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/activity/LandingDetailsActivity;

    if-eqz v1, :cond_2a

    return-void

    :cond_2a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->i(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public b(J)V
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_17

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "setWebOpenTime, webOpenTime= %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_17
    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->j:J

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->f:Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public c(J)V
    .registers 3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->l:Z

    return-void
.end method

.method public d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->f:Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public h()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->g:Lcom/huawei/openalliance/ad/ppskit/aw;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aw;->d(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public i()J
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_12

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->k:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    :goto_10
    sub-long/2addr v3, v5

    goto :goto_20

    :cond_12
    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->j:J

    cmp-long v0, v3, v1

    if-lez v0, :cond_1f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->j:J

    goto :goto_10

    :cond_1f
    move-wide v3, v1

    :goto_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v0

    const/4 v5, 0x7

    if-ne v0, v5, :cond_2e

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl;->l:Z

    if-nez v0, :cond_2e

    goto :goto_2f

    :cond_2e
    move-wide v1, v3

    :goto_2f
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_46

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sl;->b:Ljava/lang/String;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "getWebHasShownTime, webShowTime, duration: %s"

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_46
    return-wide v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.sl.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.sl$1)
.class Lcom/huawei/openalliance/ad/ppskit/sl$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Object;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sl;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sl;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$1;->b:Lcom/huawei/openalliance/ad/ppskit/sl;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl$1;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl$1;->a:Ljava/lang/Object;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$1;->b:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Lcom/huawei/openalliance/ad/ppskit/sl;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->S()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sl.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.sl$2)
.class Lcom/huawei/openalliance/ad/ppskit/sl$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sl;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sl;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$2;->a:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$2;->a:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sl;->a(Lcom/huawei/openalliance/ad/ppskit/sl;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sl.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.sl$3)
.class Lcom/huawei/openalliance/ad/ppskit/sl$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Intent;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/sl;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sl;Landroid/content/Intent;Lcom/huawei/openalliance/ad/ppskit/utils/n$a;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->c:Lcom/huawei/openalliance/ad/ppskit/sl;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->a:Landroid/content/Intent;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->b:Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->c:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->e()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->c:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->b(Lcom/huawei/openalliance/ad/ppskit/sl;)Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->a:Landroid/content/Intent;

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/content/Context;Landroid/content/Intent;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->c:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->c(Lcom/huawei/openalliance/ad/ppskit/sl;)Z

    move-result p1

    if-eqz p1, :cond_32

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->c:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->b(Lcom/huawei/openalliance/ad/ppskit/sl;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->c:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/sl;->d(Lcom/huawei/openalliance/ad/ppskit/sl;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl$3;->b:Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n$a;->a()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_32
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sl.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.sl$4)
.class Lcom/huawei/openalliance/ad/ppskit/sl$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sl;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sl;Lcom/huawei/openalliance/ad/ppskit/utils/n$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$4;->b:Lcom/huawei/openalliance/ad/ppskit/sl;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl$4;->a:Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$4;->b:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->h()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$4;->b:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->c(Lcom/huawei/openalliance/ad/ppskit/sl;)Z

    move-result p1

    if-eqz p1, :cond_27

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$4;->b:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/sl;->b(Lcom/huawei/openalliance/ad/ppskit/sl;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sl$4;->b:Lcom/huawei/openalliance/ad/ppskit/sl;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/sl;->d(Lcom/huawei/openalliance/ad/ppskit/sl;)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl$4;->a:Lcom/huawei/openalliance/ad/ppskit/utils/n$a;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/n$a;->a()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;Ljava/lang/String;Z)V

    :cond_27
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sl.a (com.huawei.openalliance.ad.ppskit.sl$a)
.class Lcom/huawei/openalliance/ad/ppskit/sl$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>(Landroid/webkit/WebView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sl$a;->a:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sl$a;->a:Landroid/webkit/WebView;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    :cond_7
    return-void
.end method
