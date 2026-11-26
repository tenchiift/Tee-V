###### Class jh.b (jh.b)
.class public final Ljh/b;
.super Ljh/a;


# static fields
.field public static final g:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcc/j<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/Integer;

.field public final e:Z

.field public final f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Ljh/b;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)V
    .registers 10

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    and-int/lit8 v2, p4, 0x4

    if-eqz v2, :cond_b

    const-string p3, "playlist"

    :cond_b
    and-int/lit8 v2, p4, 0x8

    const/4 v3, 0x0

    if-eqz v2, :cond_11

    move-object p5, v3

    :cond_11
    and-int/lit8 v2, p4, 0x10

    if-eqz v2, :cond_16

    move-object v1, v3

    :cond_16
    and-int/lit8 p4, p4, 0x20

    const/4 v2, 0x0

    if-eqz p4, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    invoke-direct {p0}, Ljh/a;-><init>()V

    iput p2, p0, Ljh/b;->a:I

    iput-object p3, p0, Ljh/b;->b:Ljava/lang/String;

    iput-object p5, p0, Ljh/b;->c:Ljava/lang/String;

    iput-object v1, p0, Ljh/b;->d:Ljava/lang/Integer;

    iput-boolean v0, p0, Ljh/b;->e:Z

    const-wide p2, 0xad300000000L

    sget-object p4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p2, p3, p4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p2, 0xad700000000L

    invoke-static {p2, p3, p4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p2

    if-eqz p2, :cond_44

    goto :goto_4a

    :cond_44
    const-string p2, "http://"

    invoke-static {p2, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_4a
    iput-object p1, p0, Ljh/b;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljh/b;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final c()I
    .registers 2

    iget v0, p0, Ljh/b;->a:I

    return v0
.end method

.method public final d(Lah/d5$a;)Ljava/util/ArrayList;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lah/d5$a;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_5
    new-instance v1, Ljh/j;

    sget-object v2, Lng/j;->f:Lng/j;

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v2, v1, Ljh/j;->d:Lag/y;

    iget-object v4, v1, Ljh/j;->c:Lfg/c;

    iget-object v5, p0, Ljh/b;->c:Ljava/lang/String;

    if-nez v5, :cond_3c

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f13052a

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Ljh/b;->b:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_3c

    :catch_39
    move-exception p1

    goto/16 :goto_13d

    :cond_3c
    :goto_3c
    iput-object v5, v4, Lfg/c;->a:Ljava/lang/String;

    iget-object v4, p0, Ljh/b;->d:Ljava/lang/Integer;
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_40} :catch_39

    iget-object v5, p0, Ljh/b;->f:Ljava/lang/String;

    if-eqz v4, :cond_49

    :try_start_44
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_4d

    :cond_49
    invoke-static {v5, v3}, Ljh/b$a;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    :goto_4d
    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eq v4, v7, :cond_bb

    const/4 v7, 0x2

    if-eq v4, v7, :cond_98

    const/4 v7, 0x3

    if-eq v4, v7, :cond_7a

    const/4 v7, 0x4

    if-eq v4, v7, :cond_5c

    goto/16 :goto_f9

    :cond_5c
    new-instance v4, Ljh/t;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v4, v5, v3, p1, v6}, Ljh/t;->a(Ljava/lang/String;Ljh/j;Lah/d5$a;I)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_6a
    if-ge v5, v4, :cond_f9

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Ljh/j;

    iput-object v1, v7, Ljh/j;->a:Ljh/j;

    invoke-virtual {v2, v7}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_6a

    :cond_7a
    new-instance v4, Ljh/f0;

    invoke-direct {v4, v3}, Ljh/f0;-><init>(Ljava/util/Map;)V

    invoke-virtual {v4, v5, p1}, Ljh/f0;->e(Ljava/lang/String;Lah/d5$a;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_88
    if-ge v5, v4, :cond_f9

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Ljh/j;

    iput-object v1, v7, Ljh/j;->a:Ljh/j;

    invoke-virtual {v2, v7}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_88

    :cond_98
    new-instance v4, Ljh/a0;

    invoke-direct {v4, v3, p1}, Ljh/a0;-><init>(Log/a0$a;Lah/d5$a;)V

    const/4 p1, 0x6

    invoke-static {p1, v5, v3}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object p1

    invoke-virtual {v4, p1, v3}, Ljh/a0;->f(Lag/c0;Ljava/io/BufferedReader;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_ab
    if-ge v5, v4, :cond_f9

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v5, v5, 0x1

    check-cast v7, Ljh/j;

    iput-object v1, v7, Ljh/j;->a:Ljh/j;

    invoke-virtual {v2, v7}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_ab

    :cond_bb
    sget-object p1, Lbg/f;->a:Lbg/f;

    const/16 p1, 0xe

    invoke-static {v5, v3, v3, p1}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object p1
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_c3} :catch_39

    if-eqz p1, :cond_f9

    :try_start_c5
    new-instance v4, Ljh/n;

    invoke-direct {v4, p1}, Ljh/n;-><init>(Ljava/io/BufferedReader;)V

    invoke-virtual {v4}, Ljh/n;->b()Ljava/util/List;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_d5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ea

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljh/j;

    iget v8, v1, Ljh/j;->e:I

    iput v8, v7, Ljh/j;->e:I

    iput-object v1, v7, Ljh/j;->a:Ljh/j;

    goto :goto_d5

    :catchall_e8
    move-exception v1

    goto :goto_f3

    :cond_ea
    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v2, v4}, Lag/y;->addAll(Ljava/util/Collection;)Z
    :try_end_ef
    .catchall {:try_start_c5 .. :try_end_ef} :catchall_e8

    :try_start_ef
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_f2
    .catch Ljava/lang/Exception; {:try_start_ef .. :try_end_f2} :catch_39

    goto :goto_f9

    :goto_f3
    :try_start_f3
    throw v1
    :try_end_f4
    .catchall {:try_start_f3 .. :try_end_f4} :catchall_f4

    :catchall_f4
    move-exception v2

    :try_start_f5
    invoke-static {p1, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    :cond_f9
    :goto_f9
    invoke-virtual {v2}, Lag/y;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_13c

    iget-boolean p1, p0, Ljh/b;->e:Z

    if-eqz p1, :cond_107

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_120

    :cond_107
    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10b
    move-object v1, p1

    check-cast v1, Lag/y$a;

    invoke-virtual {v1}, Lag/y$a;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_120

    invoke-virtual {v1}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljh/j;

    iput-object v3, v1, Ljh/j;->a:Ljh/j;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10b

    :cond_120
    :goto_120
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1, v2}, Ljava/util/LinkedList;-><init>(Ljava/util/Collection;)V

    :goto_125
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_13c

    invoke-virtual {p1}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljh/j;

    add-int/lit8 v2, v6, 0x1

    iput v6, v1, Ljh/j;->r:I

    iget-object v1, v1, Ljh/j;->d:Lag/y;

    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z
    :try_end_13a
    .catch Ljava/lang/Exception; {:try_start_f5 .. :try_end_13a} :catch_39

    move v6, v2

    goto :goto_125

    :cond_13c
    return-object v0

    :goto_13d
    invoke-static {p1}, Log/b0;->b(Ljava/lang/Exception;)V

    return-object v0
