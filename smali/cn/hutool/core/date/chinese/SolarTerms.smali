.class public Lcn/hutool/core/date/chinese/SolarTerms;
.super Ljava/lang/Object;
.source "SolarTerms.java"


# static fields
.field private static final S_TERM_INFO:[Ljava/lang/String;

.field private static final TERMS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    const/16 v0, 0xc9

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const v2, 0x24b

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const v3, 0x24c

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/4 v1, 0x2

    const v4, 0x24d

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    const/4 v1, 0x3

    const v5, 0x24e

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/4 v1, 0x4

    const v6, 0x24f

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/4 v1, 0x5

    aput-object v3, v0, v1

    const/4 v1, 0x6

    const v7, 0x250

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/4 v1, 0x7

    aput-object v5, v0, v1

    const/16 v1, 0x8

    aput-object v6, v0, v1

    const/16 v1, 0x9

    aput-object v3, v0, v1

    const/16 v1, 0xa

    aput-object v7, v0, v1

    const/16 v1, 0xb

    aput-object v5, v0, v1

    const/16 v1, 0xc

    aput-object v6, v0, v1

    const/16 v1, 0xd

    const v5, 0x251

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0xe

    const v5, 0x252

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0xf

    const v6, 0x253

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x10

    const v6, 0x254

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x11

    const v8, 0x255

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0x12

    const v8, 0x256

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0x13

    const v8, 0x253

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0x14

    aput-object v6, v0, v1

    const/16 v1, 0x15

    const v8, 0x257

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0x16

    const v9, 0x256

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v0, v1

    const/16 v1, 0x17

    const v9, 0x258

    invoke-static {v9}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v0, v1

    const/16 v1, 0x18

    aput-object v6, v0, v1

    const/16 v1, 0x19

    aput-object v8, v0, v1

    const/16 v1, 0x1a

    aput-object v3, v0, v1

    const/16 v1, 0x1b

    aput-object v4, v0, v1

    const/16 v1, 0x1c

    const v6, 0x259

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x1d

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    aput-object v3, v0, v1

    const/16 v1, 0x1f

    aput-object v4, v0, v1

    const/16 v1, 0x20

    aput-object v6, v0, v1

    const/16 v1, 0x21

    aput-object v2, v0, v1

    const/16 v1, 0x22

    aput-object v3, v0, v1

    const/16 v1, 0x23

    aput-object v7, v0, v1

    const/16 v1, 0x24

    aput-object v6, v0, v1

    const/16 v1, 0x25

    aput-object v2, v0, v1

    const/16 v1, 0x26

    aput-object v3, v0, v1

    const/16 v1, 0x27

    aput-object v7, v0, v1

    const/16 v1, 0x28

    aput-object v6, v0, v1

    const/16 v1, 0x29

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    aput-object v3, v0, v1

    const/16 v1, 0x2b

    aput-object v7, v0, v1

    const/16 v1, 0x2c

    const v4, 0x25a

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    const/16 v1, 0x2d

    const v4, 0x25b

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    const/16 v1, 0x2e

    const v6, 0x25c

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x2f

    aput-object v5, v0, v1

    const/16 v1, 0x30

    const v6, 0x25d

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x31

    const v6, 0x25e

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x32

    const v7, 0x25f

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x33

    aput-object v5, v0, v1

    const/16 v1, 0x34

    const v5, 0x25d

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0x35

    aput-object v6, v0, v1

    const/16 v1, 0x36

    aput-object v8, v0, v1

    const/16 v1, 0x37

    aput-object v3, v0, v1

    const/16 v1, 0x38

    const v5, 0x260

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0x39

    aput-object v6, v0, v1

    const/16 v1, 0x3a

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    aput-object v3, v0, v1

    const/16 v1, 0x3c

    const v5, 0x261

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0x3d

    const v5, 0x262

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0x3e

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    aput-object v3, v0, v1

    const/16 v1, 0x40

    const v7, 0x261

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x41

    aput-object v5, v0, v1

    const/16 v1, 0x42

    aput-object v2, v0, v1

    const/16 v1, 0x43

    aput-object v3, v0, v1

    const/16 v1, 0x44

    const v7, 0x263

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x45

    aput-object v5, v0, v1

    const/16 v1, 0x46

    aput-object v2, v0, v1

    const/16 v1, 0x47

    aput-object v3, v0, v1

    const/16 v1, 0x48

    const v3, 0x263

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x49

    const v3, 0x264

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x4a

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    const v3, 0x265

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x4c

    const v3, 0x266

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x4d

    const v3, 0x267

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x4e

    const v7, 0x268

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x4f

    const v7, 0x269

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x50

    const v7, 0x266

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x51

    aput-object v3, v0, v1

    const/16 v1, 0x52

    aput-object v4, v0, v1

    const/16 v1, 0x53

    const v7, 0x25f

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x54

    const v7, 0x26a

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x55

    const v7, 0x26b

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x56

    aput-object v6, v0, v1

    const/16 v1, 0x57

    const v6, 0x26c

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x58

    const v6, 0x26d

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x59

    const v7, 0x26e

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x5a

    const v7, 0x26f

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x5b

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    aput-object v6, v0, v1

    const/16 v1, 0x5d

    const v7, 0x270

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x5e

    aput-object v5, v0, v1

    const/16 v1, 0x5f

    aput-object v2, v0, v1

    const/16 v1, 0x60

    aput-object v6, v0, v1

    const/16 v1, 0x61

    const v7, 0x271

    invoke-static {v7}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v0, v1

    const/16 v1, 0x62

    aput-object v5, v0, v1

    const/16 v1, 0x63

    aput-object v2, v0, v1

    const/16 v1, 0x64

    aput-object v6, v0, v1

    const/16 v1, 0x65

    aput-object v7, v0, v1

    const/16 v1, 0x66

    aput-object v5, v0, v1

    const/16 v1, 0x67

    aput-object v2, v0, v1

    const/16 v1, 0x68

    aput-object v6, v0, v1

    const/16 v1, 0x69

    aput-object v7, v0, v1

    const/16 v1, 0x6a

    aput-object v3, v0, v1

    const/16 v1, 0x6b

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    const v2, 0x272

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    const v2, 0x273

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    aput-object v3, v0, v1

    const/16 v1, 0x6f

    const v2, 0x268

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x70

    const v2, 0x274

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x71

    const v2, 0x275

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x72

    aput-object v3, v0, v1

    const/16 v1, 0x73

    aput-object v4, v0, v1

    const/16 v1, 0x74

    const v4, 0x276

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    const/16 v1, 0x75

    const v4, 0x277

    invoke-static {v4}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v1

    const/16 v1, 0x76

    const v6, 0x26b

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x77

    const v6, 0x26f

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x78

    const v6, 0x278

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x79

    const v6, 0x279

    invoke-static {v6}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v1

    const/16 v1, 0x7a

    const v8, 0x26e

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0x7b

    const v8, 0x26f

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0x7c

    const v8, 0x27a

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0x7d

    aput-object v6, v0, v1

    const/16 v1, 0x7e

    aput-object v7, v0, v1

    const/16 v1, 0x7f

    aput-object v5, v0, v1

    const/16 v1, 0x80

    aput-object v8, v0, v1

    const/16 v1, 0x81

    aput-object v6, v0, v1

    const/16 v1, 0x82

    aput-object v7, v0, v1

    const/16 v1, 0x83

    aput-object v5, v0, v1

    const/16 v1, 0x84

    aput-object v8, v0, v1

    const/16 v1, 0x85

    aput-object v6, v0, v1

    const/16 v1, 0x86

    aput-object v7, v0, v1

    const/16 v1, 0x87

    aput-object v3, v0, v1

    const/16 v1, 0x88

    aput-object v8, v0, v1

    const/16 v1, 0x89

    aput-object v6, v0, v1

    const/16 v1, 0x8a

    aput-object v7, v0, v1

    const/16 v1, 0x8b

    aput-object v3, v0, v1

    const/16 v1, 0x8c

    aput-object v8, v0, v1

    const/16 v1, 0x8d

    const v5, 0x27b

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0x8e

    const v5, 0x273

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0x8f

    aput-object v3, v0, v1

    const/16 v1, 0x90

    const v5, 0x27c

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0x91

    const v5, 0x27d

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0x92

    aput-object v2, v0, v1

    const/16 v1, 0x93

    aput-object v3, v0, v1

    const/16 v1, 0x94

    const v3, 0x27e

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x95

    const v3, 0x27f

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x96

    aput-object v4, v0, v1

    const/16 v1, 0x97

    const v3, 0x26e

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x98

    const v3, 0x280

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x99

    const v3, 0x27f

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x9a

    aput-object v4, v0, v1

    const/16 v1, 0x9b

    const v3, 0x281

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x9c

    const v3, 0x280

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x9d

    const v3, 0x282

    invoke-static {v3}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v1

    const/16 v1, 0x9e

    aput-object v6, v0, v1

    const/16 v1, 0x9f

    const v5, 0x281

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0xa0

    const v5, 0x283

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0xa1

    aput-object v3, v0, v1

    const/16 v1, 0xa2

    aput-object v6, v0, v1

    const/16 v1, 0xa3

    aput-object v7, v0, v1

    const/16 v1, 0xa4

    const v5, 0x283

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0xa5

    aput-object v3, v0, v1

    const/16 v1, 0xa6

    aput-object v6, v0, v1

    const/16 v1, 0xa7

    aput-object v7, v0, v1

    const/16 v1, 0xa8

    const v5, 0x284

    invoke-static {v5}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    const/16 v1, 0xa9

    aput-object v3, v0, v1

    const/16 v1, 0xaa

    const v8, 0x27b

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0xab

    aput-object v7, v0, v1

    const/16 v1, 0xac

    aput-object v5, v0, v1

    const/16 v1, 0xad

    const v8, 0x285

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0xae

    const v8, 0x27b

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0xaf

    aput-object v2, v0, v1

    const/16 v1, 0xb0

    aput-object v5, v0, v1

    const/16 v1, 0xb1

    const v8, 0x285

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0xb2

    const v8, 0x286

    invoke-static {v8}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v1

    const/16 v1, 0xb3

    aput-object v2, v0, v1

    const/16 v1, 0xb4

    aput-object v5, v0, v1

    const/16 v1, 0xb5

    const v2, 0x287

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xb6

    const v2, 0x288

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xb7

    aput-object v4, v0, v1

    const/16 v1, 0xb8

    const v2, 0x289

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xb9

    const v2, 0x28a

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xba

    const v2, 0x27f

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xbb

    aput-object v4, v0, v1

    const/16 v1, 0xbc

    const v2, 0x28b

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xbd

    const v2, 0x28a

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xbe

    aput-object v3, v0, v1

    const/16 v1, 0xbf

    aput-object v6, v0, v1

    const/16 v1, 0xc0

    const v2, 0x28b

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xc1

    const v2, 0x28c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xc2

    aput-object v3, v0, v1

    const/16 v1, 0xc3

    aput-object v6, v0, v1

    const/16 v1, 0xc4

    const v2, 0x28d

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xc5

    const v2, 0x28e

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xc6

    aput-object v3, v0, v1

    const/16 v1, 0xc7

    aput-object v6, v0, v1

    const/16 v1, 0xc8

    aput-object v7, v0, v1

    sput-object v0, Lcn/hutool/core/date/chinese/SolarTerms;->S_TERM_INFO:[Ljava/lang/String;

    const/16 v0, 0x18

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const v2, 0x28f

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const v2, 0x290

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const v2, 0x291

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const v2, 0x292

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const v2, 0x293

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const v2, 0x294

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const v2, 0x295

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const v2, 0x296

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const v2, 0x297

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const v2, 0x298

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const v2, 0x299

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const v2, 0x29a

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const v2, 0x29b

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const v2, 0x29c

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const v2, 0x29d

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const v2, 0x29e

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const v2, 0x29f

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const v2, 0x2a0

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const v2, 0x2a1

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const v2, 0x2a2

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const v2, 0x2a3

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const v2, 0x2a4

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const v2, 0x2a5

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const v2, 0x2a6

    invoke-static {v2}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    sput-object v0, Lcn/hutool/core/date/chinese/SolarTerms;->TERMS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getTerm(II)I
    .locals 10

    const/4 v0, -0x1

    const/16 v1, 0x76c

    if-lt p0, v1, :cond_4

    const/16 v2, 0x834

    if-le p0, v2, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v2, 0x1

    if-lt p1, v2, :cond_4

    const/16 v3, 0x18

    if-le p1, v3, :cond_1

    goto :goto_2

    :cond_1
    sget-object v0, Lcn/hutool/core/date/chinese/SolarTerms;->S_TERM_INFO:[Ljava/lang/String;

    sub-int/2addr p0, v1

    aget-object p0, v0, p0

    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/Integer;

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v0, :cond_2

    mul-int/lit8 v6, v5, 0x5

    add-int/lit8 v7, v5, 0x1

    mul-int/lit8 v8, v7, 0x5

    invoke-virtual {p0, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0x10

    invoke-static {v6, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v5

    move v5, v7

    goto :goto_0

    :cond_2
    new-array p0, v3, [Ljava/lang/String;

    move v3, v4

    :goto_1
    if-ge v3, v0, :cond_3

    mul-int/lit8 v5, v3, 0x4

    aget-object v6, v1, v3

    invoke-virtual {v6}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    aput-object v6, p0, v5

    add-int/lit8 v6, v5, 0x1

    aget-object v7, v1, v3

    invoke-virtual {v7}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x3

    invoke-virtual {v7, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    aput-object v7, p0, v6

    add-int/lit8 v6, v5, 0x2

    aget-object v7, v1, v3

    invoke-virtual {v7}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x4

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    aput-object v7, p0, v6

    add-int/2addr v5, v8

    aget-object v6, v1, v3

    invoke-virtual {v6}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v9, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    aput-object v6, p0, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    sub-int/2addr p1, v2

    aget-object p0, p0, p1

    invoke-static {p0}, Lcn/hutool/core/util/NumberUtil;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_4
    :goto_2
    return v0
.end method

.method public static getTerm(III)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;

    move-result-object p0

    invoke-static {p0}, Lcn/hutool/core/date/chinese/SolarTerms;->getTerm(Ljava/time/LocalDate;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTerm(Lcn/hutool/core/date/ChineseDate;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lcn/hutool/core/date/ChineseDate;->getTerm()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTerm(Ljava/time/LocalDate;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/time/LocalDate;->getYear()I

    move-result v0

    invoke-virtual {p0}, Ljava/time/LocalDate;->getMonthValue()I

    move-result v1

    invoke-virtual {p0}, Ljava/time/LocalDate;->getDayOfMonth()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcn/hutool/core/date/chinese/SolarTerms;->getTermInternal(III)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTerm(Ljava/util/Date;)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Lcn/hutool/core/date/DateUtil;->date(Ljava/util/Date;)Lcn/hutool/core/date/DateTime;

    move-result-object p0

    invoke-virtual {p0}, Lcn/hutool/core/date/DateTime;->year()I

    move-result v0

    invoke-virtual {p0}, Lcn/hutool/core/date/DateTime;->month()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Lcn/hutool/core/date/DateTime;->dayOfMonth()I

    move-result p0

    invoke-static {v0, v1, p0}, Lcn/hutool/core/date/chinese/SolarTerms;->getTermInternal(III)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getTermInternal(III)Ljava/lang/String;
    .locals 8

    const/16 v0, 0x76c

    if-lt p0, v0, :cond_3

    const/16 v1, 0x834

    if-gt p0, v1, :cond_3

    sget-object v1, Lcn/hutool/core/date/chinese/SolarTerms;->S_TERM_INFO:[Ljava/lang/String;

    sub-int/2addr p0, v0

    aget-object p0, v1, p0

    add-int/lit8 v0, p1, 0x1

    const/4 v1, 0x2

    div-int/2addr v0, v1

    add-int/lit8 v2, v0, -0x1

    mul-int/lit8 v3, v2, 0x5

    mul-int/lit8 v0, v0, 0x5

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x4

    new-array v3, v0, [Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v4

    const/4 v6, 0x3

    invoke-virtual {p0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v5

    invoke-virtual {p0, v6, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v3, v1

    const/4 v7, 0x6

    invoke-virtual {p0, v0, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v3, v6

    and-int/lit8 p0, p1, 0x1

    if-ne p0, v5, :cond_0

    move v1, v4

    :cond_0
    aget-object p0, v3, v1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ne p2, p0, :cond_1

    sget-object p0, Lcn/hutool/core/date/chinese/SolarTerms;->TERMS:[Ljava/lang/String;

    mul-int/2addr v2, v0

    add-int/2addr v2, v1

    aget-object p0, p0, v2

    return-object p0

    :cond_1
    add-int/lit8 p0, v1, 0x1

    aget-object p0, v3, p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ne p2, p0, :cond_2

    sget-object p0, Lcn/hutool/core/date/chinese/SolarTerms;->TERMS:[Ljava/lang/String;

    mul-int/2addr v2, v0

    add-int/2addr v2, v1

    add-int/2addr v2, v5

    aget-object p0, p0, v2

    return-object p0

    :cond_2
    const-string p0, ""

    return-object p0

    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const p1, 0x2a7

    invoke-static {p1}, Lv/m/p;->abcdstr(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
