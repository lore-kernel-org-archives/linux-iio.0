Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064281;
	b=hVSwqMzt8sPxULMWz12ziiGWSK/vrZNF2bGIErt1+XPOFRDy2u4Y57XOdRnXl2j6xjb6
	 NLb9+V6AD0Tf5FiFsAGmiGfLTUr61r0TOE4Xn0rd6vH6XyVRXMfp979LCQp9nrVw1W2Ne
	 iObZCMq7t019MJHHjgd/I/7SAZb+vMCc6Iy1yIyAeaPCKNmkEUQhRHyW/XMGTy0VSEhib
	 k7B/RoMq2IWQfPKDWqOkcC8hqpuLoEJJmjQUV+Mwen3ew33z+KlE1QlJ8tYfU+E9b/PGo
	 OuUvUbmgphx1IBEqfa/tOKBGq6CeYm9YhICk1K84juQJ98Z/Ml8ohAmXCBHQUSfo5gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064281;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NgMqcGForUpeie9hAWlrc4DP9KSJ12cX8b5I+gu7Vfk=;
	b=b9d/oUrXWPkQSAfw/peV9SScv60/wAyg2BB00NkuNnEA8Slq5JnMsjONedK1hWqBepyk
	 blzRheAacTdOASkTk5Qsz9me+TOmPHbf2E6I0njnauSScTbh4Y105BcXsPlo0Vqf2m2pv
	 v2iBsJw57aIbFPZ2vzC/e/QGosLM3+00KHnI89NkCdnEKmMubT1D851I+ji6c1OV9QDiX
	 2gb8RrBGY00gzsv0DQe6c23s+KpaAy94j8rTy4B/3pHZoLeRu+rdzrB8NYXVVsFrBzvD4
	 yt3+YOlrM6KL9kmyRFjnthip8L8Gcfc0XmZ+4hQgCrvAKeoGxWWJ/NR4fuqvf5RL6bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY7s7TGT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2DA606A339
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY7s7TGT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797064281;
	b=jFebXS+3PdK4hOtQ0IJ8WZlDdKxBQnCFqpjeIbpPn/q0S05s8PLaKmG+oU1QotJi/XPH
	 74PWe2F2MnaTxzkDLjA+6i37NnoiEOhfOQBfnxg0zCcgIWfCkGWV81d7hXsT3ucJoc6BB
	 Qp5A4pMphKBgkAQjUH+P+5hwxZ0Pz+WKQnTbqR8mh1sb3UaQT73oIdo335QjNkvvQYKyi
	 tA0O4k28RE6kPKuqwRbiVEq6Vec0PIZSPYc0U+Rw4Hqb86zCk/zmRvmhctYuICWboWW0Z
	 qDZm2AhkY+m5yxYA/YHpaN2ZvvIE01z6H0RFRQdg3f6Ue+5eaGRqlD5UbWnpLwWr8rg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797064281;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NgMqcGForUpeie9hAWlrc4DP9KSJ12cX8b5I+gu7Vfk=;
	b=sD2JQQye15KH/kU/wcl4Es1QNGpG+9KTfh5THJDcEamc6OGxPjk+r8j3WzMvzgFaoOpZ
	 AbAw1siBcxa72gvWi0Er/G2j767R/TKk4W0jUVk/Fp0yqj2KD9x7AOy4Vao2IVjrMVz3J
	 SaY8QmhwQ1/Nrf9kVUOhw4WycoNqUD/bkpYdvUB0LgsDkcCel4ZFVB+yVqY8EnpRIWs9W
	 YGtUQQe04nbWZpu5Kk6rwqdoqlW4h8i+N15PKl8QOhW9bQu7SDYwgrtGIq+WkG5lrGIjF
	 rItHV8hHG4Lo+3R6wqj+DOQm0h3JIA2jYFD2yyy3mMrJccrlegUnYcJ4bbayyVpvpPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06FAD1F01564;
	Sat, 12 Dec 2026 08:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064281;
	bh=NgMqcGForUpeie9hAWlrc4DP9KSJ12cX8b5I+gu7Vfk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MY7s7TGTLdLm/iDpFwpBVmEWiVRRBho5dLesdtzsrHjjf3do8ZCnhA9ipvWXNdkOB
	 QBxGNKcRCkWqYLh9PQ5rc4x3N1wQQBGPD7OcDTB5/rFjhRWgFddomzKlslh/ECwDl/
	 wCDpA9qSIR0Ilw3SC7SHGZt4y3YjxMgZDpogowlHAusGbfSGLqYtjmL0kRhMWT/lBj
	 q0ULLxaeTW49kAQlbMJV/D5qqwwUnQNY5ri3eYdNy0IbGnNUWQmt0q5Wb5bHOMGenO
	 HeGnjhm3Eo47i42jYfxLSku+Wh26eXxzl7b/z9vz/L53Z6f9gYxpwULrm4M02dsqnd
	 ZQ3xdgpOv4Mcw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8940452D4F;
	Sat, 12 Dec 2026 08:31:20 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 16:31:21 +0800
