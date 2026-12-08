Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796731530;
	b=WhMAEVGu4Le382kZkhK37xS72TY0Xi/pEiCGFeA2LRr7mbqs/MaeWNdugUR6jLqFwgsA
	 CppqVYz2mtAHpRHdA7xlBOiPu/JQdD9ksPB/VeJoTkXYokoiEplmMiMgNC+vPdvUG4Jo8
	 G2jsawXq7aAo0IJNSpuy0ZZHp6PTX9ln95BhCp4nFVkoK/NY9Lz9L56SV78jirLaNVqBL
	 UheEzwDlT888XxvW08XkipXEmCzw0MQVs8pu/tmIg1Esei+gpMoIyhMzqEFGHBt95y5SW
	 Cfw9l89qm8wpd2b22kT7eLLNQTTSwfSqnCXWceemusQUZqTue+YVIJMok+TOet5cclw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731530;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zztcXn05wIUkS3ZMZmgNy/x1mUVakpxeGhULnaIa73w=;
	b=cC2jKkNnwc3UH66lL+XG+UrlhyWhSVStOztBPIDaVDEuF2QbJT+DrSwf/KlvZzzhgqgU
	 yLGy0tx5+HGVruIy0xLXU9aez1+DByXOEoqAFMf4rofnd7s66fE6AwSrbeQmdUoc+BSh8
	 Xrku8FZ8KzRCtKaSkwjlPW5ECEVNBTCiF7uXxpQeftMsCfVOLKYeQ+vwoCag3uGWncuHC
	 aQ80nzFIjUzQAaiiUQ/KmBjI1MLhFrPAeo4tlvmhXHsp5r3JDxaMF2JH8WZqn/YeWv8Sz
	 AuAApAp6Nf9IX9+kQQ6SnXeMSA56wtxXwdRZE8xGXMG9wNSOTmFvTDyMZLFKfp9UaLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksspz3RJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6D0606A33B
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 12:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksspz3RJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796731529;
	b=PnzipemgZ01f3Y5P3E8I1UO4vww0fH/qkheM2DT0et2WiwlNkGR1UL/fDa+vuvtzhSke
	 LInDO6eNpT5zWyBfwKp+3bRFcVpjnq5/mhaSAdisd9pBc3aIuWzw+JgigZDOI+uW/enaB
	 fDrlV9+xjMhdOLgFlKl0Ir6V4bx9/9tiR7UXCDSQbwC7VIvII7RrOuHy83MozCo79xxUg
	 MEDuxQUhq6Y4CA/EMYEp23krpBt52ngCG3vhV+Me0tplJarYNxoYg3cyiVZy78px/NbWA
	 Jpejbzzjh3F/F1IqJw1JIGbckKljHG2h1OOe5VEq4DmqlFET8jGtv77cWxIRHiq0NrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zztcXn05wIUkS3ZMZmgNy/x1mUVakpxeGhULnaIa73w=;
	b=Jv/rOxcJqI/LF/+kfWrFJ27Kr2qTedwhjdMGLboG67F3Hz2q2+mc5ijcKpbtwKESnrhu
	 aLPwjRdd+Jo3Is+Tb6TG6tFQJzdjoQu08fVVu2z80/uaNXNQSXxB5GGpqRJBksmseeGjl
	 xdhE59aKOipM5Br4yqjr6MHMcKdoXoNIzW8uhRNfAn2Smny4XmzeRQ5MMbAvUDKwsz/BG
	 4T97ZcxS9AOaFO35It4AloWrdWQa/WBk0az4b31u9c142Xn2rRzEZKMOwXrRMoUC/vzlo
	 9qgIipxX3y230yEcnHc3hroj6CgoyyRzLhnqg0LvscDce8snQmTI5ciW0g1VzgIPhhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1A2A51F00A11;
	Tue,  8 Dec 2026 12:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731529;
	bh=zztcXn05wIUkS3ZMZmgNy/x1mUVakpxeGhULnaIa73w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ksspz3RJJGeeGjaCt5h2MAX62qumOElYLWIjJI/XtYwHfB+JkyIFekXy/ctTa7x/9
	 7n2i68OA5QYblf4KXnWb+yZpvcUxowVVG0x7af7AB26kYT9hohdTGborB2IA6sVSKl
	 MURvKIdc3m5rtnfwTq0MqKi2u2PF8n4kznIV4GxGhoxIi4y7bTDQOVHTP4fQT+fq71
	 dU5pgL1P8XRuAfYapQeaksUdhKIjaVC8BVbWPZR6znfMEKVw9hdm2sbjD6i2HnEO7q
	 KJYVJdpxxc6hKmIzjD8TF1D42vyvlMq/v/cVxNZf7JZeOJfq7qlyIiqVswySLbluqW
	 IGAayIbFm9/Jw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9148D5130F;
	Tue,  8 Dec 2026 12:05:28 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Tue, 08 Dec 2026 14:05:19 +0200
