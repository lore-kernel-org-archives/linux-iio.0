Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652959;
	b=Lf2fOR78Mvrpy22Y5tsAkx+7ZzR/RqL+gRzUnw6ath+cGzBJrUPYIqfjAEafCzcE/nEc
	 gUykvR2yt2VNBYB+2NlyXELPSgSVVj0bxXugLJW+CHIAfL2YFF0F9kpwd3KLqUiyOHH4L
	 m8oRncg0Z7rER2ds5/0sRlBdMMRmYW/vQo2W0TPL2VkpdePvfOVQ9slouW+WRCB4z1CrI
	 LuRs+iLySrbxW+n0LRKIWHOuAqgCKUlSOFU1C2bCN+l8ya9ZB6ErcxOBJ45N5i8Gaa2+Z
	 3RmdXGVo8MMFP1p1/FW3TGpS7oLcOBPw+feXV6Wxje22q6OBmO8vq4Sx8IQj15zetbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652959;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=1oiSZvIMZQm85LD2uCTV9YKYVQE/UBJIAs6LPish+KY=;
	b=j8nqjr74uxttwbVqofJE4dJlfMEukg+XDbE0I8+DeZpJ1j7nCqRA3n7O9iLEhyfZfW5Y
	 s4PiGk74b9CqR1lRDpuuvtVNETDbYbkguMQUlYRQE0lik+2OHePDvHvUFC55HhbKOZpz6
	 lZos6VUfOq8FI98Dc51cv6fXL0EtDCoNnTwvS3WYoaDDoGBGURDQ5gmSgN3fRafhVpea5
	 a6zZj9B8WFg/ZtOEimSATQruhGtRt198PJZnkds93gZKvREAMh4Wefwf36nWS0Weofm+7
	 zzHwBZqXM1kb/ogoP9E1vzNVofFgcbXzqe2ZEDKK+0uSJRRVdjBU3jS+agZ/RZS9x0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=RAoDsEaL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qMPDScjN;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD065606A336
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 14:15:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD065606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=RAoDsEaL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qMPDScjN
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailflow.stl.internal (Postfix) with ESMTP id 7CED01300B60
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 09:15:57 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 09:15:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796652956; x=
	1796656556; bh=1oiSZvIMZQm85LD2uCTV9YKYVQE/UBJIAs6LPish+KY=; b=R
	AoDsEaLa8W9cqLmutLcXLk00mVYctaQD/nkd2fuIzYT5WhZMB56Gb/vWNUPN25tg
	rmMDBtfQ91JZokgX7YsA6gcEBxOV1COAtYpZAkEJ2eyXF8OtX8TYACUNHHeHb9j+
	tZTUSpXHphZJPJmE2x3OOP5fBZFc8ZFARPdeUKzM3PMmUmkFjXychyq+Id99X32v
	umQ5q8G2UR3Y1dVxUB+/20+1cshmkKZJVPx7Mh2gUjnX0VjmRmUtRQkEFW9zarIr
	0vr2qwFRk5re2ZL/kCR5hVKVcRAtdJJtcXJgzkZpIkX0z0WrK6pk6KfDPblevwjD
	+u7Er5xUNaWhjRmOf4Hcw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796652956; x=1796656556; bh=1
	oiSZvIMZQm85LD2uCTV9YKYVQE/UBJIAs6LPish+KY=; b=qMPDScjN/rBAKZz8s
	iVf+aCJkH12XWdm0zxO+t51/+VCcH4V9qewbX0vJ3xY645D8IzAffaT30CfWt5AT
	Nqvyq5Cff1JcDt8CPqmTi06XqROBUpWNancvDYVAqpyVDzlSmY3kxzlyviMK3okT
	5lkxBwzIoAUFbExfcYGn/jiPVQ1voJgcB1bOtVpqanGYc+T0+11nIKfdycuyYYD/
	75CznSv5X7ohlnmp6xAsoPBck5nm5JweWpvL5H8FpcIzFnzHkqgOALFbhG/E349B
	zM/VX1pq0ZnaBGMcjhKLkovRiyyfVV7VXACAqxrLz/I9QxE/fXPhJWsfkMR29Z1u
	j82Ow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796652956; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:rJ2i5lBgsyTf/TIwP3Xhyn63km13teEl0F02/pDtMHSuGxj
	cwyiy8Ud6eCCg7l+1Hx9SZyjxwmBm6JzDMuykfsAya1PTKA75PrRfjq1Zuy/wxrf
	UtwjyPqP6ZPZn2I1cO2U/bPrfQoUq1vHJUmegnotUtEFd13aUz6BcA5ipu+mnVGr
	OuCtPzCotkUrXcDhfidP26oE0RCGWcEOVYB4RB9IAD99MygDZMWfX5mqwGTQPyAu
	JxHYgqCpasClHH/pP+TDga6Gh5yk1WqH3zwTIDDWShZ1x8raUAmwjlLZ2lurpTvC
	xmzxrbzUu+LyKvzhZJO+IKSiDWNiUA/yv+vLQXw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:i6tcjktCGVJHVGqAA1GGEz8BCdEO68eXUMgv9C6Q7YE=:dDku8sXSki78M4M9VHW4zUpTaOfd8SWKsefq/neqy98=;
