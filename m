Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419285;
	b=FykXqQLC2khxoBmq39aT079aRz27v28JWa5zJL6wAbsMAWTX/grqu7UgTt2OY4jf4fdm
	 CbW2emMBm5pZ6Ia8FKf+CwPTUl2HiSnNAw/JYGKObb1K7PNlv+5gWhe+amPwIKF83SXJ8
	 SPbgmuFborFK8rn/uqp9ALbWf/0oj542lrpVUXlaqAkztqtjxrrF+/JyKlFRC/imYg9fl
	 9WY4BZo7Gv0Ax/A48IWBILvdd8D2kc3fBrMMb5R+D3k6F/Brn4E6JspYZdgG7tfOrboau
	 jCjuRkHK09ScOosYDXf/ZpjTh/fqEoWbkcZ5r1ih6ZewudJSU5Au9woDjmyQHRzIzlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419285;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zztcXn05wIUkS3ZMZmgNy/x1mUVakpxeGhULnaIa73w=;
	b=VPVBdZDQBCOlY+qp5kjdLMaiPxclwKneL1zIYsYdCgiRDyJQ8/uxwPZb6JFYbJ57LckA
	 nVVNfyx91t2KoPDggLYd/s2J4rT+qy5AHkLGbtHSY6zSWDjf4/zFermF19sp9uIngQ96Z
	 G4VRDOnyqMMLGj48jL0IlKvA7dlC9wc+fQCuLV87tqlMnh9L2aiyM0LlKADl6Rqtn4he6
	 rv2eIDuzcm7BYsn32CyycLYbrxdmm5N3vhCGUccrHJX9Z4uAz6vmXL8wJSodGdAIGb5IL
	 1HEhsazIk2wG9RKqwf7zi27RRZpz8EM9aR6Y2pjRbiUeA9zO4eHCOUcRgu0ah8sAWMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPnQKZc5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5A5606A329
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 11:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPnQKZc5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797419285;
	b=HVitAjXHVI/c5go5wphoNCAkwPhlFh91533JpDsaIvC/hV60vywWNQG0SFE/z31cwjU3
	 +iRx8tl4rB5yKSFe1jlMLLH/ko+KMXXIXmx7fnKf6mZ9tz+EWE0hUdHMF7qfHwFnr5S+X
	 6jQlY5Ezm9UUT9P07nC0VJbqNfLz10r0u0AAnMB7zS1rBEYR9cmGGu4Jb9C2jTklZTYFG
	 m1DtFtcFYyK5UOQyYIfPYnTmoH5+g9nD3P7QrFk4Y3wkSyj+RjJwVgpyC4cIbgTlyhMIV
	 c9bqHANXzKyi/TGHxmY1rHJuzxZrS9dIs1Kzi3vSdns2ZjXpWt+/sQ2qVLJPOrCx+tA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797419285;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zztcXn05wIUkS3ZMZmgNy/x1mUVakpxeGhULnaIa73w=;
	b=GscJTqCE5O28DHD7HLOmz+m0N0Cl3cSrY/H/9jikYO2S7TWuGm62rxlnnC31rmBSsKUQ
	 vvduHvPUCnfnBlbuQWI6UH7RCXp0zCKWx6niUEoj2E5sp3Uf/SeJJDF5nTTIR8RRp6Bl6
	 fcqWfc2HNeBnZrrhABmX8b1nyP1Ruh5EK8U2eJ4cLDKmvyNJRCud2bYc9yEgXkQSZUP9x
	 TjNP1WIwovmBdNvMc3SDiHTloJ0F8nz5QVB5wT6HSzc/T0YRdafcYKORrPiQ/aQxNHoF1
	 uBoxyKHj1O2Yp22lduwNN+NYeJGihc5NGfxjABOLLCYJ6x21m7WxS1yvd6H0iaVq52w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D294D1F01565;
	Wed, 16 Dec 2026 11:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419285;
	bh=zztcXn05wIUkS3ZMZmgNy/x1mUVakpxeGhULnaIa73w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gPnQKZc5Zvq0bGqXpRIesdaWJj6YquDTJ5lcU8orfPuDWbudzd0jiUFOlPpj0AXaG
	 oXmNt/HA9UFYp/uRH2Mx4ZuaxxYVzAgBwddg+BbX/v5duglQxBjFDYtFNouaXtyVqX
	 r1OFPkPzIe09yy0ZfjoJmVaHRp0/umOYAwScEvNdNFqrXkKtIK5WwEPNSTF1xNRrv4
	 Vbke8XRr/frnCNxTW/eRnHYBfpBS+H+4TtRwG7z6LzT7gRJxmq8rd4EBw5seXNkHJ5
	 mU8Zo+YWok3hkHsIUqXbjPLMgPYMWVIUX8+8Sawf7fyjmDCLpylQUeduo2ObFOH/Vr
	 RfHORNjQ578UQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5FDAF54635;
	Wed, 16 Dec 2026 11:08:04 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Wed, 16 Dec 2026 13:08:01 +0200
Subject: [PATCH v3 2/6] iio: imu: adis16475: Pass the device and timestamp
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
Message-Id: <20261216-adis-fifo-v3-2-10f8af60e9f0@analog.com>
References: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
In-Reply-To: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797419282; l=3328;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=5BQh5nF/fg8PKi8MMyTgUuL98vgwuiTzBq54Q+UqpWE=;
 b=WrTUUhNIEeu6MznMEnFDxSZXbua6Ju9hZmHBnua7XCb/i0hUbnvvxvgxARNOIWuBTm0giSVnw
 hmTI38CCH4EBigKwPHYUb4+4lp8I4SkfL4hzioCdUbYFbVAuYCPhXUJ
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


