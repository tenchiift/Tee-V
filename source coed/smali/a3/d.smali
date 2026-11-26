###### Class a3.d (a3.d)
.class public final La3/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;
.implements Ljava/io/Flushable;


# static fields
.field public static final q:Lxc/g;


# instance fields
.field public final a:Lvd/z;

.field public final b:J

.field public final c:Lvd/z;

.field public final d:Lvd/z;

.field public final e:Lvd/z;

.field public final f:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "La3/d$b;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Led/e;

.field public h:J

.field public i:I

.field public j:Lvd/b0;

.field public k:Z

.field public l:Z

.field public m:Z

.field public n:Z

.field public o:Z

.field public final p:La3/e;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lxc/g;

    const-string v1, "[a-z0-9_-]{1,120}"

    invoke-direct {v0, v1}, Lxc/g;-><init>(Ljava/lang/String;)V

    sput-object v0, La3/d;->q:Lxc/g;

    return-void
.end method

.method public constructor <init>(JLvd/l;Lvd/z;Lzc/y;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, La3/d;->a:Lvd/z;

    iput-wide p1, p0, La3/d;->b:J

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_4b

    const-string p1, "journal"

    invoke-virtual {p4, p1}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object p1

    iput-object p1, p0, La3/d;->c:Lvd/z;

    const-string p1, "journal.tmp"

    invoke-virtual {p4, p1}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object p1

    iput-object p1, p0, La3/d;->d:Lvd/z;

    const-string p1, "journal.bkp"

    invoke-virtual {p4, p1}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object p1

    iput-object p1, p0, La3/d;->e:Lvd/z;

    new-instance p1, Ljava/util/LinkedHashMap;

    const/4 p2, 0x0

    const/high16 p4, 0x3f400000    # 0.75f

    const/4 v0, 0x1

    invoke-direct {p1, p2, p4, v0}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object p1, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    new-instance p1, Lzc/a2;

    invoke-direct {p1}, Lzc/m1;-><init>()V

    invoke-virtual {p5, v0}, Lzc/y;->S(I)Lzc/y;

    move-result-object p2

    invoke-static {p1, p2}, Lgc/f$a;->a(Lgc/f;Lgc/f;)Lgc/f;

    move-result-object p1

    invoke-static {p1}, Lzc/d0;->a(Lgc/f;)Led/e;

    move-result-object p1

    iput-object p1, p0, La3/d;->g:Led/e;

    new-instance p1, La3/e;

    invoke-direct {p1, p3}, La3/e;-><init>(Lvd/l;)V

    iput-object p1, p0, La3/d;->p:La3/e;

    return-void

    :cond_4b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "maxSize <= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final a(La3/d;La3/d$a;Z)V
    .registers 12

    monitor-enter p0

    :try_start_1
    iget-object v0, p1, La3/d$a;->a:La3/d$b;

    iget-object v1, v0, La3/d$b;->g:La3/d$a;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_117

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-eqz p2, :cond_91

    iget-boolean v3, v0, La3/d$b;->f:Z

    if-nez v3, :cond_91

    const/4 v3, 0x0

    :goto_14
    if-ge v3, v1, :cond_37

    iget-object v4, p1, La3/d$a;->c:[Z

    aget-boolean v4, v4, v3

    if-eqz v4, :cond_34

    iget-object v4, p0, La3/d;->p:La3/e;

    iget-object v5, v0, La3/d$b;->d:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvd/z;

    invoke-virtual {v4, v5}, Lvd/l;->e(Lvd/z;)Z

    move-result v4

    if-nez v4, :cond_34

    invoke-virtual {p1, v2}, La3/d$a;->a(Z)V
    :try_end_2f
    .catchall {:try_start_1 .. :try_end_2f} :catchall_31

    monitor-exit p0

    return-void

    :catchall_31
    move-exception p1

    goto/16 :goto_11f

    :cond_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    :cond_37
    const/4 p1, 0x0

    :goto_38
    if-ge p1, v1, :cond_a4

    :try_start_3a
    iget-object v3, v0, La3/d$b;->d:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvd/z;

    iget-object v4, v0, La3/d$b;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvd/z;

    iget-object v5, p0, La3/d;->p:La3/e;

    invoke-virtual {v5, v3}, Lvd/l;->e(Lvd/z;)Z

    move-result v5

    if-eqz v5, :cond_58

    iget-object v5, p0, La3/d;->p:La3/e;

    invoke-virtual {v5, v3, v4}, La3/e;->b(Lvd/z;Lvd/z;)V

    goto :goto_6f

    :cond_58
    iget-object v3, p0, La3/d;->p:La3/e;

    iget-object v5, v0, La3/d$b;->c:Ljava/util/ArrayList;

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvd/z;

    invoke-virtual {v3, v5}, Lvd/l;->e(Lvd/z;)Z

    move-result v6

    if-nez v6, :cond_6f

    invoke-virtual {v3, v5}, La3/e;->j(Lvd/z;)Lvd/g0;

    move-result-object v3

    invoke-static {v3}, Lm3/j;->a(Ljava/io/Closeable;)V

    :cond_6f
    :goto_6f
    iget-object v3, v0, La3/d$b;->b:[J

    aget-wide v5, v3, p1

    iget-object v3, p0, La3/d;->p:La3/e;

    invoke-virtual {v3, v4}, Lvd/l;->g(Lvd/z;)Lvd/k;

    move-result-object v3

    iget-object v3, v3, Lvd/k;->d:Ljava/lang/Long;

    if-eqz v3, :cond_82

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    goto :goto_84

    :cond_82
    const-wide/16 v3, 0x0

    :goto_84
    iget-object v7, v0, La3/d$b;->b:[J

    aput-wide v3, v7, p1

    iget-wide v7, p0, La3/d;->h:J

    sub-long/2addr v7, v5

    add-long/2addr v7, v3

    iput-wide v7, p0, La3/d;->h:J

    add-int/lit8 p1, p1, 0x1

    goto :goto_38

    :cond_91
    const/4 p1, 0x0

    :goto_92
    if-ge p1, v1, :cond_a4

    iget-object v3, p0, La3/d;->p:La3/e;

    iget-object v4, v0, La3/d$b;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvd/z;

    invoke-virtual {v3, v4}, La3/e;->d(Lvd/z;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_92

    :cond_a4
    const/4 p1, 0x0

    iput-object p1, v0, La3/d$b;->g:La3/d$a;

    iget-boolean p1, v0, La3/d$b;->f:Z

    if-eqz p1, :cond_b0

    invoke-virtual {p0, v0}, La3/d;->p(La3/d$b;)V
    :try_end_ae
    .catchall {:try_start_3a .. :try_end_ae} :catchall_31

    monitor-exit p0

    return-void

    :cond_b0
    :try_start_b0
    iget p1, p0, La3/d;->i:I

    const/4 v1, 0x1

    add-int/2addr p1, v1

    iput p1, p0, La3/d;->i:I

    iget-object p1, p0, La3/d;->j:Lvd/b0;

    const/16 v3, 0xa

    const/16 v4, 0x20

    if-nez p2, :cond_db

    iget-boolean p2, v0, La3/d$b;->e:Z

    if-eqz p2, :cond_c3

    goto :goto_db

    :cond_c3
    iget-object p2, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    iget-object v5, v0, La3/d$b;->a:Ljava/lang/String;

    invoke-virtual {p2, v5}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "REMOVE"

    invoke-virtual {p1, p2}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {p1, v4}, Lvd/b0;->writeByte(I)Lvd/f;

    iget-object p2, v0, La3/d$b;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {p1, v3}, Lvd/b0;->writeByte(I)Lvd/f;

    goto :goto_fe

    :cond_db
    :goto_db
    iput-boolean v1, v0, La3/d$b;->e:Z

    const-string p2, "CLEAN"

    invoke-virtual {p1, p2}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {p1, v4}, Lvd/b0;->writeByte(I)Lvd/f;

    iget-object p2, v0, La3/d$b;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    iget-object p2, v0, La3/d$b;->b:[J

    array-length v0, p2

    const/4 v5, 0x0

    :goto_ee
    if-ge v5, v0, :cond_fb

    aget-wide v6, p2, v5

    invoke-virtual {p1, v4}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {p1, v6, v7}, Lvd/b0;->writeDecimalLong(J)Lvd/f;

    add-int/lit8 v5, v5, 0x1

    goto :goto_ee

    :cond_fb
    invoke-virtual {p1, v3}, Lvd/b0;->writeByte(I)Lvd/f;

    :goto_fe
    invoke-virtual {p1}, Lvd/b0;->flush()V

    iget-wide p1, p0, La3/d;->h:J

    iget-wide v3, p0, La3/d;->b:J

    cmp-long v0, p1, v3

    if-gtz v0, :cond_112

    iget p1, p0, La3/d;->i:I

    const/16 p2, 0x7d0

    if-lt p1, p2, :cond_110

    const/4 v2, 0x1

    :cond_110
    if-eqz v2, :cond_115

    :cond_112
    invoke-virtual {p0}, La3/d;->i()V
    :try_end_115
    .catchall {:try_start_b0 .. :try_end_115} :catchall_31

    :cond_115
    monitor-exit p0

    return-void

    :cond_117
    :try_start_117
    const-string p1, "Check failed."

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :goto_11f
    monitor-exit p0
    :try_end_120
    .catchall {:try_start_117 .. :try_end_120} :catchall_31

    throw p1
.end method

.method public static r(Ljava/lang/String;)V
    .registers 3

    sget-object v0, La3/d;->q:Lxc/g;

    iget-object v0, v0, Lxc/g;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_f

    return-void

    :cond_f
    const-string v0, "keys must match regex [a-z0-9_-]{1,120}: \""

    const/16 v1, 0x22

    invoke-static {v1, v0, p0}, La3/c;->d(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final declared-synchronized b(Ljava/lang/String;)La3/d$a;
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, La3/d;->m:Z

    if-nez v0, :cond_68

    invoke-static {p1}, La3/d;->r(Ljava/lang/String;)V

    invoke-virtual {p0}, La3/d;->h()V

    iget-object v0, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La3/d$b;

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    iget-object v2, v0, La3/d$b;->g:La3/d$a;
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_19

    goto :goto_1c

    :catchall_19
    move-exception p1

    goto :goto_70

    :cond_1b
    move-object v2, v1

    :goto_1c
    if-eqz v2, :cond_20

    monitor-exit p0

    return-object v1

    :cond_20
    if-eqz v0, :cond_28

    :try_start_22
    iget v2, v0, La3/d$b;->h:I
    :try_end_24
    .catchall {:try_start_22 .. :try_end_24} :catchall_19

    if-eqz v2, :cond_28

    monitor-exit p0

    return-object v1

    :cond_28
    :try_start_28
    iget-boolean v2, p0, La3/d;->n:Z

    if-nez v2, :cond_63

    iget-boolean v2, p0, La3/d;->o:Z

    if-eqz v2, :cond_31

    goto :goto_63

    :cond_31
    iget-object v2, p0, La3/d;->j:Lvd/b0;

    const-string v3, "DIRTY"

    invoke-virtual {v2, v3}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {v2, p1}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {v2}, Lvd/b0;->flush()V

    iget-boolean v2, p0, La3/d;->k:Z
    :try_end_4a
    .catchall {:try_start_28 .. :try_end_4a} :catchall_19

    if-eqz v2, :cond_4e

    monitor-exit p0

    return-object v1

    :cond_4e
    if-nez v0, :cond_5a

    :try_start_50
    new-instance v0, La3/d$b;

    invoke-direct {v0, p0, p1}, La3/d$b;-><init>(La3/d;Ljava/lang/String;)V

    iget-object v1, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5a
    new-instance p1, La3/d$a;

    invoke-direct {p1, p0, v0}, La3/d$a;-><init>(La3/d;La3/d$b;)V

    iput-object p1, v0, La3/d$b;->g:La3/d$a;
    :try_end_61
    .catchall {:try_start_50 .. :try_end_61} :catchall_19

    monitor-exit p0

    return-object p1

    :cond_63
    :goto_63
    :try_start_63
    invoke-virtual {p0}, La3/d;->i()V
    :try_end_66
    .catchall {:try_start_63 .. :try_end_66} :catchall_19

    monitor-exit p0

    return-object v1

    :cond_68
    :try_start_68
    const-string p1, "cache is closed"

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_70
    monitor-exit p0
    :try_end_71
    .catchall {:try_start_68 .. :try_end_71} :catchall_19

    throw p1
.end method

.method public final declared-synchronized close()V
    .registers 8

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, La3/d;->l:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_48

    iget-boolean v0, p0, La3/d;->m:Z

    if-eqz v0, :cond_b

    goto :goto_48

    :cond_b
    iget-object v0, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const/4 v2, 0x0

    new-array v3, v2, [La3/d$b;

    invoke-interface {v0, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [La3/d$b;

    array-length v3, v0

    :goto_1b
    if-ge v2, v3, :cond_34

    aget-object v4, v0, v2

    iget-object v4, v4, La3/d$b;->g:La3/d$a;

    if-eqz v4, :cond_2f

    iget-object v5, v4, La3/d$a;->a:La3/d$b;

    iget-object v6, v5, La3/d$b;->g:La3/d$a;

    invoke-static {v6, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2f

    iput-boolean v1, v5, La3/d$b;->f:Z

    :cond_2f
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    :catchall_32
    move-exception v0

    goto :goto_4c

    :cond_34
    invoke-virtual {p0}, La3/d;->q()V

    iget-object v0, p0, La3/d;->g:Led/e;

    invoke-static {v0}, Lzc/d0;->c(Lzc/c0;)V

    iget-object v0, p0, La3/d;->j:Lvd/b0;

    invoke-virtual {v0}, Lvd/b0;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, La3/d;->j:Lvd/b0;

    iput-boolean v1, p0, La3/d;->m:Z
    :try_end_46
    .catchall {:try_start_1 .. :try_end_46} :catchall_32

    monitor-exit p0

    return-void

    :cond_48
    :goto_48
    :try_start_48
    iput-boolean v1, p0, La3/d;->m:Z
    :try_end_4a
    .catchall {:try_start_48 .. :try_end_4a} :catchall_32

    monitor-exit p0

    return-void

    :goto_4c
    :try_start_4c
    monitor-exit p0
    :try_end_4d
    .catchall {:try_start_4c .. :try_end_4d} :catchall_32

    throw v0
.end method

.method public final declared-synchronized d(Ljava/lang/String;)La3/d$c;
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, La3/d;->m:Z

    if-nez v0, :cond_4b

    invoke-static {p1}, La3/d;->r(Ljava/lang/String;)V

    invoke-virtual {p0}, La3/d;->h()V

    iget-object v0, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, La3/d$b;

    if-eqz v0, :cond_48

    invoke-virtual {v0}, La3/d$b;->a()La3/d$c;

    move-result-object v0

    if-nez v0, :cond_1c

    goto :goto_48

    :cond_1c
    iget v1, p0, La3/d;->i:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, La3/d;->i:I

    iget-object v1, p0, La3/d;->j:Lvd/b0;

    const-string v3, "READ"

    invoke-virtual {v1, v3}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {v1, p1}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Lvd/b0;->writeByte(I)Lvd/f;

    iget p1, p0, La3/d;->i:I

    const/16 v1, 0x7d0

    if-lt p1, v1, :cond_3d

    goto :goto_3e

    :cond_3d
    const/4 v2, 0x0

    :goto_3e
    if-eqz v2, :cond_46

    invoke-virtual {p0}, La3/d;->i()V
    :try_end_43
    .catchall {:try_start_1 .. :try_end_43} :catchall_44

    goto :goto_46

    :catchall_44
    move-exception p1

    goto :goto_53

    :cond_46
    :goto_46
    monitor-exit p0

    return-object v0

    :cond_48
    :goto_48
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    :cond_4b
    :try_start_4b
    const-string p1, "cache is closed"

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :goto_53
    monitor-exit p0
    :try_end_54
    .catchall {:try_start_4b .. :try_end_54} :catchall_44

    throw p1
.end method

.method public final declared-synchronized flush()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, La3/d;->l:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_15

    if-nez v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    :try_start_7
    iget-boolean v0, p0, La3/d;->m:Z

    if-nez v0, :cond_17

    invoke-virtual {p0}, La3/d;->q()V

    iget-object v0, p0, La3/d;->j:Lvd/b0;

    invoke-virtual {v0}, Lvd/b0;->flush()V
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_15

    monitor-exit p0

    return-void

    :catchall_15
    move-exception v0

    goto :goto_1f

    :cond_17
    :try_start_17
    const-string v0, "cache is closed"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_15

    throw v0
.end method

.method public final declared-synchronized h()V
    .registers 5

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, La3/d;->l:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_2a

    if-eqz v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    :try_start_7
    iget-object v0, p0, La3/d;->p:La3/e;

    iget-object v1, p0, La3/d;->d:Lvd/z;

    invoke-virtual {v0, v1}, La3/e;->d(Lvd/z;)V

    iget-object v0, p0, La3/d;->p:La3/e;

    iget-object v1, p0, La3/d;->e:Lvd/z;

    invoke-virtual {v0, v1}, Lvd/l;->e(Lvd/z;)Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p0, La3/d;->p:La3/e;

    iget-object v1, p0, La3/d;->c:Lvd/z;

    invoke-virtual {v0, v1}, Lvd/l;->e(Lvd/z;)Z

    move-result v0

    if-eqz v0, :cond_2c

    iget-object v0, p0, La3/d;->p:La3/e;

    iget-object v1, p0, La3/d;->e:Lvd/z;

    invoke-virtual {v0, v1}, La3/e;->d(Lvd/z;)V

    goto :goto_35

    :catchall_2a
    move-exception v0

    goto :goto_63

    :cond_2c
    iget-object v0, p0, La3/d;->p:La3/e;

    iget-object v1, p0, La3/d;->e:Lvd/z;

    iget-object v2, p0, La3/d;->c:Lvd/z;

    invoke-virtual {v0, v1, v2}, La3/e;->b(Lvd/z;Lvd/z;)V

    :cond_35
    :goto_35
    iget-object v0, p0, La3/d;->p:La3/e;

    iget-object v1, p0, La3/d;->c:Lvd/z;

    invoke-virtual {v0, v1}, Lvd/l;->e(Lvd/z;)Z

    move-result v0
    :try_end_3d
    .catchall {:try_start_7 .. :try_end_3d} :catchall_2a

    const/4 v1, 0x1

    if-eqz v0, :cond_5c

    :try_start_40
    invoke-virtual {p0}, La3/d;->l()V

    invoke-virtual {p0}, La3/d;->k()V

    iput-boolean v1, p0, La3/d;->l:Z
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_48} :catch_4a
    .catchall {:try_start_40 .. :try_end_48} :catchall_2a

    monitor-exit p0

    return-void

    :catch_4a
    const/4 v0, 0x0

    :try_start_4b
    invoke-virtual {p0}, La3/d;->close()V

    iget-object v2, p0, La3/d;->p:La3/e;

    iget-object v3, p0, La3/d;->a:Lvd/z;

    invoke-static {v2, v3}, Lcd/f;->i(Lvd/l;Lvd/z;)V
    :try_end_55
    .catchall {:try_start_4b .. :try_end_55} :catchall_58

    :try_start_55
    iput-boolean v0, p0, La3/d;->m:Z

    goto :goto_5c

    :catchall_58
    move-exception v1

    iput-boolean v0, p0, La3/d;->m:Z

    throw v1

    :cond_5c
    :goto_5c
    invoke-virtual {p0}, La3/d;->s()V

    iput-boolean v1, p0, La3/d;->l:Z
    :try_end_61
    .catchall {:try_start_55 .. :try_end_61} :catchall_2a

    monitor-exit p0

    return-void

    :goto_63
    :try_start_63
    monitor-exit p0
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_2a

    throw v0
.end method

.method public final i()V
    .registers 5

    new-instance v0, La3/d$d;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, La3/d$d;-><init>(La3/d;Lgc/d;)V

    const/4 v2, 0x3

    iget-object v3, p0, La3/d;->g:Led/e;

    invoke-static {v3, v1, v0, v2}, Lzc/f;->b(Lzc/c0;Lgc/f;Lpc/p;I)Lzc/z1;

    return-void
.end method

.method public final k()V
    .registers 10

    iget-object v0, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La3/d$b;

    iget-object v4, v3, La3/d$b;->g:La3/d$a;

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-nez v4, :cond_28

    :goto_1e
    if-ge v6, v5, :cond_c

    iget-object v4, v3, La3/d$b;->b:[J

    aget-wide v7, v4, v6

    add-long/2addr v1, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_1e

    :cond_28
    const/4 v4, 0x0

    iput-object v4, v3, La3/d$b;->g:La3/d$a;

    :goto_2b
    if-ge v6, v5, :cond_48

    iget-object v4, v3, La3/d$b;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvd/z;

    iget-object v7, p0, La3/d;->p:La3/e;

    invoke-virtual {v7, v4}, La3/e;->d(Lvd/z;)V

    iget-object v4, v3, La3/d$b;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvd/z;

    invoke-virtual {v7, v4}, La3/e;->d(Lvd/z;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    :cond_48
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_c

    :cond_4c
    iput-wide v1, p0, La3/d;->h:J

    return-void
.end method

.method public final l()V
    .registers 14

    const-string v0, ", "

    const-string v1, "unexpected journal header: ["

    iget-object v2, p0, La3/d;->p:La3/e;

    iget-object v3, v2, La3/e;->b:Lvd/l;

    iget-object v4, p0, La3/d;->c:Lvd/z;

    invoke-virtual {v3, v4}, Lvd/l;->k(Lvd/z;)Lvd/i0;

    move-result-object v3

    new-instance v5, Lvd/c0;

    invoke-direct {v5, v3}, Lvd/c0;-><init>(Lvd/i0;)V

    const-wide v6, 0x7fffffffffffffffL

    :try_start_18
    invoke-virtual {v5, v6, v7}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v6, v7}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v7}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v6, v7}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v6, v7}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v11

    const-string v12, "libcore.io.DiskLruCache"

    invoke-virtual {v12, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_99

    const-string v12, "1"

    invoke-virtual {v12, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_99

    const/4 v12, 0x1

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_99

    const/4 v12, 0x2

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_99

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12
    :try_end_56
    .catchall {:try_start_18 .. :try_end_56} :catchall_64

    if-gtz v12, :cond_99

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_5a
    :try_start_5a
    invoke-virtual {v5, v6, v7}, Lvd/c0;->readUtf8LineStrict(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, La3/d;->m(Ljava/lang/String;)V
    :try_end_61
    .catch Ljava/io/EOFException; {:try_start_5a .. :try_end_61} :catch_66
    .catchall {:try_start_5a .. :try_end_61} :catchall_64

    add-int/lit8 v1, v1, 0x1

    goto :goto_5a

    :catchall_64
    move-exception v0

    goto :goto_c8

    :catch_66
    :try_start_66
    iget-object v3, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/AbstractMap;->size()I

    move-result v3

    sub-int/2addr v1, v3

    iput v1, p0, La3/d;->i:I

    invoke-virtual {v5}, Lvd/c0;->exhausted()Z

    move-result v1

    if-nez v1, :cond_79

    invoke-virtual {p0}, La3/d;->s()V

    goto :goto_90

    :cond_79
    iget-object v1, v2, La3/e;->b:Lvd/l;

    invoke-virtual {v1, v4}, Lvd/l;->a(Lvd/z;)Lvd/g0;

    move-result-object v1

    new-instance v2, La3/f;

    new-instance v3, La3/b;

    invoke-direct {v3, p0, v0}, La3/b;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v2, v1, v3}, La3/f;-><init>(Lvd/g0;La3/b;)V

    new-instance v0, Lvd/b0;

    invoke-direct {v0, v2}, Lvd/b0;-><init>(Lvd/g0;)V

    iput-object v0, p0, La3/d;->j:Lvd/b0;

    :goto_90
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_92
    .catchall {:try_start_66 .. :try_end_92} :catchall_64

    :try_start_92
    invoke-virtual {v5}, Lvd/c0;->close()V
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_97

    const/4 v0, 0x0

    goto :goto_d0

    :catchall_97
    move-exception v0

    goto :goto_d0

    :cond_99
    :try_start_99
    new-instance v2, Ljava/io/IOException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v0, 0x5d

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_c8
    .catchall {:try_start_99 .. :try_end_c8} :catchall_64

    :goto_c8
    :try_start_c8
    invoke-virtual {v5}, Lvd/c0;->close()V
    :try_end_cb
    .catchall {:try_start_c8 .. :try_end_cb} :catchall_cc

    goto :goto_d0

    :catchall_cc
    move-exception v1

    invoke-static {v0, v1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_d0
    if-nez v0, :cond_d3

    return-void

    :cond_d3
    throw v0
.end method

.method public final m(Ljava/lang/String;)V
    .registers 13

    const/16 v0, 0x20

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {p1, v0, v1, v2}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v3

    const-string v4, "unexpected journal line: "

    const/4 v5, -0x1

    if-eq v3, v5, :cond_ce

    add-int/lit8 v6, v3, 0x1

    const/4 v7, 0x4

    invoke-static {p1, v0, v6, v7}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v8

    iget-object v9, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    if-ne v8, v5, :cond_2a

    invoke-virtual {p1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    if-ne v3, v2, :cond_2e

    const-string v10, "REMOVE"

    invoke-static {p1, v10, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_2e

    invoke-virtual {v9, v6}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_2a
    invoke-virtual {p1, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    :cond_2e
    invoke-virtual {v9, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_3c

    new-instance v10, La3/d$b;

    invoke-direct {v10, p0, v6}, La3/d$b;-><init>(La3/d;Ljava/lang/String;)V

    invoke-interface {v9, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3c
    check-cast v10, La3/d$b;

    const/4 v6, 0x5

    if-eq v8, v5, :cond_a3

    if-ne v3, v6, :cond_a3

    const-string v9, "CLEAN"

    invoke-static {p1, v9, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-eqz v9, :cond_a3

    const/4 v3, 0x1

    add-int/2addr v8, v3

    invoke-virtual {p1, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    new-array v5, v3, [C

    aput-char v0, v5, v1

    invoke-static {p1, v5, v2}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p1

    iput-boolean v3, v10, La3/d$b;->e:Z

    const/4 v0, 0x0

    iput-object v0, v10, La3/d$b;->g:La3/d$a;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_91

    :try_start_65
    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    :goto_6c
    if-ge v1, v0, :cond_c3

    iget-object v2, v10, La3/d$b;->b:[J

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    aput-wide v5, v2, v1
    :try_end_7c
    .catch Ljava/lang/NumberFormatException; {:try_start_65 .. :try_end_7c} :catch_7f

    add-int/lit8 v1, v1, 0x1

    goto :goto_6c

    :catch_7f
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_91
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a3
    if-ne v8, v5, :cond_b7

    if-ne v3, v6, :cond_b7

    const-string v0, "DIRTY"

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_b7

    new-instance p1, La3/d$a;

    invoke-direct {p1, p0, v10}, La3/d$a;-><init>(La3/d;La3/d$b;)V

    iput-object p1, v10, La3/d$b;->g:La3/d$a;

    return-void

    :cond_b7
    if-ne v8, v5, :cond_c4

    if-ne v3, v7, :cond_c4

    const-string v0, "READ"

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_c4

    :cond_c3
    return-void

    :cond_c4
    new-instance v0, Ljava/io/IOException;

    invoke-static {v4, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ce
    new-instance v0, Ljava/io/IOException;

    invoke-static {v4, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final p(La3/d$b;)V
    .registers 12

    iget v0, p1, La3/d$b;->h:I

    iget-object v1, p1, La3/d$b;->a:Ljava/lang/String;

    const/16 v2, 0xa

    const/16 v3, 0x20

    if-lez v0, :cond_1f

    iget-object v0, p0, La3/d;->j:Lvd/b0;

    if-eqz v0, :cond_1f

    const-string v4, "DIRTY"

    invoke-virtual {v0, v4}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {v0, v3}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {v0, v1}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {v0, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {v0}, Lvd/b0;->flush()V

    :cond_1f
    iget v0, p1, La3/d$b;->h:I

    const/4 v4, 0x1

    if-gtz v0, :cond_70

    iget-object v0, p1, La3/d$b;->g:La3/d$a;

    if-eqz v0, :cond_29

    goto :goto_70

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    const/4 v5, 0x2

    if-ge v0, v5, :cond_4a

    iget-object v5, p1, La3/d$b;->c:Ljava/util/ArrayList;

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvd/z;

    iget-object v6, p0, La3/d;->p:La3/e;

    invoke-virtual {v6, v5}, La3/e;->d(Lvd/z;)V

    iget-wide v5, p0, La3/d;->h:J

    iget-object v7, p1, La3/d$b;->b:[J

    aget-wide v8, v7, v0

    sub-long/2addr v5, v8

    iput-wide v5, p0, La3/d;->h:J

    const-wide/16 v5, 0x0

    aput-wide v5, v7, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2a

    :cond_4a
    iget p1, p0, La3/d;->i:I

    add-int/2addr p1, v4

    iput p1, p0, La3/d;->i:I

    iget-object p1, p0, La3/d;->j:Lvd/b0;

    if-eqz p1, :cond_61

    const-string v0, "REMOVE"

    invoke-virtual {p1, v0}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {p1, v3}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {p1, v1}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {p1, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    :cond_61
    iget-object p1, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v1}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, p0, La3/d;->i:I

    const/16 v0, 0x7d0

    if-lt p1, v0, :cond_6f

    invoke-virtual {p0}, La3/d;->i()V

    :cond_6f
    return-void

    :cond_70
    :goto_70
    iput-boolean v4, p1, La3/d$b;->f:Z

    return-void
.end method

.method public final q()V
    .registers 6

    :goto_0
    iget-wide v0, p0, La3/d;->h:J

    iget-wide v2, p0, La3/d;->b:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_27

    iget-object v0, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La3/d$b;

    iget-boolean v2, v1, La3/d$b;->f:Z

    if-nez v2, :cond_12

    invoke-virtual {p0, v1}, La3/d;->p(La3/d$b;)V

    goto :goto_0

    :cond_26
    return-void

    :cond_27
    const/4 v0, 0x0

    iput-boolean v0, p0, La3/d;->n:Z

    return-void
.end method

.method public final declared-synchronized s()V
    .registers 11

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, La3/d;->j:Lvd/b0;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lvd/b0;->close()V

    goto :goto_c

    :catchall_9
    move-exception v0

    goto/16 :goto_f5

    :cond_c
    :goto_c
    iget-object v0, p0, La3/d;->p:La3/e;

    iget-object v1, p0, La3/d;->d:Lvd/z;

    invoke-virtual {v0, v1}, La3/e;->j(Lvd/z;)Lvd/g0;

    move-result-object v0

    new-instance v1, Lvd/b0;

    invoke-direct {v1, v0}, Lvd/b0;-><init>(Lvd/g0;)V
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_9

    const/4 v0, 0x0

    :try_start_1a
    const-string v2, "libcore.io.DiskLruCache"

    invoke-virtual {v1, v2}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    const-string v3, "1"

    invoke-virtual {v1, v3}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {v1, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    const/4 v3, 0x1

    int-to-long v3, v3

    invoke-virtual {v1, v3, v4}, Lvd/b0;->writeDecimalLong(J)Lvd/f;

    invoke-virtual {v1, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    const/4 v3, 0x2

    int-to-long v3, v3

    invoke-virtual {v1, v3, v4}, Lvd/b0;->writeDecimalLong(J)Lvd/f;

    invoke-virtual {v1, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {v1, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    iget-object v3, p0, La3/d;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_49
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_90

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La3/d$b;

    iget-object v5, v4, La3/d$b;->g:La3/d$a;

    const/16 v6, 0x20

    if-eqz v5, :cond_6e

    const-string v5, "DIRTY"

    invoke-virtual {v1, v5}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {v1, v6}, Lvd/b0;->writeByte(I)Lvd/f;

    iget-object v4, v4, La3/d$b;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {v1, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    goto :goto_49

    :catchall_6c
    move-exception v2

    goto :goto_99

    :cond_6e
    const-string v5, "CLEAN"

    invoke-virtual {v1, v5}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    invoke-virtual {v1, v6}, Lvd/b0;->writeByte(I)Lvd/f;

    iget-object v5, v4, La3/d$b;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, Lvd/b0;->writeUtf8(Ljava/lang/String;)Lvd/f;

    iget-object v4, v4, La3/d$b;->b:[J

    array-length v5, v4

    const/4 v7, 0x0

    :goto_7f
    if-ge v7, v5, :cond_8c

    aget-wide v8, v4, v7

    invoke-virtual {v1, v6}, Lvd/b0;->writeByte(I)Lvd/f;

    invoke-virtual {v1, v8, v9}, Lvd/b0;->writeDecimalLong(J)Lvd/f;

    add-int/lit8 v7, v7, 0x1

    goto :goto_7f

    :cond_8c
    invoke-virtual {v1, v2}, Lvd/b0;->writeByte(I)Lvd/f;

    goto :goto_49

    :cond_90
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_92
    .catchall {:try_start_1a .. :try_end_92} :catchall_6c

    :try_start_92
    invoke-virtual {v1}, Lvd/b0;->close()V
    :try_end_95
    .catchall {:try_start_92 .. :try_end_95} :catchall_97

    const/4 v1, 0x0

    goto :goto_a2

    :catchall_97
    move-exception v1

    goto :goto_a2

    :goto_99
    :try_start_99
    invoke-virtual {v1}, Lvd/b0;->close()V
    :try_end_9c
    .catchall {:try_start_99 .. :try_end_9c} :catchall_9d

    goto :goto_a1

    :catchall_9d
    move-exception v1

    :try_start_9e
    invoke-static {v2, v1}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_a1
    move-object v1, v2

    :goto_a2
    if-nez v1, :cond_f4

    iget-object v1, p0, La3/d;->p:La3/e;

    iget-object v2, p0, La3/d;->c:Lvd/z;

    invoke-virtual {v1, v2}, Lvd/l;->e(Lvd/z;)Z

    move-result v1

    if-eqz v1, :cond_c8

    iget-object v1, p0, La3/d;->p:La3/e;

    iget-object v2, p0, La3/d;->c:Lvd/z;

    iget-object v3, p0, La3/d;->e:Lvd/z;

    invoke-virtual {v1, v2, v3}, La3/e;->b(Lvd/z;Lvd/z;)V

    iget-object v1, p0, La3/d;->p:La3/e;

    iget-object v2, p0, La3/d;->d:Lvd/z;

    iget-object v3, p0, La3/d;->c:Lvd/z;

    invoke-virtual {v1, v2, v3}, La3/e;->b(Lvd/z;Lvd/z;)V

    iget-object v1, p0, La3/d;->p:La3/e;

    iget-object v2, p0, La3/d;->e:Lvd/z;

    invoke-virtual {v1, v2}, La3/e;->d(Lvd/z;)V

    goto :goto_d1

    :cond_c8
    iget-object v1, p0, La3/d;->p:La3/e;

    iget-object v2, p0, La3/d;->d:Lvd/z;

    iget-object v3, p0, La3/d;->c:Lvd/z;

    invoke-virtual {v1, v2, v3}, La3/e;->b(Lvd/z;Lvd/z;)V

    :goto_d1
    iget-object v1, p0, La3/d;->p:La3/e;

    iget-object v2, p0, La3/d;->c:Lvd/z;

    iget-object v1, v1, La3/e;->b:Lvd/l;

    invoke-virtual {v1, v2}, Lvd/l;->a(Lvd/z;)Lvd/g0;

    move-result-object v1

    new-instance v2, La3/f;

    new-instance v3, La3/b;

    invoke-direct {v3, p0, v0}, La3/b;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v2, v1, v3}, La3/f;-><init>(Lvd/g0;La3/b;)V

    new-instance v1, Lvd/b0;

    invoke-direct {v1, v2}, Lvd/b0;-><init>(Lvd/g0;)V

    iput-object v1, p0, La3/d;->j:Lvd/b0;

    iput v0, p0, La3/d;->i:I

    iput-boolean v0, p0, La3/d;->k:Z

    iput-boolean v0, p0, La3/d;->o:Z
    :try_end_f2
    .catchall {:try_start_9e .. :try_end_f2} :catchall_9

    monitor-exit p0

    return-void

    :cond_f4
    :try_start_f4
    throw v1

    :goto_f5
    monitor-exit p0
    :try_end_f6
    .catchall {:try_start_f4 .. :try_end_f6} :catchall_9

    throw v0
.end method

###### Class a3.d.a (a3.d$a)
.class public final La3/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:La3/d$b;

.field public b:Z

.field public final c:[Z

.field public final synthetic d:La3/d;


# direct methods
.method public constructor <init>(La3/d;La3/d$b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La3/d$b;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La3/d$a;->d:La3/d;

    iput-object p2, p0, La3/d$a;->a:La3/d$b;

    const/4 p1, 0x2

    new-array p1, p1, [Z

    iput-object p1, p0, La3/d$a;->c:[Z

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 4

    iget-object v0, p0, La3/d$a;->d:La3/d;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, La3/d$a;->b:Z

    if-nez v1, :cond_1e

    iget-object v1, p0, La3/d$a;->a:La3/d$b;

    iget-object v1, v1, La3/d$b;->g:La3/d$a;

    invoke-static {v1, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-static {v0, p0, p1}, La3/d;->a(La3/d;La3/d$a;Z)V

    goto :goto_17

    :catchall_15
    move-exception p1

    goto :goto_26

    :cond_17
    :goto_17
    const/4 p1, 0x1

    iput-boolean p1, p0, La3/d$a;->b:Z

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_15

    monitor-exit v0

    return-void

    :cond_1e
    :try_start_1e
    const-string p1, "editor is closed"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_26
    .catchall {:try_start_1e .. :try_end_26} :catchall_15

    :goto_26
    monitor-exit v0

    throw p1
.end method

.method public final b(I)Lvd/z;
    .registers 6

    iget-object v0, p0, La3/d$a;->d:La3/d;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, La3/d$a;->b:Z

    if-nez v1, :cond_2c

    iget-object v1, p0, La3/d$a;->c:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, p1

    iget-object v1, p0, La3/d$a;->a:La3/d$b;

    iget-object v1, v1, La3/d$b;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v1, v0, La3/d;->p:La3/e;

    move-object v2, p1

    check-cast v2, Lvd/z;

    invoke-virtual {v1, v2}, Lvd/l;->e(Lvd/z;)Z

    move-result v3

    if-nez v3, :cond_26

    invoke-virtual {v1, v2}, La3/e;->j(Lvd/z;)Lvd/g0;

    move-result-object v1

    invoke-static {v1}, Lm3/j;->a(Ljava/io/Closeable;)V

    :cond_26
    check-cast p1, Lvd/z;
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_2a

    monitor-exit v0

    return-object p1

    :catchall_2a
    move-exception p1

    goto :goto_34

    :cond_2c
    :try_start_2c
    const-string p1, "editor is closed"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_34
    .catchall {:try_start_2c .. :try_end_34} :catchall_2a

    :goto_34
    monitor-exit v0

    throw p1
.end method

###### Class a3.d.b (a3.d$b)
.class public final La3/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:[J

.field public final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lvd/z;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lvd/z;",
            ">;"
        }
    .end annotation
.end field

.field public e:Z

.field public f:Z

.field public g:La3/d$a;

.field public h:I

.field public final synthetic i:La3/d;


# direct methods
.method public constructor <init>(La3/d;Ljava/lang/String;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La3/d$b;->i:La3/d;

    iput-object p2, p0, La3/d$b;->a:Ljava/lang/String;

    const/4 p1, 0x2

    new-array v0, p1, [J

    iput-object v0, p0, La3/d$b;->b:[J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, La3/d$b;->c:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, La3/d$b;->d:Ljava/util/ArrayList;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 p2, 0x2e

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    const/4 v1, 0x0

    :goto_29
    if-ge v1, p1, :cond_5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v2, p0, La3/d$b;->c:Ljava/util/ArrayList;

    iget-object v3, p0, La3/d$b;->i:La3/d;

    iget-object v3, v3, La3/d;->a:Lvd/z;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, ".tmp"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, La3/d$b;->d:Ljava/util/ArrayList;

    iget-object v3, p0, La3/d$b;->i:La3/d;

    iget-object v3, v3, La3/d;->a:Lvd/z;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lvd/z;->d(Ljava/lang/String;)Lvd/z;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->setLength(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    :cond_5b
    return-void
.end method


# virtual methods
.method public final a()La3/d$c;
    .registers 8

    iget-boolean v0, p0, La3/d$b;->e:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_3b

    :cond_6
    iget-object v0, p0, La3/d$b;->g:La3/d$a;

    if-nez v0, :cond_3b

    iget-boolean v0, p0, La3/d$b;->f:Z

    if-eqz v0, :cond_f

    goto :goto_3b

    :cond_f
    iget-object v0, p0, La3/d$b;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_16
    iget-object v4, p0, La3/d$b;->i:La3/d;

    if-ge v3, v2, :cond_2f

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvd/z;

    iget-object v6, v4, La3/d;->p:La3/e;

    invoke-virtual {v6, v5}, Lvd/l;->e(Lvd/z;)Z

    move-result v5

    if-nez v5, :cond_2c

    :try_start_28
    invoke-virtual {v4, p0}, La3/d;->p(La3/d$b;)V
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_2b} :catch_2b

    :catch_2b
    return-object v1

    :cond_2c
    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_2f
    iget v0, p0, La3/d$b;->h:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, La3/d$b;->h:I

    new-instance v0, La3/d$c;

    invoke-direct {v0, v4, p0}, La3/d$c;-><init>(La3/d;La3/d$b;)V

    return-object v0

    :cond_3b
    :goto_3b
    return-object v1
.end method

###### Class a3.d.c (a3.d$c)
.class public final La3/d$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final a:La3/d$b;

.field public b:Z

.field public final synthetic c:La3/d;


# direct methods
.method public constructor <init>(La3/d;La3/d$b;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La3/d$b;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La3/d$c;->c:La3/d;

    iput-object p2, p0, La3/d$c;->a:La3/d$b;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 4

    iget-boolean v0, p0, La3/d$c;->b:Z

    if-nez v0, :cond_26

    const/4 v0, 0x1

    iput-boolean v0, p0, La3/d$c;->b:Z

    iget-object v0, p0, La3/d$c;->c:La3/d;

    monitor-enter v0

    :try_start_a
    iget-object v1, p0, La3/d$c;->a:La3/d$b;

    iget v2, v1, La3/d$b;->h:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, La3/d$b;->h:I

    if-nez v2, :cond_20

    iget-boolean v2, v1, La3/d$b;->f:Z

    if-eqz v2, :cond_20

    sget-object v2, La3/d;->q:Lxc/g;

    invoke-virtual {v0, v1}, La3/d;->p(La3/d$b;)V

    goto :goto_20

    :catchall_1e
    move-exception v1

    goto :goto_24

    :cond_20
    :goto_20
    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_22
    .catchall {:try_start_a .. :try_end_22} :catchall_1e

    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0

    throw v1

    :cond_26
    return-void
.end method

###### Class a3.d.C0004d (a3.d$d)
.class public final La3/d$d;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/p<",
        "Lzc/c0;",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "coil.disk.DiskLruCache$launchCleanup$1"
    f = "DiskLruCache.kt"
    l = {}
    m = "invokeSuspend"
.end annotation


# instance fields
.field public final synthetic a:La3/d;


# direct methods
.method public constructor <init>(La3/d;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La3/d;",
            "Lgc/d<",
            "-",
            "La3/d$d;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, La3/d$d;->a:La3/d;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance p1, La3/d$d;

    iget-object v0, p0, La3/d$d;->a:La3/d;

    invoke-direct {p1, v0, p2}, La3/d$d;-><init>(La3/d;Lgc/d;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, La3/d$d;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, La3/d$d;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, La3/d$d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, La3/d$d;->a:La3/d;

    monitor-enter p1

    :try_start_6
    iget-boolean v0, p1, La3/d;->l:Z

    if-eqz v0, :cond_39

    iget-boolean v0, p1, La3/d;->m:Z
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_14

    if-eqz v0, :cond_f

    goto :goto_39

    :cond_f
    const/4 v0, 0x1

    :try_start_10
    invoke-virtual {p1}, La3/d;->q()V
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_13} :catch_16
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    goto :goto_18

    :catchall_14
    move-exception v0

    goto :goto_3d

    :catch_16
    :try_start_16
    iput-boolean v0, p1, La3/d;->n:Z
    :try_end_18
    .catchall {:try_start_16 .. :try_end_18} :catchall_14

    :goto_18
    :try_start_18
    iget v1, p1, La3/d;->i:I

    const/16 v2, 0x7d0

    if-lt v1, v2, :cond_20

    const/4 v1, 0x1

    goto :goto_21

    :cond_20
    const/4 v1, 0x0

    :goto_21
    if-eqz v1, :cond_35

    invoke-virtual {p1}, La3/d;->s()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_26} :catch_27
    .catchall {:try_start_18 .. :try_end_26} :catchall_14

    goto :goto_35

    :catch_27
    :try_start_27
    iput-boolean v0, p1, La3/d;->o:Z

    new-instance v0, Lvd/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lvd/b0;

    invoke-direct {v1, v0}, Lvd/b0;-><init>(Lvd/g0;)V

    iput-object v1, p1, La3/d;->j:Lvd/b0;
    :try_end_35
    .catchall {:try_start_27 .. :try_end_35} :catchall_14

    :cond_35
    :goto_35
    monitor-exit p1

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_39
    :goto_39
    :try_start_39
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_3b
    .catchall {:try_start_39 .. :try_end_3b} :catchall_14

    monitor-exit p1

    return-object v0

    :goto_3d
    monitor-exit p1

    throw v0
.end method
