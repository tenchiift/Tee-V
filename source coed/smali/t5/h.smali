###### Class t5.h (t5.h)
.class public abstract Lt5/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lt5/d;

.field public b:Ll5/w;

.field public c:Ll5/j;

.field public d:Lt5/f;

.field public e:J

.field public f:J

.field public g:J

.field public h:I

.field public i:I

.field public j:Lt5/h$a;

.field public k:J

.field public l:Z

.field public m:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lt5/d;

    invoke-direct {v0}, Lt5/d;-><init>()V

    iput-object v0, p0, Lt5/h;->a:Lt5/d;

    new-instance v0, Lt5/h$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lt5/h;->j:Lt5/h$a;

    return-void
.end method


# virtual methods
.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lt5/h;->g:J

    return-void
.end method

.method public abstract b(Ld7/x;)J
.end method

.method public abstract c(Ld7/x;JLt5/h$a;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "#3.format"
        }
        result = false
    .end annotation
.end method

.method public d(Z)V
    .registers 6

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_11

    new-instance p1, Lt5/h$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt5/h;->j:Lt5/h$a;

    iput-wide v0, p0, Lt5/h;->f:J

    const/4 p1, 0x0

    iput p1, p0, Lt5/h;->h:I

    goto :goto_14

    :cond_11
    const/4 p1, 0x1

    iput p1, p0, Lt5/h;->h:I

    :goto_14
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lt5/h;->e:J

    iput-wide v0, p0, Lt5/h;->g:J

    return-void
.end method

###### Class t5.h.a (t5.h$a)
.class public final Lt5/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:Lcom/google/android/exoplayer2/Format;

.field public b:Lt5/b$a;

###### Class t5.h.b (t5.h$b)
.class public final Lt5/h$b;
.super Ljava/lang/Object;

# interfaces
.implements Lt5/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# virtual methods
.method public final a(Ll5/i;)J
    .registers 4

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public final b()Ll5/u;
    .registers 4

    new-instance v0, Ll5/u$b;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2}, Ll5/u$b;-><init>(J)V

    return-object v0
.end method

.method public final c(J)V
    .registers 3

    return-void
.end method
