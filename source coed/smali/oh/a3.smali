###### Class oh.a3 (oh.a3)
.class public final synthetic Loh/a3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Log/a0$a;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Loh/h3;


# direct methods
.method public synthetic constructor <init>(Log/a0$a;Landroid/app/Activity;Loh/h3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/a3;->a:Log/a0$a;

    iput-object p2, p0, Loh/a3;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/a3;->c:Loh/h3;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x765d00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_72

    iget-object v0, p0, Loh/a3;->a:Log/a0$a;

    iget-object v1, v0, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_72

    sget-object v1, Lag/g0;->c:Lcc/n;

    iput-object p1, v0, Log/a0$a;->d:Ljava/lang/String;

    sget-object p1, Log/a0;->a:Log/a0;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Log/a0;->o(Log/a0$a;Landroid/content/SharedPreferences;)V

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance p1, Loh/h3$e;

    iget-object v3, p0, Loh/a3;->c:Loh/h3;

    invoke-direct {p1, v3}, Loh/h3$e;-><init>(Loh/h3;)V

    const-wide/16 v4, 0x0

    cmp-long v6, v1, v4

    if-gtz v6, :cond_50

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_5b

    :cond_50
    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/Handler;

    invoke-virtual {v4, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_5b
    iget-boolean p1, v0, Log/a0$a;->k:Z

    if-eqz p1, :cond_72

    new-instance p1, Lsh/a;

    new-instance v1, Lah/m2;

    const/16 v2, 0xa

    invoke-direct {v1, v3, v2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-direct {p1, v0, v3, v1, v2}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    iget-object v0, p0, Loh/a3;->b:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lsh/a;->m(Landroid/app/Activity;)V

    :cond_72
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
