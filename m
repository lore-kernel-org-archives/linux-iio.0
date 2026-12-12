Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089698;
	b=f7bVNsn4F7wqe10cOnMMkrO3nqRFRt+ATlc9D3XURX50KyFjvrYExA7yfTs9prOOh+9d
	 ZCPVHvpsiNRtS2/tjJpUwSJ3Ghz1B9xdBJqzF8sENjW9ifuqCAyUZV9y931XeYRbAEV94
	 dQ/nE5IhISE5pEiFlokZOu00IEBaROeo2zLmwBYiV+QUPZLsU//EYRhEwvB6P9lyYlheZ
	 3slJVYwUoFi7TCbbWAVWkPmWfLFfyEMgCanfFoIIbgKfOn6mdO15sMDhuHRtHLzToTQnR
	 e7jU22q9yQDi9LvHMdiPWuB+0nZ3OKcjGogm/ce/ZAqKSvfv48FmrHVmKRmTqQP3p2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Z0MwF3IWZ5y7dBC6nWqZNwsscSC2ZMHMa+Xj4jqsRek=;
	b=pWB1F9BU0bZ4pjDP4sjHjRU2ggmVJMNoSmbZFA2Wg4jx9Q6hIQn9jbTuSokhKtAdXJHF
	 aJ1Yaloqj0ACJ1LpWvNpQlFpPBbXRQK8yLW3VE6wZHibkiP2IK7y0sPpcNox+tonEf7VR
	 CVGNtdwb411dGW2mdK+NuM2d0j12S+lq68WrQJ5Q9mXRr+dEQR/eGUKwkJuohNCZzndKa
	 kDhZB2uh2RMYcxeNdpu0QRE00TUu5IBQr1liEMI914zZsxPduJ5D/IojcVaE1KI+tyfcU
	 N02zjvTzFhb/Anx58tolcwZFxWX0rCwVOVE1r25kM3wa0GHi5/4azijngiCrrB8by2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1vZb8au;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823B6606A31A
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 15:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P1vZb8au
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2129702a12.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 07:34:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089697; cv=none;
        d=google.com; s=arc-20260327;
        b=RJeawtsk/JoEmsgC4YuWpiQOtWCRc8nhWqjhEQiYQ6PtukRw19fzwda0IZpG9GK/as
         QE8EptFQ0ZkRA2Wj2AGDE1HINk20+T/mvi3Y+mEDtdrrX1qy7yAYfJlsqCvOjiR4hCX6
         eLA2PN6u0EbGf51iZqsayWpZSQB8kBicECZ+rynm8INWXAcZPilJKx/pdOG+aEkP+ZIh
         T3o9Ngk34+jonKFKVWAjBZdyMsBL3mSeMN92k7sBprqzg8l23FbJfMOLKViSjeVnXJp2
         K4PrlDn7dbVaEnoVDhlFMLOo+GXmGFfz40JmJKHygdLRD/x8GHz5aQyjQpu5q9qhRd92
         CNlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Z0MwF3IWZ5y7dBC6nWqZNwsscSC2ZMHMa+Xj4jqsRek=;
        fh=DIGKd+XtsuVXnL9qt1zvIYkQYERAtezgfulxQlXNwuE=;
        b=KNZ0H/MR0RgxEllH08jX5cz/gXc6mSNN5DF28CoqKkXa5FiulrolnhoIDXiCPpUrCB
         XZLB+cT2x9N53v4BQHXMs7aQgIgXe2zphxaMhP8BKkweyOOgc8v8fHv1N6FoYggDDkwo
         8bktyzHjnQvBZiIM/vpPikhyWH1bPjn6DqKYofO34Ctb01RrXKtmaBg3rA2osvwf13Bp
         0qqSwmgpnbBOWVbjePbR9XEtXhfile6/d5mBsmOBEFVlagrID9w+B0Izd5kyShFONyic
         Dnd9IznSXMkGpgPF4//trrjh8CzIyyHP1ucCN69fUxDr8+/9dQbRfewAIWPMjaoMhTsO
         HaOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089697; x=1797694497; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0MwF3IWZ5y7dBC6nWqZNwsscSC2ZMHMa+Xj4jqsRek=;
        b=P1vZb8auTV3maPUBXC1/bQOux8irGsJUU2uUFLWr7FLjZZqTiWhbPRcgcYWQMV1hzb
         37Y+LBl1UeTgE/Tptontviue9BOgX5os+Ikr/Q5LzaiAPrOxWjylvPeF2iuQESLil40Y
         9BbOpRxswQPJgkZvjJitxEQFA9lLd6b8pOFnpu41KipdI6ofZcLlpkDMoS5ZSHbHJiB4
         LQqdcZO7zy+mn02C+AOqEcePWUjTAhPq7ho1a7uT9vNQYXjh17QIxzhT6utl11kDYN8Q
         VK8CMk8pkDyl8BOL8XF2pj8TrshVVhgQ3CazHBYDm0W3E1KnYpXrn8FdhdZ/r+pS3iOj
         oT3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089697; x=1797694497;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z0MwF3IWZ5y7dBC6nWqZNwsscSC2ZMHMa+Xj4jqsRek=;
        b=NlAH7+W0MOTFFjOd7VlNf73/kAKeioPj7R6LqyMTyH4+ZcWij/p/gOLFMi1/ZGqYx9
         MFdybTbPbbNdb/Nf5zSvY22+7apsBZawhzTAjbtterf1wuCC0Tz/9x7grTxVgJlvO8yy
         A/6HhWLMk7fXKuiV8iu0vPUCRxA3HG22rppmlyFwQ2fAkxK89BfNrUBwm8M3XELl2k2e
         RJULYT3RkQurSwpx2uZvAHxnGpG2s51yQXPd+sMxccA7Mq98ALV/SgyV8Q6iXx86xU6H
         86ZOHcvemTFcPMl2ThlTvC6ib+S/JzRB/EaTJ4KyoX294ZtzIDfSa/fqz9bftoUMSjeB
         49QA==
