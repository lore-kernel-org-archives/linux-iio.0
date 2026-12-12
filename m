Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797052049;
	b=aS35P/JR/NsNEwq3+l1RDTxR3XCK3J4cNqv+MJimaHA2zydWSjPyFYNnvSXcKM3ADtOM
	 CD1lsr3Xcq1mSjX2VdQWpyXJKeVQ8Bo52Yyq5abV1WPcHM+V8Zw6eRfO2SFzfC3D3xuE7
	 syulPta398DQmAG65BOvBoe9KkvUb+COss1QScRdtVSiFZVrjuA8Krv8m3G7jiXjgLYZJ
	 D6SenTq8+KmdYP8otNcwvfdr4YfLYY4JaUWEoHsaMwB05I3gRRLrNxrJ6zcY+JOwGZKBq
	 7xU/paoSQWiaLDuTcu3u9hS7Zecd9ijKj+cQheEY4UqOzhisedaT925TiUXXbgw+GgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797052049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ebPm+K5RRNfoOnE9RKCgSGrrOiA1Rq0Y0dJxgRtbOX8=;
	b=Iovud82gPPP6Yq0X4w93jw0YOo8UkybSpySIzY74rUkFE+4N/WQsQa6aNd1cnunR0zUm
	 YQ/R7D+e8QjZ+IoiAXyqGdUnDEBN9pzsyWN42/BEIlC2DmL4SbbLP2WtxouOlSVon6NOC
	 EKjiz0Q8NJ2PgejoG7BkOkPs7Y5DKe1CfZwRFJODjU+/tuBt/x4IuMa7kI59eY/b5363J
	 juASAcv4ZOQrurM/gXCeDibBoICKCwxtcLuPjUwitUJAa4fI22BbMJ0c29cFGlnkVxwVB
	 9Nb9qEup9XCPmwB9OM2kDtJzfVAuNYr/9DrekEz9LaaVc51Wx1eqSA1O3ebcImJcK1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRwZ2wYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3512606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 05:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3512606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRwZ2wYo
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c36a47e20fso277774a12.0
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 21:07:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797052047; cv=none;
        d=google.com; s=arc-20260327;
        b=ZiyYqaExltx3mTX4QRjIloCexIntrcv/d8dsoHIfyU5gaQe3+fOrgAFU8PbC1jmL0O
         fHRqLx5aqlCn9MY3j7Xrx6i0YVPib7Q7URe+sl0D2s7vQlkFjbTtCVTmxTtsA3VR6JzB
         4WGR7mUKD/N7ckSYob4lU8HGfm2k2qXBNy7iW8iMEHXDX7pK+u7P5rg0BNWdwR/xZW/w
         qLUOxsC265ZxAafxr2ibSnvYdXZAEwNwHStdVcudMg88EogxYWk80r/esyL7XWJZB/XO
         CcWE07kdT6hAxi5CpIL6gogUZUGd4qlLzOEiBfO6bicSv2IfEmXZaH6tJFnTHFAF1yKz
         AQeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ebPm+K5RRNfoOnE9RKCgSGrrOiA1Rq0Y0dJxgRtbOX8=;
        fh=DIGKd+XtsuVXnL9qt1zvIYkQYERAtezgfulxQlXNwuE=;
        b=V1Fe4xVACw348uy5CmoYy73kgl0gILdnGDz4atr/EQpjVYbEvugb8UwY1KERDt3fME
         WbGJid1NzXViLQOvgjMOZ+9iyqaPDqW/nu18CYynsATPRNoFgBE/dEJd5YIa++IyBrKV
         jxZtROzqD4gqF1fLIvUKa6PS+sCI7P18oMz4ad+ee+xzr/51c3drIYfzOTpnGdFtBRkV
         SnkEmWOzrOoGxOjb2Bg6RE0x5RzYqUaVZZXXi5uiU6UANY/TM7ayq2z2w7FEXWFQ+KnO
         O82cGinAh2u2/tI4VCyaJsA5BXXNVBzAtV4NUEM+9tkTeon5PMyq4S9aqktg2rhMMxRx
         lV9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797052047; x=1797656847; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ebPm+K5RRNfoOnE9RKCgSGrrOiA1Rq0Y0dJxgRtbOX8=;
        b=BRwZ2wYo8Lw7rfZgCEWoju6V964GO7vuowkT6lpx5lVRloK/PLMzNYI9vfJ6g42KJA
         KzbThSpgnDIZc8QdeLXJQ8FDC96W3Xlar0H+RAZN4SAOt3is9QI4pODGS7SL+0mqBBcH
         Tn2MhSpdPt03m+k+fODnNnb1rmRxDtOY9wX8MAUfV3GRg6D/rUPvSxuRMQI0GeFPzpLS
         4RYtEqaBnlqMNAoewqQv982NzlRaMbf5Qy5acG0zgS/GWfEQR58vquyUa28VuiwXw1fB
         ALHTfQNXvtmgaygvb/R0G6a6V02pQbI4NYgskIeiB5s1IBEiJ6JCJM4pABXqp634AMxT
         wSbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797052047; x=1797656847;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ebPm+K5RRNfoOnE9RKCgSGrrOiA1Rq0Y0dJxgRtbOX8=;
        b=B4hE6Emx6tZ68ZaZsQE05j0490AWCHiU/27OnJ7kLIdW0nHcmkDyiFm6niwxU/6RVw
         kOqmaUPD8SjDjT4JAg4VVD8D996giDU/wJQw1WYIm7Tb27hKs+tdyTv/O2OACkRfDGib
         NoCaLkTMMdbEJz4/LAYaJqXhdSbEXoNjcbpdsf//UnOzbmy0apB8Ai5yrBFlABCqA67e
         lCb6DL7Uxin30etzOu2TG0NUYwPiQllNl/+Qd0GNR9DOWkZzgiKt98VlBUV/uyvC89W5
         MeGmHNE6o0C4jj5VjX1mUH6cgx1U3JgmF1IbIZnk9a7kyWJ6wzyBmoGfj4qY7SZr52kN
         khig==
