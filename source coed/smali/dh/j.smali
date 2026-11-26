###### Class dh.j (dh.j)
.class public final Ldh/j;
.super Ljava/lang/Object;


# instance fields
.field public a:Z

.field public b:Z

.field public c:Lcc/n;

.field public d:Z

.field public e:Lcc/n;

.field public f:Z


# virtual methods
.method public final a()Z
    .registers 3

    iget-boolean v0, p0, Ldh/j;->d:Z

    if-nez v0, :cond_5

    goto :goto_42

    :cond_5
    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_a

    goto :goto_42

    :cond_a
    invoke-virtual {p0}, Ldh/j;->e()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_42

    :cond_11
    iget-object v0, p0, Ldh/j;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldh/e;

    const/4 v1, 0x1

    if-eqz v0, :cond_21

    iget-boolean v0, v0, Ldh/e;->c:Z

    if-ne v0, v1, :cond_21

    goto :goto_42

    :cond_21
    iget-object v0, p0, Ldh/j;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldh/j$a;

    invoke-virtual {v0}, Ldh/j$a;->b()Z

    move-result v0

    if-eqz v0, :cond_30

    goto :goto_42

    :cond_30
    sget-boolean v0, Lkg/v0$a;->j:Z

    if-nez v0, :cond_35

    goto :goto_42

    :cond_35
    sget-boolean v0, Lvf/a;->b:Z

    if-nez v0, :cond_3a

    goto :goto_42

    :cond_3a
    sget-object v0, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v0

    if-nez v0, :cond_44

    :goto_42
    const/4 v0, 0x0

    return v0

    :cond_44
    return v1
.end method

.method public final b()I
    .registers 4

    iget-object v0, p0, Ldh/j;->c:Lcc/n;

    iget-boolean v1, p0, Ldh/j;->d:Z

    if-nez v1, :cond_7

    goto :goto_b

    :cond_7
    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v1, :cond_d

    :goto_b
    const/4 v0, 0x4

    return v0

    :cond_d
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldh/e;

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    iget-boolean v1, v1, Ldh/e;->a:Z

    if-ne v1, v2, :cond_1b

    goto :goto_37

    :cond_1b
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldh/e;

    if-eqz v0, :cond_29

    iget-boolean v0, v0, Ldh/e;->b:Z

    if-ne v0, v2, :cond_29

    const/4 v0, 0x3

    return v0

    :cond_29
    iget-object v0, p0, Ldh/j;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldh/j$a;

    invoke-virtual {v0}, Ldh/j$a;->b()Z

    move-result v0

    if-eqz v0, :cond_39

    :goto_37
    const/4 v0, 0x2

    return v0

    :cond_39
    const/4 v0, -0x1

    return v0
.end method

.method public final c()Ljava/lang/String;
    .registers 6

    invoke-virtual {p0}, Ldh/j;->b()I

    move-result v0

    const/4 v1, 0x2

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    if-ne v0, v1, :cond_1f

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1304aa

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x16b100000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :cond_1f
    const/4 v1, 0x4

    if-ne v0, v1, :cond_38

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1304a9

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x16c000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :cond_38
    const/4 v1, 0x3

    if-ne v0, v1, :cond_51

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1304ab

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x16cf00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :cond_51
    const/4 v1, -0x1

    const v3, 0x7f1304ac

    if-ne v0, v1, :cond_6a

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x16de00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :cond_6a
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v3, 0x16ed00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0
.end method

.method public final d()Z
    .registers 2

    iget-boolean v0, p0, Ldh/j;->d:Z

    if-nez v0, :cond_5

    goto :goto_1f

    :cond_5
    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_a

    goto :goto_1f

    :cond_a
    invoke-virtual {p0}, Ldh/j;->e()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_1f

    :cond_11
    iget-object v0, p0, Ldh/j;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldh/j$a;

    invoke-virtual {v0}, Ldh/j$a;->b()Z

    move-result v0

    if-eqz v0, :cond_21

    :goto_1f
    const/4 v0, 0x1

    return v0

    :cond_21
    const/4 v0, 0x0

    return v0
.end method

.method public final e()Z
    .registers 4

    iget-object v0, p0, Ldh/j;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldh/e;

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    iget-boolean v1, v1, Ldh/e;->a:Z

    if-ne v1, v2, :cond_10

    goto :goto_1c

    :cond_10
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldh/e;

    if-eqz v0, :cond_1d

    iget-boolean v0, v0, Ldh/e;->b:Z

    if-ne v0, v2, :cond_1d

    :goto_1c
    return v2

    :cond_1d
    const/4 v0, 0x0

    return v0
.end method

.method public final f()V
    .registers 6

    iget-object v0, p0, Ldh/j;->e:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldh/j$a;

    invoke-virtual {v0}, Ldh/j$a;->c()V

    sget-object v0, Lvh/k;->a:Ljava/lang/Integer;

    const-string v0, "1"

    :try_start_f
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "cmp3"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_66

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v0
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_5c} :catch_66

    if-eqz v0, :cond_66

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/e2;->g()V

    :catch_66
    :cond_66
    return-void
.end method

.method public final declared-synchronized g()V
    .registers 4

    monitor-enter p0

    :try_start_1
    invoke-virtual {p0}, Ldh/j;->a()Z

    move-result v0

    iput-boolean v0, p0, Ldh/j;->a:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Ldh/j;->f:Z

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Ldh/i;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    monitor-exit p0

    return-void

    :catchall_17
    move-exception v0

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw v0
.end method

###### Class dh.j.a (dh.j$a)
.class public Ldh/j$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Ldh/j;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ldh/e;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public b()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public c()V
    .registers 1

    return-void
.end method

###### Class dh.j.b (dh.j$b)
.class public final Ldh/j$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldh/j$b;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ldh/j$b;->a:Landroid/app/Activity;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->m()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
