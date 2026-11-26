###### Class wh.z (wh.z)
.class public final Lwh/z;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lwh/t0$b;

.field public final synthetic b:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;Lwh/t0$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lwh/z;->a:Lwh/t0$b;

    iput-object p1, p0, Lwh/z;->b:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    sget-object v0, Lwh/a;->a:Lwh/t0;

    iget-object v0, p0, Lwh/z;->a:Lwh/t0$b;

    iget-object v0, v0, Lwh/t0$b;->a:Ljava/lang/String;

    new-instance v1, Lwh/y;

    iget-object v2, p0, Lwh/z;->b:Lwh/e;

    invoke-direct {v1, v2}, Lwh/y;-><init>(Lwh/e;)V

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    const-wide v3, 0x1f700000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x1fc00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Loh/r;

    const/4 v3, 0x5

    const/4 v4, 0x0

    invoke-direct {v2, v0, v4, v1, v3}, Loh/r;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
