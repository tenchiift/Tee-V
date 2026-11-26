###### Class mg.t (mg.t)
.class public final Lmg/t;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lmg/t;->a:Ljava/util/Set;

    return-void
.end method

.method public static a(Ljava/lang/String;Lpc/l;)V
    .registers 6

    :try_start_0
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    new-instance v0, Ljava/io/FileInputStream;

    new-instance v1, Ljava/io/File;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_19} :catch_60

    :try_start_19
    new-instance p0, Ljava/io/BufferedInputStream;

    invoke-direct {p0, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1e
    .catchall {:try_start_19 .. :try_end_1e} :catchall_52

    :try_start_1e
    invoke-static {p0}, Lag/w;->w(Ljava/io/BufferedInputStream;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_22
    .catchall {:try_start_1e .. :try_end_22} :catchall_3a

    if-eqz v1, :cond_4b

    :try_start_24
    invoke-static {v1}, Loe/g;->b(Ljava/io/InputStream;)Loe/m;

    move-result-object v2
    :try_end_28
    .catchall {:try_start_24 .. :try_end_28} :catchall_3c

    :try_start_28
    new-instance v3, Lag/m;

    invoke-direct {v3, v2}, Lag/m;-><init>(Loe/m;)V

    invoke-interface {p1, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_31
    .catchall {:try_start_28 .. :try_end_31} :catchall_3e

    :try_start_31
    invoke-virtual {v2}, Loe/m;->close()V

    check-cast p1, Lcc/r;
    :try_end_36
    .catchall {:try_start_31 .. :try_end_36} :catchall_3c

    :try_start_36
    invoke-interface {v1}, Ljava/io/Closeable;->close()V
    :try_end_39
    .catchall {:try_start_36 .. :try_end_39} :catchall_3a

    goto :goto_4b

    :catchall_3a
    move-exception p1

    goto :goto_54

    :catchall_3c
    move-exception p1

    goto :goto_45

    :catchall_3e
    move-exception p1

    :try_start_3f
    throw p1
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_40

    :catchall_40
    move-exception v3

    :try_start_41
    invoke-static {v2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
    :try_end_45
    .catchall {:try_start_41 .. :try_end_45} :catchall_3c

    :goto_45
    :try_start_45
    throw p1
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_46

    :catchall_46
    move-exception v2

    :try_start_47
    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_4b
    .catchall {:try_start_47 .. :try_end_4b} :catchall_3a

    :cond_4b
    :goto_4b
    :try_start_4b
    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_52

    :try_start_4e
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_51} :catch_60

    return-void

    :catchall_52
    move-exception p0

    goto :goto_5a

    :goto_54
    :try_start_54
    throw p1
    :try_end_55
    .catchall {:try_start_54 .. :try_end_55} :catchall_55

    :catchall_55
    move-exception v1

    :try_start_56
    invoke-static {p0, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_5a
    .catchall {:try_start_56 .. :try_end_5a} :catchall_52

    :goto_5a
    :try_start_5a
    throw p0
    :try_end_5b
    .catchall {:try_start_5a .. :try_end_5b} :catchall_5b

    :catchall_5b
    move-exception p1

    :try_start_5c
    invoke-static {v0, p0}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_60} :catch_60

    :catch_60
    move-exception p0

    instance-of p0, p0, Ljava/io/FileNotFoundException;

    if-nez p0, :cond_67

    sget-object p0, Lag/g0;->c:Lcc/n;

    :cond_67
    return-void
.end method

.method public static b(Ljava/lang/String;ZLpc/l;)V
    .registers 9

    sget-object v0, Lmg/t;->a:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    new-instance v1, Ljava/io/File;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, ".swp"

    invoke-static {p0, v3}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_1e
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_28} :catch_5e
    .catchall {:try_start_1e .. :try_end_28} :catchall_51

    :try_start_28
    sget-object v3, Lag/v;->a:Lag/v;

    new-instance v4, Ljg/f;

    const/4 v5, 0x3

    invoke-direct {v4, p2, v5}, Ljg/f;-><init>(Ljava/lang/Object;I)V

    invoke-static {v3, v2, v4}, Lag/w;->l(Lk7/c;Ljava/io/FileOutputStream;Lpc/l;)V

    sget-object p2, Lcc/r;->a:Lcc/r;
    :try_end_35
    .catchall {:try_start_28 .. :try_end_35} :catchall_57

    :try_start_35
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    new-instance p2, Ljava/io/File;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {p2, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    invoke-virtual {v1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    if-eqz p1, :cond_53

    invoke-virtual {p2}, Ljava/io/File;->deleteOnExit()V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_35 .. :try_end_50} :catch_5e
    .catchall {:try_start_35 .. :try_end_50} :catchall_51

    goto :goto_53

    :catchall_51
    move-exception p1

    goto :goto_67

    :cond_53
    :goto_53
    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void

    :catchall_57
    move-exception p1

    :try_start_58
    throw p1
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_59

    :catchall_59
    move-exception p2

    :try_start_5a
    invoke-static {v2, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_5a .. :try_end_5e} :catch_5e
    .catchall {:try_start_5a .. :try_end_5e} :catchall_51

    :catch_5e
    :try_start_5e
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_63
    .catchall {:try_start_5e .. :try_end_63} :catchall_51

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void

    :goto_67
    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    throw p1
.end method

###### Class mg.t.a (mg.t$a)
.class public Lmg/t$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:B

.field public c:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "-",
            "Lag/m;",
            "-",
            "Ljava/lang/Byte;",
            "+TD;>;"
        }
    .end annotation
.end field

.field public d:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "-",
            "Lag/n;",
            "-TD;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;B)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/t$a;->a:Ljava/lang/String;

    iput-byte p2, p0, Lmg/t$a;->b:B

    return-void
.end method


# virtual methods
.method public a()Ljava/util/ArrayList;
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lmg/t;->a:Ljava/util/Set;

    new-instance v1, Lmg/s;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0, v0}, Lmg/s;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object v2, p0, Lmg/t$a;->a:Ljava/lang/String;

    invoke-static {v2, v1}, Lmg/t;->a(Ljava/lang/String;Lpc/l;)V

    return-object v0
.end method

###### Class mg.t.b (mg.t$b)
.class public final Lmg/t$b;
.super Lmg/t$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmg/t$a<",
        "Lng/e;",
        ">;"
    }
