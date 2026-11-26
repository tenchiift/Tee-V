###### Class com.google.android.exoplayer2.source.dash.d (com.google.android.exoplayer2.source.dash.d)
.class public final Lcom/google/android/exoplayer2/source/dash/d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final a:Lc7/m;

.field public final b:Lcom/google/android/exoplayer2/source/dash/d$b;

.field public final c:La6/a;

.field public final d:Landroid/os/Handler;

.field public final e:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public f:Lk6/c;

.field public g:Z

.field public h:Z

.field public i:Z


# direct methods
.method public constructor <init>(Lk6/c;Lcom/google/android/exoplayer2/source/dash/d$b;Lc7/m;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d;->f:Lk6/c;

    iput-object p2, p0, Lcom/google/android/exoplayer2/source/dash/d;->b:Lcom/google/android/exoplayer2/source/dash/d$b;

    iput-object p3, p0, Lcom/google/android/exoplayer2/source/dash/d;->a:Lc7/m;

    new-instance p1, Ljava/util/TreeMap;

    invoke-direct {p1}, Ljava/util/TreeMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d;->e:Ljava/util/TreeMap;

    invoke-static {p0}, Ld7/j0;->n(Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d;->d:Landroid/os/Handler;

    new-instance p1, La6/a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d;->c:La6/a;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)Z
    .registers 10

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/source/dash/d;->i:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    goto :goto_41

    :cond_6
    iget v0, p1, Landroid/os/Message;->what:I

    if-eq v0, v1, :cond_c

    const/4 p1, 0x0

    return p1

    :cond_c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/exoplayer2/source/dash/d$a;

    iget-wide v2, p1, Lcom/google/android/exoplayer2/source/dash/d$a;->a:J

    iget-wide v4, p1, Lcom/google/android/exoplayer2/source/dash/d$a;->b:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/d;->e:Ljava/util/TreeMap;

    invoke-virtual {v0, p1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-nez p1, :cond_2e

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v1

    :cond_2e
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    cmp-long p1, v6, v2

    if-lez p1, :cond_41

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_41
    :goto_41
    return v1
.end method

###### Class com.google.android.exoplayer2.source.dash.d.a (com.google.android.exoplayer2.source.dash.d$a)
.class public final Lcom/google/android/exoplayer2/source/dash/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:J


# direct methods
.method public constructor <init>(JJ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/dash/d$a;->a:J

    iput-wide p3, p0, Lcom/google/android/exoplayer2/source/dash/d$a;->b:J

    return-void
.end method

###### Class com.google.android.exoplayer2.source.dash.d.b (com.google.android.exoplayer2.source.dash.d$b)
.class public interface abstract Lcom/google/android/exoplayer2/source/dash/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

###### Class com.google.android.exoplayer2.source.dash.d.c (com.google.android.exoplayer2.source.dash.d$c)
.class public final Lcom/google/android/exoplayer2/source/dash/d$c;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final a:Lg6/z;

.field public final b:Lc5/p0;

.field public final c:Ly5/b;

.field public d:J

.field public final synthetic e:Lcom/google/android/exoplayer2/source/dash/d;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/dash/d;Lc7/m;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->e:Lcom/google/android/exoplayer2/source/dash/d;

    new-instance p1, Lg6/z;

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0, v0, v0}, Lg6/z;-><init>(Lc7/m;Landroid/os/Looper;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    new-instance p1, Lc5/p0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->b:Lc5/p0;

    new-instance p1, Ly5/b;

    invoke-direct {p1}, Ly5/b;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->c:Ly5/b;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->d:J

    return-void
.end method


# virtual methods
.method public final synthetic a(ILd7/x;)V
    .registers 3

    invoke-static {p0, p2, p1}, Landroidx/mediarouter/media/x;->a(Ll5/w;Ld7/x;I)V

    return-void
.end method

.method public final b(Lcom/google/android/exoplayer2/Format;)V
    .registers 3

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    invoke-virtual {v0, p1}, Lg6/z;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void
.end method

.method public final c(ILd7/x;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, p1, p2}, Lg6/z;->c(ILd7/x;)V

    return-void
.end method

.method public final d(JIIILl5/w$a;)V
    .registers 14

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    move-wide v1, p1

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lg6/z;->d(JIIILl5/w$a;)V

    :cond_a
    :goto_a
    iget-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lg6/z;->u(Z)Z

    move-result p1

    if-eqz p1, :cond_8c

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->c:Ly5/b;

    invoke-virtual {p1}, Lf5/g;->f()V

    iget-object p3, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    iget-object p4, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->b:Lc5/p0;

    invoke-virtual {p3, p4, p1, p2, p2}, Lg6/z;->z(Lc5/p0;Lf5/g;IZ)I

    move-result p3

    const/4 p4, -0x4

    if-ne p3, p4, :cond_27

    invoke-virtual {p1}, Lf5/g;->j()V

    goto :goto_28

    :cond_27
    const/4 p1, 0x0

    :goto_28
    if-nez p1, :cond_2b

    goto :goto_a

    :cond_2b
    iget-wide p3, p1, Lf5/g;->e:J

    iget-object p5, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->e:Lcom/google/android/exoplayer2/source/dash/d;

    iget-object p5, p5, Lcom/google/android/exoplayer2/source/dash/d;->c:La6/a;

    invoke-virtual {p5, p1}, Lk7/c;->h(Ly5/b;)Lcom/google/android/exoplayer2/metadata/Metadata;

    move-result-object p1

    if-nez p1, :cond_38

    goto :goto_a

    :cond_38
    iget-object p1, p1, Lcom/google/android/exoplayer2/metadata/Metadata;->a:[Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    aget-object p1, p1, p2

    check-cast p1, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;

    iget-object p2, p1, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;->a:Ljava/lang/String;

    iget-object p5, p1, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;->b:Ljava/lang/String;

    const-string p6, "urn:mpeg:dash:event:2012"

    invoke-virtual {p6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    const-string p2, "1"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_62

    const-string p2, "2"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_62

    const-string p2, "3"

    invoke-virtual {p2, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    :cond_62
    const-wide p5, -0x7fffffffffffffffL    # -4.9E-324

    :try_start_67
    iget-object p1, p1, Lcom/google/android/exoplayer2/metadata/emsg/EventMessage;->e:[B

    invoke-static {p1}, Ld7/j0;->o([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ld7/j0;->H(Ljava/lang/String;)J

    move-result-wide p1
    :try_end_71
    .catch Lc5/c1; {:try_start_67 .. :try_end_71} :catch_72

    goto :goto_74

    :catch_72
    nop

    move-wide p1, p5

    :goto_74
    cmp-long v0, p1, p5

    if-nez v0, :cond_79

    goto :goto_a

    :cond_79
    new-instance p5, Lcom/google/android/exoplayer2/source/dash/d$a;

    invoke-direct {p5, p3, p4, p1, p2}, Lcom/google/android/exoplayer2/source/dash/d$a;-><init>(JJ)V

    iget-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->e:Lcom/google/android/exoplayer2/source/dash/d;

    iget-object p1, p1, Lcom/google/android/exoplayer2/source/dash/d;->d:Landroid/os/Handler;

    const/4 p2, 0x1

    invoke-virtual {p1, p2, p5}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_a

    :cond_8c
    iget-object p1, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    iget-object p2, p1, Lg6/z;->a:Lg6/y;

    monitor-enter p1

    :try_start_91
    iget p3, p1, Lg6/z;->t:I
    :try_end_93
    .catchall {:try_start_91 .. :try_end_93} :catchall_a2

    if-nez p3, :cond_99

    monitor-exit p1

    const-wide/16 p3, -0x1

    goto :goto_9e

    :cond_99
    :try_start_99
    invoke-virtual {p1, p3}, Lg6/z;->g(I)J

    move-result-wide p3
    :try_end_9d
    .catchall {:try_start_99 .. :try_end_9d} :catchall_a2

    monitor-exit p1

    :goto_9e
    invoke-virtual {p2, p3, p4}, Lg6/y;->b(J)V

    return-void

    :catchall_a2
    move-exception v0

    move-object p2, v0

    :try_start_a4
    monitor-exit p1
    :try_end_a5
    .catchall {:try_start_a4 .. :try_end_a5} :catchall_a2

    throw p2
.end method

.method public final e(Lc7/g;IZ)I
    .registers 5

    iget-object v0, p0, Lcom/google/android/exoplayer2/source/dash/d$c;->a:Lg6/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, p1, p2, p3}, Lg6/z;->D(Lc7/g;IZ)I

    move-result p1

    return p1
.end method
