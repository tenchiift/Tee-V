###### Class androidx.fragment.app.g (androidx.fragment.app.g)
.class public abstract Landroidx/fragment/app/g;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/g$a;",
            ">;"
        }
    .end annotation
.end field

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:Z

.field public h:Ljava/lang/String;

.field public i:I

.field public j:Ljava/lang/CharSequence;

.field public k:I

.field public l:Ljava/lang/CharSequence;

.field public m:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public n:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public o:Z

.field public p:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# virtual methods
.method public final b(Landroidx/fragment/app/g$a;)V
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v0, p0, Landroidx/fragment/app/g;->b:I

    iput v0, p1, Landroidx/fragment/app/g$a;->d:I

    iget v0, p0, Landroidx/fragment/app/g;->c:I

    iput v0, p1, Landroidx/fragment/app/g$a;->e:I

    iget v0, p0, Landroidx/fragment/app/g;->d:I

    iput v0, p1, Landroidx/fragment/app/g$a;->f:I

    iget v0, p0, Landroidx/fragment/app/g;->e:I

    iput v0, p1, Landroidx/fragment/app/g$a;->g:I

    return-void
.end method

.method public abstract c(ILandroidx/fragment/app/c;Ljava/lang/String;I)V
.end method

.method public final d(ILandroidx/fragment/app/c;)V
    .registers 5

    if-eqz p1, :cond_8

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1, v0}, Landroidx/fragment/app/g;->c(ILandroidx/fragment/app/c;Ljava/lang/String;I)V

    return-void

    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Must use non-zero containerViewId"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class androidx.fragment.app.g.a (androidx.fragment.app.g$a)
.class public final Landroidx/fragment/app/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:Landroidx/fragment/app/c;

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Landroidx/lifecycle/k$b;

.field public i:Landroidx/lifecycle/k$b;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(ILandroidx/fragment/app/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/fragment/app/g$a;->a:I

    iput-object p2, p0, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/fragment/app/g$a;->c:Z

    sget-object p1, Landroidx/lifecycle/k$b;->e:Landroidx/lifecycle/k$b;

    iput-object p1, p0, Landroidx/fragment/app/g$a;->h:Landroidx/lifecycle/k$b;

    iput-object p1, p0, Landroidx/fragment/app/g$a;->i:Landroidx/lifecycle/k$b;

    return-void
.end method

.method public constructor <init>(ILandroidx/fragment/app/c;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Landroidx/fragment/app/g$a;->a:I

    iput-object p2, p0, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/g$a;->c:Z

    sget-object p1, Landroidx/lifecycle/k$b;->e:Landroidx/lifecycle/k$b;

    iput-object p1, p0, Landroidx/fragment/app/g$a;->h:Landroidx/lifecycle/k$b;

    iput-object p1, p0, Landroidx/fragment/app/g$a;->i:Landroidx/lifecycle/k$b;

    return-void
.end method
