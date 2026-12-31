Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686876;
	b=4Hi9/qz4dY6BZpL8cAOl0nSEYpz9YLCAmBOxYx5ZnxKk0pW/H95h4hfv/+V6eYEZeb/F
	 lPVptB0IpVd4w9shEKKGqXRlOyzBD/ZVfKCWT/lxqSufU9mt1b63L2Q124NmnqfhfYmqO
	 Zu57Dd+9N+1BoVmHKBPhE+RJe8jCdjGWk0FHT0LRJ6IsHny+OgyjxByWW1dhq5Sd+M6tm
	 bwUin8NLfHHdoZcWSuMIRr0pbuAEaN3YKZZV++/rGiEMhxalkFRKo0Zbxboh47NWoofzn
	 yV5VPyReEmMcW1F5PBatcp7W5SvGCOFrTMbvvwU66rzP+T/cU372tEry4eQ/J+dpN8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5lv9h5/vhMS5iylhdMvfwom0uaBgqjwnovnZAw6ulQs=;
	b=s2KsQNXROaDwJKLX0+Otl70IQ3LiEdEqwVz47eBlbbiwxZh3AgPx7Nr7q9mA7ozWy0WS
	 V8hwFUgx+5SfY6aTyMoHFXQvwMTuPZJqn1eREE9AX00mXcTMgDI4hPraTW6fu0Ag+I5ol
	 9qLYfx2zLR4F390mhd3CFHZpj3hyxYCEVVX6M8Dmw0AwTnn3Jdxq7b1mW8yZMScyk319q
	 H4VBEbHiXtYBuL5MJpTvPMT1HNQe/wGAJJFwwdloysAxHl09gAqX7x8z5H6zIdehmE2Fm
	 vrDxvN5x4QDjf24YN0vIR5jz5znGws7hsOEj/Cra2nLg3JCZvbCw0mT9MYTeZe8JhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIuNLaHY;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56327606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 03:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56327606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIuNLaHY
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f86bf51a28so7837575ad.3
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686875; x=1799291675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5lv9h5/vhMS5iylhdMvfwom0uaBgqjwnovnZAw6ulQs=;
        b=UIuNLaHYVzLQ/7TzqnscqhNF/tSwocHG24NrsCiozxWYX+KMjjE6/RK2dJNXT0Y/V1
         IR4tPpvHyXbajoUz9ikgc8dQZ2PP3hIKEQfRsNYiMoFSj2m3WQ9fWWNMpVlXME6bV5NZ
         +T4RuGseecd0rEbT1DFYLUrDo0s3jPeszvTI39xNSvBLDNJi2oVTn9l9Q4ypH5pkT9uD
         tmVOxPPVj7vItntaLqy2Z9rShbn9juq6vDG/yFj6IN+NHOJpFJg1ZjAUyVseo4jEWtuT
         cYWukrtlOcZnHbKDV8zw1kLRmQn51VmZEWzJRFsmbymwM3ogyTjlzuhCfKQZTaA/dDdR
         s3GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686875; x=1799291675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5lv9h5/vhMS5iylhdMvfwom0uaBgqjwnovnZAw6ulQs=;
        b=yJ3p8Km+Yyb1UoyrTNd+6lj5unw99J+tQgQBXk8wLc538rMkYqsSIBx+RoxuLJF7EI
         uUbodGmLXrbcYeXcDSm9/rjqkem6KoFGaENwBa1S3BNKnFb2GbWk16qH8iv0/jfRw3js
         joG05T2ErQZ/vbAlpVc55+BQLCwGo/smF3WRV5ENDvTNeldmgJxx6CZLaT/MUlMMijMg
         kzBqJksepgSxET+nYqzbOW+yfj2XLQ2dcD+nJpD9ajf6D3kSxVNBZd/Q5U0gL9d9WD8Q
         oHI6dRIchT9INXu8S8IwqBMHgXcLtiZxvjj0HY+RC4e09ILbyRPr6yIcOtlyV57URumM
         fbEQ==
X-Forwarded-Encrypted: i=1; AL+hErEgn4x3oa6p/NHRHWnYWdHVygTQCqY1ItQSfj5eayYDGQyu6qL54ffa880KveemPxt4XGMRvRwCJ0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0WpLTP7BqQOcMjM+WkwfVgWAIGAHpGgoq4ePp6Xm8R2jlV4SO
	JApM0mIQvZeluBAl8DClEQNVQP8qnzSZ5khIGxrnLcfjR9qRNag9KY08
