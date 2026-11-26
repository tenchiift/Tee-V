###### Class androidx.mediarouter.media.v0 (androidx.mediarouter.media.v0)
.class public abstract Landroidx/mediarouter/media/v0;
.super Landroidx/mediarouter/media/p;

###### Class androidx.mediarouter.media.v0.a (androidx.mediarouter.media.v0$a)
.class public final Landroidx/mediarouter/media/v0$a;
.super Landroidx/mediarouter/media/v0$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# virtual methods
.method public final p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroidx/mediarouter/media/v0$d;->p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    invoke-static {p1}, Landroidx/mediarouter/media/h0;->a(Ljava/lang/Object;)I

    move-result p1

    iget-object p2, p2, Landroidx/mediarouter/media/n$a;->a:Landroid/os/Bundle;

    const-string v0, "deviceType"

    invoke-virtual {p2, v0, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

###### Class androidx.mediarouter.media.v0.b (androidx.mediarouter.media.v0$b)
.class public Landroidx/mediarouter/media/v0$b;
.super Landroidx/mediarouter/media/v0;

# interfaces
.implements Landroidx/mediarouter/media/j0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/mediarouter/media/v0$b$a;,
        Landroidx/mediarouter/media/v0$b$c;,
        Landroidx/mediarouter/media/v0$b$b;
    }
.end annotation


# static fields
.field public static final s:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/IntentFilter;",
            ">;"
        }
    .end annotation
.end field

.field public static final t:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/content/IntentFilter;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final i:Landroidx/mediarouter/media/w$d;

.field public final j:Ljava/lang/Object;

.field public final k:Ljava/lang/Object;

.field public final l:Landroidx/mediarouter/media/k0;

.field public final m:Landroid/media/MediaRouter$RouteCategory;

.field public n:I

.field public o:Z

.field public p:Z

.field public final q:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/v0$b$b;",
            ">;"
        }
    .end annotation
.end field

