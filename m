Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573920;
	b=NmDE2hkOoTpjNdDiNu9gd1EnZYEQ7v6M9ezSQKKpOBcrVjV8e4bkqQGFp6vJDJjK4DzP
	 71CuexvsO+7jlPtGBPNIOSDnSDX3yIhMShQFRxDi09+Es4zmujaI3iI+qt8B1ZGj9keaQ
	 SRgZ7pEIwuPA34yKQIRUsRxPEpuW7IW3tzpsTfIFPHpOfE6NYU7KX9y+w5gFg24LwYCke
	 qB60HHTzdX32NGHJ+fH/WgEgsgDQSv5jRugVP8rj/QYuFeSIwx2PDEi4ecgveOz8bJpYt
	 60M337+17X8TsJJ9leuQQQbafjr449v4ScJsGSWUjBsPuiC1aAwOgyt9Nn0clXjFy/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
	b=cCT7jG1EiCpC4KjEIgZKngYpFlXGaphLilkZ7XEVuvxXvDKqO8QJ9CJtl7RwZtek4qGF
	 cT58vF9yas8y1hCTTv8UE+EVNwZoUF1URTcSxJUwL/OGTwSOACotLTWH+/GuJzuSl04u0
	 72PngeecNRHG0jKSR59cdwiPFLpaV3efCIz0XuYW6qLXzatZ8ThUPqrcvVjAVG/7c/Ov+
	 tOmPp5QGnNR0DiOUPYtzc9KWgLi5wDeH3oIx1papgMV+LtlIUMJmAenLT05+x81PhxZ9s
	 lD8o5BD7AeAtTfl69/pJ2Y/UwtokPUna+w3lWMeQWMfkxy8HfbNEd2KZe5BYHUEngUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjcAuCtI;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A1A606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjcAuCtI
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so1203455eec.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573919; x=1797178719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
        b=sjcAuCtIldPwYUZKmFt+p586iLYX1ScL5fH07//UAmAWTHM1SU6fr3bLLfMxar6hHX
         oYeBVCXxLeXD8JMOA7d3opAt6VoTyf6ABT52L/zWjyIA/0wB4w3WuX1SffFVCLpumCnm
         X33tHXIiRAnSDV0GEVecI43Mh5jRnScsYK4whoriEpToopU4KoQBtVNB60DNOIQc7tiT
         bqc9gRFfij+bJibqkEdW60OMwY1fwduDPT+9KwJ4oTBO9qVF8V1t4NtrP0wCM7Xp4dtN
         PiYt7xGs8ZBpdiMk32Lw/j+Be9Fc6c3E/8rP4kx+O52TiuLkd9kf32vmNFz1VVmZQV5u
         eKhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573919; x=1797178719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
        b=pt+rWoHE/qNcLRNeSHmYt6Cqum8YSSrlpy34BVXV6o+esj6X5yz5vgwRo9/IPp6sJ3
         pI53WEjDbsDd+PsEKF1fdyEwwhXzOAHYitOIiYRWnOKPNI9fvlgGGA0nA2UwBbzR7ZsV
         8H+7FFizgAGnvGtSugrQlIBmmxOWCAJmEQfPW4N10thmzuneWZxdt0wox8GbR7oK1HA2
         ZmT0QUB+f+U5u9rXTwwWTu5KvZh0NmcBsUqZycvsf+9Lvt5ore5Ps8K7yLEvoGVu1lT4
         9HaXYszyA3YNWgFnK10LNdgMDiQ9K+IlJOpzqE5wRLABJJ6xeH/o0r7iQQPDCcxIb+I8
         TVvw==
X-Forwarded-Encrypted: i=1; AL+hErGa6F+6eIwZ22MlU0Mt9MwaBMC52fJuqfHN5nzaSOsIGUMfd114C2txsEWpjkLBJ/naYQyueIIgltA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH23g7j5FXvMZsl4mRjJHWR0VK9nK8U/gZvK4JHlPdD/1RncudK
	0MD7wN5cTUi94WB5PK6UPS9RuxpFGCDpEgAKr9vPynKxDofkIl0iDarV
X-Gm-Gg: AZFdTZek7SrxdL+guz02qXVZNyrKYrElqBJKRpPVbGo/1qF8GXKhuye5r9YzwBDsHrT
	fdM1gwIHxWf/f3HyQsrybrMbp3A273dclsHqj0MHuTZp/n0j8Kr6sQzLWRdgjOHVvkXuNWGMbCo
	yIxLa1rdksDcOjkGOlZabht0vBckcW3T9y91NtejajyANeM135aUKmIeT9cLue2E3pTD9cFqWaJ
	de8wg3ZSlyIGHweqO3pgLOrCXvVxpX1hKCr7+wG1mqfRcP7GdxYr2xEL8Ddsa8P7ZFABjgFgrtE
	iTOJYg5t06qdaCD2h2/XXYMm2VX9h9kA8UEubsWkDDRBz64WSzGAapNFAkA2/RUqU+Xn2vVazio
	DpJ+njBn+ZKqHo98GsVWDqphU4D7eTf5YP5xzd4FTXyz1tnCxoDvxWzw8NJNXTFpNNKFP5Gx1SH
	va1zTHfRv3SO+KDJcNtGZJlvJrQwQgrKullumrPwxoNjB1WeejG+1JbTuu0PWX9ywHCXh47LKXt
	z7t14hsYUQXkwoppCGDkCEiCeChUa0yIeWeonp6vI5ezrsbBf9RPYYLLXf96RlMyNGk1jcgrZqX
	HgQZeMGU608//zl53hx3F5xiDzZ2m9hB+WWC4RpcJ5BK+eKs9cC2yZWek3l3IsRTqDvOWBh1X02
	+SDmIzIuyw5pojQx8/Bq3dqEm9WiZ0evn683TSCTVwZKXVlY2FAnb3b3Lsmny6qF0PgUQh7Pw1h
	fJzSpgdXz3DgCiTs44TTaL75cxzcdetuTv7+g7c4inXZo=
X-Received: by 2002:a05:7300:dc10:b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-38742cf7d1amr15003919eec.8.1796573918777;
        Sun, 06 Dec 2026 08:18:38 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35902339eec.3.2026.12.06.08.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:18:38 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] iio: proximity: sx9360: reject fractional event values
Date: Sun,  6 Dec 2026 21:47:50 +0530
Message-ID: <20261206161819.300987-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206161819.300987-1-kapoorarnav43@gmail.com>
References: <20261206161819.300987-1-kapoorarnav43@gmail.com>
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

sx9360_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index b50bdc293934..c2bbb9d0599d 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -599,6 +599,10 @@ static int sx9360_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9360_write_thresh(data, val);
-- 
2.53.0

