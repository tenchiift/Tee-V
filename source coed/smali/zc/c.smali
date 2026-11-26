###### Class zc.c (zc.c)
.class public final Lzc/c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final synthetic b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field public final a:[Lzc/j0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lzc/j0<",
            "TT;>;"
        }
    .end annotation
.end field

.field private volatile synthetic notCompletedCount$volatile:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-class v0, Lzc/c;

    const-string v1, "notCompletedCount$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/c;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>([Lzc/j0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lzc/j0<",
            "+TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzc/c;->a:[Lzc/j0;

    array-length p1, p1

    iput p1, p0, Lzc/c;->notCompletedCount$volatile:I

    return-void
.end method

###### Class zc.c.a (zc.c$a)
.class public final Lzc/c$a;
.super Lzc/o1;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# static fields
.field public static final synthetic h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field private volatile synthetic _disposer$volatile:Ljava/lang/Object;

.field public final e:Lzc/i;

.field public f:Lzc/s0;

.field public final synthetic g:Lzc/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lzc/c<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-class v0, Ljava/lang/Object;

    const-string v1, "_disposer$volatile"

    const-class v2, Lzc/c$a;

    invoke-static {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, Lzc/c$a;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(Lzc/c;Lzc/i;)V
    .registers 3

    iput-object p1, p0, Lzc/c$a;->g:Lzc/c;

    invoke-direct {p0}, Lzc/o1;-><init>()V

    iput-object p2, p0, Lzc/c$a;->e:Lzc/i;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 7

    iget-object v0, p0, Lzc/c$a;->e:Lzc/i;

    if-eqz p1, :cond_25

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lzc/s;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Lzc/i;->D(Lpc/l;Ljava/lang/Object;)Led/z;

    move-result-object p1

    if-eqz p1, :cond_4a

    invoke-virtual {v0, p1}, Lzc/i;->o(Ljava/lang/Object;)V

    sget-object p1, Lzc/c$a;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lzc/c$b;

    if-eqz p1, :cond_4a

    invoke-virtual {p1}, Lzc/c$b;->b()V

    return-void

    :cond_25
    sget-object p1, Lzc/c;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    iget-object v1, p0, Lzc/c$a;->g:Lzc/c;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I

    move-result p1

    if-nez p1, :cond_4a

    iget-object p1, v1, Lzc/c;->a:[Lzc/j0;

    new-instance v1, Ljava/util/ArrayList;

    array-length v2, p1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    array-length v2, p1

    const/4 v3, 0x0

    :goto_39
    if-ge v3, v2, :cond_47

    aget-object v4, p1, v3

    invoke-interface {v4}, Lzc/j0;->p()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_39

    :cond_47
    invoke-virtual {v0, v1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    :cond_4a
    return-void
.end method

###### Class zc.c.b (zc.c$b)
.class public final Lzc/c$b;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/g;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final a:[Lzc/c$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lzc/c<",
            "TT;>.a;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Lzc/c$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lzc/c$b;->a:[Lzc/c$a;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 2

    invoke-virtual {p0}, Lzc/c$b;->b()V

    return-void
.end method

.method public final b()V
    .registers 5

    iget-object v0, p0, Lzc/c$b;->a:[Lzc/c$a;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_14

    aget-object v3, v0, v2

    iget-object v3, v3, Lzc/c$a;->f:Lzc/s0;

    if-eqz v3, :cond_d

    goto :goto_e

    :cond_d
    const/4 v3, 0x0

    :goto_e
    invoke-interface {v3}, Lzc/s0;->d()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_14
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DisposeHandlersOnCancel["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lzc/c$b;->a:[Lzc/c$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
