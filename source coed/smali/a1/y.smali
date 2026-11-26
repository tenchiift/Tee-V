###### Class a1.y (a1.y)
.class public final La1/y;
.super Lic/c;


# instance fields
.field public a:Ljava/lang/Object;

.field public b:La1/r;

.field public c:Lzc/p;

.field public synthetic d:Ljava/lang/Object;

.field public final synthetic e:La1/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/r<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public f:I


# direct methods
.method public constructor <init>(La1/r;Lic/c;)V
    .registers 3

    iput-object p1, p0, La1/y;->e:La1/r;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, La1/y;->d:Ljava/lang/Object;

    iget p1, p0, La1/y;->f:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/y;->f:I

    iget-object p1, p0, La1/y;->e:La1/r;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, La1/r;->b(La1/r;La1/r$a$b;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
