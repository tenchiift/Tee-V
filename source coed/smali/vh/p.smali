###### Class vh.p (vh.p)
.class public final Lvh/p;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;

.field public static final b:Lcc/n;

.field public static final c:Lcc/n;

.field public static final d:Lcc/n;

.field public static final e:Lcc/n;

.field public static final f:Lcc/n;

.field public static final g:Lcc/n;

.field public static final h:Lcc/n;

.field public static final i:Lcc/n;

.field public static final j:Lcc/n;

.field public static final k:Lcc/n;

.field public static final l:Lcc/n;

.field public static final m:Lcc/n;

.field public static final n:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/z;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Lah/z;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->a:Lcc/n;

    new-instance v0, Lah/l;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Lah/l;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->b:Lcc/n;

    new-instance v0, Lah/m0;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, Lah/m0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->c:Lcc/n;

    new-instance v0, Lah/q0;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, Lah/q0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->d:Lcc/n;

    new-instance v0, Lah/a3;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, Lah/a3;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->e:Lcc/n;

    new-instance v0, Lah/s;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Lah/s;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->f:Lcc/n;

    new-instance v0, Lah/q2;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Lah/q2;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->g:Lcc/n;

    new-instance v0, Lah/x1;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lah/x1;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->h:Lcc/n;

    new-instance v0, Lah/s3;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lah/s3;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->i:Lcc/n;

    new-instance v0, Lah/e;

    const/16 v1, 0x13

    invoke-direct {v0, v1}, Lah/e;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->j:Lcc/n;

    new-instance v0, Lbg/c;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Lbg/c;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->k:Lcc/n;

    new-instance v0, Ldh/c;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Ldh/c;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->l:Lcc/n;

    new-instance v0, Lgh/j;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lgh/j;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->m:Lcc/n;

    new-instance v0, Lag/d;

    const/16 v1, 0x15

    invoke-direct {v0, v1}, Lag/d;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/p;->n:Lcc/n;

    return-void
.end method

.method public static a()V
    .registers 3

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-static {v0}, Lah/e2;->i(Lah/e2;)V

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lvh/o;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lvh/o;-><init>(I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static b()Lstudio/scillarium/ottnavigator/b;
    .registers 1

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/b;

    return-object v0
.end method

.method public static c()Ljava/lang/String;
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x0

    if-lt v0, v1, :cond_73

    sget-object v0, Lvh/p;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/net/ConnectivityManager;->getLinkProperties(Landroid/net/Network;)Landroid/net/LinkProperties;

    move-result-object v0

    if-nez v0, :cond_20

    goto :goto_73

    :cond_20
    invoke-virtual {v0}, Landroid/net/LinkProperties;->getLinkAddresses()Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v0, v2

    :goto_2f
    if-nez v0, :cond_32

    goto :goto_73

    :cond_32
    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3d
    :goto_3d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/LinkAddress;

    invoke-virtual {v3}, Landroid/net/LinkAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3d

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3d

    :cond_57
    new-instance v0, Lvh/p$c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v1, v0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_6e

    const/16 v1, 0x2f

    invoke-static {v0, v1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    :cond_6e
    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_73
    :goto_73
    return-object v2
.end method

.method public static d()Landroid/content/pm/PackageManager;
    .registers 1

    sget-object v0, Lvh/p;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/PackageManager;

    return-object v0
.end method

.method public static e()Z
    .registers 1

    sget-object v0, Lvh/p;->l:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static f()Z
    .registers 1

    sget-object v0, Lvh/p;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static g()Z
    .registers 1

    sget-object v0, Lvh/p;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static h()Z
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_32

    sget-object v0, Lvh/p;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_20

    return v1

    :cond_20
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-nez v2, :cond_29

    goto :goto_31

    :cond_29
    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v0

    if-nez v0, :cond_32

    :goto_31
    return v1

    :cond_32
    const/4 v0, 0x1

    return v0
.end method

.method public static i()Z
    .registers 1

    sget-object v0, Lvh/p;->i:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static j()Z
    .registers 1

    sget-object v0, Lvh/p;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static k()Z
    .registers 1

    sget-object v0, Lvh/p;->h:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

###### Class vh.p.a (vh.p$a)
.class public final Lvh/p$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V
    .registers 8

    and-int/lit8 v0, p4, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v0, v1

    goto :goto_9

    :cond_7
    const-string v0, "android.intent.category.HOME"

    :goto_9
    and-int/lit8 p4, p4, 0x20

    if-eqz p4, :cond_e

    goto :goto_10

    :cond_e
    const-string v1, "com.amazon.tv.launcher/.deeplink.activity.RecentDeepLinkActivityDI"

    :goto_10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/p$a;->a:Ljava/lang/String;

    iput-object p3, p0, Lvh/p$a;->b:Ljava/lang/String;

    iput p2, p0, Lvh/p$a;->c:I

    iput-object p5, p0, Lvh/p$a;->d:Ljava/lang/String;

    iput-object v0, p0, Lvh/p$a;->e:Ljava/lang/String;

    iput-object v1, p0, Lvh/p$a;->f:Ljava/lang/String;

    return-void
.end method

###### Class vh.p.b (vh.p$b)
.class public final Lvh/p$b;
.super Ljava/lang/NullPointerException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final fillInStackTrace()Ljava/lang/Throwable;
    .registers 1

    return-object p0
.end method

###### Class vh.p.c (vh.p$c)
.class public final Lvh/p$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    const-string v0, ":"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-static {p2, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_15

    const/4 p1, 0x1

    return p1

    :cond_15
    invoke-static {p1, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-nez v2, :cond_23

    invoke-static {p2, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 p1, -0x1

    return p1

    :cond_23
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