X-ME-Sender: <xms:nL8Wa_kZB7ENlKvtTSs2nGnZcynjNd6RDAUOFC2nXDociWrErVrXDQ>
    <xme:nL8Wa83i0BVmG5ORLPgX1qq7SZJgk-GOL8I7Frwv9IdR6a89n7wqGu6lClJNWlLck
    dAD0D1gOqh8on_oPQ1vBe_tLQ90WBv-ZYDvW8zeQ6bRRxWyxjIB3wA>
X-ME-Received: <xmr:nL8Wa8RN7_gFabnRLdS5n7sgGnJD_QpDTBIcLees62ozOmvv8kJHaOCakTTFr15-oR_HaVzHhQuEc0rhTrcRIR0MHcdRQk7goY_OI6o>
X-ME-Proxy-Cause: dmFkZTFe3Xy1CSbQYWN9JfUQG0rQX8lNKiVcSEBZvOkdg0diiAu9OIKU/qMMy8ELl/sssC
    TVjufnntm3ZEol95A88KguAllqBaksq/I/Dr0Od8EWnh++8WHjwpDMnp2cRYQY+54ULPVF
    vE0YpeyN9cIIEM64yKIkaSGU7az0xuMpYVrCAhpcen40XhryvxL4/YHqFROaRemhSOcw7g
    SCTpCVU0ui3g2T8kjs/pi7YGSPY2K77pdzH74qK/kJOCfMDCd2vzO3MZz5EBnaRjgbx5TG
    MKJgfm/aoJ74UAFOaqDO/3n3rO3j9PMwlvueNo5AzS37AKTGmLbLhKCTsmwlgX4tYyBer2
    ZtJPeW5IuTr/3xYu0KAgAsV3Rqkc+UmvVd62SI1h0eR7UeudTunOPOqEWMOzpNE9qOXWl0
    PgRiMy0Khp7QF5dmV8go45UtVe9/WlZdDeExcUrTAarz1a29cCbxO+Lrh0Oo+4uoqekpZc
    /g/AP1sgt/GKM57DUFumWlScZa3+ZZQHOBpn4kB8QP1WRft5c4aOCVoP+89gFvMLPEwKbR
    9ImvhFQX4wGaOGiZdMZVc8Ss5dKkPgl8iM2BA//obDKUvRUVRzN2S+qoLZJOmclnsP6OIf
    kNq6JBebFvJKgGobwaCmtec7zlVR50/+bOBW5FXj2OOXI7latJbWqr5Kbsag
X-ME-Proxy: <xmx:nL8Wa1wyKofghj6ylRkqp2JyMUAK04MYYxEyde_x2aKig9VwEyf6tw>
    <xmx:nL8Wa8BpyS2MNblq1Aulo8HzI95wb0X2Oh_HA_3ITYy_EY8-oeSv1g>
    <xmx:nL8WaxFneKMsQFkjTrGBrGPpxSVlk5Cx5FoUTbTzl_SnvkOb_WbArw>
    <xmx:nL8WazP9pg9LRvtpaSqy8VNkqnl8Umuv_3kH3mcAntUF6fOcA_ROQA>
    <xmx:nL8Wa6fui4FbvBlIstXlO17MdzQMqRUj6o295Liqq-t5cEM-4R9GwDC2>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 09:15:53 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Stefan=20Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v2 1/2] iio: adc: ina2xx: Fix 32-bit overflow in delay
Date: Mon,  7 Dec 2026 22:14:40 +0800
Message-ID: <20261207141441.7488-2-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207141441.7488-1-yuti@eastwillow.dev>
References: <20261207141441.7488-1-yuti@eastwillow.dev>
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

In ina2xx_capture_thread(), 1000 * sampling_us can overflow a 32-bit
signed int, e.g. on INA226 with 1100 us shunt and 1100 us bus
conversion times at 1024x averaging (sampling_us = 2,252,800).

Passing the overflowed result to timespec64_add_ns() sign-extends it
to u64, stalling usleep_range() and hanging kthread_stop().

Fixes: 8ea2a6386951 ("iio: adc: ina2xx: Use a monotonic clock for delay calculation")
Cc: stable@vger.kernel.org
Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
---
Tested with emulated INA226 via i2c-stub (1100 us shunt + 1100 us bus,
1024x averaging) on RK3588.

 drivers/iio/adc/ina2xx-adc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index c412f5ed46a1..9df5452c4471 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -840,7 +840,8 @@ static int ina2xx_capture_thread(void *data)
 		 * multiple times, i.e. samples are dropped.
 		 */
 		do {
-			timespec64_add_ns(&next, 1000 * sampling_us);
+			timespec64_add_ns(&next,
+					  (u64)sampling_us * NSEC_PER_USEC);
 			delta = timespec64_sub(next, now);
 			delay_us = div_s64(timespec64_to_ns(&delta), 1000);
 		} while (delay_us <= 0);
-- 
2.53.0

