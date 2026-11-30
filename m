Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997640;
	b=tw1gwDwZjZ+/krk5jH4EhIqhNEeOCw8Onw2sE1rl+AJHOK3Gi5jyWIOKFS8T+jyo0ApQ
	 5G9N7Yu8YEEBlpw+379gBoLUoaRrMNb7KWmutWeOsqtJyrPu3ofUtw9PzNAChfY3Ln516
	 XcVowrWkVQxoG8yQbNhovJf3iBW6VfdruoGZLP2dllMvNuZCoS1B/6tIsVJY071MRwYqJ
	 yZuyKDHotn3ChPZ1s3Ol63eKbh+G1h1m2iCONzrsR1jWwesSgPq8MCmT4GIbA+FFYImSq
	 eVe0TE5d+oRD8nJHBhttBxzXMheLwQ8LyD0Yu474O08EYGseiBBFlGW71Avbu3pWjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997640;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=twtmFLM4xdbyteewoIvM0WntAy5Z0y8o21Z/h/l4DpI=;
	b=g9o3wD3tcanj/Dp1bNoVnhZUxSUaF2uQTQQu9601prppHJy/VrCWYGQmKVUN4QkzhwCe
	 AHCbBTsbBefUVSM5jevv7FadFIuo1acRtMwbUb2WGnwBYcocMRejmYij5mP4FK36gyhYI
	 3vRRIe5NijoR6QaO+A2pgEm4L1CAUw5NNl0uUx3mEJNqidb/kg+j7oIh28oZ+1R2irM/N
	 CuW/BLRrJhEiapk20IrnnBXuBDXTp0eaW8Yu1hw1Wishk4ueObAUWL93v3Rt1oRfGRDwQ
	 MH6nP71/tpkHTbqmwNwlQ8WelRqdXdKH894xv7xFkoEsR2TffTpcnnV2kC0mTeE4FHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MO9LGeyV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14960606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MO9LGeyV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844BE1F0089A;
	Mon, 30 Nov 2026 00:13:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997639;
	bh=twtmFLM4xdbyteewoIvM0WntAy5Z0y8o21Z/h/l4DpI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MO9LGeyVXdNgJE5h2UROQNeBq/MDWNdpr27G3VL1lP5P2IviL3swmVcCHPrYhszDU
	 32X16ne/gjGPuDRLPEB9brfJzQF8x57FFw2aBT0OXNJRjqrrRhTH5IDRumK950pfYJ
	 DLxKHydmfwPEXZ9ouQ5THmGueNBqq7EIxj+8R4at0bgfb6HrSwY6/VNGe7mpjQlnBW
	 TmmG6B7Zwb8jLDnsM+SOMZLGyO8ZASijk0v3OU8HTWMeIj5TATnf045W/YsryB9ezY
	 x6jMcsNlLV2GEjbWb3+4v2kkg+VQzCuOZS8buyQyL5WIbGSE4CHw5gtJhFim8pyxtQ
	 0alEF0mHWInpw==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:32 +0000
Subject: [PATCH 07/15] iio: proximity: vl53l1x-i2c: use
 iio_trigger_set_default_immutable()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-messing-immutable3323-v1-7-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1880;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=s12y8sN5wBmarvjTF93Edz9bh6v2uutjMFECVmpE+0E=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wPy4kuo/On23QNb5kZKcovIrlwT9alTmd9
 HFS38aa07eJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiIOVD/4529kvpWlWcwdLnto1MxU8FE8L36XjJFEUMEmuswrV/Ts
 XPv6cqHIrayBpO88nuxgkJt9mM9GgiWG8R/H+S59Snw46XX8xn1BwEKEdsTgIE2j8srXR3b3Iyk
 R1WwNn5+ch/SzU9EksK+qeznbm3QBz7GvDFw2RM06GN9U81d7aHEnmFyAilN5dBneozSQ0ElXCU
 mDPRgtkRcGXvH7m56PBRlqrt6CBgRQq5U+H2qdyzN4q71Yt3ahs+MAroVFIjVxBiuQscb2/sI1S
 2vnsds2Ev5zARHwk92O8mRyJhBaVUOZXqKMHh13DzBXIU3BBrzb+nm21iqGORc3AFt8QuMHNTzk
 5xqp8Vp3LhcipO20NqKtatcSoaUV1y1jSy2CRrDN1Yo3sLC1XJSSvE/CJdwbc0R5WlxKNrl1dEd
 /nwxlSKFHYn0qkk6rcTeXckqKR0H5wjU5wm3jLtplps6hY3DCubdOOiVRcY4SLz1XQufbGM8zYx
 xqCthlPjZbLGzNoPIpy72rKUsMEGKM93kFVtTmuO2JfMzm+1Vo+zOug7NzIJUfhi92hInNY30/K
 d085FbaIeLPKD4G/PSzvJbgZAWZj1upiNnGG0f30J+XcrujWjl2f0oGanNb3DE0fmBkK/Mf3jPH
 pnrSwbuDLWEtopRao74IZj7o5Y6zlDjqqRuR4JA==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Use iio_trigger_set_default_immutable() rather than taking a reference
to the trigger in probe(). The IIO core now takes the reference during
iio_device_register(), so it is not leaked if probe() fails after the
trigger is set up.

The driver only accepts its own trigger, using iio_validate_own_trigger()
to enforce that. An immutable trigger gives the same guarantee, so drop
the callback.

Potential userspace ABI impact. Previously the trigger could be cleared
by writing an empty string, or any name that is not a registered trigger,
to current_trigger. That now fails with -EPERM, as does selecting a
different trigger, which previously failed with -EINVAL. Writing the
name of the current trigger still succeeds. It is possible some userspace
relies on the teardown behaviour though that userspace would be broken
for existing immutable triggers.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/proximity/vl53l1x-i2c.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/proximity/vl53l1x-i2c.c b/drivers/iio/proximity/vl53l1x-i2c.c
index 5414ab09d817..bf584be6ecf8 100644
--- a/drivers/iio/proximity/vl53l1x-i2c.c
+++ b/drivers/iio/proximity/vl53l1x-i2c.c
@@ -543,7 +543,6 @@ static int vl53l1x_read_raw(struct iio_dev *indio_dev,
 
 static const struct iio_info vl53l1x_info = {
 	.read_raw = vl53l1x_read_raw,
-	.validate_trigger = iio_validate_own_trigger,
 };
 
 static irqreturn_t vl53l1x_trigger_handler(int irq, void *priv)
@@ -715,7 +714,9 @@ static int vl53l1x_probe(struct i2c_client *client)
 		if (ret)
 			return ret;
 
-		indio_dev->trig = iio_trigger_get(trig);
+		ret = iio_trigger_set_default_immutable(indio_dev, trig);
+		if (ret)
+			return ret;
 
 		ret = vl53l1x_configure_irq(dev, client->irq, indio_dev);
 		if (ret)

-- 
2.56.1