X-Gm-Message-State: AB4q+uFg+bZZKbvdyubyD5z5dzN8LKQDsztS5vL6DvHDK8lvqQDQxuX6
	RI4fii6nrxkqE8luwevDMXYnb+F9qt677HkOycQ5Ryie8v+o9BPkAmtvOLtp39gm1LIvo3sGa5v
	w77bk4bm9BsygUz4ecxc2duwUlnyX8kU=
X-Gm-Gg: AZFdTZcVS5a9M0jsQ1moc/CnPJseK+jfsuIib+MrBImeMsARZvrrfavXzfka2GjLr+a
	RSp/hUF4I7BkbWEhkyufnrJNQLVCFZi5i7ZFUbJcJapkZecXGM/TRvgXa0IcaYfZE5ShCQ/YT9Z
	9EbP3BJWEmUsu2RbljtTVVkBkruLHIyMPiieJKNhG9tRN149MdbOyReEhrtzjT1iy39ksN895zj
	HabvHY/8rLD68vHpf1NXpfRnYMDehN/9qGxZ2yNJFG86uB5U7g82RU3kv9MaZpRpmFC2RVOgtJB
	BxKMuK4S7q5s2vCJu6xr1dtXzZ0WMbQzNvwtiVlQNXcoiW8ukVIiA8XBk4M3blpVkjV8hnbVDjN
	qVHG5cE4d5pWCFSaxr50ulEwLq3xuigochWUtv3gcDBEZh20wO8f7T2nJ+JnNrJUwSzI7xoouHY
	0mEctSArVN+T14KNPr6ld9cTeTeD1nx5gL4ZUaxizFl8eSbWwc
X-Received: by 2002:a05:6402:13c8:b0:6b7:aca7:2264 with SMTP id
 4fb4d7f45d1cf-6c30c436a79mr678873a12.9.1797052046853; Fri, 11 Dec 2026
 21:07:26 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carson White <carsonwhite060@gmail.com>
Date: Sat, 12 Dec 2026 14:07:14 +0900
X-Gm-Features: Aa3M54pJi8kpAbCX3cLXTFENpL7hOsOPLJmlhzdvOTMGyPYdUo-E0ivPBG4FNxI
Message-ID: <CAMrKeeF+cvYPNNA39pzpyam1OrRjo=B02eQ3YNssqy4LpHJ5Pw@mail.gmail.com>
Subject: [PATCH] iio: afe: rescale: Preserve the sign of fixed-point scales in offsets
To: peda@lysator.liu.se, jic23@kernel.org
Cc: linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"

From: carson white <carsonwhite060@gmail.com>

