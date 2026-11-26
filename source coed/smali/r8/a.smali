###### Class r8.a (r8.a)
.class public final Lr8/a;
.super Lcom/google/android/material/floatingactionbutton/FloatingActionButton$a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/google/android/material/bottomappbar/BottomAppBar;


# direct methods
.method public constructor <init>(Lcom/google/android/material/bottomappbar/BottomAppBar;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lr8/a;->b:Lcom/google/android/material/bottomappbar/BottomAppBar;

    iput p2, p0, Lr8/a;->a:I

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
    .registers 4

    sget v0, Lcom/google/android/material/bottomappbar/BottomAppBar;->i0:I

    iget-object v0, p0, Lr8/a;->b:Lcom/google/android/material/bottomappbar/BottomAppBar;

    iget v1, p0, Lr8/a;->a:I

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomappbar/BottomAppBar;->B(I)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->setTranslationX(F)V

    new-instance v0, Lr8/a$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->j(Lr8/a$a;Z)V

    return-void
.end method

###### Class r8.a.C0331a (r8.a$a)
.class public final Lr8/a$a;
.super Lcom/google/android/material/floatingactionbutton/FloatingActionButton$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final b()V
    .registers 2

    sget v0, Lcom/google/android/material/bottomappbar/BottomAppBar;->i0:I

    return-void
.end method
