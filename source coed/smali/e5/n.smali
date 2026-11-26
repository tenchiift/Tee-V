###### Class e5.n (e5.n)
.class public final Le5/n;
.super Ljava/lang/Object;


# instance fields
.field public final a:Le5/n$a;

.field public b:I

.field public c:J

.field public d:J

.field public e:J

.field public f:J


# direct methods
.method public constructor <init>(Landroid/media/AudioTrack;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_14

    new-instance v0, Le5/n$a;

    invoke-direct {v0, p1}, Le5/n$a;-><init>(Landroid/media/AudioTrack;)V

    iput-object v0, p0, Le5/n;->a:Le5/n$a;

    invoke-virtual {p0}, Le5/n;->a()V

    return-void

    :cond_14
    const/4 p1, 0x0

    iput-object p1, p0, Le5/n;->a:Le5/n$a;

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Le5/n;->b(I)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Le5/n;->a:Le5/n$a;

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Le5/n;->b(I)V

    :cond_8
    return-void
.end method

.method public final b(I)V
    .registers 8

    iput p1, p0, Le5/n;->b:I

    const-wide/16 v0, 0x2710

    if-eqz p1, :cond_27

    const/4 v2, 0x1

    if-eq p1, v2, :cond_24

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1e

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1e

    const/4 v0, 0x4

    if-ne p1, v0, :cond_18

    const-wide/32 v0, 0x7a120

    iput-wide v0, p0, Le5/n;->d:J

    return-void

    :cond_18
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_1e
    const-wide/32 v0, 0x989680

    iput-wide v0, p0, Le5/n;->d:J

    return-void

    :cond_24
    iput-wide v0, p0, Le5/n;->d:J

    return-void

    :cond_27
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Le5/n;->e:J

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Le5/n;->f:J

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    iput-wide v2, p0, Le5/n;->c:J

    iput-wide v0, p0, Le5/n;->d:J

    return-void
.end method

###### Class e5.n.a (e5.n$a)
.class public final Le5/n$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/media/AudioTrack;

.field public final b:Landroid/media/AudioTimestamp;

.field public c:J

.field public d:J

.field public e:J


# direct methods
.method public constructor <init>(Landroid/media/AudioTrack;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le5/n$a;->a:Landroid/media/AudioTrack;

    new-instance p1, Landroid/media/AudioTimestamp;

    invoke-direct {p1}, Landroid/media/AudioTimestamp;-><init>()V

    iput-object p1, p0, Le5/n$a;->b:Landroid/media/AudioTimestamp;

    return-void
.end method
