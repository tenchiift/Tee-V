###### Class ze.g (ze.g)
.class public final Lze/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field public static final c:Lze/g;

.field public static final d:Lze/g;

.field public static final e:Lze/g;

.field public static final f:Lze/g;

.field public static final g:Lze/g;

.field public static final h:Lze/g;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lze/g;

    const-string v1, "FATAL"

    const/16 v2, 0x2328

    invoke-direct {v0, v1, v2}, Lze/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lze/g;->c:Lze/g;

    new-instance v0, Lze/g;

    const-string v1, "ERROR"

    const/16 v2, 0x1770

    invoke-direct {v0, v1, v2}, Lze/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lze/g;->d:Lze/g;

    new-instance v0, Lze/g;

    const-string v1, "WARNING"

    const/16 v2, 0x1388

    invoke-direct {v0, v1, v2}, Lze/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lze/g;->e:Lze/g;

    new-instance v0, Lze/g;

    const-string v1, "NOTICE"

    const/16 v2, 0xfa0

    invoke-direct {v0, v1, v2}, Lze/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lze/g;->f:Lze/g;

    new-instance v0, Lze/g;

    const-string v1, "INFO"

    const/16 v2, 0xbb8

    invoke-direct {v0, v1, v2}, Lze/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lze/g;->g:Lze/g;

    new-instance v0, Lze/g;

    const-string v1, "DEBUG"

    const/16 v2, 0x7d0

    invoke-direct {v0, v1, v2}, Lze/g;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lze/g;->h:Lze/g;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lze/g;->a:Ljava/lang/String;

    iput p2, p0, Lze/g;->b:I

    return-void
.end method


# virtual methods
.method public final compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lze/g;

    iget v0, p0, Lze/g;->b:I

    iget p1, p1, Lze/g;->b:I

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lze/g;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lze/g;->a:Ljava/lang/String;

    return-object v0
.end method
