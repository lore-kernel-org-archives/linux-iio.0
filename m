Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135378;
	b=UfPucAeoWsYv82qZuhMyx8I/1p9ZkTzp/YuOph/tElL6bTS2xbXRhzxCN3MjsU44ubHD
	 bBKHw0YIvu0MnGsVhjOh5d1EsQI2M9Jwo9bGyO2AOxyYhrlQfItKxnOUD9ZrY/nUyJ9xs
	 G7+helOpBVK4NZgh9e8ydCt4+ifWCJeGK4PIWc22fTdsaP02QnOThP5Wv0v9mY5T1g1Bc
	 sctEVwUTw81Zk9er+3SI2X5Z7FIs4FYk9IP2bN/+kINm05TjxQnANr0d8dM57hcKOjm7c
	 g5kxGY3HF5b+CdJ6wnwZfOmebinGQ9i7BGDaJwG28QV/ZrvtBoqv6fZ/VaAbHAqJI0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WTila83gQib9ez0GeWhFV/nNyoo+b8VwMcUBCgDaUVc=;
	b=AH2/xJCjyyQRIcZJKdlBpgah+bT848HNja2ljBWT6jumNRdcAnmIayrP2jamb0h/hhtO
	 ept7P/CnE2THEV3nrxfOUGRAeau4aPSDFWJm7QynnoHZ/ycUt2NLkB82blunqY3aJ0EfN
	 13YOXxRTFG7GrMon1ZUj6UeCcxF6QhHqSCChGq9srs6/Qupiq2ooOu6ttoE7QolRgMIih
	 hvOBixjZx+uRGCYMwPpd7kSb58Wk7KvxhiZdRwqnMBjtu0igJExFAiazEkXV37LB7989+
	 bDrJU2AH43VEuj6DXHUkIRSgy97I4yWmwaA3MU294wGu1U0YKI9bY1/IrqDktzCr+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3oEjM32;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8A0606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 04:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3oEjM32
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso3278699eec.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 20:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797135377; x=1797740177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WTila83gQib9ez0GeWhFV/nNyoo+b8VwMcUBCgDaUVc=;
        b=C3oEjM32obux6UT/3GZ9Xt8sMLaDzvO9vIdOGjT25+t+nYDwznubuNHKOqMQ7iIBef
         CPsD/Ngt5qB/thJAZiuR36HQFzU63LzBzUGPd2HuFoo/1HcX1WaDFrJqevgbt4cKVak/
         AdNgktM6Vl3nIgIdnTe+jrk5oL37b3iqxtnTcu526uym4zKDxoka65pxb5PNY6EV8Xto
         txL7HRKb9dxnhwk/G31aM0JNduaWAkWv+Gb9o8GFAzHWG0D8PhArQiqL/uoQBihVtDwf
         V7JnY/aediEt61oNbwfpPHs2zwMr2uEoeBjw+bO3AOpu98hnorEaaacY95zwH1++63/Y
         QWnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797135377; x=1797740177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WTila83gQib9ez0GeWhFV/nNyoo+b8VwMcUBCgDaUVc=;
        b=A0ljwNNbsAyc3Ck2CEim3M6/2ihUbAaW+5e65xBNXFmzQVJZOkPbuMercbGeMay2U4
         eUm7LhHeEHtwKuR2JOWjYQayzYJdAdT9UmAgx0e4o3XP8/v6qt7Z+8VTT46hI17RK93f
         RlSGy+WdUi043R5yhN2XW8Hjs+KN5sPoYhfk35GI54tUinDRxvwho71zwaN4SKFkCxN6
         LLvPWhohDywXXFBudgIXcVQ99wmaicvHTLSNYkfgKjRk6pHzfIEjHPysvV57QywGlNaG
         14R3ba1J6NVFHwPTY7+sybVuQCH87O88LlcXn3lObQWccVswIVjtFggoTkf2dDemYZAb
         C5fg==
X-Gm-Message-State: APuU4Z+69cYzyBw6BFl+b5OT+bAtXNHoJ1ey7PG3fcCftX7aA8DaPDwN
	l+//TNcIJ5vxqeYzGscvwY/1P6Vbl2q3nacTXAemZ5oS/McqMYkqeId3
X-Gm-Gg: AZFdTZceanGZPwA+2ivrB7Pc+nYuN8Gt5Ioplby3t0J2wZDzyks4HfgSJQY3kji70Hm
	5bgCafkm2QVJvjB4ZF2CczXBAQ1eZUX1TDNN9qemwB6SucloPkD13djVP/rftlBt5CoUfFxQikw
	84W7ISJe8Xv7xGsrQlOQgic44KJ76BW/VMTZogeJXSyBKnT3DW08S6cGKbHWUYRPf1DzQBgFgvy
	N5w5XR0NeNI1yVRgEDzko8p5/vPpIEpCKHrcSKbAocoeioshzSZf6yLc6Hym20UWN070B0lV2AE
	azhgXNGWV37JZwnXCFrx31CwFNU7lE7Nmou7dhW6lf7M2JNUd5WVv+RP7tDhnqGE/uJ4/E3A3Jt
	yK8cm459pPHSLt6lz8b/F3e+WFsuQ3JAzBAzFC/mhv0dWpbPrqYe8H7XdnzqF846KKvW1uu9661
	ZSkiVb/7hJdKTdAjJFyE8A0kpyggjy/IIfRU5izeN4NU8B4wKT3uY/yZF9Wv6Jcc2nTDLuy8p6C
	ZLsafXYmz8/tuGrvIhS534DC3IOvE1X2EoDYv72Py8gWst1Oa5eSwDEGyr5cE709pZSeFmDkYS1
	D8Ew5vpZqfmGDUUs8cKrfMaZo65FE0tnQNKcMc6+9jTchRj+zsJSZRPs8kSsh5XHuKZaxWsCeU3
	mUjZEI7Sotsj75iIQhnH1+F7YwDmEGeDDr7y2eJ45ltS3C8GjkQ==
