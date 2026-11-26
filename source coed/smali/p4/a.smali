###### Class p4.a (p4.a)
.class public final Lp4/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:[B

.field public final b:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Lp4/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lp4/c;

.field public d:Lp4/d$a;

.field public e:I

.field public f:I

.field public g:J


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8

    new-array v0, v0, [B

    iput-object v0, p0, Lp4/a;->a:[B

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lp4/a;->b:Ljava/util/Stack;

    new-instance v0, Lp4/c;

    invoke-direct {v0}, Lp4/c;-><init>()V

    iput-object v0, p0, Lp4/a;->c:Lp4/c;

    return-void
.end method


# virtual methods
.method public final a(Li4/b;I)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Lp4/a;->a:[B

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, p2, v1}, Li4/b;->e([BIIZ)Z

    const-wide/16 v2, 0x0

    :goto_8
    if-ge v1, p2, :cond_16

    const/16 p1, 0x8

    shl-long/2addr v2, p1

    aget-byte p1, v0, v1

    and-int/lit16 p1, p1, 0xff

    int-to-long v4, p1

    or-long/2addr v2, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_16
    return-wide v2
.end method

###### Class p4.a.C0302a (p4.a$a)
.class public final Lp4/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:J


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lp4/a$a;->a:I

    iput-wide p2, p0, Lp4/a$a;->b:J

    return-void
.end method