X-Gm-Message-State: AB4q+uEg0MYnu6ENL5CPKy9FOZ98Xj1VTSLEnx89BoIHLR3KVgv2aiRy
	UkG4jYeI77fvTyv+FlBQ0pb6oRvXgu+ZzvGf2pf5hrqaw61EnIj8icuL9uCBHqiF2GzTqCQiFkd
	PFz5/ejOfK0bJM8R21dgd7SZ1ROf5V2g=
X-Gm-Gg: AZFdTZdu3L/Dl3DJ/mYvgfsT4eDWzGbAsbLCu54bOaymAPTV/4DjqdoOsDzyzr2hndE
	SOBnLnpnXsyHu46kAieKLdtcpP1r2xCNbD5aaad5sMrIslZQmEPBqFu1faRL21VquV/lbkZ5a9c
	MskLwkvmOJZ4jDZ/v0CNquMmMjmkyn97y5zKrOchtz/PqVdyMsiN9Qcgb+SjspvLZiGX5VLLY6T
	7v3loWHfvprWyys5Ad0L6dmAxVmcvJnZkcY58mwZoGkiUsZF4SUPmwNJMmMq9x4jU2HGGw1UbNM
	lfwY0vZ2NBgI9+rtzkg5gAqlBhXqLTMHycbsmxRrXIqz8V0zhi36ghpXSEuOBb9hu2vaaIu6jFs
	rTnIS5VE7oOOgbjcBqN3162ywMkNWCvL8R3jNU/d0UBfokf2Ed4xb5wweuwIGnWOTS+VhokykXw
	pVfpNCHyHknBWITa6qYUKyZJ3EmbX/46wlnv2myEcvzf8VelhQ
