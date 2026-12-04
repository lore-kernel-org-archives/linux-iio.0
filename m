Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401378;
	b=ojb6ikuLTJXy39bBPb6aF6nLPYZ5uk7/3pZX/VkrwNbb5dE2AUzq1cJN3kw5Z5cEZD3U
	 NxNwGBFUGhcqt6uwbMxA236lkwz2PAaVe57bvjzKCEzlBqFfzzzrsUDMZcTfvH0qzufZX
	 6mWUQ/KfOhEgb6KSKGP3TJnrQnV7Oz9TuAuiXxGFhk8llY3EwCOyQwCvE6B72yaQQPh/m
	 jfHp1/3FSJxH0Omy7gr1XIVnyYxJC1nAPjIHSRnwaabLrPTva10NGDziS2kfUQKntZjmA
	 6eRoJGyEbGCnznQJLTTKF4MKoQEyshcDff4SXX/vpy4693ifyinUJpt3j9fa3owVxNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MTSmontHoMEDf+rFCxiuooSmXMOM+no8XU4QhkTCPMc=;
	b=TOTBui4RSMSqBwK23/wqsHQz10mjk0Et5QyuVdQogULAoDZwAFlRxOpOZhKABmJTVmf4
	 UiKYteZVLjlOSjLKk+AimwyzBM2ua5NDPCDg1In2NqaZjl8f1Y5t127PeSsanY+URqp0a
	 dG8EpE7UGODmPbrmZsssXcUrb//umK92T5xahbswU9Ycv9BIZoPhX9cu/l8zapedI14vN
	 e3sfhiG2VQ7ALGBq4aMBFSknOzXtxJMQAggmvBBbIY6Kya8gvnMOhD9txzWpfNOlBzgus
	 PT9xNExmwL7GIB05rn3XgU15ZT2/NPT07Q7pSy6B89UQRmHTaZmpHe/ti9ckRr3Ip3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgjIwjcK;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC3C606A32C
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC3C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VgjIwjcK
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d60183f9so1289140c88.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401377; x=1797006177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MTSmontHoMEDf+rFCxiuooSmXMOM+no8XU4QhkTCPMc=;
        b=VgjIwjcKJc+tNXfh9lFgPm06di/96+V4RjXvQKQWX35J/o1YevN3PlX5nLrZU1yDqx
         HUuGKvgcGieCcksgSeD3Eprl7cdkXI5mcYjMeOXW8hnKLR60VRvrrLhmoBCWq7sOP+Nt
         XfdggKExsl4DTSThY2Q03QyNfTz1tIb8e0Hl54W6tCdXyx1D5IvwqTJ1+22PIvcHuIk6
         70P2FlRltZcVF3AVd0Z8KQfWLxSfQ7OCMag/EeMfqjsXUy2yzAi1pTzrJu66Xr+1a3w+
         pRHeoIolVz7RGs2PVW31zM91zAHHI79xRriWyGFcDACZFUvX5UGSDUpPf2LzmyujaOzq
         wI/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401377; x=1797006177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MTSmontHoMEDf+rFCxiuooSmXMOM+no8XU4QhkTCPMc=;
        b=RuNuBtEUXpqn44by77NnMEA1sjkuFNPehweBXZZsIUfMDYsjyIg+xNQjG7V68nNg+3
         K+zrHp1VrPNgRUkUpCuXayJLErRUeksFxrcQ2GLlJNltN1W0qdzyG0ANWuE8Une7Slez
         TZfLijPhd00N28LqlIkDLJZwGnlBfjt9e8uZvS3zvvlFkDU1pnMof4mG8jiwit5M2DMk
         GKcueXUm1wJiif4tH5SbJps+4h6RxmjHs5Pf3MJarl/IkJ0liqbOxTIQZviwF7lgYZ8V
         Aua6fg233V/EGR7O6JMc3OL27d4qUQy2kSIS6GPF1T4k2mSkCpw5zMZnuEW5fOuRZzJI
         SQKw==
X-Forwarded-Encrypted: i=1; AL+hErGTuSiLRPYfkiYRo/TZSy23idcj6m7+1oNMtY0ihKW9IPTegtjUHw9UY5MBf/WXv6Qfbg6Qs9X8kLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF4XufK2ufEphxYJbdHHsBl4w3X19TtyMfmnEpQFs/9qY6mU7Z
	tmlPtVcQov3YJNHuQmdzoNxljp3LiHfeZ+GC3ssfQxeOQ/rx21L71P5N
