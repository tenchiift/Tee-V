###### Class ah.i4 (ah.i4)
.class public final synthetic Lah/i4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/i4;->a:I

    iput-object p1, p0, Lah/i4;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lah/i4;->a:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    packed-switch v0, :pswitch_data_16e

    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lwh/s0;

    new-instance v1, Lwh/r0;

    invoke-direct {v1, v0}, Lwh/r0;-><init>(Lwh/s0;)V

    return-object v1

    :pswitch_11
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lvh/r0;

    invoke-virtual {v0}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lsh/p3;

    const v3, 0x7f04027c

    const v4, 0x7f04027b

    filled-new-array {v3, v4}, [I

    move-result-object v3

    iget-object v0, v0, Lsh/p3;->a:Landroid/app/Activity;

    invoke-virtual {v0, v3}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :pswitch_49
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/app/w;

    const v1, 0x7f0a05a1

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v0

    return-object v0

    :pswitch_55
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    sget v1, Lstudio/scillarium/ottnavigator/ui/views/PlayerHud;->v:I

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->a1:Lkg/g3;

    invoke-static {v1, v2, v0}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_65
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lqh/a;

    iget-object v1, v0, Lqh/a;->b:Loh/h3;

    invoke-virtual {v1}, Lsh/d;->d()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lqh/a$h;

    invoke-direct {v3, v0}, Lqh/a$h;-><init>(Lqh/a;)V

    const-wide/16 v4, 0x0

    cmp-long v0, v1, v4

    if-gtz v0, :cond_8f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_9a

    :cond_8f
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_9a
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_9d
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Loh/k4;

    iget-object v0, v0, Loh/k4;->a:Loh/d4;

    iget-boolean v2, v0, Loh/d4;->r0:Z

    xor-int/2addr v2, v1

    iput-boolean v2, v0, Loh/d4;->r0:Z

    invoke-virtual {v0, v1}, Loh/d4;->X(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ae
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lah/b0;

    const-string v1, "upl"

    invoke-virtual {v0, v1}, Lah/b0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ba
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Loh/p1;

    invoke-virtual {v0}, Loh/p1;->V()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_c4
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lkg/i3;

    invoke-virtual {v0}, Lkg/i3;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ce
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lkg/k;

    iget-object v0, v0, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_d9

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_d9
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_dc
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lkg/g1;

    invoke-virtual {v0}, Lkg/g1;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_e6
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Ljg/y;

    invoke-virtual {v0}, Ljg/y;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_f0
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/b;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->f()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->j()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, La4/b;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->g()[I

    move-result-object v4

    array-length v4, v4

    const/4 v5, 0x2

    if-ge v4, v5, :cond_126

    goto :goto_12c

    :cond_126
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->g()[I

    move-result-object v0

    aget v2, v0, v1

    :goto_12c
    if-eq v2, v3, :cond_148

    const/high16 v0, 0x100000

    sget v1, Ljg/a;->b:I

    or-int/2addr v0, v1

    sget v1, Ljg/a;->b:I

    if-eq v0, v1, :cond_143

    sput v0, Ljg/a;->b:I

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lbg/d;

    invoke-direct {v0, v5}, Lbg/d;-><init>(I)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    :cond_143
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-static {v0}, Lah/e2;->i(Lah/e2;)V

    :cond_148
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_14b
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;

    sget-object v1, Lstudio/scillarium/ottnavigator/search/GlobalSearchProvider;->d:[Ljava/lang/String;

    invoke-virtual {v0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_15c

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_15d

    :cond_15c
    const/4 v0, 0x0

    :goto_15d
    const-string v1, ".search"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_164
    iget-object v0, p0, Lah/i4;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-static {v0}, Lah/a;->h(Ljava/util/Set;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_16e
    .packed-switch 0x0
        :pswitch_164
        :pswitch_14b
        :pswitch_f0
        :pswitch_e6
        :pswitch_dc
        :pswitch_ce
        :pswitch_c4
        :pswitch_ba
        :pswitch_ae
        :pswitch_9d
        :pswitch_65
        :pswitch_55
        :pswitch_49
        :pswitch_1b
        :pswitch_11
    .end packed-switch
.end method