.end method

###### Class jh.b.a (jh.b$a)
.class public final Ljh/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/String;)I
    .registers 10

    const-wide v0, 0xad300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xad700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_1c

    move-object v0, p0

    goto :goto_22

    :cond_1c
    const-string v0, "http://"

    invoke-static {v0, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_22
    const-string v2, "://"

    invoke-static {p0, v2}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2f

    invoke-static {v2, v3}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljh/b;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_34
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_4b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lcc/j;

    iget-object v6, v6, Lcc/j;->a:Ljava/lang/Object;

    invoke-static {v6, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_34

    goto :goto_4c

    :cond_4b
    move-object v4, v5

    :goto_4c
    check-cast v4, Lcc/j;

    if-eqz v4, :cond_59

    iget-object p0, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_59
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_73

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_6a

    goto :goto_75

    :cond_6a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_75

    :cond_73
    const-string v0, ""

    :goto_75
    const-string v3, ".otv"

    invoke-static {v0, v3, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_7f

    goto :goto_87

    :cond_7f
    const-string v3, "otv.json"

    invoke-static {v0, v3, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_88

    :goto_87
    return v4

    :cond_88
    const-string v3, ".xml"

    invoke-static {v0, v3, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    const/4 v6, 0x3

    if-eqz v3, :cond_92

    return v6

    :cond_92
    const-string v3, ".m3u"

    invoke-static {v0, v3, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    const/4 v7, 0x1

    if-eqz v3, :cond_9c

    goto :goto_a4

    :cond_9c
    const-string v3, ".m3u8"

    invoke-static {v0, v3, v1}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_a5

    :goto_a4
    return v7

    :cond_a5
    if-nez p1, :cond_bd

    sget-object p1, Lbg/f;->a:Lbg/f;

    const/16 p1, 0x3e8

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/16 v0, 0x2e

    invoke-static {p0, v5, p1, v0}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_bd

    const/4 p0, -0x1

    return p0

    :cond_bd
    const-string p0, "["

    invoke-static {p1, p0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_c6

    goto :goto_e0

    :cond_c6
    const-string p0, "<?"

    invoke-static {p1, p0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_d0

    const/4 v4, 0x3

    goto :goto_e0

    :cond_d0
    const-string p0, "{"

    invoke-static {p1, p0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_da

    const/4 v4, 0x4

    goto :goto_e0

    :cond_da
    const-string p0, "#EXTINF"

    invoke-static {p1, p0, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    const/4 v4, 0x1

    :goto_e0
    sget-object p0, Ljh/b;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v0, Lcc/j;

    invoke-direct {v0, v2, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return v4
.end method

.method public static b(Ljh/j;Lah/d5$a;Ljava/lang/Integer;)Ljava/util/List;
    .registers 10

    iget-object v0, p1, Lah/d5$a;->d:Ljava/lang/String;

    const/4 v1, 0x0

    sget-object v2, Ldc/u;->a:Ldc/u;

    if-nez v0, :cond_2d

    iget-object v3, p0, Ljh/j;->l:Ljava/lang/String;

    if-nez v3, :cond_c

    goto :goto_65

    :cond_c
    const-wide v4, 0xad300000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0xad700000000L

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-eqz v4, :cond_26

    goto :goto_2e

    :cond_26
    const-string v4, "http://"

    invoke-static {v4, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2e

    :cond_2d
    move-object v3, v0

    :goto_2e
    const/4 v4, 0x0

    if-eqz p2, :cond_36

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_3a

    :cond_36
    invoke-static {v3, v4}, Ljh/b$a;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    :goto_3a
    const/4 v3, 0x1

    if-eq p2, v3, :cond_5f

    const/4 v3, 0x3

    if-eq p2, v3, :cond_55

    const/4 v3, 0x4

    if-eq p2, v3, :cond_44

    goto :goto_65

    :cond_44
    new-instance p2, Ljh/t;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    if-nez v0, :cond_50

    iget-object v0, p0, Ljh/j;->l:Ljava/lang/String;

    if-nez v0, :cond_50

    goto :goto_65

    :cond_50
    invoke-virtual {p2, v0, p0, p1, v1}, Ljh/t;->a(Ljava/lang/String;Ljh/j;Lah/d5$a;I)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :cond_55
    new-instance p2, Ljh/f0;

    invoke-direct {p2, v4}, Ljh/f0;-><init>(Ljava/util/Map;)V

    invoke-virtual {p2, p1, v0, p0}, Ljh/f0;->d(Lah/d5$a;Ljava/lang/String;Ljh/j;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_5f
    if-nez v0, :cond_66

    iget-object v0, p0, Ljh/j;->l:Ljava/lang/String;

    if-nez v0, :cond_66

    :goto_65
    return-object v2

    :cond_66
    const/16 p2, 0xe

    :try_start_68
    invoke-static {v0, v4, v4, p2}, Lbg/f;->o(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/io/BufferedReader;

    move-result-object p2
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_6c} :catch_a2

    if-eqz p2, :cond_aa

    :try_start_6e
    new-instance v0, Ljh/n;

    invoke-direct {v0, p2}, Ljh/n;-><init>(Ljava/io/BufferedReader;)V

    invoke-virtual {v0}, Ljh/n;->b()Ljava/util/List;

    move-result-object v0

    sget-object v1, Lng/j;->f:Lng/j;

    iput-object v1, p0, Ljh/j;->b:Lng/j;

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_82
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_97

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget v4, p0, Ljh/j;->e:I

    iput v4, v3, Ljh/j;->e:I

    iput-object p0, v3, Ljh/j;->a:Ljh/j;

    goto :goto_82

    :catchall_95
    move-exception p0

    goto :goto_a4

    :cond_97
    iget-object v1, p0, Ljh/j;->d:Lag/y;

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v1, v0}, Lag/y;->addAll(Ljava/util/Collection;)Z
    :try_end_9e
    .catchall {:try_start_6e .. :try_end_9e} :catchall_95

    :try_start_9e
    invoke-virtual {p2}, Ljava/io/BufferedReader;->close()V
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_9e .. :try_end_a1} :catch_a2

    goto :goto_aa

    :catch_a2
    move-exception p0

    goto :goto_b6

    :goto_a4
    :try_start_a4
    throw p0
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a5

    :catchall_a5
    move-exception v0

    :try_start_a6
    invoke-static {p2, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_a6 .. :try_end_aa} :catch_a2

    :cond_aa
    :goto_aa
    iget-object p1, p0, Ljh/j;->d:Lag/y;

    invoke-static {p1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iget-object p0, p0, Ljh/j;->d:Lag/y;

    invoke-virtual {p0}, Lag/y;->clear()V

    return-object p1

    :goto_b6
    iget-object p1, p1, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "error ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    invoke-static {p0}, Log/b0;->b(Ljava/lang/Exception;)V

    return-object v2
.end method
