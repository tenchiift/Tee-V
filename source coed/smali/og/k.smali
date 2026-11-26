###### Class og.k (og.k)
.class public final Log/k;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;

.field public static final b:Lcc/n;

.field public static final c:Lcc/n;

.field public static final d:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lgh/j;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lgh/j;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/k;->a:Lcc/n;

    new-instance v0, Lag/d;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lag/d;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/k;->b:Lcc/n;

    new-instance v0, Lah/l;

    const/16 v1, 0xc

    invoke-direct {v0, v1}, Lah/l;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/k;->c:Lcc/n;

    new-instance v0, Lah/m0;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lah/m0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/k;->d:Lcc/n;

    return-void
.end method
