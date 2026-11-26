###### Class x3.l (x3.l)
.class public final Lx3/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/concurrent/Executor;

.field public final b:Ly3/c;

.field public final c:Lx3/m;

.field public final d:Lz3/b;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;Ly3/c;Lx3/m;Lz3/b;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx3/l;->a:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Lx3/l;->b:Ly3/c;

    iput-object p3, p0, Lx3/l;->c:Lx3/m;

    iput-object p4, p0, Lx3/l;->d:Lz3/b;

    return-void
.end method
