###### Class a1.z (a1.z)
.class public final La1/z;
.super Lic/c;


# instance fields
.field public a:La1/r;

.field public b:Ljava/lang/Object;

.field public c:Ljava/io/Serializable;

.field public d:Ljava/lang/Object;

.field public e:La1/b0;

.field public f:Ljava/util/Iterator;

.field public synthetic g:Ljava/lang/Object;

.field public final synthetic h:La1/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/r<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public i:I


# direct methods
.method public constructor <init>(La1/r;Lic/c;)V
    .registers 3

    iput-object p1, p0, La1/z;->h:La1/r;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, La1/z;->g:Ljava/lang/Object;

    iget p1, p0, La1/z;->i:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/z;->i:I

    sget-object p1, La1/r;->j:Ljava/util/LinkedHashSet;

    iget-object p1, p0, La1/z;->h:La1/r;

    invoke-virtual {p1, p0}, La1/r;->d(Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
