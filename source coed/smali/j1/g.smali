###### Class j1.g (j1.g)
.class public final Lj1/g;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroidx/fragment/app/FragmentActivity$a;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Lj1/g;->a:Landroidx/fragment/app/FragmentActivity$a;

    iget-object v0, v0, Lj1/h;->d:Lj1/p;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->R()V

    return-void
.end method