.field public final r:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/mediarouter/media/v0$b$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.media.intent.category.LIVE_AUDIO"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Landroidx/mediarouter/media/v0$b;->s:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.media.intent.category.LIVE_VIDEO"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addCategory(Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Landroidx/mediarouter/media/v0$b;->t:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/mediarouter/media/w$d;)V
    .registers 7

    new-instance v0, Landroidx/mediarouter/media/p$d;

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Landroidx/mediarouter/media/v0;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android"

    invoke-direct {v1, v3, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroidx/mediarouter/media/p$d;-><init>(Landroid/content/ComponentName;)V

    invoke-direct {p0, p1, v0}, Landroidx/mediarouter/media/p;-><init>(Landroid/content/Context;Landroidx/mediarouter/media/p$d;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/mediarouter/media/v0$b;->r:Ljava/util/ArrayList;

    iput-object p2, p0, Landroidx/mediarouter/media/v0$b;->i:Landroidx/mediarouter/media/w$d;

    const-string p2, "media_router"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    iput-object p2, p0, Landroidx/mediarouter/media/v0$b;->j:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Landroidx/mediarouter/media/v0$c;

    new-instance v1, Landroidx/mediarouter/media/m0;

    invoke-direct {v1, v0}, Landroidx/mediarouter/media/i0;-><init>(Landroidx/mediarouter/media/v0$b;)V

    iput-object v1, p0, Landroidx/mediarouter/media/v0$b;->k:Ljava/lang/Object;

    new-instance v0, Landroidx/mediarouter/media/k0;

    invoke-direct {v0, p0}, Landroidx/mediarouter/media/k0;-><init>(Landroidx/mediarouter/media/j0;)V

    iput-object v0, p0, Landroidx/mediarouter/media/v0$b;->l:Landroidx/mediarouter/media/k0;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f130356

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    check-cast p2, Landroid/media/MediaRouter;

    invoke-virtual {p2, p1, v0}, Landroid/media/MediaRouter;->createRouteCategory(Ljava/lang/CharSequence;Z)Landroid/media/MediaRouter$RouteCategory;

    move-result-object p1

    iput-object p1, p0, Landroidx/mediarouter/media/v0$b;->m:Landroid/media/MediaRouter$RouteCategory;

    invoke-virtual {p0}, Landroidx/mediarouter/media/v0$b;->w()V

    return-void
.end method

.method public static o(Ljava/lang/Object;)Landroidx/mediarouter/media/v0$b$c;
    .registers 2

    check-cast p0, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {p0}, Landroid/media/MediaRouter$RouteInfo;->getTag()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Landroidx/mediarouter/media/v0$b$c;

    if-eqz v0, :cond_d

    check-cast p0, Landroidx/mediarouter/media/v0$b$c;

    return-object p0

    :cond_d
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final b(Landroid/media/MediaRouter$RouteInfo;I)V
    .registers 3

    invoke-static {p1}, Landroidx/mediarouter/media/v0$b;->o(Ljava/lang/Object;)Landroidx/mediarouter/media/v0$b$c;

    move-result-object p1

    if-eqz p1, :cond_b

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$c;->a:Landroidx/mediarouter/media/w$g;

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/w$g;->j(I)V

    :cond_b
    return-void
.end method

.method public final c(Landroid/media/MediaRouter$RouteInfo;I)V
    .registers 3

    invoke-static {p1}, Landroidx/mediarouter/media/v0$b;->o(Ljava/lang/Object;)Landroidx/mediarouter/media/v0$b$c;

    move-result-object p1

    if-eqz p1, :cond_b

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$c;->a:Landroidx/mediarouter/media/w$g;

    invoke-virtual {p1, p2}, Landroidx/mediarouter/media/w$g;->i(I)V

    :cond_b
    return-void
.end method

.method public final e(Ljava/lang/String;)Landroidx/mediarouter/media/p$e;
    .registers 3

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$b;->l(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_16

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/v0$b$b;

    new-instance v0, Landroidx/mediarouter/media/v0$b$a;

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    invoke-direct {v0, p1}, Landroidx/mediarouter/media/v0$b$a;-><init>(Ljava/lang/Object;)V

    return-object v0

    :cond_16
    const/4 p1, 0x0

    return-object p1
.end method

.method public final g(Landroidx/mediarouter/media/o;)V
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_3d

    invoke-virtual {p1}, Landroidx/mediarouter/media/o;->a()V

    iget-object v1, p1, Landroidx/mediarouter/media/o;->b:Landroidx/mediarouter/media/v;

    invoke-virtual {v1}, Landroidx/mediarouter/media/v;->a()V

    iget-object v1, v1, Landroidx/mediarouter/media/v;->b:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_12
    if-ge v0, v2, :cond_36

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "android.media.intent.category.LIVE_AUDIO"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_25

    or-int/lit8 v3, v3, 0x1

    goto :goto_33

    :cond_25
    const-string v5, "android.media.intent.category.LIVE_VIDEO"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_30

    or-int/lit8 v3, v3, 0x2

    goto :goto_33

    :cond_30
    const/high16 v4, 0x800000

    or-int/2addr v3, v4

    :goto_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_36
    invoke-virtual {p1}, Landroidx/mediarouter/media/o;->b()Z

    move-result v0

    move p1, v0

    move v0, v3

    goto :goto_3e

    :cond_3d
    const/4 p1, 0x0

    :goto_3e
    iget v1, p0, Landroidx/mediarouter/media/v0$b;->n:I

    if-ne v1, v0, :cond_48

    iget-boolean v1, p0, Landroidx/mediarouter/media/v0$b;->o:Z

    if-eq v1, p1, :cond_47

    goto :goto_48

    :cond_47
    return-void

    :cond_48
    :goto_48
    iput v0, p0, Landroidx/mediarouter/media/v0$b;->n:I

    iput-boolean p1, p0, Landroidx/mediarouter/media/v0$b;->o:Z

    invoke-virtual {p0}, Landroidx/mediarouter/media/v0$b;->w()V

    return-void
.end method

.method public final j(Ljava/lang/Object;)Z
    .registers 9

    invoke-static {p1}, Landroidx/mediarouter/media/v0$b;->o(Ljava/lang/Object;)Landroidx/mediarouter/media/v0$b$c;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_8b

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$b;->k(Ljava/lang/Object;)I

    move-result v0

    if-gez v0, :cond_8b

    invoke-virtual {p0}, Landroidx/mediarouter/media/v0$b;->n()Landroid/media/MediaRouter$RouteInfo;

    move-result-object v0

    const-string v2, ""

    iget-object v3, p0, Landroidx/mediarouter/media/p;->a:Landroid/content/Context;

    const/4 v4, 0x1

    if-ne v0, p1, :cond_1b

    const-string v0, "DEFAULT_ROUTE"

    goto :goto_3e

    :cond_1b
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object v5, p1

    check-cast v5, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {v5, v3}, Landroid/media/MediaRouter$RouteInfo;->getName(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_2b

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_2c

    :cond_2b
    move-object v5, v2

    :goto_2c
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v5, v6, v1

    const-string v1, "ROUTE_%08x"

    invoke-static {v0, v1, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_3e
    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/v0$b;->l(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_45

    goto :goto_63

    :cond_45
    const/4 v1, 0x2

    :goto_46
    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5}, Landroidx/mediarouter/media/v0$b;->l(Ljava/lang/String;)I

    move-result v6

    if-gez v6, :cond_88

    move-object v0, v5

    :goto_63
    new-instance v1, Landroidx/mediarouter/media/v0$b$b;

    invoke-direct {v1, p1, v0}, Landroidx/mediarouter/media/v0$b$b;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Landroidx/mediarouter/media/n$a;

    check-cast p1, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {p1, v3}, Landroid/media/MediaRouter$RouteInfo;->getName(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_76

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_76
    invoke-direct {v5, v0, v2}, Landroidx/mediarouter/media/n$a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v5}, Landroidx/mediarouter/media/v0$b;->p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V

    invoke-virtual {v5}, Landroidx/mediarouter/media/n$a;->b()Landroidx/mediarouter/media/n;

    move-result-object p1

    iput-object p1, v1, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    iget-object p1, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return v4

    :cond_88
    add-int/lit8 v1, v1, 0x1

    goto :goto_46

    :cond_8b
    return v1
.end method

.method public final k(Ljava/lang/Object;)I
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_17

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/v0$b$b;

    iget-object v3, v3, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    if-ne v3, p1, :cond_14

    return v2

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_17
    const/4 p1, -0x1

    return p1
.end method

.method public final l(Ljava/lang/String;)I
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_1b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/v0$b$b;

    iget-object v3, v3, Landroidx/mediarouter/media/v0$b$b;->b:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_18

    return v2

    :cond_18
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_1b
    const/4 p1, -0x1

    return p1
.end method

.method public final m(Landroidx/mediarouter/media/w$g;)I
    .registers 6

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->r:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_17

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/mediarouter/media/v0$b$c;

    iget-object v3, v3, Landroidx/mediarouter/media/v0$b$c;->a:Landroidx/mediarouter/media/w$g;

    if-ne v3, p1, :cond_14

    return v2

    :cond_14
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_17
    const/4 p1, -0x1

    return p1
.end method

.method public n()Landroid/media/MediaRouter$RouteInfo;
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V
    .registers 6

    iget-object v0, p2, Landroidx/mediarouter/media/n$a;->a:Landroid/os/Bundle;

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {v1}, Landroid/media/MediaRouter$RouteInfo;->getSupportedTypes()I

    move-result v1

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_14

    sget-object v2, Landroidx/mediarouter/media/v0$b;->s:Ljava/util/ArrayList;

    invoke-virtual {p2, v2}, Landroidx/mediarouter/media/n$a;->a(Ljava/util/List;)V

    :cond_14
    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_1d

    sget-object v1, Landroidx/mediarouter/media/v0$b;->t:Ljava/util/ArrayList;

    invoke-virtual {p2, v1}, Landroidx/mediarouter/media/n$a;->a(Ljava/util/List;)V

    :cond_1d
    check-cast p1, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getPlaybackType()I

    move-result p2

    const-string v1, "playbackType"

    invoke-virtual {v0, v1, p2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getPlaybackStream()I

    move-result p2

    const-string v1, "playbackStream"

    invoke-virtual {v0, v1, p2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getVolume()I

    move-result p2

    const-string v1, "volume"

    invoke-virtual {v0, v1, p2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getVolumeMax()I

    move-result p2

    const-string v1, "volumeMax"

    invoke-virtual {v0, v1, p2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getVolumeHandling()I

    move-result p1

    const-string p2, "volumeHandling"

    invoke-virtual {v0, p2, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method public final q(Landroidx/mediarouter/media/w$g;)V
    .registers 5

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v0

    iget-object v1, p0, Landroidx/mediarouter/media/v0$b;->j:Ljava/lang/Object;

    if-eq v0, p0, :cond_29

    check-cast v1, Landroid/media/MediaRouter;

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->m:Landroid/media/MediaRouter$RouteCategory;

    invoke-virtual {v1, v0}, Landroid/media/MediaRouter;->createUserRoute(Landroid/media/MediaRouter$RouteCategory;)Landroid/media/MediaRouter$UserRouteInfo;

    move-result-object v0

    new-instance v2, Landroidx/mediarouter/media/v0$b$c;

    invoke-direct {v2, p1, v0}, Landroidx/mediarouter/media/v0$b$c;-><init>(Landroidx/mediarouter/media/w$g;Landroid/media/MediaRouter$UserRouteInfo;)V

    invoke-virtual {v0, v2}, Landroid/media/MediaRouter$RouteInfo;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Landroidx/mediarouter/media/v0$b;->l:Landroidx/mediarouter/media/k0;

    invoke-virtual {v0, p1}, Landroid/media/MediaRouter$UserRouteInfo;->setVolumeCallback(Landroid/media/MediaRouter$VolumeCallback;)V

    invoke-virtual {p0, v2}, Landroidx/mediarouter/media/v0$b;->x(Landroidx/mediarouter/media/v0$b$c;)V

    iget-object p1, p0, Landroidx/mediarouter/media/v0$b;->r:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1, v0}, Landroid/media/MediaRouter;->addUserRoute(Landroid/media/MediaRouter$UserRouteInfo;)V

    return-void

    :cond_29
    const v0, 0x800003

    check-cast v1, Landroid/media/MediaRouter;

    invoke-virtual {v1, v0}, Landroid/media/MediaRouter;->getSelectedRoute(I)Landroid/media/MediaRouter$RouteInfo;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/v0$b;->k(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_53

    iget-object v1, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/v0$b$b;

    iget-object v0, v0, Landroidx/mediarouter/media/v0$b$b;->b:Ljava/lang/String;

    iget-object v1, p1, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    invoke-static {}, Landroidx/mediarouter/media/w;->b()V

    sget-object v0, Landroidx/mediarouter/media/w;->d:Landroidx/mediarouter/media/w$d;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, v1}, Landroidx/mediarouter/media/w$d;->h(Landroidx/mediarouter/media/w$g;I)V

    :cond_53
    return-void
.end method

.method public final r(Landroidx/mediarouter/media/w$g;)V
    .registers 4

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v0

    if-eq v0, p0, :cond_29

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$b;->m(Landroidx/mediarouter/media/w$g;)I

    move-result p1

    if-ltz p1, :cond_29

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->r:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/v0$b$c;

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$c;->b:Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Landroid/media/MediaRouter$RouteInfo;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaRouter$RouteInfo;->setTag(Ljava/lang/Object;)V

    check-cast p1, Landroid/media/MediaRouter$UserRouteInfo;

    invoke-virtual {p1, v1}, Landroid/media/MediaRouter$UserRouteInfo;->setVolumeCallback(Landroid/media/MediaRouter$VolumeCallback;)V

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->j:Ljava/lang/Object;

    check-cast v0, Landroid/media/MediaRouter;

    invoke-virtual {v0, p1}, Landroid/media/MediaRouter;->removeUserRoute(Landroid/media/MediaRouter$UserRouteInfo;)V

    :cond_29
    return-void
.end method

.method public final s(Landroidx/mediarouter/media/w$g;)V
    .registers 3

    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->f()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_36

    :cond_7
    invoke-virtual {p1}, Landroidx/mediarouter/media/w$g;->b()Landroidx/mediarouter/media/p;

    move-result-object v0

    if-eq v0, p0, :cond_21

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$b;->m(Landroidx/mediarouter/media/w$g;)I

    move-result p1

    if-ltz p1, :cond_36

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->r:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/v0$b$c;

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$c;->b:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$b;->u(Ljava/lang/Object;)V

    return-void

    :cond_21
    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->b:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$b;->l(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_36

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/mediarouter/media/v0$b$b;

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$b;->u(Ljava/lang/Object;)V

    :cond_36
    :goto_36
    return-void
.end method

.method public final t()V
    .registers 8

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v1, :cond_39

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/mediarouter/media/v0$b$b;

    iget-object v5, v5, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    if-eqz v5, :cond_31

    if-nez v2, :cond_1d

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    goto :goto_23

    :cond_1d
    invoke-interface {v2, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_29

    :goto_23
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "route descriptor already added"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_31
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "route must not be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_39
    new-instance v0, Landroidx/mediarouter/media/r;

    invoke-direct {v0, v2, v3}, Landroidx/mediarouter/media/r;-><init>(Ljava/util/List;Z)V

    invoke-virtual {p0, v0}, Landroidx/mediarouter/media/p;->h(Landroidx/mediarouter/media/r;)V

    return-void
.end method

.method public u(Ljava/lang/Object;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public v()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public final w()V
    .registers 7

    invoke-virtual {p0}, Landroidx/mediarouter/media/v0$b;->v()V

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->j:Ljava/lang/Object;

    check-cast v0, Landroid/media/MediaRouter;

    invoke-virtual {v0}, Landroid/media/MediaRouter;->getRouteCount()I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_12
    if-ge v4, v1, :cond_1e

    invoke-virtual {v0, v4}, Landroid/media/MediaRouter;->getRouteAt(I)Landroid/media/MediaRouter$RouteInfo;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_1e
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_23
    if-ge v1, v0, :cond_31

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v4}, Landroidx/mediarouter/media/v0$b;->j(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    goto :goto_23

    :cond_31
    if-eqz v3, :cond_36

    invoke-virtual {p0}, Landroidx/mediarouter/media/v0$b;->t()V

    :cond_36
    return-void
.end method

.method public x(Landroidx/mediarouter/media/v0$b$c;)V
    .registers 5

    iget-object v0, p1, Landroidx/mediarouter/media/v0$b$c;->b:Ljava/lang/Object;

    iget-object v1, p1, Landroidx/mediarouter/media/v0$b$c;->a:Landroidx/mediarouter/media/w$g;

    iget-object v2, v1, Landroidx/mediarouter/media/w$g;->d:Ljava/lang/String;

    check-cast v0, Landroid/media/MediaRouter$UserRouteInfo;

    invoke-virtual {v0, v2}, Landroid/media/MediaRouter$UserRouteInfo;->setName(Ljava/lang/CharSequence;)V

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$c;->b:Ljava/lang/Object;

    iget v0, v1, Landroidx/mediarouter/media/w$g;->k:I

    check-cast p1, Landroid/media/MediaRouter$UserRouteInfo;

    invoke-virtual {p1, v0}, Landroid/media/MediaRouter$UserRouteInfo;->setPlaybackType(I)V

    iget v0, v1, Landroidx/mediarouter/media/w$g;->l:I

    invoke-virtual {p1, v0}, Landroid/media/MediaRouter$UserRouteInfo;->setPlaybackStream(I)V

    iget v0, v1, Landroidx/mediarouter/media/w$g;->o:I

    invoke-virtual {p1, v0}, Landroid/media/MediaRouter$UserRouteInfo;->setVolume(I)V

    iget v0, v1, Landroidx/mediarouter/media/w$g;->p:I

    invoke-virtual {p1, v0}, Landroid/media/MediaRouter$UserRouteInfo;->setVolumeMax(I)V

    iget v0, v1, Landroidx/mediarouter/media/w$g;->n:I

    invoke-virtual {p1, v0}, Landroid/media/MediaRouter$UserRouteInfo;->setVolumeHandling(I)V

    return-void
.end method

###### Class androidx.mediarouter.media.v0.b.a (androidx.mediarouter.media.v0$b$a)
.class public final Landroidx/mediarouter/media/v0$b$a;
.super Landroidx/mediarouter/media/p$e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .registers 2

    invoke-direct {p0}, Landroidx/mediarouter/media/p$e;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/v0$b$a;->a:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final g(I)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b$a;->a:Ljava/lang/Object;

    check-cast v0, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {v0, p1}, Landroid/media/MediaRouter$RouteInfo;->requestSetVolume(I)V

    return-void
.end method

.method public final j(I)V
    .registers 3

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b$a;->a:Ljava/lang/Object;

    check-cast v0, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {v0, p1}, Landroid/media/MediaRouter$RouteInfo;->requestUpdateVolume(I)V

    return-void
.end method

###### Class androidx.mediarouter.media.v0.b.C0033b (androidx.mediarouter.media.v0$b$b)
.class public final Landroidx/mediarouter/media/v0$b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/String;

.field public c:Landroidx/mediarouter/media/n;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/mediarouter/media/v0$b$b;->b:Ljava/lang/String;

    return-void
.end method

###### Class androidx.mediarouter.media.v0.b.c (androidx.mediarouter.media.v0$b$c)
.class public final Landroidx/mediarouter/media/v0$b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Landroidx/mediarouter/media/w$g;

.field public final b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/mediarouter/media/w$g;Landroid/media/MediaRouter$UserRouteInfo;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/media/v0$b$c;->a:Landroidx/mediarouter/media/w$g;

    iput-object p2, p0, Landroidx/mediarouter/media/v0$b$c;->b:Ljava/lang/Object;

    return-void
.end method

###### Class androidx.mediarouter.media.v0.c (androidx.mediarouter.media.v0$c)
.class public Landroidx/mediarouter/media/v0$c;
.super Landroidx/mediarouter/media/v0$b;

# interfaces
.implements Landroidx/mediarouter/media/l0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# virtual methods
.method public final a(Landroid/media/MediaRouter$RouteInfo;)V
    .registers 9

    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$b;->k(Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_88

    iget-object v1, p0, Landroidx/mediarouter/media/v0$b;->q:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/mediarouter/media/v0$b$b;

    const/4 v1, 0x0

    :try_start_f
    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getPresentationDisplay()Landroid/view/Display;

    move-result-object p1
    :try_end_13
    .catch Ljava/lang/NoSuchMethodError; {:try_start_f .. :try_end_13} :catch_14

    goto :goto_1d

    :catch_14
    move-exception p1

    const-string v2, "MediaRouterJellybeanMr1"

    const-string v3, "Cannot get presentation display for the route."

    invoke-static {v2, v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object p1, v1

    :goto_1d
    const/4 v2, -0x1

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result p1

    goto :goto_26

    :cond_25
    const/4 p1, -0x1

    :goto_26
    iget-object v3, v0, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    iget-object v3, v3, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    const-string v4, "presentationDisplayId"

    invoke-virtual {v3, v4, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-eq p1, v2, :cond_88

    iget-object v2, v0, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    if-eqz v2, :cond_80

    new-instance v3, Landroid/os/Bundle;

    iget-object v5, v2, Landroidx/mediarouter/media/n;->a:Landroid/os/Bundle;

    invoke-direct {v3, v5}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v2}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_51

    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v2}, Landroidx/mediarouter/media/n;->b()Ljava/util/List;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    goto :goto_52

    :cond_51
    move-object v5, v1

    :goto_52
    invoke-virtual {v2}, Landroidx/mediarouter/media/n;->a()V

    iget-object v6, v2, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_64

    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v2, Landroidx/mediarouter/media/n;->c:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :cond_64
    invoke-virtual {v3, v4, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    if-eqz v1, :cond_6e

    const-string p1, "controlFilters"

    invoke-virtual {v3, p1, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_6e
    if-eqz v5, :cond_75

    const-string p1, "groupMemberIds"

    invoke-virtual {v3, p1, v5}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_75
    new-instance p1, Landroidx/mediarouter/media/n;

    invoke-direct {p1, v3}, Landroidx/mediarouter/media/n;-><init>(Landroid/os/Bundle;)V

    iput-object p1, v0, Landroidx/mediarouter/media/v0$b$b;->c:Landroidx/mediarouter/media/n;

    invoke-virtual {p0}, Landroidx/mediarouter/media/v0$b;->t()V

    return-void

    :cond_80
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "descriptor must not be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_88
    return-void
.end method

.method public p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V
    .registers 6

    iget-object v0, p2, Landroidx/mediarouter/media/n$a;->a:Landroid/os/Bundle;

    invoke-super {p0, p1, p2}, Landroidx/mediarouter/media/v0$b;->p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V

    iget-object p2, p1, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    move-object v1, p2

    check-cast v1, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {v1}, Landroid/media/MediaRouter$RouteInfo;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_16

    const/4 v1, 0x0

    const-string v2, "enabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_16
    invoke-virtual {p0, p1}, Landroidx/mediarouter/media/v0$c;->y(Landroidx/mediarouter/media/v0$b$b;)Z

    move-result p1

    if-eqz p1, :cond_22

    const/4 p1, 0x1

    const-string v1, "connectionState"

    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_22
    :try_start_22
    check-cast p2, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {p2}, Landroid/media/MediaRouter$RouteInfo;->getPresentationDisplay()Landroid/view/Display;

    move-result-object p1
    :try_end_28
    .catch Ljava/lang/NoSuchMethodError; {:try_start_22 .. :try_end_28} :catch_29

    goto :goto_32

    :catch_29
    move-exception p1

    const-string p2, "MediaRouterJellybeanMr1"

    const-string v1, "Cannot get presentation display for the route."

    invoke-static {p2, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    :goto_32
    if-eqz p1, :cond_3d

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result p1

    const-string p2, "presentationDisplayId"

    invoke-virtual {v0, p2, p1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_3d
    return-void
.end method

.method public y(Landroidx/mediarouter/media/v0$b$b;)Z
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

###### Class androidx.mediarouter.media.v0.d (androidx.mediarouter.media.v0$d)
.class public Landroidx/mediarouter/media/v0$d;
.super Landroidx/mediarouter/media/v0$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# virtual methods
.method public final n()Landroid/media/MediaRouter$RouteInfo;
    .registers 2

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->j:Ljava/lang/Object;

    check-cast v0, Landroid/media/MediaRouter;

    invoke-virtual {v0}, Landroid/media/MediaRouter;->getDefaultRoute()Landroid/media/MediaRouter$RouteInfo;

    move-result-object v0

    return-object v0
.end method

.method public p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroidx/mediarouter/media/v0$c;->p(Landroidx/mediarouter/media/v0$b$b;Landroidx/mediarouter/media/n$a;)V

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    check-cast p1, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->getDescription()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_18

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Landroidx/mediarouter/media/n$a;->a:Landroid/os/Bundle;

    const-string v0, "status"

    invoke-virtual {p2, v0, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_18
    return-void
.end method

.method public final u(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Landroidx/mediarouter/media/v0$b;->j:Ljava/lang/Object;

    check-cast v0, Landroid/media/MediaRouter;

    check-cast p1, Landroid/media/MediaRouter$RouteInfo;

    const v1, 0x800003

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaRouter;->selectRoute(ILandroid/media/MediaRouter$RouteInfo;)V

    return-void
.end method

.method public final v()V
    .registers 5

    iget-boolean v0, p0, Landroidx/mediarouter/media/v0$b;->p:Z

    iget-object v1, p0, Landroidx/mediarouter/media/v0$b;->k:Ljava/lang/Object;

    iget-object v2, p0, Landroidx/mediarouter/media/v0$b;->j:Ljava/lang/Object;

    if-eqz v0, :cond_11

    move-object v0, v2

    check-cast v0, Landroid/media/MediaRouter;

    move-object v3, v1

    check-cast v3, Landroid/media/MediaRouter$Callback;

    invoke-virtual {v0, v3}, Landroid/media/MediaRouter;->removeCallback(Landroid/media/MediaRouter$Callback;)V

    :cond_11
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/mediarouter/media/v0$b;->p:Z

    iget v0, p0, Landroidx/mediarouter/media/v0$b;->n:I

    iget-boolean v3, p0, Landroidx/mediarouter/media/v0$b;->o:Z

    or-int/lit8 v3, v3, 0x2

    check-cast v2, Landroid/media/MediaRouter;

    check-cast v1, Landroid/media/MediaRouter$Callback;

    invoke-virtual {v2, v0, v1, v3}, Landroid/media/MediaRouter;->addCallback(ILandroid/media/MediaRouter$Callback;I)V

    return-void
.end method

.method public final x(Landroidx/mediarouter/media/v0$b$c;)V
    .registers 3

    invoke-super {p0, p1}, Landroidx/mediarouter/media/v0$b;->x(Landroidx/mediarouter/media/v0$b$c;)V

    iget-object v0, p1, Landroidx/mediarouter/media/v0$b$c;->b:Ljava/lang/Object;

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$c;->a:Landroidx/mediarouter/media/w$g;

    iget-object p1, p1, Landroidx/mediarouter/media/w$g;->e:Ljava/lang/String;

    check-cast v0, Landroid/media/MediaRouter$UserRouteInfo;

    invoke-virtual {v0, p1}, Landroid/media/MediaRouter$UserRouteInfo;->setDescription(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final y(Landroidx/mediarouter/media/v0$b$b;)Z
    .registers 2

    iget-object p1, p1, Landroidx/mediarouter/media/v0$b$b;->a:Ljava/lang/Object;

    check-cast p1, Landroid/media/MediaRouter$RouteInfo;

    invoke-virtual {p1}, Landroid/media/MediaRouter$RouteInfo;->isConnecting()Z

    move-result p1

    return p1
.end method
