###### Class z2.q (z2.q)
.class public final Lz2/q;
.super Lic/c;


# instance fields
.field public synthetic a:Ljava/lang/Object;

.field public final synthetic b:Lz2/p;

.field public c:I


# direct methods
.method public constructor <init>(Lz2/p;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lz2/q;->b:Lz2/p;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lz2/q;->a:Ljava/lang/Object;

    iget p1, p0, Lz2/q;->c:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lz2/q;->c:I

    iget-object p1, p0, Lz2/q;->b:Lz2/p;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lz2/p;->d(Landroid/graphics/drawable/Drawable;Lic/c;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method
