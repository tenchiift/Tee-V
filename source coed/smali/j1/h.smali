###### Class j1.h (j1.h)
.class public abstract Lj1/h;
.super Lk7/c;


# instance fields
.field public final a:Landroidx/fragment/app/FragmentActivity;

.field public final b:Landroidx/fragment/app/FragmentActivity;

.field public final c:Landroid/os/Handler;

.field public final d:Lj1/p;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .registers 3

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/h;->a:Landroidx/fragment/app/FragmentActivity;

    iput-object p1, p0, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    iput-object v0, p0, Lj1/h;->c:Landroid/os/Handler;

    new-instance p1, Lj1/p;

    invoke-direct {p1}, Landroidx/fragment/app/FragmentManager;-><init>()V

    iput-object p1, p0, Lj1/h;->d:Lj1/p;

    return-void
.end method


# virtual methods
.method public abstract s(Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract t()Landroidx/fragment/app/FragmentActivity;
.end method

.method public abstract u()Landroid/view/LayoutInflater;
.end method

.method public abstract v()V
.end method
