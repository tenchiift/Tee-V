###### Class v1.i (v1.i)
.class public final Lv1/i;
.super Ljava/lang/Object;

# interfaces
.implements Lz1/c;
.implements Ljava/io/Closeable;


# static fields
.field public static final i:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Lv1/i;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public volatile a:Ljava/lang/String;

.field public final b:[J

.field public final c:[D

.field public final d:[Ljava/lang/String;

.field public final e:[[B

.field public final f:[I

.field public final g:I

.field public h:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    sput-object v0, Lv1/i;->i:Ljava/util/TreeMap;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv1/i;->g:I

    add-int/lit8 p1, p1, 0x1

    new-array v0, p1, [I

    iput-object v0, p0, Lv1/i;->f:[I

    new-array v0, p1, [J

    iput-object v0, p0, Lv1/i;->b:[J

    new-array v0, p1, [D

    iput-object v0, p0, Lv1/i;->c:[D

    new-array v0, p1, [Ljava/lang/String;

    iput-object v0, p0, Lv1/i;->d:[Ljava/lang/String;

    new-array p1, p1, [[B

    iput-object p1, p0, Lv1/i;->e:[[B

    return-void
.end method

.method public static d(ILjava/lang/String;)Lv1/i;
    .registers 5

    sget-object v0, Lv1/i;->i:Ljava/util/TreeMap;

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->ceilingEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv1/i;

    iput-object p1, v1, Lv1/i;->a:Ljava/lang/String;

    iput p0, v1, Lv1/i;->h:I

    monitor-exit v0

    return-object v1

    :catchall_20
    move-exception p0

    goto :goto_2d

    :cond_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_20

    new-instance v0, Lv1/i;

    invoke-direct {v0, p0}, Lv1/i;-><init>(I)V

    iput-object p1, v0, Lv1/i;->a:Ljava/lang/String;

    iput p0, v0, Lv1/i;->h:I

    return-object v0

    :goto_2d
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_20

    throw p0
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lv1/i;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final b(La2/d;)V
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_2
    iget v2, p0, Lv1/i;->h:I

    if-gt v1, v2, :cond_41

    iget-object v2, p0, Lv1/i;->f:[I

    aget v2, v2, v1

    if-eq v2, v0, :cond_3b

    const/4 v3, 0x2

    if-eq v2, v3, :cond_33

    const/4 v3, 0x3

    if-eq v2, v3, :cond_29

    const/4 v3, 0x4

    if-eq v2, v3, :cond_21

    const/4 v3, 0x5

    if-eq v2, v3, :cond_19

    goto :goto_3e

    :cond_19
    iget-object v2, p0, Lv1/i;->e:[[B

    aget-object v2, v2, v1

    invoke-virtual {p1, v1, v2}, La2/d;->a(I[B)V

    goto :goto_3e

    :cond_21
    iget-object v2, p0, Lv1/i;->d:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {p1, v1, v2}, La2/d;->h(ILjava/lang/String;)V

    goto :goto_3e

    :cond_29
    iget-object v2, p0, Lv1/i;->c:[D

    aget-wide v3, v2, v1

    iget-object v2, p1, La2/d;->a:Landroid/database/sqlite/SQLiteProgram;

    invoke-virtual {v2, v1, v3, v4}, Landroid/database/sqlite/SQLiteProgram;->bindDouble(ID)V

    goto :goto_3e

    :cond_33
    iget-object v2, p0, Lv1/i;->b:[J

    aget-wide v3, v2, v1

    invoke-virtual {p1, v1, v3, v4}, La2/d;->b(IJ)V

    goto :goto_3e

    :cond_3b
    invoke-virtual {p1, v1}, La2/d;->d(I)V

    :goto_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_41
    return-void
.end method

.method public final close()V
    .registers 1

    return-void
.end method

.method public final h(IJ)V
    .registers 6

    iget-object v0, p0, Lv1/i;->f:[I

    const/4 v1, 0x2

    aput v1, v0, p1

    iget-object v0, p0, Lv1/i;->b:[J

    aput-wide p2, v0, p1

    return-void
.end method

.method public final i(I)V
    .registers 4

    iget-object v0, p0, Lv1/i;->f:[I

    const/4 v1, 0x1

    aput v1, v0, p1

    return-void
.end method

.method public final k(ILjava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lv1/i;->f:[I

    const/4 v1, 0x4

    aput v1, v0, p1

    iget-object v0, p0, Lv1/i;->d:[Ljava/lang/String;

    aput-object p2, v0, p1

    return-void
.end method

.method public final l()V
    .registers 5

    sget-object v0, Lv1/i;->i:Ljava/util/TreeMap;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lv1/i;->g:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v1

    const/16 v2, 0xf

    if-le v1, v2, :cond_2e

    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0xa

    invoke-virtual {v0}, Ljava/util/TreeMap;->descendingKeySet()Ljava/util/NavigableSet;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/NavigableSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_22
    add-int/lit8 v3, v1, -0x1

    if-lez v1, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    move v1, v3

    goto :goto_22

    :cond_2e
    monitor-exit v0

    return-void

    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_30

    throw v1
.end method
