###### Class studio.scillarium.ottnavigator.ui.BaseTopLevelActivity (studio.scillarium.ottnavigator.ui.BaseTopLevelActivity)
.class public abstract Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;
.super Landroidx/fragment/app/FragmentActivity;


# static fields
.field public static final synthetic l:I


# instance fields
.field public final g:Ljava/util/concurrent/ConcurrentSkipListSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentSkipListSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcc/j<",
            "Ljava/lang/String;",
            "Lpc/l<",
            "Llh/a;",
            "Lcc/r;",
            ">;>;>;"
        }
    .end annotation
.end field

.field public final i:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lpc/l<",
            "Landroid/content/Intent;",
            "Lcc/r;",
            ">;>;"
        }
    .end annotation
.end field

.field public final j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcc/j<",
            "Ljava/lang/Integer;",
            "Lpc/q<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Landroid/content/Intent;",
            "Lcc/r;",
            ">;>;>;"
        }
    .end annotation
.end field

.field public final k:Lcc/n;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    new-instance v0, Ljava/util/concurrent/ConcurrentSkipListSet;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentSkipListSet;-><init>()V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->g:Ljava/util/concurrent/ConcurrentSkipListSet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->i:Landroid/util/SparseArray;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->j:Ljava/util/ArrayList;

    new-instance v0, Ldh/g;

    const/4 v1, 0x5

    invoke-direct {v0, p0, v1}, Ldh/g;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->k:Lcc/n;

    return-void
.end method

.method public static j(Landroid/view/Window;)V
    .registers 3

    if-nez p0, :cond_3

    return-void

    :cond_3
    sget-object v0, Lkg/g3;->Q1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_18

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_18

    :cond_15
    const/16 v0, 0x504

    goto :goto_1a

    :cond_18
    :goto_18
    const/16 v0, 0x706

    :goto_1a
    or-int/lit16 v0, v0, 0x1800

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method


