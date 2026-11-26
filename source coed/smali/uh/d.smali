###### Class uh.d (uh.d)
.class public final Luh/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation
.end field

.field public c:Lng/e;

.field public d:Lng/c;

.field public e:J

.field public f:J

.field public final g:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final h:La7/b;

.field public final i:Lcc/n;

.field public final j:Lcc/n;

.field public final k:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Lcc/j<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lng/h;",
            ">;>;>;"
        }
    .end annotation
.end field

.field public final l:Lcc/n;


# direct methods
.method public constructor <init>(Landroid/app/Activity;JJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Luh/d;->a:Landroid/app/Activity;

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Luh/d;->b:Ljava/util/List;

    const/4 p1, 0x0

    iput-object p1, p0, Luh/d;->c:Lng/e;

    iput-object p1, p0, Luh/d;->d:Lng/c;

    iput-wide p2, p0, Luh/d;->e:J

    iput-wide p4, p0, Luh/d;->f:J

    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Luh/d;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance p1, La7/b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p1, La7/b;->a:Ljava/lang/Object;

    iput-object p1, p0, Luh/d;->h:La7/b;

    new-instance p1, Lah/r1;

    const/16 p2, 0x11

    invoke-direct {p1, p2}, Lah/r1;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Luh/d;->i:Lcc/n;

    new-instance p1, Lah/m2;

    const/16 p2, 0x14

    invoke-direct {p1, p0, p2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Luh/d;->j:Lcc/n;

    new-instance p1, Landroid/util/LruCache;

    const/16 p2, 0x96

    invoke-direct {p1, p2}, Landroid/util/LruCache;-><init>(I)V

    iput-object p1, p0, Luh/d;->k:Landroid/util/LruCache;

    new-instance p1, Lah/w;

    const/16 p2, 0x13

    invoke-direct {p1, p2}, Lah/w;-><init>(I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Luh/d;->l:Lcc/n;

    return-void
.end method
