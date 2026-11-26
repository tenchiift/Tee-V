###### Class a1.i0 (a1.i0)
.class public final La1/i0;
.super Lic/c;


# instance fields
.field public a:La1/r;

.field public b:Ljava/io/File;

.field public c:Ljava/io/FileOutputStream;

.field public d:Ljava/io/FileOutputStream;

.field public synthetic e:Ljava/lang/Object;

.field public final synthetic f:La1/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/r<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public g:I


# direct methods
.method public constructor <init>(La1/r;Lic/c;)V
    .registers 3

    iput-object p1, p0, La1/i0;->f:La1/r;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, La1/i0;->e:Ljava/lang/Object;

    iget p1, p0, La1/i0;->g:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/i0;->g:I

    iget-object p1, p0, La1/i0;->f:La1/r;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, La1/r;->j(Ljava/lang/Object;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