X-Received: by 2002:a05:7300:f10a:b0:383:f646:9feb with SMTP id 5a478bee46e88-389fc804e0bmr2564558eec.2.1797135376990;
        Sat, 12 Dec 2026 20:16:16 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.76.86.99])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm13445065eec.20.2026.12.12.20.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 20:16:16 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: peda@lysator.liu.se,
	jic23@kernel.org
Cc: linux-iio@vger.kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	liambeguin@gmail.com
Subject: [PATCH v4 1/2] iio: afe: rescale: Fix offsets for negative fixed-point scales
Date: Sun, 13 Dec 2026 13:15:56 +0900
Message-ID: <20261213041557.180-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

For IIO_VAL_INT_PLUS_MICRO and IIO_VAL_INT_PLUS_NANO, a negative
integer part sets the sign of the entire scale. For example,
iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in micro units.

rescale_process_offset() adds the positive fraction to the negative
integer part and ends up dividing by -0.5. With a rescaler offset of
6 and a source offset of 1, the reported offset is then -11 instead
of 1 + 6 / -1.5 = -3.

Use a common divisor calculation for both formats. Negate a positive
fraction when the integer part is negative. When the integer part is
zero, keep the sign of the fraction so that -0.5 still works.

Reject a positive integer part paired with a negative fraction.
This is an invalid encoding and subtracting the fraction would
silently produce an offset for a different scale.

Fixes: a29c3283653b ("iio: afe: rescale: add offset support")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Changes in v4:
- Restore tabs and unwrapped diff headers lost in transit in v3.
- Use git send-email so the second patch follows the first.
  There are no code or test changes since v3.

I found this by reading the code. I have no report of a hardware
failure. The 13 cases reported for v2 ran in a standalone C
harness. With this patch alone, all 58 existing iio-rescale KUnit
cases pass in QEMU on x86_64 and i386.

Changes in v3:
- Split out the tests so the fix can be backported on its own.
- Return -EINVAL for a positive integer with a negative fraction.
  This is a proposed error policy for offset reads only. The scale
  read path is unchanged.

Coevon helped trace rescale_read_raw(). Codex assisted with the
analysis, fix, testing and patch description.

v3: https://lore.kernel.org/r/CAMrKeeEtVobq=RiLOZkNvTKkM9cLNBUYKgtP4Qf5aBcWm7-PqA@mail.gmail.com
v2: https://lore.kernel.org/r/CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com

 drivers/iio/afe/iio-rescale.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/afe/iio-rescale.c b/drivers/iio/afe/iio-rescale.c
index c01292a15a29..24bb86333391 100644
--- a/drivers/iio/afe/iio-rescale.c
+++ b/drivers/iio/afe/iio-rescale.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
+#include <linux/units.h>
 
 #include <linux/iio/afe/rescale.h>
 #include <linux/iio/consumer.h>
@@ -112,7 +113,7 @@ int rescale_process_offset(struct rescale *rescale, int scale_type,
 			   int scale, int scale2, int schan_off,
 			   int *val, int *val2)
 {
-	s64 tmp, tmp2;
+	s64 tmp, mult;
 
 	switch (scale_type) {
 	case IIO_VAL_FRACTIONAL:
@@ -127,14 +128,18 @@ int rescale_process_offset(struct rescale *rescale, int scale_type,
 		*val = div_s64(tmp, scale) + schan_off;
 		return IIO_VAL_INT;
 	case IIO_VAL_INT_PLUS_NANO:
-		tmp = (s64)rescale->offset * 1000000000LL;
-		tmp2 = ((s64)scale * 1000000000LL) + scale2;
-		*val = div64_s64(tmp, tmp2) + schan_off;
-		return IIO_VAL_INT;
 	case IIO_VAL_INT_PLUS_MICRO:
-		tmp = (s64)rescale->offset * 1000000LL;
-		tmp2 = ((s64)scale * 1000000LL) + scale2;
-		*val = div64_s64(tmp, tmp2) + schan_off;
+		if (scale > 0 && scale2 < 0)
+			return -EINVAL;
+
+		mult = scale_type == IIO_VAL_INT_PLUS_NANO ? NANO : MICRO;
+
+		/* The integer part carries the sign unless it is zero. */
+		if (scale < 0 && scale2 > 0)
+			scale2 = -scale2;
+
+		tmp = scale * mult + scale2;
+		*val = div64_s64(rescale->offset * mult, tmp) + schan_off;
 		return IIO_VAL_INT;
 	default:
 		return -EOPNOTSUPP;

base-commit: 239844758791b9204d574c61f67b87e9a08c6b43
