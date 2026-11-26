###### Class dh.b (dh.b)
.class public final synthetic Ldh/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:Ldh/j;

.field public final synthetic c:Z


# direct methods
.method public synthetic constructor <init>(JLdh/j;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Ldh/b;->a:J

    iput-object p3, p0, Ldh/b;->b:Ldh/j;

    iput-boolean p4, p0, Ldh/b;->c:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x23

    int-to-long v0, v0

    iget-wide v2, p0, Ldh/b;->a:J

    add-long/2addr v2, v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v0, v4

    cmp-long v4, v2, v0

    if-gez v4, :cond_14

    goto :goto_27

    :cond_14
    const/16 v0, 0x6d6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Ldh/c;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ldh/c;-><init>(I)V

    invoke-static {v0, v1, v2}, Lag/g0;->c(JLpc/a;)V

    :goto_27
    iget-object v0, p0, Ldh/b;->b:Ldh/j;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ldh/j;->d:Z

    invoke-virtual {v0}, Ldh/j;->g()V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->d:Lah/p2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1}, Lah/p2;->m(Z)V

    iget-boolean v2, p0, Ldh/b;->c:Z

    if-eqz v2, :cond_51

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v1

    new-instance v3, Lah/v2;

    const/4 v4, 0x2

    invoke-direct {v3, v0, v4}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2, v3}, Lag/g0;->c(JLpc/a;)V

    :cond_51
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
