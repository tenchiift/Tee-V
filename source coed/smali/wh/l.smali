###### Class wh.l (wh.l)
.class public final Lwh/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lwh/t0$a;

.field public final synthetic b:Lwh/e;


# direct methods
.method public constructor <init>(Lwh/e;Lwh/t0$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lwh/l;->a:Lwh/t0$a;

    iput-object p1, p0, Lwh/l;->b:Lwh/e;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    sget-object v0, Lwh/a;->a:Lwh/t0;

    iget-object v0, p0, Lwh/l;->a:Lwh/t0$a;

    iget-object v0, v0, Lwh/t0$a;->a:Ljava/lang/String;

    new-instance v1, Lwh/k;

    iget-object v2, p0, Lwh/l;->b:Lwh/e;

    invoke-direct {v1, v2}, Lwh/k;-><init>(Lwh/e;)V

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    const-wide v3, 0x21c00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x22500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lah/w4;

    const/16 v3, 0x8

    invoke-direct {v2, v3, v0, v1}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
