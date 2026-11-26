###### Class a0.d (a0.d)
.class public final La0/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:La0/h;

.field public b:La0/h;

.field public c:La0/h;

.field public d:La0/h;

.field public e:La0/h;

.field public f:La0/h;

.field public g:La0/h;

.field public h:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "La0/h;",
            ">;"
        }
    .end annotation
.end field

.field public i:I

.field public j:I

.field public k:F

.field public final l:I

.field public final m:Z

.field public n:Z

.field public o:Z

.field public p:Z

.field public q:Z


# direct methods
.method public constructor <init>(La0/h;IZ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, La0/d;->k:F

    iput-object p1, p0, La0/d;->a:La0/h;

    iput p2, p0, La0/d;->l:I

    iput-boolean p3, p0, La0/d;->m:Z

    return-void
.end method
