Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382849;
	b=Oz+ByTytspUiUWQhJJxCDGncs3+Z43BFn71mefvzvM5yOOuTX5sf+Hi/C9/trmJcgG7r
	 7kYJYKqhhNDiLsd8+atQ3ZbZgmtMHblRrM77YA8UFYseG9B5V7wAPUhkhQqxeOn7zaRQU
	 aF1kXyVWfyjMv+zJSten6nwQuE3+HbLwokaUQNbfzztwHTp5oYpakoInK0/1t1AN03Bdc
	 nNWsS5yOVg7lvQsxf/ZG1DvgNXNAPKHgIfd6lBwmkoCgsnFZe8A7rHh6/L+d1PAnBPX3b
	 RwLmy3sOyHcb5I1j1DkzRd4sDJci0C2f2NNw0V1k03MJm6NqPF0lwn7pWbfAJ7p+ZTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382849;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sL6px8UpOItpl1KsCqONG/9oN2Y8fRO8Z7Fr+myFxcI=;
	b=Y4TcLyw23Ii/YPlLf9MYTCMnHg05dSrV480ojppseAckLjak/k9qh9BghfCdAwc0pAbE
	 J+Mb8KxPVl7sGxwQJH29Lhdke13iYx98/NoEX1wu1pYvII5aNSrPOnCtqp458QCrMdZRb
	 QTOS8xbUEbMT91T+Qz/+4bAy7t5h893JL80olrBg+8Rq+P5/NvCxdRbL0uWtS4EsDPWZP
	 I95tGUSG5me7jOncnPwsppK54voXoGlaLImNpWUCkg+8UNtRezWur1AB8wOZtUsDV6R4v
	 hySCc3RF/wXTmnQdzy7UObHQTH4m7mwQTz0qnXTt43gMJ9mvudkGZDyMQZ8TVWMofpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erk6emZD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFE5606A32F
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=erk6emZD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382849;
	b=CgJk0bbrFiH3aOtFU7W+9bvOrzvj5WLpDjHrK3CvKfFFn4mPpWL1Yo5XMmuoYbTAQ6pM
	 XaxiR8w9FM2a7ugs6KCPP6S8Sc9odAf0lpoJsSe4bXM9T9q3y1NbvYjHXZlBz3g+U0mPK
	 dapdQRbXL0EIBF6IjDC2O7pF7ajSSrMhhCgcvOGpEDQKI5IEJaXi7bY9YfcrXVsWLnQq+
	 y7aP8UMBhNO5N2p1HFzEQIKDiwfmHtMdS0YznaUZbq8MIEhRqog/UctTqui9I+fdjvKcy
	 cJ2kv1d8oHMXmutwaHZlwMUGQ34MGWuLTJ8SWytMUz1w46Wbvb07P2ako3jt3YD51kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382849;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sL6px8UpOItpl1KsCqONG/9oN2Y8fRO8Z7Fr+myFxcI=;
	b=L2uJVj468w2S3zsvMa0mE2cMU9qXTOuZwZGRUYYPzAkoyFVVo/x+5BuoP/GgCo+TeqTt
	 d7CaOJ+iNtoSB4xSfM3FLtWuQQogqtqox8tuN/TbVRU3y9fRMcqhM8GxHBrcAyqQzuJ+R
	 jjeksQBVyhYlnBviE47F7ZLKoGb1WUDzisDDUwhZINjs9CtpoTCiZkLBcWADAVfQmxtmp
	 kP2QDkU+CMw8RKpOPZAP/itEPi9s5r7MCzlqiEVev/64njTWLm5LfihrLATjhFtpT1BnV
	 pI6y8BpxV9Xt60X39dPAWu9MnaAy6mKpP1eQiPWXmrPZetVlTU0fbVlOPwJSC2VWs4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6AD01F000C2;
	Fri,  4 Dec 2026 11:13:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382849;
	bh=sL6px8UpOItpl1KsCqONG/9oN2Y8fRO8Z7Fr+myFxcI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=erk6emZDgmmdZjRvkfz7F5RaBdJfjVRsIRa+ltRjGPP8F5Q6DWvFpgWG3D1jtTYmv
	 KAxJAZ8xa5HBIP6+btPc5C1bYd/5rLdnz8i5FxcuvsVz4BNyBqhgs9s9J91skE0OgZ
	 BR6kviYLME4pflbw9NSUxvowZbLDCCzYBolpKjMpEF5RAnGt/X5uqQfgEgF53Ne3Jg
	 L9zVZgNS8pdgzIIk6vpWdSOBLkdBCGUHLVriAej6ejhAPhuIx8diAZIcab5uo0GIx0
	 ogC6CGyouN1oDaHLqQwwTK/mjf1CJwsxmRrqU5Y5E4JcXPmhfthUEJgq3RsXN9K/jz
	 FGjxxNxySMl4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D6B884DA63;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:12:56 +0800
Subject: [PATCH v3 05/18] iio: accel: adxl372: support mount matrix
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
Message-Id: <20261204-work-v3-5-c7b74b9bc63f@hexin.host>
References: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
In-Reply-To: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
To: linux-iio@vger.kernel.org, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2233;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=QsystK0Vw1mNoaRjCm9QfiCro6xt8vgXv6+Klbvy7g0=;
 b=PZSPPJJzOaXsf+GCxTKpAfIoyLva0PKFG40OgWJSOw6CmyJyQoWL+N+IbhRpAgW2pjtTDRyoV
 igH7AB6kUzxC+AWtuJGWgZeIwlbOKgqQzEeqf3KoCMXnbo23NSKD8+B
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware (ACPI
_DSD "mount-matrix" or the devicetree property), so the orientation
reported to userspace is wrong whenever the sensor is not mounted
axis-aligned with the display.

Read the mount matrix at probe time and expose it through
IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/adxl372.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/iio/accel/adxl372.c b/drivers/iio/accel/adxl372.c
index e375d068a3..becec9a491 100644
--- a/drivers/iio/accel/adxl372.c
+++ b/drivers/iio/accel/adxl372.c
@@ -315,8 +315,18 @@ static const struct iio_event_spec adxl372_events[] = {
 	},
 };
 
+static const struct iio_mount_matrix *
+adxl372_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info adxl372_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, adxl372_get_mount_matrix),
+	{ }
+};
+
 #define ADXL372_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = adxl372_ext_info,					\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -368,8 +378,18 @@ struct adxl372_state {
 	__be16				fifo_buf[ADXL372_FIFO_SIZE];
 	bool				peak_fifo_mode_en;
 	struct mutex			threshold_m; /* lock for threshold */
+	struct iio_mount_matrix orientation;
 };
 
+static const struct iio_mount_matrix *
+adxl372_get_mount_matrix(const struct iio_dev *indio_dev,
+			 const struct iio_chan_spec *chan)
+{
+	struct adxl372_state *st = iio_priv(indio_dev);
+
+	return &st->orientation;
+}
+
 static const unsigned long adxl372_channel_masks[] = {
 	BIT(0), BIT(1), BIT(2),
 	BIT(0) | BIT(1),
@@ -1292,6 +1312,13 @@ int adxl372_probe(struct device *dev, struct regmap *regmap,
 		return -ENOMEM;
 
 	st = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &st->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &st->orientation);
+		if (ret)
+			return ret;
+	}
+
 	dev_set_drvdata(dev, indio_dev);
 
 	st->dev = dev;

-- 
2.53.0


