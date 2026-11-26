###### Class wh.i (wh.i)
.class public final Lwh/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lwh/e;

.field public final synthetic b:Lwh/t0$a;


# direct methods
.method public constructor <init>(Lwh/e;Lwh/t0$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/i;->a:Lwh/e;

    iput-object p2, p0, Lwh/i;->b:Lwh/t0$a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    new-instance v0, Lsh/x;

    iget-object v1, p0, Lwh/i;->a:Lwh/e;

    iget-object v2, v1, Lwh/e;->a:Landroid/app/Activity;

    invoke-direct {v0, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    sget-object v2, Lwh/a;->a:Lwh/t0;

    iget-object v2, p0, Lwh/i;->b:Lwh/t0$a;

    iget-object v2, v2, Lwh/t0$a;->a:Ljava/lang/String;

    new-instance v3, Lwh/h;

    invoke-direct {v3, v0, v1}, Lwh/h;-><init>(Lsh/x;Lwh/e;)V

    sget-object v0, Lxa/j;->a:[Ljava/lang/String;

    const-wide v4, 0x21000000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x21900000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lah/m4;

    const/4 v1, 0x6

    invoke-direct {v0, v1, v2, v3}, Lah/m4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