# virtual methods
.method public attachBaseContext(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lvh/z;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lvh/z;->a(Landroid/content/Context;Ljava/lang/String;Z)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public final i()V
    .registers 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_31

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lkg/g3;->Y3:Lkg/g3;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->t(Z)J

    move-result-wide v3

    long-to-int v1, v3

    const/4 v3, -0x1

    if-eq v1, v3, :cond_2b

    const v3, 0x7f140159

    if-eqz v1, :cond_2e

    if-eq v1, v2, :cond_27

    const/4 v4, 0x2

    if-eq v1, v4, :cond_23

    goto :goto_2e

    :cond_23
    const v3, 0x7f140157

    goto :goto_2e

    :cond_27
    const v3, 0x7f140156

    goto :goto_2e

    :cond_2b
    const v3, 0x7f140158

    :cond_2e
    :goto_2e
    invoke-virtual {v0, v3, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_31
    return-void
.end method

.method public abstract k()Ljava/lang/String;
.end method

.method public l()Z
    .registers 2

    instance-of v0, p0, Lstudio/scillarium/ottnavigator/PlayerActivity;

    return v0
.end method

.method public m()V
    .registers 1

    return-void
.end method

.method public final n(Ljava/lang/String;Lpc/l;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lpc/l<",
            "-",
            "Llh/a;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->a:Ljava/lang/Object;

    invoke-static {v3, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    check-cast v2, Lcc/j;

    if-eqz v2, :cond_24

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_24
    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->a:Ljava/lang/Object;

    invoke-static {v3, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_1d

    :cond_1c
    const/4 v2, 0x0

    :goto_1d
    check-cast v2, Lcc/j;

    if-eqz v2, :cond_24

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    :cond_24
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .registers 15

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->i:Landroid/util/SparseArray;

    :try_start_2
    sget-boolean v1, Lkg/a;->a:Z

    const/4 v2, -0x1

    if-eqz v1, :cond_ce

    if-ne p2, v2, :cond_ce

    const/16 v1, 0x3f4

    const/4 v3, 0x0

    if-eq p1, v1, :cond_7c

    const/16 v1, 0x3f5

    if-eq p1, v1, :cond_14

    goto/16 :goto_ce

    :cond_14
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    if-eqz p3, :cond_23

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v4

    goto :goto_24

    :catch_1f
    move-exception v0

    move-object p2, v0

    goto/16 :goto_106

    :cond_23
    move-object v4, v3

    :goto_24
    invoke-virtual {v1, v4}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_28} :catch_1f

    if-eqz v1, :cond_ce

    :try_start_2a
    new-instance v4, Ljava/lang/String;

    invoke-static {v1}, Landroidx/lifecycle/s;->n(Ljava/io/InputStream;)[B

    move-result-object v5

    sget-object v6, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v5, Lmg/r;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    new-instance v6, Lmg/o;

    const/16 v7, 0x78

    invoke-direct {v6, v7}, Lmg/o;-><init>(I)V

    invoke-virtual {v5, v4, v6, v3}, Lmg/r;->b(Ljava/lang/String;Lmg/o;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_5d

    sget-boolean v4, Lvh/m1;->a:Z

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1301df

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto :goto_6f

    :catchall_5a
    move-exception v0

    move-object p2, v0

    goto :goto_75

    :cond_5d
    sget-boolean v4, Lvh/m1;->a:Z

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130195

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_6f
    sget-object v3, Lcc/r;->a:Lcc/r;
    :try_end_71
    .catchall {:try_start_2a .. :try_end_71} :catchall_5a

    :try_start_71
    invoke-interface {v1}, Ljava/io/Closeable;->close()V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_74} :catch_1f

    goto :goto_ce

    :goto_75
    :try_start_75
    throw p2
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_76

    :catchall_76
    move-exception v0

    move-object p3, v0

    :try_start_78
    invoke-static {v1, p2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p3

    :cond_7c
    new-instance v1, Lmg/r;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v4, Lmg/n;

    const/4 v9, 0x0

    const/16 v10, 0x30

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x1

    invoke-direct/range {v4 .. v10}, Lmg/n;-><init>(ZZZZZI)V

    invoke-virtual {v1, v4}, Lmg/r;->c(Lmg/n;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_a6

    sget-boolean p2, Lvh/m1;->a:Z

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const p3, 0x7f1303a8

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_a6
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    if-eqz p3, :cond_b0

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    :cond_b0
    invoke-virtual {v4, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v3
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_b4} :catch_1f

    if-eqz v3, :cond_ce

    :try_start_b6
    sget-object v4, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/io/OutputStream;->write([B)V

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_c1
    .catchall {:try_start_b6 .. :try_end_c1} :catchall_c5

    :try_start_c1
    invoke-interface {v3}, Ljava/io/Closeable;->close()V
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_c1 .. :try_end_c4} :catch_1f

    goto :goto_ce

    :catchall_c5
    move-exception v0

    move-object p2, v0

    :try_start_c7
    throw p2
    :try_end_c8
    .catchall {:try_start_c7 .. :try_end_c8} :catchall_c8

    :catchall_c8
    move-exception v0

    move-object p3, v0

    :try_start_ca
    invoke-static {v3, p2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p3

    :cond_ce
    :goto_ce
    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpc/l;

    if-eqz v1, :cond_e1

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    if-ne p2, v2, :cond_e0

    if-eqz p3, :cond_e0

    invoke-interface {v1, p3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e0
    return-void

    :cond_e1
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_e8
    if-ge v2, v1, :cond_102

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcc/j;

    iget-object v3, v3, Lcc/j;->b:Ljava/lang/Object;

    check-cast v3, Lpc/q;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v4, v5, p3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_101
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_101} :catch_1f

    goto :goto_e8

    :cond_102
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void

    :goto_106
    sget-object p3, Lag/g0;->c:Lcc/n;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "rc="

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .registers 3

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v0, Lkg/g3;->V0:Lkg/g3;

    invoke-virtual {v0}, Lkg/g3;->q()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    invoke-static {p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$a;->a(Landroid/content/res/Resources$Theme;)V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->i()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->j(Landroid/view/Window;)V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->l()Z

    move-result p1

    if-eqz p1, :cond_33

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    :cond_33
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_3c

    invoke-static {p0}, Lnh/e;->a(Landroid/app/Activity;)V

    :cond_3c
    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .registers 3

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public onPause()V
    .registers 5

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Lpc/l;

    new-instance v2, Llh/a;

    const/4 v3, 0x2

    invoke-direct {v2, v3}, Llh/a;-><init>(I)V

    invoke-interface {v1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    :cond_25
    const-string v0, "pause_act"

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->k:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b;

    sget-object v1, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onResume()V
    .registers 6

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Lpc/l;

    new-instance v3, Llh/a;

    invoke-direct {v3, v2}, Llh/a;-><init>(I)V

    invoke-interface {v1, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    :cond_25
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lvh/m1;->b(Landroid/view/Window;)V

    const-string v0, "resume_act"

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_49

    invoke-virtual {v0}, Landroid/view/View;->isInTouchMode()Z

    move-result v0

    if-ne v0, v2, :cond_49

    sput-boolean v2, Lvh/m1;->e:Z

    :cond_49
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_67

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lah/d1$a;

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/w0;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, p0}, Lah/w0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    goto :goto_4f

    :cond_67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_70

    invoke-static {p0}, Lnh/e;->a(Landroid/app/Activity;)V

    :cond_70
    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->k:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b;

    invoke-static {v0}, Lah/d1;->a(Lah/d1$a;)V

    return-void
.end method

.method public onStop()V
    .registers 5

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onStop()V

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Lpc/l;

    new-instance v2, Llh/a;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Llh/a;-><init>(I)V

    invoke-interface {v1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b

    :cond_25
    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_38

    const/4 p1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    long-to-double v2, v2

    mul-double v0, v0, v2

    double-to-long v0, v0

    new-instance p1, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$c;

    invoke-direct {p1, p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$c;-><init>(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2d

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2d
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_38
    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.BaseTopLevelActivity.a (studio.scillarium.ottnavigator.ui.BaseTopLevelActivity$a)
.class public final Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/content/res/Resources$Theme;)V
    .registers 8

    sget-object v0, Lkg/g3;->N1:Lkg/g3;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_98

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v3

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    sparse-switch v3, :sswitch_data_11e

    goto/16 :goto_98

    :sswitch_19
    const-wide v5, 0x8fdd00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2a

    goto/16 :goto_98

    :cond_2a
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v2}, Lkg/g3$a;->i(IZ)Lkg/d3;

    move-result-object v0

    iget v0, v0, Lkg/d3;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_c8

    :sswitch_39
    const-wide v5, 0x8fe700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49

    goto :goto_98

    :cond_49
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, -0x1

    invoke-static {v0, v2}, Lkg/g3$a;->i(IZ)Lkg/d3;

    move-result-object v0

    iget v0, v0, Lkg/d3;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto/16 :goto_c8

    :sswitch_59
    const-wide v5, 0x8fe200000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_69

    goto :goto_98

    :cond_69
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {v0, v2}, Lkg/g3$a;->i(IZ)Lkg/d3;

    move-result-object v0

    iget v0, v0, Lkg/d3;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_c8

    :sswitch_78
    const-wide v5, 0x8fd900000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_88

    goto :goto_98

    :cond_88
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v0, -0x80000000

    invoke-static {v0, v2}, Lkg/g3$a;->i(IZ)Lkg/d3;

    move-result-object v0

    iget v0, v0, Lkg/d3;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_c8

    :cond_98
    :goto_98
    sget-object v1, Lkg/d3;->e:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_bb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lkg/d3;

    iget-object v5, v5, Lkg/d3;->a:Ljava/lang/String;

    invoke-static {v5, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a4

    goto :goto_bc

    :cond_bb
    move-object v3, v4

    :goto_bc
    check-cast v3, Lkg/d3;

    if-eqz v3, :cond_c7

    iget v0, v3, Lkg/d3;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_c8

    :cond_c7
    move-object v0, v4

    :goto_c8
    if-eqz v0, :cond_cf

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_df

    :cond_cf
    sget-object v0, Lkg/d3;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_df
    invoke-virtual {p0, v0, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    sget-object v0, Lkg/g3;->O1:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ff

    sget-object v1, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkg/d3$a$a;

    if-eqz v0, :cond_ff

    iget v0, v0, Lkg/d3$a$a;->b:I

    invoke-virtual {p0, v0, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_ff
    sget-object v0, Lkg/g3;->P1:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11c

    sget-object v1, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkg/d3$a$a;

    if-eqz v0, :cond_11c

    iget v0, v0, Lkg/d3$a$a;->c:I

    invoke-virtual {p0, v0, v2}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_11c
    return-void

    nop

    :sswitch_data_11e
    .sparse-switch
        0x1b9a8 -> :sswitch_78
        0x357bbf -> :sswitch_59
        0x357bcb -> :sswitch_39
        0x357bcc -> :sswitch_19
    .end sparse-switch
.end method

###### Class studio.scillarium.ottnavigator.ui.BaseTopLevelActivity.b (studio.scillarium.ottnavigator.ui.BaseTopLevelActivity$b)
.class public final Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b;
.super Ljava/lang/Object;

# interfaces
.implements Lah/d1$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b;->a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 7

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$a;

    iget-object v3, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b;->a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    invoke-direct {v2, v3}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$a;-><init>(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_29

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_29
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final b(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public final c()V
    .registers 1

    return-void
.end method

.method public final d()V
    .registers 1

    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f()V
    .registers 1

    return-void
.end method

.method public final g()V
    .registers 1

    return-void
.end method

.method public final h()V
    .registers 1

    return-void
.end method

.method public final i()V
    .registers 1

    return-void
.end method

.method public final j()V
    .registers 1

    return-void
.end method

.method public final k(Lng/h;)V
    .registers 2

    return-void
.end method

.method public final l(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    return-void
.end method

.method public final m()V
    .registers 1

    return-void
.end method

.method public final n(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 2

    return-void
.end method

.method public final o()V
    .registers 1

    return-void
.end method

.method public final p()V
    .registers 1

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.BaseTopLevelActivity.b.a (studio.scillarium.ottnavigator.ui.BaseTopLevelActivity$b$a)
.class public final Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$a;->a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    :try_start_0
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$a;->a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1301df

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v2, v2, v4

    double-to-long v2, v2

    move-wide v4, v2

    new-instance v3, Lag/a0;

    invoke-direct {v3, v4, v5}, Lag/a0;-><init>(J)V

    new-instance v6, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$b;

    invoke-direct {v6, v0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$b;-><init>(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V

    const/16 v7, 0x34

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v0 .. v7}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.BaseTopLevelActivity.b.C0354b (studio.scillarium.ottnavigator.ui.BaseTopLevelActivity$b$b)
.class public final Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$b;->a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$b$b;->a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->finishAndRemoveTask()V

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lstudio/scillarium/ottnavigator/b;->c(Landroid/content/Context;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.ui.BaseTopLevelActivity.c (studio.scillarium.ottnavigator.ui.BaseTopLevelActivity$c)
.class public final Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# direct methods
.method public constructor <init>(Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$c;->a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity$c;->a:Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;

    :try_start_2
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->j(Landroid/view/Window;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_f} :catch_10

    return-void

    :catch_10
    move-exception v0

    goto :goto_13

    :cond_12
    return-void

    :goto_13
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
