###### Class qb.a (qb.a)
.class public final Lqb/a;
.super Lcom/unity3d/scar/adapter/common/h;


# instance fields
.field public e:Lrb/a;


# virtual methods
.method public final a(Landroid/content/Context;Lkb/c;Lcom/unity3d/services/ads/gmascar/handlers/ScarInterstitialAdHandler;)V
    .registers 10

    new-instance v0, Lsb/c;

    iget-object v3, p0, Lqb/a;->e:Lrb/a;

    iget-object v4, p0, Lcom/unity3d/scar/adapter/common/h;->d:Lcom/unity3d/scar/adapter/common/d;

    const/4 v5, 0x1

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lob/a;-><init>(Landroid/content/Context;Lkb/c;Ljava/lang/Object;Lcom/unity3d/scar/adapter/common/d;I)V

    new-instance p1, Lsb/d;

    invoke-direct {p1}, Lsb/d;-><init>()V

    iput-object p1, v0, Lob/a;->f:Ljava/lang/Object;

    new-instance p1, Lqb/a$a;

    invoke-direct {p1, v0}, Lqb/a$a;-><init>(Lsb/c;)V

    invoke-static {p1}, Lcc/f;->j(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final b(Landroid/content/Context;Lcom/unity3d/services/banners/BannerView;Lkb/c;IILcom/unity3d/services/ads/gmascar/handlers/ScarBannerAdHandler;)V
    .registers 15

    new-instance v0, Lsb/a;

    iget-object v3, p0, Lqb/a;->e:Lrb/a;

    iget-object v7, p0, Lcom/unity3d/scar/adapter/common/h;->d:Lcom/unity3d/scar/adapter/common/d;

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v7}, Lsb/a;-><init>(Landroid/content/Context;Landroid/widget/RelativeLayout;Lrb/a;Lkb/c;IILcom/unity3d/scar/adapter/common/d;)V

    new-instance p1, Le8/g;

    const/4 p2, 0x1

    invoke-direct {p1, v0, p2}, Le8/g;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1}, Lcc/f;->j(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final c(Landroid/content/Context;Lkb/c;Lcom/unity3d/services/ads/gmascar/handlers/ScarRewardedAdHandler;)V
    .registers 10

    new-instance v0, Lsb/e;

    iget-object v3, p0, Lqb/a;->e:Lrb/a;

    iget-object v4, p0, Lcom/unity3d/scar/adapter/common/h;->d:Lcom/unity3d/scar/adapter/common/d;

    const/4 v5, 0x1

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lob/a;-><init>(Landroid/content/Context;Lkb/c;Ljava/lang/Object;Lcom/unity3d/scar/adapter/common/d;I)V

    new-instance p1, Lsb/f;

    invoke-direct {p1}, Lsb/f;-><init>()V

    iput-object p1, v0, Lob/a;->f:Ljava/lang/Object;

    new-instance p1, Lqb/a$b;

    invoke-direct {p1, v0}, Lqb/a$b;-><init>(Lsb/e;)V

    invoke-static {p1}, Lcc/f;->j(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class qb.a.RunnableC0315a (qb.a$a)
.class public final Lqb/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsb/c;


# direct methods
.method public constructor <init>(Lsb/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqb/a$a;->a:Lsb/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    new-instance v0, Lqb/a$a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lqb/a$a;->a:Lsb/c;

    invoke-virtual {v1, v0}, Lob/a;->a(Lkb/b;)V

    return-void
.end method

###### Class qb.a.RunnableC0315a.C0316a (qb.a$a$a)
.class public final Lqb/a$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lkb/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

###### Class qb.a.b (qb.a$b)
.class public final Lqb/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsb/e;


# direct methods
.method public constructor <init>(Lsb/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lqb/a$b;->a:Lsb/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    new-instance v0, Lqb/a$b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p0, Lqb/a$b;->a:Lsb/e;

    invoke-virtual {v1, v0}, Lob/a;->a(Lkb/b;)V

    return-void
.end method

###### Class qb.a.b.C0317a (qb.a$b$a)
.class public final Lqb/a$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lkb/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation
