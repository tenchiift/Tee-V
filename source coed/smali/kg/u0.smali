###### Class kg.u0 (kg.u0)
.class public final synthetic Lkg/u0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 7

    iput p6, p0, Lkg/u0;->a:I

    iput-object p1, p0, Lkg/u0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/u0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/u0;->d:Ljava/lang/Object;

    iput-object p4, p0, Lkg/u0;->e:Ljava/lang/Object;

    iput-object p5, p0, Lkg/u0;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lkg/u0;->a:I

    packed-switch v0, :pswitch_data_94

    iget-object v0, p0, Lkg/u0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lkg/u0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lkg/u0;->d:Ljava/lang/Object;

    check-cast v2, Lwh/e;

    iget-object v3, p0, Lkg/u0;->e:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lkg/u0;->f:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lxa/j;->a:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_44

    invoke-virtual {v2, v3, v0, v1}, Lwh/e;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v2, Lwh/e;->a:Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1303e6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x8cd00000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_6f

    :cond_44
    sget-object v1, Lwh/a;->a:Lwh/t0;

    new-instance v1, Lhh/i;

    const/4 v6, 0x6

    invoke-direct {v1, v6, v2, v4}, Lhh/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const-wide v6, 0x1de00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x1e600000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v6, 0x1ee00000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Loh/y2;

    const/4 v4, 0x2

    invoke-direct {v2, v3, v0, v1, v4}, Loh/y2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_6f
    return-object v0

    :pswitch_70
    iget-object v0, p0, Lkg/u0;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lkg/k;

    iget-object v0, p0, Lkg/u0;->c:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lkg/z0;

    iget-object v0, p0, Lkg/u0;->d:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkg/z0;

    iget-object v0, p0, Lkg/u0;->e:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Ljava/util/Map;

    iget-object v0, p0, Lkg/u0;->f:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lsh/h;

    iget-object v7, v3, Lkg/z0;->i:Lcg/z;

    const/16 v8, 0xa0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lkg/v0;->j(Lkg/k;Lkg/z0;Lkg/z0;Ljava/util/Map;Lsh/h;Lkg/g3;Lcg/z;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_70
    .end packed-switch
.end method
