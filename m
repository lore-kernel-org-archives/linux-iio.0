Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809612;
	b=mj8/NZfqHssZq8G1tzUPbZYJ3gXqFjWKbe3nYo3vV0iir6RHn0OZoMmdiTKGkWKOCeQF
	 2yCQ5QPX8maSRsheGp6PGqp8gXg4sBCJaS4Rw+NgAkqsXKZ2MV76WxuP20t+Vx9Plh05Z
	 3hW3clVML+j0E08Dc63HBZIkJLsDkmOg24fmyKRb5vDvcIREHa+LY3moUP4XATGyriQ9x
	 ULqKHrTQx8pLqi8xniwLsmPq1HzK8R/jw35PGH61pbJ+CIASfAmccJD93zxWv4PuShnYJ
	 wrWK51Mx7maYc55OWToj+YuxOijBdZ9gqnfpRDHUHa6Zk0WfFq0YslvrCp7+XbIDwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pbx0MqN347EESquTHq0le6/xcW0O+D03T9C/i0OHnos=;
	b=pEPP2tA5WbPFhCUb+jcf8jzrByZlLVpGMvYVJU9LxpLONQIj28RCXUz9KI0zK6SqYEDD
	 iDYY82hXnf7zkDDOZ7XBPE2DMvVYHvxuKlgsDw6FEiUut+4esTP2oiAVZjsBjfK/exfw3
	 8YPLbZagg94lJIy5KJhXRLZGzIXPK7qqUpDlkn5BXGgX/5dtPEXC/yxnxAlq6B9Qp1b4b
	 Ik+CMZ8LQ8D2j4wcfW/IShk8uOt5xUtn4bTQZ0KvMO+MoPJecBp0GjHwAh8vN6Z/Tdd+x
	 96FcsqZQANyCbwSgx0vihP5CIoQqPUsByeBqIRRrdP6CF6XSzjxNgiDTw1S+40jGMMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCwFpXdC;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12414606A31D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 09:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12414606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SCwFpXdC
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so1496387eec.1
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 01:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809610; x=1797414410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pbx0MqN347EESquTHq0le6/xcW0O+D03T9C/i0OHnos=;
        b=SCwFpXdC4Ld8IViRPDvkzGVn9PBd2ebiwuJBGigw9nMXHZD26zuZj3IlrBR6Y7joVH
         R3f57zs/gquU9fKgGF0IIPTM68EgwyazP08DVWspHEHBongV/HmD4+oRBTaKzJP3SMrP
         0YgCvTtUZx9MEzaESnNB5YpOmjUZz/hpf0Xbdr0P74uhSYrXYE88TmoOY0TcizybOXdm
         33n/X3KTgTioJOunD+3eD4f/jMDXk+NWDpJT/7mkNjfmSJ7bGVhXhCZQK7udXdOVHxBq
         BheOZmsG7lCus5wNNuE96L36yRyNoWZJ0tbmE7l3cJ543zY0bex4jd1XfhqXj4HG0FqU
         1qqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809610; x=1797414410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pbx0MqN347EESquTHq0le6/xcW0O+D03T9C/i0OHnos=;
        b=er/IwJvCAR6uubtvTR9P9ZTZsfYuH5wLlCDAMSjCJpBd5YUQOcYG5qc1uRyeb38qW9
         y3pA4eNBIDBMfwL7HEl5wlhYl6zzoFOqoVQ2VjneBL17YnBbLgYkMNafxu/2cmYFmU34
         rHxDpHaqJVh7ZYw3ZLXwIyohHltFlqUjzAzzXpMcwdHrPFfjVoDlyBREYy6UnUeZRs8c
         MbQHT/cv2c0tS7pWVCMyO7XKWDHajvicOHOZ+eKX1pUQN6/7amtiUm/nlH2oTP46T08t
         fbfD+7gQjwm0zoM0Y2oCUE2ljJHt1RVmj9iymbXfEqFF8bIpvRP+/CM1D8Iz6kiQnx4/
         kcyw==
X-Forwarded-Encrypted: i=1; AL+hErEWI/9Ct4SXLw1keZc1/MnYbO7y6/lK5kseviJPQE3A9JMf9SpLD3kNNTKSVB4BPnRkJsehRnHqXXg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZQ2bLE3tJwiSycsIi0hJ7m7UVvpCo+224xZEGVfOxKCzsG9E7
	TS8eVq0Ag4xrVFCplK3K+KnXjyCAR+ftwpEJwzyuQApAa7Y4aRW/mGhFjerhM/leA7E=