X-Gm-Gg: AZFdTZfn6i3Rlw7YJgoQhH0UXknVjDvUwALCfA+B4EpxrRUkYc6898zBEKKEU6Vt7Hi
	bbjxDbKoCVOq0dHChNeed6vEEqoQXoc4Khy4aPGWdvViXTli3KXwLjrgITnpGPXBRvxH50emA9Y
	M9smxNoHs+vDhTzSvP1IsUPUyRGwbvTIBwJSgotxPo9zq/siRHBL+S19H0DTni/rESyt5vXJ4a/
	GxEIe1xknqFWGL4Rg4yRM30SIMtBE7c5Rq52zaQec17pR8KmAL2j/H6w0h9xpdImptyIaTbbddY
	rSt+YhwC8AkEHNfdUUDYyMqB+9yLFpBlSqXHgjbBl25HIl1IcR+bTgsTydkZ5i5CC2EFtUQXw7y
	zlkCjYWWZMcVr3Y2R7Xi6bTknVgbBPHem6ccjcUl+dXuNd6/S2CLULFwEdFwFJoodV5e13xG0Nx
	W3/Y5psFOm1TnNWK3P91bWrRzuUB4AZY2IysqshpXaqnstMW5mVbVwWNiCzxuSAkgnX/Q90FAcX
	dMhKoQ2HZAqNOK3zGdjs1KtWaZpfUrKxDiPrCdVKqIBLRFYXQ+jGZtPJ+e51pxHWORed1bXgbB6
	4ufcDB14+bTmC1NK4CP1w7z1i9di7k+Z6GKDxXUsCBtrJX8NbhfLbGXqMNNDjdaczjA5wwxvwr0
	HfkgvuaWInG2mZT0ldYVucmMEj83X9Rpuoy1yPTO/wpBi6/tqJZs5Cmqo5smWVTqyZ5qseCdBTe
	c=
X-Received: by 2002:a17:903:41c1:b0:2e5:54b9:6b5c with SMTP id d9443c01a7336-2f7722e7700mr210577665ad.20.1798686875553;
        Wed, 30 Dec 2026 19:14:35 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm226386985ad.53.2026.12.30.19.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:14:35 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: peda@lysator.liu.se,
	jic23@kernel.org
Cc: andy@kernel.org,
	dlechner@baylibre.com,
	liambeguin@gmail.com,
	linux-iio@vger.kernel.org,
	nuno.sa@analog.com
Subject: [PATCH 1/2] iio: afe: rescale: Widen fixed-point operands before taking abs()
Date: Thu, 31 Dec 2026 12:14:19 +0900
Message-ID: <20261231031421.614-2-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031421.614-1-carsonwhite060@gmail.com>
References: <20261231031421.614-1-carsonwhite060@gmail.com>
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

rescale_process_scale() takes the absolute value of the integer
component before widening it. The magnitude of S32_MIN does not fit
in an int. With a gain of 1/2 the resulting sign is reversed even
though the final scale is representable.

Widen the input components and the rescaler coefficients before
taking their absolute values. Use an unsigned divisor so that the
magnitude of a minimum denominator also fits. Keep the integer
part in s64 while adding the fractional carry and restoring the
sign. Check the signed result before writing either output.

This preserves S32_MIN at unity gain while returning -ERANGE for
its unrepresentable positive counterpart.

Fixes: 701ee14da95d ("iio: afe: rescale: add INT_PLUS_{MICRO,NANO} support")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/iio/afe/iio-rescale.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/iio/afe/iio-rescale.c b/drivers/iio/afe/iio-rescale.c
index 74f5451da..ba8234513 100644
--- a/drivers/iio/afe/iio-rescale.c
+++ b/drivers/iio/afe/iio-rescale.c
@@ -10,6 +10,7 @@
 
 #include <linux/err.h>
 #include <linux/gcd.h>
+#include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -26,6 +27,8 @@ int rescale_process_scale(struct rescale *rescale, int scale_type,
 	s32 rem, rem2;
 	u32 mult;
 	u32 neg;
+	s64 numerator, scaled;
+	u32 denominator, remainder;
 
 	switch (scale_type) {
 	case IIO_VAL_INT:
@@ -82,25 +85,32 @@ int rescale_process_scale(struct rescale *rescale, int scale_type,
 		 */
 		neg = *val < 0 || *val2 < 0;
 
-		tmp = (s64)abs(*val) * abs(rescale->numerator);
-		*val = div_s64_rem(tmp, abs(rescale->denominator), &rem);
+		numerator = abs((s64)rescale->numerator);
+		denominator = abs((s64)rescale->denominator);
+		tmp = abs((s64)*val) * numerator;
+		scaled = div_u64_rem(tmp, denominator, &remainder);
 
-		tmp = (s64)rem * mult + (s64)abs(*val2) * abs(rescale->numerator);
-		tmp = div_s64(tmp, abs(rescale->denominator));
+		tmp = (s64)remainder * mult + abs((s64)*val2) * numerator;
+		tmp = div_u64(tmp, denominator);
 
-		*val += div_s64_rem(tmp, mult, val2);
+		scaled += div_s64_rem(tmp, mult, &rem);
 
 		/*
 		 * If only one of the rescaler elements or the schan scale is
 		 * negative, the combined scale is negative.
 		 */
 		if (neg ^ ((rescale->numerator < 0) ^ (rescale->denominator < 0))) {
-			if (*val)
-				*val = -*val;
+			if (scaled)
+				scaled = -scaled;
 			else
-				*val2 = -*val2;
+				rem = -rem;
 		}
 
+		if (scaled < S32_MIN || scaled > S32_MAX)
+			return -ERANGE;
+
+		*val = scaled;
+		*val2 = rem;
 		return scale_type;
 	default:
 		return -EOPNOTSUPP;
