###### Class a1.f0 (a1.f0)
.class public final La1/f0;
.super Lic/c;


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:La1/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/r<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public e:I


# direct methods
.method public constructor <init>(La1/r;Lic/c;)V
    .registers 3

    iput-object p1, p0, La1/f0;->d:La1/r;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, La1/f0;->c:Ljava/lang/Object;

    iget p1, p0, La1/f0;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/f0;->e:I

    sget-object p1, La1/r;->j:Ljava/util/LinkedHashSet;

    iget-object p1, p0, La1/f0;->d:La1/r;

    invoke-virtual {p1, p0}, La1/r;->h(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
