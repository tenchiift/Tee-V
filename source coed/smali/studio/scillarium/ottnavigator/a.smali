###### Class studio.scillarium.ottnavigator.a (studio.scillarium.ottnavigator.a)
.class public final Lstudio/scillarium/ottnavigator/a;
.super Ljava/lang/Object;


# static fields
.field public static a:J

.field public static final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final c:Landroidx/lifecycle/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/x<",
            "Lhh/o;",
            ">;"
        }
    .end annotation
.end field

.field public static final d:Landroidx/lifecycle/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/x<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public static final e:Z

.field public static final f:Z

.field public static final g:Z

.field public static h:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field

.field public static i:Ljava/lang/Integer;

.field public static j:J


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    new-instance v0, Landroidx/lifecycle/x;

    invoke-direct {v0}, Landroidx/lifecycle/x;-><init>()V

    sput-object v0, Lstudio/scillarium/ottnavigator/a;->c:Landroidx/lifecycle/x;

    new-instance v0, Landroidx/lifecycle/x;

    invoke-direct {v0}, Landroidx/lifecycle/x;-><init>()V

    sput-object v0, Lstudio/scillarium/ottnavigator/a;->d:Landroidx/lifecycle/x;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->h()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x12a500000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lstudio/scillarium/ottnavigator/a;->e:Z

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    sput-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->h()Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x12a800000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lstudio/scillarium/ottnavigator/a;->g:Z

    return-void
.end method

.method public static a(Ljava/lang/String;)Z
    .registers 6

    const-wide v0, 0x125400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lcg/l;->k:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v0

    if-eqz v0, :cond_33

    iget-object v0, v0, Lcg/w;->c:Ljava/util/Map;

    if-nez v0, :cond_1b

    goto :goto_33

    :cond_1b
    const-wide v3, 0x125c00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_2d

    goto :goto_33

    :cond_2d
    const/16 v1, 0x2f

    invoke-static {v0, v1}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v1

    :cond_33
    :goto_33
    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

###### Class studio.scillarium.ottnavigator.a.C0347a (studio.scillarium.ottnavigator.a$a)
.class public final Lstudio/scillarium/ottnavigator/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lstudio/scillarium/ottnavigator/a$a$a;
    }
.end annotation


# static fields
.field public static final a:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lstudio/scillarium/ottnavigator/a$a$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/Object;
    .registers 10

    const-wide v0, 0x189000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lstudio/scillarium/ottnavigator/a$a$a;

    iget-object v4, v3, Lstudio/scillarium/ottnavigator/a$a$a;->a:Ljava/lang/String;

    invoke-static {v4, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    iget-wide v3, v3, Lstudio/scillarium/ottnavigator/a$a$a;->d:J

    sget-object v5, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v5, v7

    cmp-long v7, v3, v5

    if-gez v7, :cond_37

    goto :goto_10

    :cond_36
    move-object v1, v2

    :cond_37
    check-cast v1, Lstudio/scillarium/ottnavigator/a$a$a;

    if-nez v1, :cond_3c

    return-object v2

    :cond_3c
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iget-wide v4, v1, Lstudio/scillarium/ottnavigator/a$a$a;->b:J

    add-long/2addr v2, v4

    iput-wide v2, v1, Lstudio/scillarium/ottnavigator/a$a$a;->d:J

    iget-object p0, v1, Lstudio/scillarium/ottnavigator/a$a$a;->c:Ljava/lang/Object;

    return-object p0
.end method

.method public static b(Ljava/lang/String;)V
    .registers 6

    const-wide v0, 0x189400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_15
    :goto_15
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lstudio/scillarium/ottnavigator/a$a$a;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/a$a$a;->a:Ljava/lang/String;

    invoke-static {v4, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_2e
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_35

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    :goto_36
    if-eqz v0, :cond_3f

    invoke-static {v0}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->removeAll(Ljava/util/Collection;)Z

    :cond_3f
    return-void
.end method

.method public static c(Ljava/lang/Object;Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v0

    const-wide v2, 0x188700000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x188b00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lstudio/scillarium/ottnavigator/a$a;->b(Ljava/lang/String;)V

    new-instance v2, Lstudio/scillarium/ottnavigator/a$a$a;

    invoke-direct {v2, p0, p1, v0, v1}, Lstudio/scillarium/ottnavigator/a$a$a;-><init>(Ljava/lang/Object;Ljava/lang/String;J)V

    sget-object p0, Lstudio/scillarium/ottnavigator/a$a;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.a.C0347a.C0348a (studio.scillarium.ottnavigator.a$a$a)
.class public final Lstudio/scillarium/ottnavigator/a$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:J

.field public final c:Ljava/lang/Object;

.field public d:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/String;J)V
    .registers 8

    const-wide v0, 0x124700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x124b00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/a$a$a;->a:Ljava/lang/String;

    iput-wide p3, p0, Lstudio/scillarium/ottnavigator/a$a$a;->b:J

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/a$a$a;->c:Ljava/lang/Object;

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sget-wide v0, Lag/g0;->a:J

    add-long/2addr p1, v0

    add-long/2addr p1, p3

    iput-wide p1, p0, Lstudio/scillarium/ottnavigator/a$a$a;->d:J

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lstudio/scillarium/ottnavigator/a$a$a;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    check-cast p1, Lstudio/scillarium/ottnavigator/a$a$a;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/a$a$a;->a:Ljava/lang/String;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/a$a$a;->a:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/a$a$a;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method