.end annotation


# static fields
.field public static final e:Lmg/t$b;

.field public static f:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lng/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lmg/t$b;

    const-string v1, "lchl"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lmg/t$a;-><init>(Ljava/lang/String;B)V

    sput-object v0, Lmg/t$b;->e:Lmg/t$b;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lmg/t$b;->f:Ljava/util/HashMap;

    new-instance v1, Lcg/n;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lcg/n;-><init>(I)V

    iput-object v1, v0, Lmg/t$a;->c:Lpc/p;

    new-instance v1, Lcg/o;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Lcg/o;-><init>(I)V

    iput-object v1, v0, Lmg/t$a;->d:Lpc/p;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .registers 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lmg/t$b;->f:Ljava/util/HashMap;

    invoke-super {p0}, Lmg/t$a;->a()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

###### Class mg.t.c (mg.t$c)
.class public final Lmg/t$c;
.super Lmg/t$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmg/t$a<",
        "Lng/e;",
        ">;"
    }
.end annotation


# instance fields
.field public e:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lng/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .registers 3

    const-string v0, "lchl"

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x2

    invoke-direct {p0, p1, v0}, Lmg/t$a;-><init>(Ljava/lang/String;B)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lmg/t$c;->e:Ljava/util/HashMap;

    new-instance p1, Ljg/l;

    invoke-direct {p1, p0, v0}, Ljg/l;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lmg/t$a;->c:Lpc/p;

    new-instance p1, Lcg/q;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Lcg/q;-><init>(I)V

    iput-object p1, p0, Lmg/t$a;->d:Lpc/p;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .registers 2

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmg/t$c;->e:Ljava/util/HashMap;

    invoke-super {p0}, Lmg/t$a;->a()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method

###### Class mg.t.d (mg.t$d)
.class public final Lmg/t$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Lmg/t$d$a;


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "plml"

    invoke-static {p1, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lmg/t$d$a;

    invoke-direct {v0, p1}, Lmg/t$d$a;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lmg/t$d;->a:Lmg/t$d$a;

    return-void
.end method

###### Class mg.t.d.a (mg.t$d$a)
.class public final Lmg/t$d$a;
.super Lmg/t$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmg/t$a<",
        "Lcc/j<",
        "+",
        "Ljava/util/List<",
        "+",
        "Ljava/lang/String;",
        ">;+",
        "Ljh/j;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final e:Ljava/lang/StringBuilder;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x6

    invoke-direct {p0, p1, v0}, Lmg/t$a;-><init>(Ljava/lang/String;B)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lmg/t$d$a;->e:Ljava/lang/StringBuilder;

    new-instance p1, Lfh/e0;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lfh/e0;-><init>(I)V

    iput-object p1, p0, Lmg/t$a;->c:Lpc/p;

    new-instance p1, Lmg/u;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lmg/u;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lmg/t$a;->d:Lpc/p;

    return-void
.end method
