###### Class m1.a (m1.a)
.class public abstract Lm1/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lm1/a;->a:Ljava/util/LinkedHashMap;

    return-void
.end method

###### Class m1.a.C0275a (m1.a$a)
.class public final Lm1/a$a;
.super Lm1/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final b:Lm1/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lm1/a$a;

    invoke-direct {v0}, Lm1/a;-><init>()V

    sput-object v0, Lm1/a$a;->b:Lm1/a$a;

    return-void
.end method

###### Class m1.a.b (m1.a$b)
.class public interface abstract Lm1/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation
