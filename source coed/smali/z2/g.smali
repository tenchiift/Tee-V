###### Class z2.g (z2.g)
.class public final Lz2/g;
.super Ljava/lang/Object;


# static fields
.field public static final c:Lz2/g;


# instance fields
.field public final a:Z

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lz2/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lz2/g;-><init>(ZI)V

    sput-object v0, Lz2/g;->c:Lz2/g;

    return-void
.end method

.method public constructor <init>(ZI)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lz2/g;->a:Z

    iput p2, p0, Lz2/g;->b:I

    return-void
.end method
