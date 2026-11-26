###### Class mb.a (mb.a)
.class public final Lmb/a;
.super Lcom/unity3d/scar/adapter/common/h;


# instance fields
.field public e:Lnb/a;


# virtual methods
.method public final a(Landroid/content/Context;Lkb/c;Lcom/unity3d/services/ads/gmascar/handlers/ScarInterstitialAdHandler;)V
    .registers 10

    new-instance v0, Lob/d;

    iget-object v3, p0, Lmb/a;->e:Lnb/a;

    iget-object v4, p0, Lcom/unity3d/scar/adapter/common/h;->d:Lcom/unity3d/scar/adapter/common/d;

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lob/a;-><init>(Landroid/content/Context;Lkb/c;Ljava/lang/Object;Lcom/unity3d/scar/adapter/common/d;I)V

    new-instance p1, Lob/e;

    invoke-direct {p1}, Lob/e;-><init>()V

    iput-object p1, v0, Lob/a;->f:Ljava/lang/Object;

    new-instance p1, Lmb/a$a;

    invoke-direct {p1, v0}, Lmb/a$a;-><init>(Lob/d;)V

    invoke-static {p1}, Lcc/f;->j(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final b(Landroid/content/Context;Lcom/unity3d/services/banners/BannerView;Lkb/c;IILcom/unity3d/services/ads/gmascar/handlers/ScarBannerAdHandler;)V
    .registers 15

    new-instance v0, Lob/b;

    iget-object v3, p0, Lmb/a;->e:Lnb/a;

    iget-object v7, p0, Lcom/unity3d/scar/adapter/common/h;->d:Lcom/unity3d/scar/adapter/common/d;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v7}, Lob/b;-><init>(Landroid/content/Context;Landroid/widget/RelativeLayout;Lnb/a;Lkb/c;IILcom/unity3d/scar/adapter/common/d;)V

    new-instance p1, Lmb/b;

    invoke-direct {p1, v0}, Lmb/b;-><init>(Lob/b;)V

    invoke-static {p1}, Lcc/f;->j(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final c(Landroid/content/Context;Lkb/c;Lcom/unity3d/services/ads/gmascar/handlers/ScarRewardedAdHandler;)V
    .registers 10

    new-instance v0, Lob/f;

    iget-object v3, p0, Lmb/a;->e:Lnb/a;

    iget-object v4, p0, Lcom/unity3d/scar/adapter/common/h;->d:Lcom/unity3d/scar/adapter/common/d;

    const/4 v5, 0x0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lob/a;-><init>(Landroid/content/Context;Lkb/c;Ljava/lang/Object;Lcom/unity3d/scar/adapter/common/d;I)V

    new-instance p1, Lob/g;

    invoke-direct {p1}, Lob/g;-><init>()V

    iput-object p1, v0, Lob/a;->f:Ljava/lang/Object;

    new-instance p1, Lmb/a$b;

    invoke-direct {p1, v0}, Lmb/a$b;-><init>(Lob/f;)V

    invoke-static {p1}, Lcc/f;->j(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class mb.a.RunnableC0278a (mb.a$a)
.class public final Lmb/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lob/d;


# direct methods
.method public constructor <init>(Lob/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmb/a$a;->a:Lob/d;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    new-instance v0, Lmb/a$a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lmb/a$a;->a:Lob/d;

    invoke-virtual {v1, v0}, Lob/a;->a(Lkb/b;)V

    return-void
.end method

###### Class mb.a.RunnableC0278a.C0279a (mb.a$a$a)
.class public final Lmb/a$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lkb/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

###### Class mb.a.b (mb.a$b)
.class public final Lmb/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lob/f;


# direct methods
.method public constructor <init>(Lob/f;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmb/a$b;->a:Lob/f;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    new-instance v0, Lmb/a$b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lmb/a$b;->a:Lob/f;

    invoke-virtual {v1, v0}, Lob/a;->a(Lkb/b;)V

    return-void
.end method

###### Class mb.a.b.C0280a (mb.a$b$a)
.class public final Lmb/a$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lkb/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation
