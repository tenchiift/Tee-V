###### Class y2.i (y2.i)
.class public final Ly2/i;
.super Lic/c;


# instance fields
.field public a:Ly2/f;

.field public b:Lh3/n;

.field public c:Lh3/g;

.field public d:Ly2/c;

.field public e:Landroid/graphics/Bitmap;

.field public synthetic f:Ljava/lang/Object;

.field public final synthetic g:Ly2/f;

.field public h:I


# direct methods
.method public constructor <init>(Ly2/f;Lic/c;)V
    .registers 3

    iput-object p1, p0, Ly2/i;->g:Ly2/f;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iput-object p1, p0, Ly2/i;->f:Ljava/lang/Object;

    iget p1, p0, Ly2/i;->h:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ly2/i;->h:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Ly2/i;->g:Ly2/f;

    invoke-static {v1, p1, v0, p0}, Ly2/f;->e(Ly2/f;Lh3/g;ILic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
