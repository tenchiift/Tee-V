###### Class defpackage.nl (nl)
.class public final Lnl;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lnl;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lnl;

    invoke-direct {v0}, Lnl;-><init>()V

    sput-object v0, Lnl;->a:Lnl;

    const-string v0, "chelper"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)Ljava/lang/String;
    .registers 2

    sget-object v0, Lnl;->a:Lnl;

    invoke-direct {v0, p0}, Lnl;->s(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final native a(Ljava/lang/String;Ljava/lang/String;)V
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native b(Ljava/lang/String;)Ljava/lang/String;
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native c()I
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native d(Ljava/lang/String;)Ljava/lang/String;
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native g(Ljava/lang/String;)Ljava/lang/String;
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native i()I
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native j(Ljava/lang/String;)Ljava/lang/String;
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native k()Z
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native s(I)Ljava/lang/String;
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native y()[B
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method

.method private final native z()V
    .annotation build Landroidx/annotation/Keep;
    .end annotation
.end method


# virtual methods
.method public final e()[B
    .registers 2

    invoke-direct {p0}, Lnl;->y()[B

    move-result-object v0

    return-object v0
.end method

.method public final f()Z
    .registers 2

    invoke-direct {p0}, Lnl;->k()Z

    move-result v0

    return v0
.end method

.method public final h(Lstudio/scillarium/ottnavigator/b;)V
    .registers 3

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getInstallerPackageName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lnl;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final l()V
    .registers 1

    invoke-direct {p0}, Lnl;->z()V

    return-void
.end method

.method public final m()I
    .registers 2

    invoke-direct {p0}, Lnl;->c()I

    move-result v0

    return v0
.end method

.method public final n()I
    .registers 3

    invoke-direct {p0}, Lnl;->i()I

    move-result v0

    const v1, 0xf0f0f0

    and-int/2addr v0, v1

    return v0
.end method

.method public final o(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lnl;->j(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final p(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lnl;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final q(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lnl;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final r(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lnl;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
