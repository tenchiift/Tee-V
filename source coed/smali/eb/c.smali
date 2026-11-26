###### Class eb.c (eb.c)
.class public final Leb/c;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

.field public final b:Landroid/util/SparseIntArray;

.field public final c:Landroid/util/SparseIntArray;

.field public final d:Landroid/util/SparseIntArray;


# direct methods
.method public constructor <init>(Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Leb/c;->a:Lcom/rubensousa/dpadrecyclerview/layoutmanager/PivotLayoutManager;

    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Leb/c;->b:Landroid/util/SparseIntArray;

    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Leb/c;->c:Landroid/util/SparseIntArray;

    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Leb/c;->d:Landroid/util/SparseIntArray;

    return-void
.end method
