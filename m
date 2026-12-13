Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797131643;
	b=ayi0PTZtq97J6K55JoJptnOSK+PqCqOxLbvkgy9UJiYdvK0PzmCEYRyENqW2kVOfH+iI
	 YyiJ0L96QCsljlgu5OxibzXAtxO8Mjgh5tBZbpsfr+KapYWTjZ80jgbfX1u1VxzAp9u0P
	 1iwhuIvSvK1/1zFAQEai6/lvsGw+JareednOLA2Rv0KpEPwL6ORessJjMiC2dePpZZKTU
	 4NSuRa4MVMlS95JQI5XKWzoXRz82k3aO/F6UWXWbCxJ5H9Wh31JLJYVsBQ+CXzmFIu+0P
	 lZSrCmn9gBorh6jxjEep4nmMSlXN/F/Yh1wGJVCHyiewNmpv1EAnmNVaRjf9TOuorpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797131643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=hoSD3HoSTpfQWKWKu48FUwNhzpN/LxyiXCZpcpQMQWI=;
	b=3rw5DhghOXSBYNEQ/781Aeh2aOSAh81p5A7cu8fmlLTJOpqXPPPlwinG031XOrJXwPbf
	 JhfFu7z9a/nKCdz3mRMHd58BY7pFlQFXP/idnaGVQtBig3A5Lq97/aGV5s7XpmLYR8pdW
	 xVcYjTWylL3oMvgpS352xY5CTewC8+F9bbd8KVWC9rr8YyL5qeP+l9LACNoTacymfq5h2
	 9jAKyvQgtXYN87iACtdPKJOFSrowmRpC2tCu/g44Z60FedyR0dMOUch4pKRZnErh3e1Yz
	 pdHhj5dWxWYwUzPqLgMNZc726b2OWKZCCai0hm3dUfnjvqM3fZR+afEjAjMqoFTRmUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igidyrBb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC32606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC32606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igidyrBb
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1e8so1902264a12.3
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 19:14:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797131642; cv=none;
        d=google.com; s=arc-20260327;
        b=pW7qLZr3Tqo6yKiP0NJZajZzWBGmNd23PgUc/UXHer9E2bj9aYtBwte6/N0rtHsYjy
         CAOuyGQ48N13cZb9XP7Cq625Kn4R+opGCiu8eRVQ2xumWaumI6dPO2wU0IdP+eyt2Mw6
         Nq8GpfcTtqVpFXJ9lWstq7FNgV20RJw+UeOMBHBWLv/VzQc3pok4ZVA8Fn31BGRw3MQF
         oj6menQTKdxk3wCS4T8peanL5e5EK2o9PAROKVnpvlq0SZ2SKUHbr+EjVhICimPnWkJ3
         YJN5v4ok8+YymD0O0t+c/Zs39CC0Q5iuXanpMq5Uiq7uiKShSiaBuSR/5OLiIRx3JBvr
         OjFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=hoSD3HoSTpfQWKWKu48FUwNhzpN/LxyiXCZpcpQMQWI=;
        fh=DIGKd+XtsuVXnL9qt1zvIYkQYERAtezgfulxQlXNwuE=;
        b=giZ3Zyh7qO8iPcOuiS9Jn61eEnSN8rm1WxTOumb1Zwzmjzkv9FwEeOrM73SfyVK4Io
         43CKw8WbKIUhNCs6aHkAf6wAhyA2CU9YjZG2UUsS3Ml9uzX5mkzs+Qcrn3fwOA6f6Kto
         p9XknmQWLqNxQMvCPQtMDrgx92p6YVjQHRRKVE9udrLPhZc2u/cS5bGtsHMxBp2SgaMt
         sX+E1O40LmP8IOyiROXN1OhnEGvvb3pbhZ4IOow1Hy6sit+wm7TcXojlEhqNycYR4kr2
         RE8V7tiKn9wrwxHy0/ACFidUw/KMtryUmkWY3qn+fEGiVBPvKTk6/+ByXSCrvtGxy1PV
         1V6w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797131642; x=1797736442; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoSD3HoSTpfQWKWKu48FUwNhzpN/LxyiXCZpcpQMQWI=;
        b=igidyrBbAsACSqhhX0ySgbPw0kRWRlLV6QZYUCiEGKuUe0/VJRIqO3WPNfH55lzKyo
         4MtynDBElNMKPyR0adbUt8cqDpXTilSdaAWW5uq/tkGZx/YltC0r5yKUWyiATfASedm+
         4hPtkwOSBIThWkJFaKXLYBpKxO1I1vyGff9O2b5SWb09AMynT54YpVfDAD95FRRLQnNI
         82f9chmzAK28L1T39fqG1IbQeZ9mKwLUlXIKuyNNco7lDyA/M/SRDy+YBm6tLr14OKqR
         VUXVmmHodZiJgPJyP1/ak7HgjJNuB4aZPPrqb73zRmyws3cdDG+zym1alMdDn8JQIa16
         +x+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797131642; x=1797736442;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hoSD3HoSTpfQWKWKu48FUwNhzpN/LxyiXCZpcpQMQWI=;
        b=yJUKXqdnsZiwFqu92S5XXEl3sqTYqweS/1ZfxozXjN2mfU4764z4gQlWnx0JlVDC2j
         tn7GOsYTFsFr6LFk0hhi19Ws9NvGrRZJ34RPePmBcTFGp1ALa5xCE99/qj9CF13w9w64
         RIiHx65CJEQ5eSAd0LAmyWFf/M18saH/eAhtkJTFhF+YNkgHIbv4/rcIwxwnqu7J1EWC
         dDS4aciGVYfSRtuCVYnPsfCUIawdeUeK6vqh5hVZn3AzmJaFbsS4qwTCzIFqCgY+QKkw
         diQyPNHivATRJwjIgQJiCF7xYhWWZX88axIZdIwXNWrPMe8uKc0Mzut+twIwE5j6wgAK
         6FNw==
