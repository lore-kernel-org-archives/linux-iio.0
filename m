Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419286;
	b=SFVY4z6rQWgNUDGVwHNTckEBmAcUqtL8IQB23h9JWQFY5WKWRqaED+yhVn/fhmHIPhQg
	 8PBvGqpExNcNwRPM36I5s5kJpYqQFxbq4a2xI+2Mm7rKuK5ukJQicN/Rn7l+a8JHn+L8H
	 MwpDxqRGLmeiIsp6tcBMms9pzFumQt2GUhjIKXy7HXCMlL4fA/a2NgclN/Z4k/KCzRxsz
	 gciggjK6Jy4osUSzq9T8QAdK/Sa3Oj0fLn1868KkB5DUNrn5LO2ZaWRxSBI1whxIO2k6V
	 43CUQoxQf2jRMjINcjfPIHA2GLzw7z+Cz3nU24h0532wGqrfaReI24SI5k79/sSAglg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419286;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/qp2W2aeY68gyrRx8u1bj7keMdHcCR875y/BBf6AZ78=;
	b=0fm5QvvAjXWHTxvvNfRhpLQvypV6JAsk914IFYEFuOaxA0ezDPlBuhC2OJCMy5a3I6DZ
	 sSO9SjMANG5+h/wc4P6mpRuZYhEHlRHTwDfjj6XacNo1wZDW4plVdNsx8xkCy1q1NerL0
	 i4e+iB5ypXGK6T3TiJSg7rlYSlZt/JOoe47eNEdgJcF7dVj+eYM/I7TH7oQWcJPIlIjZH
	 iBHOLYLBYoSlGXZPfpNhcSf3yQIflniJ/YcKjrLDRcd4hoqu1wQODQF3vHZLtBdct0m18
	 iRFlznt818Eb1LplqC+E3xDvC91Ssy4XWzGd7/ahZ2RfBSq92xHBH+FG/dVCJdCAPEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obhVzriW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9C7606A32D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 11:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obhVzriW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797419285;
	b=P1SmlhAK6GiBbQX+MAZyPyzimcqAK3ywfkU2kSI5fiGLuXuLn4zsikVA+MSxfrdjxr62
	 OOjbp84UmX0vp+q6Z4dwK2/4hNS2uCQ6VHjg88quULMS4AbiAuM1IadmFUbXTLzdUEJ8o
	 3h5Qe3UQzsSS48T/W3h+wkUy4jIdM4/qdo5tZxg2YU2gJtjGmyff1kX5TnGzshtXAYMew
	 HZycAIPSW8zrd6nENOu2FCI346LCXJFO0Xo3xuywg6A6sCGZ0Y1G9Xtt35lj/rhKM6n/O
	 54IeHc49ozphl1UAxfgePDoQwB9h6uiDIyD2XsPchsx+AXrnnSKyiwg3muDlRgQeqVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797419285;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/qp2W2aeY68gyrRx8u1bj7keMdHcCR875y/BBf6AZ78=;
	b=KT2De0lTTomVPcA+orkNTNUKqLMhHEa4OUQE6yTkIi5mM+kT9Bga93q+/UW4tJvz3Shi
	 Eudypf/Ai4yC6Vi4x+RhSZFlP5imOeDZE/t0kw07LWTp1cQkHF0ufK0mS4EDxy0gG/SF2
	 km+OgNMUHQgB1Ft6NHTGkpTGqACexcKRr9wAU27Zn4WlpNwYPZkZ/Y/EGcRbIUxSMgLgm
	 86XMlJwTYep7iNmSLRESQyy6GkGuJQ+YCykt2hBgfNzBciCoJqI3YnXfcY5SwohzGGzWH
	 WU9kRL5bGaQmJ+qaJGBttUX6OrsXe0tKXlIjxopaLk2g4m005igjIa0v8OQEUb9FFoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 524091F01568;
	Wed, 16 Dec 2026 11:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419285;
	bh=/qp2W2aeY68gyrRx8u1bj7keMdHcCR875y/BBf6AZ78=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=obhVzriWWVV+yvdtg8FzzxugTx3fv5TzXKKh87QzIepnH983aUUoxe3UdeRG2rqv9
	 1K9T10TmelAf3OMdTEMSz7qBpk70WS2uKPYHPMjKI5YNUUajFQu+SQqBb3Bk9a60hG
	 oXYRMa6FhdOvyKSDdpKurtFo91Y4V+Z2u5zAP+ZfBjUS5nJZa4zCAr6fHpZyy3tsaM
	 E3FvGk+TEvyhiozJp1eVp3WCsnzZVZc0+i24YKfRlnpXjNxG3xnsIdA+mYenwP9gCM
	 UJGkX48U1M274VLt/1isxa33e1T4Xo6MCjRcLgUwYVH93xtQWGIk6eMmx5xVfkWUAj
	 ufJBpxUmui/ng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D02735463D;
	Wed, 16 Dec 2026 11:08:04 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Wed, 16 Dec 2026 13:08:03 +0200
