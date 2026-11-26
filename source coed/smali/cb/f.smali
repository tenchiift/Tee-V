###### Class cb.f (cb.f)
.class public final Lcb/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Lab/c;

.field public final c:Lhb/b;

.field public final d:Ldb/b;

.field public final e:Lab/e;

.field public final f:Lcb/i;

.field public final g:Lcb/f$a;

.field public final h:Lcb/c;

.field public i:Lcb/g;

.field public j:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;Lab/c;Lhb/b;Ldb/b;Lab/e;Lcb/i;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcb/f;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    iput-object p2, p0, Lcb/f;->b:Lab/c;

    iput-object p3, p0, Lcb/f;->c:Lhb/b;

    iput-object p4, p0, Lcb/f;->d:Ldb/b;

    iput-object p5, p0, Lcb/f;->e:Lab/e;

    iput-object p6, p0, Lcb/f;->f:Lcb/i;

    new-instance p1, Lcb/f$a;

    invoke-direct {p1, p4}, Lcb/f$a;-><init>(Ldb/b;)V

    iput-object p1, p0, Lcb/f;->g:Lcb/f$a;

    new-instance p1, Lcb/c;

    invoke-direct {p1, p4, p2}, Lcb/c;-><init>(Ldb/b;Lab/c;)V

    iput-object p1, p0, Lcb/f;->h:Lcb/c;

    iput-object p1, p0, Lcb/f;->i:Lcb/g;

    return-void
.end method

###### Class cb.f.a (cb.f$a)
.class public final Lcb/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ldb/b;

.field public b:I

.field public c:I

.field public d:Landroid/view/View;

.field public e:Lcb/d;

.field public f:I


# direct methods
.method public constructor <init>(Ldb/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcb/f$a;->a:Ldb/b;

    const/4 p1, 0x1

    iput p1, p0, Lcb/f$a;->c:I

    sget-object p1, Lcb/d;->b:Lcb/d;

    iput-object p1, p0, Lcb/f$a;->e:Lcb/d;

    const/4 p1, -0x1

    iput p1, p0, Lcb/f$a;->f:I

    return-void
.end method