Subject: [PATCH v2 2/2] iio: magnetometer: hmc5843: use FIELD_GET() and
 FIELD_PREP()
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
Message-Id: <20261212-hmc5843-rate-mask-v2-2-bbe4785cff0a@gmail.com>
References: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
In-Reply-To: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 linux-iio@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797064279; l=2604;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=esLkZCgo4yM7of26NFsN7zwZbd2t87yRm4WfZ4LE1XI=;
 b=KtWR5YhiPDnfF1OgWIT5fX5WWPBD+5kZGkWZyoEkt8VvEoUp+yxb/wpYPIqNNZAVmw3iJzhFl
 mw2y/vjzyJTC/ZDBwWLdqWr+BLDdhRN3K0ihH0q76mi/fS4/w1OGcr3
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

Use FIELD_GET() and FIELD_PREP() with the existing masks in place of
the open-coded shifts. Drop the two offset macros, which are then
unused.

No functional change intended.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
A userspace harness gives the same results as before this patch for
every 8-bit register value and every rate or range code. Not tested on
hardware.

I used an LLM to help write the harness and this patch.

v2: New patch.
---
 drivers/iio/magnetometer/hmc5843_core.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/magnetometer/hmc5843_core.c b/drivers/iio/magnetometer/hmc5843_core.c
index f252272ad7f5..ffefc2654cbe 100644
--- a/drivers/iio/magnetometer/hmc5843_core.c
+++ b/drivers/iio/magnetometer/hmc5843_core.c
@@ -28,7 +28,6 @@
  * Beware: HMC5843 and HMC5883 have different recommended sensor field
  * ranges; default corresponds to +-1.0 Ga and +-1.3 Ga, respectively
  */
-#define HMC5843_RANGE_GAIN_OFFSET		0x05
 #define HMC5843_RANGE_GAIN_DEFAULT		0x01
 #define HMC5843_RANGE_GAIN_MASK		0xe0
 
@@ -47,7 +46,6 @@
  * HMC5843: Minimum data output rate
  * HMC5883: Typical data output rate
  */
-#define HMC5843_RATE_OFFSET			0x02
 #define HMC5843_RATE_DEFAULT			0x04
 #define HMC5843_RATE_MASK		0x1c
 
@@ -294,7 +292,7 @@ static int hmc5843_set_samp_freq(struct hmc5843_data *data, u8 rate)
 	mutex_lock(&data->lock);
 	ret = regmap_update_bits(data->regmap, HMC5843_CONFIG_REG_A,
 				 HMC5843_RATE_MASK,
-				 rate << HMC5843_RATE_OFFSET);
+				 FIELD_PREP(HMC5843_RATE_MASK, rate));
 	mutex_unlock(&data->lock);
 
 	return ret;
@@ -320,7 +318,7 @@ static int hmc5843_set_range_gain(struct hmc5843_data *data, u8 range)
 	mutex_lock(&data->lock);
 	ret = regmap_update_bits(data->regmap, HMC5843_CONFIG_REG_B,
 				 HMC5843_RANGE_GAIN_MASK,
-				 range << HMC5843_RANGE_GAIN_OFFSET);
+				 FIELD_PREP(HMC5843_RANGE_GAIN_MASK, range));
 	mutex_unlock(&data->lock);
 
 	return ret;
@@ -377,7 +375,7 @@ static int hmc5843_read_raw(struct iio_dev *indio_dev,
 		ret = regmap_read(data->regmap, HMC5843_CONFIG_REG_B, &rval);
 		if (ret < 0)
 			return ret;
-		rval >>= HMC5843_RANGE_GAIN_OFFSET;
+		rval = FIELD_GET(HMC5843_RANGE_GAIN_MASK, rval);
 		*val = 0;
 		*val2 = data->variant->regval_to_nanoscale[rval];
 		return IIO_VAL_INT_PLUS_NANO;

-- 
2.34.1


