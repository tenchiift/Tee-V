###### Class jg.d (jg.d)
.class public final Ljg/d;
.super Ljava/lang/Object;


# static fields
.field public static a:Z

.field public static final b:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lag/e0;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lag/e0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Ljg/d;->b:Lcc/n;

    return-void
.end method

.method public static a()Ljava/lang/String;
    .registers 3

    const-wide v0, 0x12c500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x12ca00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static b(Ljava/lang/String;)Z
    .registers 4

    const-wide v0, 0x12e000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Ljg/d;->b:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_20

    sget-boolean p0, Ljg/d;->a:Z

    const/4 v0, 0x1

    xor-int/2addr p0, v0

    sput-boolean p0, Ljg/d;->a:Z

    return v0

    :cond_20
    sget-boolean p0, Ljg/d;->a:Z

    return p0
.end method
