###### Class vh.t (vh.t)
.class public final Lvh/t;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lkg/k;)V
    .registers 5

    iget-object v0, p0, Lkg/k;->a:Landroid/app/Activity;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_9

    goto :goto_18

    :cond_9
    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aget-object v2, v1, v2

    invoke-static {v0, v2}, Lj0/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_2b

    :goto_18
    new-instance v0, Lsh/x;

    iget-object v1, p0, Lkg/k;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    sget-object v1, Lah/e2;->a:Lah/e2;

    new-instance v2, Lah/z4;

    const/4 v3, 0x5

    invoke-direct {v2, v3, v0, p0}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v2}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void

    :cond_2b
    sget-boolean p0, Lvh/m1;->a:Z

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const/4 p0, 0x0

    const v2, 0x7f130196

    invoke-static {v2, v0, p0}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    const/16 p0, 0x3e9

    invoke-static {v0, v1, p0}, Lh0/a;->f(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public static b(Lkg/k;)V
    .registers 22

    move-object/from16 v0, p0

    sget-object v1, Lkg/g3;->e1:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1300c6

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lkg/c1;

    invoke-direct {v5, v0, v2}, Lkg/c1;-><init>(Lkg/k;I)V

    const/4 v6, 0x4

    invoke-direct {v3, v4, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v4, v0, Lkg/k;->a:Landroid/app/Activity;

    const/4 v5, 0x2

    const-string v6, "app-scoped"

    const-string v7, "App Storage"

    if-eqz v1, :cond_46

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_31

    goto :goto_46

    :cond_31
    invoke-virtual {v1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_38

    goto :goto_46

    :cond_38
    invoke-static {v1}, Lvh/y;->c(Ljava/lang/String;)Lvh/y$b;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    if-eqz v8, :cond_6a

    if-eq v8, v2, :cond_4e

    if-ne v8, v5, :cond_48

    :cond_46
    :goto_46
    move-object v1, v7

    goto :goto_6a

    :cond_48
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_4e
    :try_start_4e
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-static {v4, v7}, Lc1/a;->a(Landroid/content/Context;Landroid/net/Uri;)Lc1/c;

    move-result-object v4

    invoke-virtual {v4}, Lc1/c;->b()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_60

    invoke-static {v7}, Lvh/y;->a(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_60} :catch_62

    :cond_60
    move-object v1, v4

    goto :goto_6a

    :catch_62
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-static {v1}, Lvh/y;->a(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    :cond_6a
    :goto_6a
    const/4 v4, 0x0

    invoke-static {v3, v1, v4, v5}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130030

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget-object v1, Lkg/g3;->e1:Lkg/g3;

    invoke-virtual {v1, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    new-instance v1, Lkg/s;

    invoke-direct {v1, v0, v5}, Lkg/s;-><init>(Lkg/k;I)V

    const v20, 0xfbfe

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v1, v4, :cond_d7

    const v4, 0x7f1302ea

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lah/r2;

    const/16 v6, 0x12

    invoke-direct {v5, v0, v6}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const v20, 0xfffe

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_d7
    const/16 v4, 0x1e

    if-lt v1, v4, :cond_dc

    goto :goto_105

    :cond_dc
    const v1, 0x7f13005e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v1, Lkg/u;

    invoke-direct {v1, v0, v2}, Lkg/u;-><init>(Lkg/k;I)V

    const v20, 0xfffe

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :goto_105
    iget-object v0, v0, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class vh.t.a (vh.t$a)
.class public final Lvh/t$a;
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
.field public final synthetic a:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/t$a;->a:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->e1:Lkg/g3;

    iget-object v2, p0, Lvh/t$a;->a:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    const/16 v0, 0x1f4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lah/e2;->a:Lah/e2;

    new-instance v2, Lah/s;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lah/s;-><init>(I)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v2}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class vh.t.b (vh.t$b)
.class public final Lvh/t$b;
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
.field public final synthetic a:Lkg/k;


# direct methods
.method public constructor <init>(Lkg/k;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/t$b;->a:Lkg/k;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lvh/t$b;->a:Lkg/k;

    iget-object v0, v0, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_9

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_9
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class vh.t.c (vh.t$c)
.class public final Lvh/t$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Lkg/k;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ljava/util/ArrayList;Lkg/k;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/t$c;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lvh/t$c;->b:Ljava/util/ArrayList;

    iput-object p3, p0, Lvh/t$c;->c:Lkg/k;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 25

    move-object/from16 v1, p0

    iget-object v0, v1, Lvh/t$c;->b:Ljava/util/ArrayList;

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, v1, Lvh/t$c;->a:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_1c

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    if-eqz v3, :cond_1b

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_1b

    goto :goto_1c

    :catch_18
    move-exception v0

    goto/16 :goto_91

    :cond_1b
    return-void

    :cond_1c
    :goto_1c
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_20} :catch_18

    iget-object v4, v1, Lvh/t$c;->c:Lkg/k;

    if-eqz v3, :cond_39

    :try_start_24
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v4, Lkg/k;->a:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130197

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_39
    new-instance v5, Lsh/h;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v6, 0x7f1300c6

    invoke-virtual {v3, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v6, Lvh/t$b;

    invoke-direct {v6, v4}, Lvh/t$b;-><init>(Lkg/k;)V

    const/4 v7, 0x4

    invoke-direct {v5, v3, v6, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v6, 0x0

    :goto_56
    if-ge v6, v3, :cond_8b

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v23, v6, 0x1

    check-cast v7, Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lvh/t$a;

    invoke-direct {v9, v7}, Lvh/t$a;-><init>(Ljava/io/File;)V

    const v22, 0xfffc

    move-object v7, v8

    const/4 v8, 0x0

    move-object/from16 v21, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v6, v23

    goto :goto_56

    :cond_8b
    iget-object v0, v4, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v5, v0}, Lsh/h;->g(Landroid/app/Activity;)V
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_90} :catch_18

    return-void

    :goto_91
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class vh.t.d (vh.t$d)
.class public final Lvh/t$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lkg/k;


# direct methods
.method public constructor <init>(Lkg/k;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/t$d;->a:Lkg/k;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lvh/t$d;->a:Lkg/k;

    invoke-static {v0}, Lvh/t;->b(Lkg/k;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
