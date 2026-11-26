###### Class a1.c0 (a1.c0)
.class public final La1/c0;
.super Lic/c;


# instance fields
.field public a:La1/r;

.field public synthetic b:Ljava/lang/Object;

.field public final synthetic c:La1/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/r<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public d:I


# direct methods
.method public constructor <init>(La1/r;Lic/c;)V
    .registers 3

    iput-object p1, p0, La1/c0;->c:La1/r;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, La1/c0;->b:Ljava/lang/Object;

    iget p1, p0, La1/c0;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/c0;->d:I

    sget-object p1, La1/r;->j:Ljava/util/LinkedHashSet;

    iget-object p1, p0, La1/c0;->c:La1/r;

    invoke-virtual {p1, p0}, La1/r;->e(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
