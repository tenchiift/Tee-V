###### Class d9.b (d9.b)
.class public final Ld9/b;
.super Ljava/lang/Object;

# interfaces
.implements Li9/a$a;


# instance fields
.field public final synthetic a:Ld9/c;


# direct methods
.method public constructor <init>(Ld9/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld9/b;->a:Ld9/c;

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Typeface;)V
    .registers 3

    iget-object v0, p0, Ld9/b;->a:Ld9/c;

    invoke-virtual {v0, p1}, Ld9/c;->m(Landroid/graphics/Typeface;)Z

    move-result p1

    if-eqz p1, :cond_c

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Ld9/c;->j(Z)V

    :cond_c
    return-void
.end method