For IIO_VAL_INT_PLUS_MICRO and IIO_VAL_INT_PLUS_NANO, a negative
integer or fractional part makes the entire scale negative.
rescale_process_offset() instead adds the two signed parts. This
decodes (-1, 500000) in micro units as -0.5 and (1, -500000000)
in nano units as 0.5, although both represent -1.5.

Form the magnitude from both parts and apply the sign once, as
rescale_process_scale() does. Widen the components to s64 before
taking their absolute values.

Add a regression case for each encoding. With a rescaler offset of
6 and a source offset of 1, both should give 1 + 6 / -1.5 = -3.
The old code returned -11 and 13 respectively.

Coevon helped trace the read callback to the two conversion helpers.
Codex assisted with the analysis, fix, tests and commit message.

Fixes: a29c3283653b ("iio: afe: rescale: add offset support")
---
An isolated Clang test ran all 12 offset vectors, including the two
new cases. A separate grid of 2688 inputs had 432 mismatches before
the change and none afterwards. No kernel build, in-kernel KUnit
run or hardware test was performed.

 drivers/iio/afe/iio-rescale.c       | 17 +++++++++--------
 drivers/iio/test/iio-test-rescale.c | 18 ++++++++++++++++++
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/afe/iio-rescale.c b/drivers/iio/afe/iio-rescale.c
index c01292a15a29..10c598b7d1e2 100644
--- a/drivers/iio/afe/iio-rescale.c
+++ b/drivers/iio/afe/iio-rescale.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/units.h>

 #include <linux/iio/afe/rescale.h>
 #include <linux/iio/consumer.h>
@@ -112,7 +113,7 @@ int rescale_process_offset(struct rescale
*rescale, int scale_type,
                           int scale, int scale2, int schan_off,
                           int *val, int *val2)
 {
-       s64 tmp, tmp2;
+       s64 tmp, mult;

        switch (scale_type) {
        case IIO_VAL_FRACTIONAL:
@@ -127,14 +128,14 @@ int rescale_process_offset(struct rescale
*rescale, int scale_type,
                *val = div_s64(tmp, scale) + schan_off;
                return IIO_VAL_INT;
        case IIO_VAL_INT_PLUS_NANO:
-               tmp = (s64)rescale->offset * 1000000000LL;
-               tmp2 = ((s64)scale * 1000000000LL) + scale2;
-               *val = div64_s64(tmp, tmp2) + schan_off;
-               return IIO_VAL_INT;
        case IIO_VAL_INT_PLUS_MICRO:
-               tmp = (s64)rescale->offset * 1000000LL;
-               tmp2 = ((s64)scale * 1000000LL) + scale2;
-               *val = div64_s64(tmp, tmp2) + schan_off;
+               mult = scale_type == IIO_VAL_INT_PLUS_NANO ? NANO : MICRO;
+               /* Either part can carry the sign of the entire scale. */
+               tmp = abs((s64)scale) * mult + abs((s64)scale2);
+               if (scale < 0 || scale2 < 0)
+                       tmp = -tmp;
+
+               *val = div64_s64(rescale->offset * mult, tmp) + schan_off;
                return IIO_VAL_INT;
        default:
                return -EOPNOTSUPP;
diff --git a/drivers/iio/test/iio-test-rescale.c
b/drivers/iio/test/iio-test-rescale.c
index de4a09f432c0..9536d449fc44 100644
--- a/drivers/iio/test/iio-test-rescale.c
+++ b/drivers/iio/test/iio-test-rescale.c
@@ -571,6 +571,24 @@ static const struct rescale_tc_data offset_cases[] = {
                .schan_off = 14,
                .expected_off = "-78", /* -78.50185091745313 */
        },
+       {
+               .name = "negative integer part of IIO_VAL_INT_PLUS_MICRO scale",
+               .offset = 6,
+               .schan_scale_type = IIO_VAL_INT_PLUS_MICRO,
+               .schan_val = -1,
+               .schan_val2 = 500000,
+               .schan_off = 1,
+               .expected_off = "-3",
+       },
+       {
+               .name = "negative fractional part of
IIO_VAL_INT_PLUS_NANO scale",
+               .offset = 6,
+               .schan_scale_type = IIO_VAL_INT_PLUS_NANO,
+               .schan_val = 1,
+               .schan_val2 = -500000000,
+               .schan_off = 1,
+               .expected_off = "-3",
+       },
 };

 static void case_to_desc(const struct rescale_tc_data *t, char *desc)