X-Gm-Gg: AZFdTZdtT9hrb9MpJJNWxnRGJjQoCBYn9+oEyLBUK0DNDTCUm6Jts0GlYLyCeWKlmo5
	ji4fenaQ0Z+GIQHJgdGLU/EjGICcuArc0ZtrMbwAXfjB2AVvmhw5cbxcBcIQ/lf8yUG8eCZU9Sz
	WJCQbk1/n70AibIltQQiUnI94zvsm8CNBib5fKVeaYp829B1jdpxWiO+07O36t3j9BLyosiV0+Z
	o6yffF7XkbYSiH2iYBwtYxEHDPdQpM5BC+CVB/8MpAkRKdd4HZvZaP2Bsho+7smYfSOkrN6tY/V
	MxsdDZLKyuevKtyeyeGL7Z42Nk4K3ct7Iih4djHyPZgTNBdRK0rEMM3UqaRjk3JZMLMKZ7Out3L
	9Mhw5IIi0gQDaftP+j5EfuFAdLkrWgF5b0eikc0otVRMBdjUZfebEJlzUVCGZHq7plmSAdJdEaj
	ZFWiVyUQUG74RD5O8ufDCsXif/10b5cl5YnyRchKEdWlbqFuliuZv20VizwAU/YpHoWW3txeAnb
	CAog34FRtdVmsf/xFX9nM7JZiPId9iP7YKagEtjvD1dM/qG7234/Di+UsSvGKgyJ5lkJkIbLtw6
	h2Bq52PKjxSoQPXUUuiVeOLyHBpw6Uk4ks3Uxiw87LAybtpUxGX/IMID74nRnqrPOL7HFAFgpiy
	aTj2DskjKCqh26W8SJtCLcyNC17EGFEQ1m5SfLN6tDe3zmYOlGhgp/N3HH/sq73MglBfM4VQWB0
	T9/pA8IEq7nhSc+nJmZLBUymgpQk/RjkqfdjuiB9TW6O/SYGHqNw5C9T5UcZ6XjQY=
X-Received: by 2002:a05:693c:8390:10b0:389:9b9e:15e2 with SMTP id 5a478bee46e88-389bc4fc54dmr2409848eec.13.1796809610110;
        Wed, 09 Dec 2026 01:46:50 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm7077226eec.2.2026.12.09.01.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:46:49 -0800 (PST)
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
Subject: [PATCH 1/2] iio: proximity: sx9310: use an int array for the sampling frequency table
Date: Wed,  9 Dec 2026 15:15:35 +0530
Message-ID: <20261209094636.7679-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209094636.7679-1-kapoorarnav43@gmail.com>
References: <20261209094636.7679-1-kapoorarnav43@gmail.com>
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

sx9310_samp_freq_table[] is an array of struct { int val; int val2; }
that read_avail() hands to the IIO core by casting it to int *. That
relies on the struct having no padding, and the cast drops const.
Declare it as an array of int[2], as commit ca86ac56df73 ("iio:
proximity: sx9360: use an int array for the sampling frequency range")
did for sx9360.

No functional change.
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9310.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/iio/proximity/sx9310.c b/drivers/iio/proximity/sx9310.c
index 0f7e46ec40a5..4eb8daec801b 100644
--- a/drivers/iio/proximity/sx9310.c
+++ b/drivers/iio/proximity/sx9310.c
@@ -176,10 +176,7 @@ static const struct iio_chan_spec sx9310_channels[] = {
  * Each entry contains the integer part (val) and the fractional part, in micro
  * seconds. It conforms to the IIO output IIO_VAL_INT_PLUS_MICRO.
  */
-static const struct {
-	int val;
-	int val2;
-} sx9310_samp_freq_table[] = {
+static const int sx9310_samp_freq_table[][2] = {
 	{ 500, 0 }, /* 0000: Min (no idle time) */
 	{ 66, 666666 }, /* 0001: 15 ms */
 	{ 33, 333333 }, /* 0010: 30 ms (Typ.) */
@@ -325,8 +322,8 @@ static int sx9310_read_samp_freq(struct sx_common_data *data, int *val, int *val
 		return ret;
 
 	regval = FIELD_GET(SX9310_REG_PROX_CTRL0_SCANPERIOD_MASK, regval);
-	*val = sx9310_samp_freq_table[regval].val;
-	*val2 = sx9310_samp_freq_table[regval].val2;
+	*val = sx9310_samp_freq_table[regval][0];
+	*val2 = sx9310_samp_freq_table[regval][1];
 
 	return IIO_VAL_INT_PLUS_MICRO;
 }
@@ -382,7 +379,7 @@ static int sx9310_read_avail(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		*type = IIO_VAL_INT_PLUS_MICRO;
 		*length = ARRAY_SIZE(sx9310_samp_freq_table) * 2;
-		*vals = (int *)sx9310_samp_freq_table;
+		*vals = (const int *)sx9310_samp_freq_table;
 		return IIO_AVAIL_LIST;
 	default:
 		return -EINVAL;
@@ -645,8 +642,8 @@ static int sx9310_set_samp_freq(struct sx_common_data *data, int val, int val2)
 	int i;
 
 	for (i = 0; i < ARRAY_SIZE(sx9310_samp_freq_table); i++)
-		if (val == sx9310_samp_freq_table[i].val &&
-		    val2 == sx9310_samp_freq_table[i].val2)
+		if (val == sx9310_samp_freq_table[i][0] &&
+		    val2 == sx9310_samp_freq_table[i][1])
 			break;
 
 	if (i == ARRAY_SIZE(sx9310_samp_freq_table))
-- 
2.53.0

