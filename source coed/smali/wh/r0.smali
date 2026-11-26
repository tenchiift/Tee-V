###### Class wh.r0 (wh.r0)
.class public final Lwh/r0;
.super Ldh/j$a;


# instance fields
.field public final synthetic b:Lwh/s0;


# direct methods
.method public constructor <init>(Lwh/s0;)V
    .registers 2

    iput-object p1, p0, Lwh/r0;->b:Lwh/s0;

    invoke-direct {p0}, Ldh/j$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final b()Z
    .registers 2

    const/4 v0, 0x1

    invoke-static {v0}, Lwh/p0;->a(Z)Z

    move-result v0

    return v0
.end method

.method public final c()V
    .registers 9

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    new-instance v0, Luc/f;

    const/16 v2, 0x3c

    const/16 v3, 0x78

    const/4 v7, 0x1

    invoke-direct {v0, v2, v3, v7}, Luc/d;-><init>(III)V

    sget-object v2, Lsc/d;->a:Lsc/d$a;

    invoke-static {v2, v0}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    new-instance v0, Lvh/o;

    invoke-direct {v0, v7}, Lvh/o;-><init>(I)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lah/n;

    invoke-direct {v2, v7, v0, v1}, Lah/n;-><init>(ZLjava/lang/Runnable;Lah/p;)V

    invoke-virtual/range {v1 .. v6}, Lah/p;->b(Ljava/lang/Runnable;JJ)V

    sget-object v0, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lwh/p0$a;->b:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lbg/c;

    const/16 v3, 0x13

    invoke-direct {v2, v3}, Lbg/c;-><init>(I)V

    new-instance v3, Ldh/c;

    const/16 v4, 0x11

    invoke-direct {v3, v4}, Ldh/c;-><init>(I)V

    if-eqz v0, :cond_60

    if-nez v1, :cond_57

    goto :goto_60

    :cond_57
    new-instance v4, Lwh/m0;

    invoke-direct {v4, v0, v1, v2, v3}, Lwh/m0;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;Lpc/a;)V

    invoke-static {v0, v1, v4}, Lwh/a;->b(Ljava/lang/String;Ljava/lang/String;Lpc/l;)V

    goto :goto_63

    :cond_60
    :goto_60
    invoke-virtual {v3}, Ldh/c;->invoke()Ljava/lang/Object;

    :goto_63
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lwh/q0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Lah/d1;->a(Lah/d1$a;)V

    iget-object v0, p0, Lwh/r0;->b:Lwh/s0;

    iget-boolean v0, v0, Lwh/s0;->e:Z

    if-eqz v0, :cond_88

    sget-object v0, Ldh/d;->b:Lcc/n;

    iget-object v0, p0, Ldh/j$a;->a:Ldh/j;

    if-eqz v0, :cond_7a

    goto :goto_85

    :cond_7a
    const-wide v0, 0x17fd00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    :goto_85
    invoke-static {v7, v0}, Ldh/d$a;->a(ZLdh/j;)V

    :cond_88
    return-void
.end method
