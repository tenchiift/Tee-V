###### Class n2.c (n2.c)
.class public final Ln2/c;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic c:I


# instance fields
.field public final a:I

.field public final b:Lp2/d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "ConstraintsCmdHandler"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILn2/e;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ln2/c;->a:I

    iget-object p2, p3, Ln2/e;->b:Lw2/a;

    new-instance p3, Lp2/d;

    const/4 v0, 0x0

    invoke-direct {p3, p1, p2, v0}, Lp2/d;-><init>(Landroid/content/Context;Lw2/a;Lp2/c;)V

    iput-object p3, p0, Ln2/c;->b:Lp2/d;

    return-void
.end method
