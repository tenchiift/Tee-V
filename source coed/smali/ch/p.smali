###### Class ch.p (ch.p)
.class public final Lch/p;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/q2;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lah/q2;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lch/p;->a:Lcc/n;

    return-void
.end method
