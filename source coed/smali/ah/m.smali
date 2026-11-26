###### Class ah.m (ah.m)
.class public final Lah/m;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;

.field public static final b:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lag/d;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lag/d;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/m;->a:Lcc/n;

    new-instance v0, Lah/l;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lah/l;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lah/m;->b:Lcc/n;

    return-void
.end method
