###### Class og.l (og.l)
.class public final Log/l;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcc/n;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lah/q0;

    const/16 v1, 0xe

    invoke-direct {v0, v1}, Lah/q0;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Log/l;->a:Lcc/n;

    return-void
.end method

.method public static a(Log/l$i;I)Z
    .registers 11

    iget-object v0, p0, Log/l$i;->a:Landroid/app/Activity;

    const-wide v1, 0x225200000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, p0, Log/l$i;->c:Landroid/net/Uri;

    const/4 v2, 0x0

    if-nez v1, :cond_13

    goto/16 :goto_b3

    :cond_13
    iget-boolean v1, p0, Log/l$i;->b:Z

    sget-object v4, Log/l;->a:Lcc/n;

    if-eqz v1, :cond_56

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_23
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_47

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Log/l$h;

    iget-object v1, v0, Log/l$h;->a:Ljava/lang/String;

    const-wide v4, 0x225800000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    iget-object p1, v0, Log/l$h;->c:Log/l$c;

    invoke-virtual {p1, v0, p0}, Log/l$c;->d(Log/l$h;Log/l$i;)Z

    move-result p0

    return p0

    :cond_47
    new-instance p0, Ljava/util/NoSuchElementException;

    const-wide v0, 0x226000000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_56
    sget-object v1, Lkg/g3;->I0:Lkg/g3;

    const/4 v5, 0x1

    invoke-virtual {v1, v5}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0x229700000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b4

    sget-boolean p1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz p1, :cond_71

    goto :goto_b3

    :cond_71
    const-wide v4, 0x229c00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    if-eqz p1, :cond_b3

    iget-object v1, p0, Log/l$i;->d:Ljava/lang/String;

    if-nez v1, :cond_8f

    const-wide v4, 0x22a600000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_8f
    iget-object p0, p0, Log/l$i;->c:Landroid/net/Uri;

    invoke-static {v1, p0}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    sget-boolean p0, Lvh/m1;->a:Z

    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p0

    const p1, 0x7f13016e

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-wide v4, 0x22ae00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 p1, 0x0

    invoke-static {v0, p0, p1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :cond_b3
    :goto_b3
    return v2

    :cond_b4
    if-eqz v1, :cond_153

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_153

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Log/l$h;

    iget-object v7, v6, Log/l$h;->a:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c0

    iget-object v7, v6, Log/l$h;->c:Log/l$c;

    invoke-virtual {v7, v6, p0}, Log/l$c;->d(Log/l$h;Log/l$i;)Z

    move-result v7

    if-eqz v7, :cond_c0

    iget-object p0, v6, Log/l$h;->a:Ljava/lang/String;

    if-eqz p1, :cond_f6

    if-eq p1, v5, :cond_ec

    const-wide v0, 0xbc9300000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_ff

    :cond_ec
    const-wide v0, 0xbc8b00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_ff

    :cond_f6
    const-wide v0, 0xbc8600000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_ff
    const-wide v0, 0xbc9900000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0xbcaa00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v6, 0xbcb100000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0xbcbb00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0xbcc200000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x6

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v1, v8, v2

    aput-object p0, v8, v5

    const/4 p0, 0x2

    aput-object v4, v8, p0

    const/4 p0, 0x3

    aput-object v6, v8, p0

    const/4 p0, 0x4

    aput-object v7, v8, p0

    const/4 p0, 0x5

    aput-object p1, v8, p0

    invoke-static {v0, v8}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    const-wide v0, 0xbcc700000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Log/b0;->l(Ljava/lang/String;)V

    return v5

    :cond_153
    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Log/l$h;

    iget-object v0, p1, Log/l$h;->c:Log/l$c;

    invoke-virtual {v0, p1, p0}, Log/l$c;->d(Log/l$h;Log/l$i;)Z

    move-result p0

    return p0
.end method

###### Class og.l.a (og.l$a)
.class public final Log/l$a;
.super Log/l$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# virtual methods
.method public final d(Log/l$h;Log/l$i;)Z
    .registers 8

    const-wide v0, 0x237700000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x237e00000000L

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    :try_start_13
    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0x238400000000L

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p2, Log/l$i;->c:Landroid/net/Uri;

    const-wide v3, 0x239f00000000L

    invoke-static {v3, v4, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->setDataAndTypeAndNormalize(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object p2, p2, Log/l$i;->a:Landroid/app/Activity;

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_3c} :catch_3d

    return p1

    :catch_3d
    move-exception p1

    invoke-static {p1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

###### Class og.l.b (og.l$b)
.class public final Log/l$b;
.super Log/l$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# virtual methods
.method public final d(Log/l$h;Log/l$i;)Z
    .registers 8

    iget-object p1, p2, Log/l$i;->a:Landroid/app/Activity;

    const-wide v0, 0x5d7400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5d7b00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    :try_start_15
    new-instance v1, Landroid/content/Intent;

    const-wide v3, 0x5d8100000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p2, p2, Log/l$i;->c:Landroid/net/Uri;

    const-wide v3, 0x5d9c00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, p2, v3}, Landroid/content/Intent;->setDataAndTypeAndNormalize(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p2, 0x1

    invoke-virtual {v1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p1, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_38
    .catch Landroid/content/ActivityNotFoundException; {:try_start_15 .. :try_end_38} :catch_3e
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_38} :catch_39

    return p2

    :catch_39
    move-exception p1

    invoke-static {p1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_58

    :catch_3e
    sget-boolean p2, Lvh/m1;->a:Z

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1303a7

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-wide v3, 0x5da500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_58
    const/4 p1, 0x0

    return p1
.end method

###### Class og.l.c (og.l$c)
.class public Log/l$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(Landroid/content/Intent;Log/l$i;)Z
    .registers 4

    :try_start_0
    iget-object v0, p1, Log/l$i;->a:Landroid/app/Activity;

    const/16 v1, 0x3ec

    invoke-virtual {v0, p0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_7
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_18

    :catch_8
    nop

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_18

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-static {p0, p1}, Log/l$c;->b(Landroid/content/Intent;Log/l$i;)Z

    move-result p0

    return p0

    :cond_18
    :goto_18
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public a(Log/l$h;)Landroid/content/Intent;
    .registers 7

    const-wide v0, 0x5cd500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Landroid/content/Intent;

    const-wide v3, 0x5cdc00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Log/l$h;->b:Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    :cond_23
    return-object v0
.end method

.method public c(Landroid/content/Intent;Log/l$i;)V
    .registers 4

    const-wide p1, 0x5cf700000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x5cfe00000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x5d0500000000L

    invoke-static {p1, p2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public d(Log/l$h;Log/l$i;)Z
    .registers 8

    const-wide v0, 0x5c8300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5c8a00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    :try_start_13
    invoke-virtual {p0, p1}, Log/l$c;->a(Log/l$h;)Landroid/content/Intent;

    move-result-object p1

    const-wide v3, 0x5ca000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x5ca700000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v1, p2, Log/l$i;->c:Landroid/net/Uri;

    const-wide v3, 0x5cad00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v1, v3}, Landroid/content/Intent;->setDataAndTypeAndNormalize(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const-wide v3, 0x5cb500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Log/l$c;->c(Landroid/content/Intent;Log/l$i;)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-static {p1, p2}, Log/l$c;->b(Landroid/content/Intent;Log/l$i;)Z

    move-result p1
    :try_end_48
    .catch Landroid/content/ActivityNotFoundException; {:try_start_13 .. :try_end_48} :catch_4e
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_48} :catch_49

    return p1

    :catch_49
    move-exception p1

    invoke-static {p1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_6a

    :catch_4e
    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, p2, Log/l$i;->a:Landroid/app/Activity;

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    const v1, 0x7f1303a7

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-wide v3, 0x5c9100000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_6a
    const/4 p1, 0x0

    return p1
.end method

###### Class og.l.d (og.l$d)
.class public final Log/l$d;
.super Log/l$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# virtual methods
.method public final c(Landroid/content/Intent;Log/l$i;)V
    .registers 6

    const-wide v0, 0x5d0b00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5d1200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5d1900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p2, Log/l$i;->d:Ljava/lang/String;

    if-eqz v0, :cond_2c

    const-wide v0, 0x5d1f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p2, p2, Log/l$i;->d:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_2c
    const-wide v0, 0x5d2500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-wide v0, 0x5d3300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x6

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-void
.end method

###### Class og.l.e (og.l$e)
.class public final Log/l$e;
.super Log/l$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# virtual methods
.method public final c(Landroid/content/Intent;Log/l$i;)V
    .registers 6

    const-wide v0, 0x5e8900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5e9000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5e9700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p2, Log/l$i;->d:Ljava/lang/String;

    if-eqz v0, :cond_2c

    const-wide v0, 0x5e9d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p2, p2, Log/l$i;->d:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_2c
    return-void
.end method

###### Class og.l.f (og.l$f)
.class public final Log/l$f;
.super Log/l$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# virtual methods
.method public final a(Log/l$h;)Landroid/content/Intent;
    .registers 7

    const-wide v0, 0x5f4d00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-super {p0, p1}, Log/l$c;->a(Log/l$h;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    iget-object p1, p1, Log/l$h;->b:Ljava/lang/String;

    const-wide v3, 0x5f5400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    return-object v0
.end method

.method public final c(Landroid/content/Intent;Log/l$i;)V
    .registers 6

    const-wide v0, 0x5f8300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5f8a00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5f9100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p2, Log/l$i;->d:Ljava/lang/String;

    if-eqz v0, :cond_2c

    const-wide v0, 0x5f9700000000L    # 5.1927359000711E-310

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p2, p2, Log/l$i;->d:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_2c
    return-void
.end method

###### Class og.l.g (og.l$g)
.class public final Log/l$g;
.super Log/l$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation


# virtual methods
.method public final c(Landroid/content/Intent;Log/l$i;)V
    .registers 6

    const-wide v0, 0x5d3f00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5d4600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5d4d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p2, Log/l$i;->d:Ljava/lang/String;

    if-eqz v0, :cond_2c

    const-wide v0, 0x5d5300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p2, p2, Log/l$i;->d:Ljava/lang/String;

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_2c
    return-void
.end method

###### Class og.l.h (og.l$h)
.class public final Log/l$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "h"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Log/l$c;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Log/l$c;)V
    .registers 7

    const-wide v0, 0x5d5d00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5d6000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x5d6b00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/l$h;->a:Ljava/lang/String;

    iput-object p2, p0, Log/l$h;->b:Ljava/lang/String;

    iput-object p3, p0, Log/l$h;->c:Log/l$c;

    return-void
.end method

###### Class og.l.i (og.l$i)
.class public final Log/l$i;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "i"
.end annotation


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Z

.field public c:Landroid/net/Uri;

.field public d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Z)V
    .registers 6

    const-wide v0, 0x23a700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/l$i;->a:Landroid/app/Activity;

    iput-boolean p2, p0, Log/l$i;->b:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_16

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x23b000000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Log/l$i;->c:Landroid/net/Uri;

    :cond_16
    return-void
.end method