X-Gm-Gg: AZFdTZfAX0Qny6E3VQAet1AsQVv7XGBuhGwZpG7CB1YTiLj1tImUa73daBCG2DIsbKa
	eFcu6KtrBMmjp3C0VglZCPQruZ91zxHuvBOYkBZbE9ZuXUW09cNAazwcxIBGj404Avdw96n43pq
	MLsFN+bIpdmpuS62tYvxbDRTRyGttbeCopm7/+D3uWrPY/d6XjUupqkfkgYlEItCdtqoExuxCW2
	RbM/X4WCMxAOizrW13Gpt9M8rQCjH7E2hcWxBfpYts84lPHMX/Yc3WniUZM1Cr9kxVFGnO5+56p
	y3NNgP6UcP6gi7E5I6xENf/Sn1Xpn1UCETcCNjRxglIASq7bsdR297kqYkbpXu0Bd0YmRt+Us+7
	s/i/L8Ax4LfiH/gENISg+CIiMoSVgCqQAxxAzzuoKd2fGSkTT/xgLdZ6sGVd3Y/jeJarkjBY/db
	fjmpXAFukemuRJoIKJWlLUxOqVRsFKLKb3kAbYYIOrjt8JiFYQxnmVj3XgSXXpNTdp/xw5/1giL
	TZLH3omKBPkqhmOdj8TiBJ5+w5/OQumgIhFbXK2VWypVuj+QmmpdetqJ3kpll5Vl2f6KQKhwHHy
	ZHFUU0USgZoDjze6V+uNNNjMblDEbB46egGG1PIP/FFcbAJ8lT9pp/6fEzRagGWB68koOkPRwuv
	6Jtk8y9qqBUnViMTkqdwC410GhQvcZsTkA6id1hafTWAgT/2JPb4c2ekWkNeMexcYFJUxsfQxO9
	IawHjb64UNdD4nbASIlA5LEuUPIIfMqTqaBVnEkXDITA==
X-Received: by 2002:a05:693c:41c5:20b0:387:5159:e7c6 with SMTP id 5a478bee46e88-38751e5604emr2143175eec.0.1796401377193;
        Fri, 04 Dec 2026 08:22:57 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:56 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 5/6] iio: proximity: sx9360: fix proximity threshold writes
Date: Fri,  4 Dec 2026 21:52:18 +0530
Message-ID: <20261204162221.923093-6-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

sx9360_read_thresh() reports a PROX_THRESH register value r as r for
r <= 1 and as r * r / 2 otherwise, and the division rounds down for
odd r. sx9360_write_thresh() inverts that with int_sqrt(2 * val), which
is one register value too low when 2 * val == r * r - 1, so writing
back the threshold read from an odd register value lowers it by one:
setting the threshold to the value it already has changes it, for 127
of the 256 register values (3, 5, 7, ...).

Use int_sqrt(2 * val + 1), which gives the largest register value whose
threshold does not exceed val: for r > 1, in integer arithmetic,
r * r / 2 <= val is the same as r * r <= 2 * val + 1. The result only
differs from int_sqrt(2 * val) on those edges. Checked for every val
from 0 to 65535.

Also reject negative values. They are converted to unsigned int, and
2 * val wraps at 32 bits on both 32-bit and 64-bit architectures, so
e.g. INT_MIN is written as 0 and values just above INT_MIN as small
thresholds instead of being rejected.

Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index 1fe34b52896a..9c2dfe5fec0f 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -522,10 +522,16 @@ static int sx9360_read_event_val(struct iio_dev *indio_dev,
 
 static int sx9360_write_thresh(struct sx_common_data *data, int _val)
 {
-	unsigned int val = _val;
+	unsigned int val;
+
+	if (_val < 0)
+		return -EINVAL;
+
+	val = _val;
 
-	if (val >= 1)
-		val = int_sqrt(2 * val);
+	/* Inverse of read_thresh(), so that writing back a read value is a no-op */
+	if (val > 1)
+		val = int_sqrt(2 * val + 1);
 
 	if (val > 0xff)
 		return -EINVAL;
-- 
2.53.0

