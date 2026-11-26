###### Class we.f (we.f)
.class public final Lwe/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lwe/g;

.field public final b:[I

.field public c:I

.field public d:I

.field public e:I

.field public f:Z

.field public g:Z

.field public h:I

.field public i:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lwe/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lwe/f;->a:Lwe/g;

    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lwe/f;->b:[I

    return-void
.end method


# virtual methods
.method public final a(III)V
    .registers 4

    iput p1, p0, Lwe/f;->c:I

    iput p2, p0, Lwe/f;->d:I

    iput p3, p0, Lwe/f;->e:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lwe/f;->f:Z

    return-void
.end method
