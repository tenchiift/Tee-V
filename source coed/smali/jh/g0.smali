###### Class jh.g0 (jh.g0)
.class public final Ljh/g0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lbg/b;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lbg/b;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Ljh/g0;->a:Lcc/n;

    return-void
.end method
