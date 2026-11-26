###### Class wh.d0 (wh.d0)
.class public final Lwh/d0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lwh/t0$d;

.field public final synthetic b:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;Lwh/t0$d;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lwh/d0;->a:Lwh/t0$d;

    iput-object p1, p0, Lwh/d0;->b:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lwh/d0;->b:Lwh/e;

    iget-object v1, p0, Lwh/d0;->a:Lwh/t0$d;

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    const-wide v3, 0x64900000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    if-eqz p1, :cond_20

    iget-object v4, v1, Lwh/t0$d;->b:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    goto :goto_21

    :cond_20
    move-object p1, v3

    :goto_21
    if-eqz p1, :cond_55

    iget-object v1, v1, Lwh/t0$d;->a:Ljava/lang/String;

    new-instance v3, Lwh/c0;

    invoke-direct {v3, v0}, Lwh/c0;-><init>(Lwh/e;)V

    sget-object v0, Lwh/a;->a:Lwh/t0;

    new-instance v0, Lah/m2;

    const/16 v4, 0x18

    invoke-direct {v0, v3, v4}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const-wide v3, 0x1ca00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x1d300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x1db00000000L    # 1.0079480007085E-311

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljh/u;

    const/4 v3, 0x4

    invoke-direct {v2, v1, p1, v0, v3}, Ljh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lwh/a;->c(Lpc/a;)V

    goto :goto_58

    :cond_55
    invoke-virtual {v0}, Lwh/e;->b()V

    :goto_58
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
