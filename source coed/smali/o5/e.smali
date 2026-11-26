###### Class o5.e (o5.e)
.class public final Lo5/e;
.super Lo5/d;


# instance fields
.field public final b:Ld7/x;

.field public final c:Ld7/x;

.field public d:I

.field public e:Z

.field public f:Z

.field public g:I


# direct methods
.method public constructor <init>(Ll5/w;)V
    .registers 3

    invoke-direct {p0, p1}, Lo5/d;-><init>(Ll5/w;)V

    new-instance p1, Ld7/x;

    sget-object v0, Ld7/t;->a:[B

    invoke-direct {p1, v0}, Ld7/x;-><init>([B)V

    iput-object p1, p0, Lo5/e;->b:Ld7/x;

    new-instance p1, Ld7/x;

    const/4 v0, 0x4

    invoke-direct {p1, v0}, Ld7/x;-><init>(I)V

    iput-object p1, p0, Lo5/e;->c:Ld7/x;

    return-void
.end method