Subject: [PATCH v3 4/6] iio: imu: adis: Drop the FIFO handling from the
 data ready trigger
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
Message-Id: <20261216-adis-fifo-v3-4-10f8af60e9f0@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797419282; l=1449;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=aKSuinK5SP1b2FRw553JBSfsOv+ztqbP8UrcUNhJxqs=;
 b=RfWeglGAN6zelb9jS/3Sr3O8CLaBh7aS9OMg/kBHkXLKOTaE07p3JJ4J0qtx62dop4/eVBEeO
 O1aZUzr6F6tCgaKxim4EevKeWbHg/UiYZowwRvwDz7dSqEuT9VrFsR3
X-Developer-Key: i=radu.sabau@analog.com; a=ed25519;
 pk=XOZSO/Ut8qfYw7khL8lUF65Pgl+VLihISyS+Iy9jY8c=
X-Endpoint-Received: by B4 Relay for radu.sabau@analog.com/20261001 with
 auth_id=1094
X-Original-From: Radu Sabau <radu.sabau@analog.com>
Reply-To: radu.sabau@analog.com
Content-Transfer-Encoding: 7bit

From: Radu Sabau <radu.sabau@analog.com>

No device with a FIFO uses the data ready trigger any more, they all use
devm_adis_setup_kfifo_buffer(). Remove the threaded oneshot interrupt
request meant for them from devm_adis_probe_trigger(), which now only
serves the data ready devices.

Signed-off-by: Radu Sabau <radu.sabau@analog.com>
---
 drivers/iio/imu/adis_trigger.c | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/iio/imu/adis_trigger.c b/drivers/iio/imu/adis_trigger.c
index e988b40b21f6..84aa3cac4a73 100644
--- a/drivers/iio/imu/adis_trigger.c
+++ b/drivers/iio/imu/adis_trigger.c
@@ -84,19 +84,11 @@ int devm_adis_probe_trigger(struct adis *adis, struct iio_dev *indio_dev)
 	if (ret)
 		return ret;
 
-	if (adis->data->has_fifo)
-		ret = devm_request_threaded_irq(&adis->spi->dev, adis->spi->irq,
-						NULL,
-						&iio_trigger_generic_data_rdy_poll,
-						adis->irq_flag | IRQF_ONESHOT,
-						indio_dev->name,
-						adis->trig);
-	else
-		ret = devm_request_irq(&adis->spi->dev, adis->spi->irq,
-				       &iio_trigger_generic_data_rdy_poll,
-				       adis->irq_flag | IRQF_NO_THREAD,
-				       indio_dev->name,
-				       adis->trig);
+	ret = devm_request_irq(&adis->spi->dev, adis->spi->irq,
+			       &iio_trigger_generic_data_rdy_poll,
+			       adis->irq_flag | IRQF_NO_THREAD,
+			       indio_dev->name,
+			       adis->trig);
 	if (ret)
 		return ret;
 

-- 
2.43.0


