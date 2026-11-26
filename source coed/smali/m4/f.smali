###### Class m4.f (m4.f)
.class public abstract Lm4/f;
.super Ljava/lang/Object;


# instance fields
.field public final b:Lb5/m;

.field public final c:Lm4/c;

.field public d:Li4/m;

.field public e:Li4/f;


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb5/m;

    const v1, 0xfe01

    new-array v1, v1, [B

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lb5/m;-><init>([BI)V

    iput-object v0, p0, Lm4/f;->b:Lb5/m;

    new-instance v0, Lm4/c;

    invoke-direct {v0}, Lm4/c;-><init>()V

    iput-object v0, p0, Lm4/f;->c:Lm4/c;

    return-void
.end method


# virtual methods
.method public abstract b(Li4/b;Li4/j;)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method public e()V
    .registers 6

    iget-object v0, p0, Lm4/f;->c:Lm4/c;

    iget-object v1, v0, Lm4/c;->a:Lm4/e$b;

    const/4 v2, 0x0

    iput v2, v1, Lm4/e$b;->a:I

    const-wide/16 v3, 0x0

    iput-wide v3, v1, Lm4/e$b;->b:J

    iput v2, v1, Lm4/e$b;->c:I

    iput v2, v1, Lm4/e$b;->d:I

    iput v2, v1, Lm4/e$b;->e:I

    iget-object v1, v0, Lm4/c;->b:Lb5/m;

    invoke-virtual {v1}, Lb5/m;->t()V

    const/4 v1, -0x1

    iput v1, v0, Lm4/c;->d:I

    iget-object v0, p0, Lm4/f;->b:Lb5/m;

    invoke-virtual {v0}, Lb5/m;->t()V

    return-void
.end method