X-Received: by 2002:a05:6402:2792:b0:6bc:703f:63d3 with SMTP id
 4fb4d7f45d1cf-6c3bf5389f8mr773622a12.0.1797089696813; Sat, 12 Dec 2026
 07:34:56 -0800 (PST)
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
Date: Sun, 13 Dec 2026 00:28:15 +0900
X-Gm-Features: Aa3M54rzosgmruBL5Kh9jwginRO5nM5BNWPNYZH0UA6nj0LeUZ9KM8YatC5a4Wk
Message-ID: <CAMrKeeFGzOZnVgH6EvrBSFUgwcjNE6RYBHc2SCjAs=Sct2o9dA@mail.gmail.com>
Subject: [PATCH v2] iio: afe: rescale: Fix offsets for negative fixed-point scales
To: peda@lysator.liu.se, jic23@kernel.org
Cc: linux-iio@vger.kernel.org, dlechner@baylibre.com, nuno.sa@analog.com, 
	andy@kernel.org, liambeguin@gmail.com
Content-Type: text/plain; charset="UTF-8"

From: carson white <carsonwhite060@gmail.com>

For IIO_VAL_INT_PLUS_MICRO and IIO_VAL_INT_PLUS_NANO, a negative
integer part sets the sign of the entire scale. For example,
iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in micro units.

rescale_process_offset() adds the positive fraction to the negative
integer part, so it divides by -0.5. With a rescaler offset of 6 and
a source offset of 1, this gives -11 instead of 1 + 6 / -1.5 = -3.

Negate a positive fractional part when the integer part is negative.
Leave the fraction unchanged when the integer part is zero, since
the fraction then carries its own sign.

Test -1.5 in both formats and -0.5 in nano units.

Fixes: a29c3283653b ("iio: afe: rescale: add offset support")
---
Changes in v2
- Replace the invalid nano input with (-1, 500000000) and add a
  separate check for (0, -500000000). Thanks to Andy Shevchenko
  for pointing out the invalid input.
- Avoid abs() altogether. Only a positive fraction is negated,
  so there is no risk of negating the minimum signed value.

Coevon helped trace the read callback. Codex assisted with analysis,
the fix, tests and commit message.

An isolated Clang harness ran the offset path with a stub source
channel. Both new -1.5 cases failed before the fix and all 13 offset
cases passed afterwards. No in-kernel KUnit or hardware test was run.

v1: https://lore.kernel.org/r/CAMrKeeF+cvYPNNA39pzpyam1OrRjo=B02eQ3YNssqy4LpHJ5Pw@mail.gmail.com

 drivers/iio/afe/iio-rescale.c       | 18 ++++++++++--------
 drivers/iio/test/iio-test-rescale.c | 27 +++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/afe/iio-rescale.c b/drivers/iio/afe/iio-rescale.c
index c01292a15a29..b1b9a8a64c57 100644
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
@@ -127,14 +128,15 @@ int rescale_process_offset(struct rescale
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
diff --git a/drivers/iio/test/iio-test-rescale.c
b/drivers/iio/test/iio-test-rescale.c
index de4a09f432c0..9f75ec87ad44 100644
--- a/drivers/iio/test/iio-test-rescale.c
+++ b/drivers/iio/test/iio-test-rescale.c
@@ -571,6 +571,33 @@ static const struct rescale_tc_data offset_cases[] = {
                .schan_off = 14,
                .expected_off = "-78", /* -78.50185091745313 */
        },
+       {
+               .name = "IIO_VAL_INT_PLUS_MICRO, scale = -1.5",
+               .offset = 6,
+               .schan_scale_type = IIO_VAL_INT_PLUS_MICRO,
+               .schan_val = -1,
+               .schan_val2 = 500000,
+               .schan_off = 1,
+               .expected_off = "-3",
+       },
+       {
+               .name = "IIO_VAL_INT_PLUS_NANO, scale = -1.5",
+               .offset = 6,
+               .schan_scale_type = IIO_VAL_INT_PLUS_NANO,
+               .schan_val = -1,
+               .schan_val2 = 500000000,
+               .schan_off = 1,
+               .expected_off = "-3",
+       },
+       {
+               .name = "IIO_VAL_INT_PLUS_NANO, scale = -0.5",
+               .offset = 6,
+               .schan_scale_type = IIO_VAL_INT_PLUS_NANO,
+               .schan_val = 0,
+               .schan_val2 = -500000000,
+               .schan_off = 1,
+               .expected_off = "-11",
+       },
 };

 static void case_to_desc(const struct rescale_tc_data *t, char *desc)

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
