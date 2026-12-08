Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796731531;
	b=Znaufbl67UO0RtowtPvjVvjQ+czLxYwOwb8RiGsxN7mtQ2NEiwppHnmrYN4rM80knFle
	 pcTeTUz6PVH3to8daYVa0qbuk0H7N+1xvQohagqo0XQFH+v0a6Y0mIn6Gw4FkpxaIOkja
	 R64XOBk6gyadIsTcMO6DewVRLmAM7C0fElKWMfJ3ku9wnkIKSXVLxhvq5YDE/6jt30qfz
	 0wXRf6QeqsAVQBZ3nWyAXMOEtQlLk99AD8HT4jCLyA2sBcO2xIo5GWudvGIQUd9appE8W
	 JuOf4O8DiLW+/rQsfidEKZ9YoufgCFHwsf/yPTLlWSU54kgIkEVaCvufcpC+DxpeGew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=savaTt01EjBVVWQ+H35Is+Y+/NkkmP2Qp+TuOXj6y7I=;
	b=P8yK/wu639fcHznt6Xv2iVqCDGEbF6TaEaV0tcpu9rFf5mzjKAqM0NzdcqIvqiJayztc
	 X6uqEbTROU4moaJCco4v38zuJtDvOkvLACLNtyOrGNN95txhxHqin3NMaIuj/t0iZEEM7
	 1jHvSZW60bmikdjrFtgpMr24QbjeI+twpA20pCUG2R2J7N41pMfl20i41VpTVsgreCuVY
	 4MNKsuokwRN0atq+R993lS2Z7ovpYcARwvDmXaxtpOg6n9aNQp9nWaEjQzJOc4aNtChPR
	 lVssNVKK8mJzTTnEqAMVNyhVDYDDFxYvKMD4YQcS4MwwB3782olRRl8VhjRM3WqNn/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAhh7gl4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E5B606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 12:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAhh7gl4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796731531;
	b=FJwHmAJpUpgK6j51rq3yBEeSWFpvWvn6jBA1X3jTmOb9Xc/2SJHIshN8A/bda9lXvJQZ
	 +FWPz0tkLWSqBZAl2X+vcl5i5kgjndZmE6GWbnSoVPDq52xgq3alv/Esdfly3iJvrdSa6
	 kWouQyu4x2dcsOcUigQ3wq9L8RUfq7deDrf5Le2PJ/mqBj291/kisNxALgT1Wpcu1bmFZ
	 GBASTOmVzUfK0kyYTuPeTCoX/mGlVxbSpmkGgnHuUZepAlv+GbVWYM4Bca21occIyOOrq
	 w+5b+KMKcdBxn7+yRqIL4RJaWqy+Kzl1IRJu0HAqSgsnxBf1V987qAyFXUDI7zl/O/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=savaTt01EjBVVWQ+H35Is+Y+/NkkmP2Qp+TuOXj6y7I=;
	b=b6ZOLDDC0T1kZyO6pKZPocAoDEKpvpeY0CDLBF16fr6S5H6HJv6u12QAJcAOIhY3LQ0z
	 K9tn0Ts4safVOxcyK7N9c/UBngJDTGIDAoM+W7vlMbifUi54EQwk4N2ipluq4a8A1u/YK
	 rMhBuXGcrtnYZIgrxEabi9diuvoxxOcJbUMLlpAaf6Pm4im/1gKqZdf+IE1ADZ77OArF/
	 G8atg84rwW6h1SGmykYd8iSLzA/RWZQGd2ej7jJS4jXHo6zWCjZqL4P9StYFp2c93w9rS
	 I3Jp4MKlg/3ZyXPD7V/zpErM2jYUOCw6RrxDFXsAUxIEqXw0Qzdhb+fD6+2DSVQyRow==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FE6C1F00A12;
	Tue,  8 Dec 2026 12:05:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731531;
	bh=savaTt01EjBVVWQ+H35Is+Y+/NkkmP2Qp+TuOXj6y7I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HAhh7gl4F0+GJf/IKbVbPIhr1TveECahsR1hoteh/KK1/Bq1nNhS85QXjeZjxSa7S
	 E1DwtDcJ082DF7sPyjHarzMyrYFQxA95L8IIfbfj19v4uVQO9ISyRAAKNtmNaHMwNM
	 Woo02Wx1I2kuEBhl/madXLYRTR73kUBwW3B60RfhgbI+GKtHa7Xwh10feCownYWehW
	 8/el/CEnG1rS3sKxNIa44/znIww9Cu1B7RoyDWm5hbHiZye0be+22NYzgjh6YjGxYM
	 drWa0lfsVqNtD6shfvC4QM/JXCDHoHDLFJTBkhOeoQVP71+KGUbzcl3fmQpgHYTKRJ
	 1Hg7lSNYrzlvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E702751317;
	Tue,  8 Dec 2026 12:05:28 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Tue, 08 Dec 2026 14:05:21 +0200
Subject: [PATCH v2 4/6] iio: imu: adis: Drop the FIFO handling from the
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
Message-Id: <20261208-adis-fifo-v2-4-7641a629553d@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796731526; l=1449;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=ZQy8RedzSE4eq8lwrJNkjxcejMMmPk6+99U/wt8F1lQ=;
 b=dX6wIhyi38TeL7yJRKd1Gx6oPvnJKlGzJ7ERnMW/YZXs1uCtYODvZnz3PHdOD11LBR0EwdVhC
 na6VYzpUh5JChLLmSPt/1xP8N1N/LJzmDxP9K1vgzJnQgF0NwJ88otb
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
index 1f0bad2564c7..765982c7d692 100644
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


