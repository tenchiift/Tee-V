###### Class cd.n0 (cd.n0)
.class public final Lcd/n0;
.super Ldd/d;


# instance fields
.field public a:J

.field public b:Lzc/i;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ldd/d;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcd/n0;->a:J

    return-void
.end method


# virtual methods
.method public final a(Ldd/b;)Z
    .registers 7

    check-cast p1, Lcd/k0;

    iget-wide v0, p0, Lcd/n0;->a:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_c

    const/4 p1, 0x0

    return p1

    :cond_c
    iget-wide v0, p1, Lcd/k0;->h:J

    iget-wide v2, p1, Lcd/k0;->i:J

    cmp-long v4, v0, v2

    if-gez v4, :cond_16

    iput-wide v0, p1, Lcd/k0;->i:J

    :cond_16
    iput-wide v0, p0, Lcd/n0;->a:J

    const/4 p1, 0x1

    return p1
.end method

.method public final b(Ldd/b;)[Lgc/d;
    .registers 6

    check-cast p1, Lcd/k0;

    iget-wide v0, p0, Lcd/n0;->a:J

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcd/n0;->a:J

    const/4 v2, 0x0

    iput-object v2, p0, Lcd/n0;->b:Lzc/i;

    invoke-virtual {p1, v0, v1}, Lcd/k0;->s(J)[Lgc/d;

    move-result-object p1

    return-object p1
.end method
