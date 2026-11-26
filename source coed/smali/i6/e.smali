###### Class i6.e (i6.e)
.class public abstract Li6/e;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/x$d;


# instance fields
.field public final a:J

.field public final b:Lc7/l;

.field public final c:I

.field public final d:Lcom/google/android/exoplayer2/Format;

.field public final e:I

.field public final f:Ljava/lang/Object;

.field public final g:J

.field public final h:J

.field public final i:Lc7/b0;


# direct methods
.method public constructor <init>(Lc7/i;Lc7/l;ILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lc7/b0;

    invoke-direct {v0, p1}, Lc7/b0;-><init>(Lc7/i;)V

    iput-object v0, p0, Li6/e;->i:Lc7/b0;

    iput-object p2, p0, Li6/e;->b:Lc7/l;

    iput p3, p0, Li6/e;->c:I

    iput-object p4, p0, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iput p5, p0, Li6/e;->e:I

    iput-object p6, p0, Li6/e;->f:Ljava/lang/Object;

    iput-wide p7, p0, Li6/e;->g:J

    iput-wide p9, p0, Li6/e;->h:J

    sget-object p1, Lg6/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide p1

    iput-wide p1, p0, Li6/e;->a:J

    return-void
.end method
