###### Class i9.a (i9.a)
.class public final Li9/a;
.super Lk7/c;


# instance fields
.field public final a:Landroid/graphics/Typeface;

.field public final b:Li9/a$a;

.field public c:Z


# direct methods
.method public constructor <init>(Li9/a$a;Landroid/graphics/Typeface;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Li9/a;->a:Landroid/graphics/Typeface;

    iput-object p1, p0, Li9/a;->b:Li9/a$a;

    return-void
.end method


# virtual methods
.method public final o(I)V
    .registers 3

    iget-boolean p1, p0, Li9/a;->c:Z

    if-nez p1, :cond_b

    iget-object p1, p0, Li9/a;->b:Li9/a$a;

    iget-object v0, p0, Li9/a;->a:Landroid/graphics/Typeface;

    invoke-interface {p1, v0}, Li9/a$a;->a(Landroid/graphics/Typeface;)V

    :cond_b
    return-void
.end method

.method public final p(Landroid/graphics/Typeface;Z)V
    .registers 3

    iget-boolean p2, p0, Li9/a;->c:Z

    if-nez p2, :cond_9

    iget-object p2, p0, Li9/a;->b:Li9/a$a;

    invoke-interface {p2, p1}, Li9/a$a;->a(Landroid/graphics/Typeface;)V

    :cond_9
    return-void
.end method

###### Class i9.a.InterfaceC0248a (i9.a$a)
.class public interface abstract Li9/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Landroid/graphics/Typeface;)V
.end method