Subject: [PATCH v2 2/6] iio: imu: adis16475: Pass the device and timestamp
 to the sample helpers
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-adis-fifo-v2-2-7641a629553d@analog.com>
References: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
In-Reply-To: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796731526; l=3328;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=5BQh5nF/fg8PKi8MMyTgUuL98vgwuiTzBq54Q+UqpWE=;
 b=pRugal5AHOKELWk3uj1tu6+qXy5Wnz59y7sOaorTXCSs57HKSOcAqQBtPsrVoq1VLtKaElpnR
 sXm6Ui6lo6oDBZxzcbaUJbgp+VpmwN9Qnf4qZAXzmJfIt+aYNbbNNqa
X-Developer-Key: i=radu.sabau@analog.com; a=ed25519;
 pk=XOZSO/Ut8qfYw7khL8lUF65Pgl+VLihISyS+Iy9jY8c=
X-Endpoint-Received: by B4 Relay for radu.sabau@analog.com/20261001 with
 auth_id=1094
X-Original-From: Radu Sabau <radu.sabau@analog.com>
Reply-To: radu.sabau@analog.com
Content-Transfer-Encoding: 7bit

From: Radu Sabau <radu.sabau@analog.com>

adis16475_push_single_sample() and adis16575_custom_burst_read() take the
struct iio_poll_func only to get the IIO device and the timestamp from it.
Pass those two instead, so the helpers don't depend on being called from a
trigger handler.

No functional change.

Signed-off-by: Radu Sabau <radu.sabau@analog.com>
---
 drivers/iio/imu/adis16475.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/drivers/iio/imu/adis16475.c b/drivers/iio/imu/adis16475.c
index 44520d9216a2..6922ffb48516 100644
--- a/drivers/iio/imu/adis16475.c
+++ b/drivers/iio/imu/adis16475.c
@@ -1561,9 +1561,8 @@ static void adis16475_burst32_check(struct adis16475 *st)
 	}
 }
 
-static int adis16475_push_single_sample(struct iio_poll_func *pf)
+static int adis16475_push_single_sample(struct iio_dev *indio_dev, s64 timestamp)
 {
-	struct iio_dev *indio_dev = pf->indio_dev;
 	struct adis16475 *st = iio_priv(indio_dev);
 	struct adis *adis = &st->adis;
 	int ret, bit, buff_offset = 0, i = 0;
@@ -1652,7 +1651,7 @@ static int adis16475_push_single_sample(struct iio_poll_func *pf)
 	}
 
 	/* There might not be a timestamp option for some devices. */
-	iio_push_to_buffers_with_timestamp(indio_dev, st->data, pf->timestamp);
+	iio_push_to_buffers_with_timestamp(indio_dev, st->data, timestamp);
 
 	return 0;
 }
@@ -1663,7 +1662,7 @@ static irqreturn_t adis16475_trigger_handler(int irq, void *p)
 	struct iio_dev *indio_dev = pf->indio_dev;
 	struct adis16475 *st = iio_priv(indio_dev);
 
-	adis16475_push_single_sample(pf);
+	adis16475_push_single_sample(indio_dev, pf->timestamp);
 	/*
 	 * We only check the burst mode at the end of the current capture since
 	 * it takes a full data ready cycle for the device to update the burst
@@ -1694,9 +1693,9 @@ static void adis16575_update_msg_for_burst(struct adis *adis, u8 burst_req)
 	tx[0] = ADIS_READ_REG(burst_req);
 }
 
-static int adis16575_custom_burst_read(struct iio_poll_func *pf, u8 burst_req)
+static int adis16575_custom_burst_read(struct iio_dev *indio_dev, u8 burst_req,
+				       s64 timestamp)
 {
-	struct iio_dev *indio_dev = pf->indio_dev;
 	struct adis16475 *st = iio_priv(indio_dev);
 	struct adis *adis = &st->adis;
 
@@ -1705,7 +1704,7 @@ static int adis16575_custom_burst_read(struct iio_poll_func *pf, u8 burst_req)
 	if (burst_req)
 		return spi_sync(adis->spi, &adis->msg);
 
-	return adis16475_push_single_sample(pf);
+	return adis16475_push_single_sample(indio_dev, timestamp);
 }
 
 /*
@@ -1748,18 +1747,19 @@ static irqreturn_t adis16475_trigger_handler_with_fifo(int irq, void *p)
 	 * First burst request - FIFO pop: popped data will be returned in the
 	 * next burst request.
 	 */
-	ret = adis16575_custom_burst_read(pf, adis->data->burst_reg_cmd);
+	ret = adis16575_custom_burst_read(indio_dev, adis->data->burst_reg_cmd,
+					  pf->timestamp);
 	if (ret)
 		goto unlock;
 
 	for (i = 0; i < fifo_cnt - 1; i++) {
-		ret = adis16475_push_single_sample(pf);
+		ret = adis16475_push_single_sample(indio_dev, pf->timestamp);
 		if (ret)
 			goto unlock;
 	}
 
 	/* FIFO read without popping */
-	ret = adis16575_custom_burst_read(pf, 0);
+	ret = adis16575_custom_burst_read(indio_dev, 0, pf->timestamp);
 
 unlock:
 	/*

-- 
2.43.0