X-Gm-Message-State: AB4q+uGV47p71nbGkH6+1SwAm1mI04w4i9memiEKb02byp5IJZd6Oh/Y
	0cqsiGEEtoPW4PqG37MsKaGkL9pF2nzeq4bwuJt5lr6X7hB1WFM68b4KOhMpDR7Dte6j/dCloQ3
	+5UxxAu/DinRDLe1MJFvAYjB7Hg96fAM=
X-Gm-Gg: AZFdTZfyd46RIZTbNeBPDUbKqNZiJDKg7gRjuuw+CIr+PDSRk8gOpsBbv0hPzjRHjum
	FRoD74Cc7SaR5thIm8gE1sQfdIBeYAHO3w6n95H2HVWepFIZxPTJNu19tnnNhaTPRlHfMvGid8F
	vXZNhZPAAVRtXtrxKILFkAZ+09a1w4PXOOsmqe7wZQXfakhIE/Miu6QJNJW5YSh/b2R+DtbX0Rc
	Fy2qxGpiO3QFL+IYczq1XcewNm0Jt3w/wb4Tt9+Q6V5jBmfoAPfTb5xb6SVjStEl4kGbDXQaq1A
	6Fi0VuNaKTuWrpgyBdwOOiP0lE3A2r95B/z0gAmE5Y+zUI/kHDzZN+58EmkrAbQSUHt26uYJ+iA
	1ZahRHUWL/ROO+C1E5/veNKZ8YPiT7pV2wzi7Dqxaipl3FNVihCWrEGRXY1nzFUETkXCSgrgN2y
	4Q94KWx5pPnvkAthEriYoeU1ZDpLuCi4MyMk+ra2iPHmbkI2d8
X-Received: by 2002:a05:6402:1f08:b0:6bc:ab23:6ff7 with SMTP id
 4fb4d7f45d1cf-6c3c6f42f9amr1108858a12.34.1797131641790; Sat, 12 Dec 2026
 19:14:01 -0800 (PST)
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
Date: Sun, 13 Dec 2026 12:13:49 +0900
X-Gm-Features: Aa3M54q3CsDpkDX63R6iwe1hWkUeDaJSCi-7-TvBnpeU7cBg-kTrG9iXsXN4kyg
Message-ID: <CAMrKeeEtVobq=RiLOZkNvTKkM9cLNBUYKgtP4Qf5aBcWm7-PqA@mail.gmail.com>
Subject: [PATCH v3 1/2] iio: afe: rescale: Fix offsets for negative
 fixed-point scales
To: peda@lysator.liu.se, jic23@kernel.org
Cc: linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"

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
---
I found this by reading the code. I have no report of a hardware
failure. The 13 cases reported for v2 ran in a standalone C
harness. With this patch alone, all 58 existing iio-rescale KUnit
cases pass in QEMU on x86_64 and i386.

Changes since v2:
- Split out the tests so the fix can be backported on its own.
- Return -EINVAL for a positive integer with a negative fraction.
  This is a proposed error policy for offset reads only. The scale
  read path is unchanged.

Coevon helped trace rescale_read_raw(). Codex assisted with the
analysis, fix, testing and patch description.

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
@@ -112,7 +113,7 @@ int rescale_process_offset(struct rescale
*rescale, int scale_type,
                           int scale, int scale2, int schan_off,
                           int *val, int *val2)
 {
-       s64 tmp, tmp2;
+       s64 tmp, mult;

        switch (scale_type) {
        case IIO_VAL_FRACTIONAL:
@@ -127,14 +128,18 @@ int rescale_process_offset(struct rescale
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
+               if (scale > 0 && scale2 < 0)
+                       return -EINVAL;
+
+               mult = scale_type == IIO_VAL_INT_PLUS_NANO ? NANO : MICRO;
+
+               /* The integer part carries the sign unless it is zero. */
+               if (scale < 0 && scale2 > 0)
+                       scale2 = -scale2;
+
+               tmp = scale * mult + scale2;
+               *val = div64_s64(rescale->offset * mult, tmp) + schan_off;
                return IIO_VAL_INT;
        default:
                return -EOPNOTSUPP;

base-commit: 239844758791b9204d574c61f67b87e9a08c6b43
