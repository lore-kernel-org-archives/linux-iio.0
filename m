Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798728357;
	b=qgzUXw6Mfn5Xg6gvvaj6F0TmtYX8b66f4vCepvQirWMs0H3fj3Yn3YCvWyngeQs4vCl8
	 D34T5vvmjjyp+g58HVmLqwk+wiaMa6R5asRaO8wi4enlO9ubjK3+KzE9P0QsdjSB7RdFe
	 CeUaVkXr3coJsIbl52XLvLT7eX1SUWJPqIACN3m4hFe3yJc3m+/ROmrScVNATkeF6RT5j
	 oXe3BXS0mugeV+sgnZfbj/7vnrXTPm5iPZVYcDB3pWqYBbhm4NznsDpN4sMTUfz7LXS3Z
	 wlmeL3yiMTdd04LQo8O7RqNwPNrHLY59gemVMAF61Yb82dqNjt6HHPERti6YEHHJ3+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lwZxeZtu2+JVOjsAq7ISP3uHp2HxqJstRoaPhnktLvI=;
	b=mpsylAO4mapPcbdq2PY+M2iNXAozABio1jPVDaVtgrpDeBl2zWagwbCSqW4aQ+yUg/WV
	 wJjigtfHI05sfi6FSbU/FEKlvDvaq/W1LG3W9BUScBaKneoAHjVcU7CCzQtkHmP2GIlux
	 KtN4iQhZqxuQYnkkFmoz+gTDdw7pwtGpqtqmNLRkVHmICbW56PmznBA3RWm8AlN9mPdt7
	 4LtAI+t3tSQnbWbLwGlP5fWkMB7m4P3imsACTwioPjWVSlRhbH0H9+mQM8krUANkceNJB
	 W4skbXQIEB1Y5UMBIkJwMGPgTRslwk6jtbenLFOneX/w0mlMHmw7N1x42YwRQDUY9kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4T3yrxt;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56DAE606A6A2;
	Thu, 31 Dec 2026 14:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q4T3yrxt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728357;
	b=CqwMOn3/b5LIdqmNeWuzs4sSwGfMrRox46K5dzBBv7tSfK3c2wI+iBj7hMSTb9fZOnke
	 SwZKmSx24MdyZu6eA7b4xvYkvvImFfGxaNTwMyPWQTP6pDc0ueNvVjYsuxSD/e6BxLEwA
	 UYbbW0bswR+PiHfAL+xoJn+GwOfqeCymLTW7x9EKBPrkZ/U99vKTmmoHc0swXyoUXeUMk
	 FYqVcC2bMvVxcR6zSS42GMFNCLUZkBgMK/SBjyogvMaAaMn3EXeBXAfwqxncOHwo7liid
	 fUqt9qH3UmXccYyu9Mc3hNtsTJrwCewp5Lvp8TtjaYnr5N4F1OWwnEwfHU/AjINTC5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lwZxeZtu2+JVOjsAq7ISP3uHp2HxqJstRoaPhnktLvI=;
	b=WXxjlTYmuAY3qEBguQ23US+QHfBjhNjwSiVj27H4y8WtDFpdleIeRYGxUF9WIqMCFNdq
	 RXQhioo0ejDEODaNpsDFhL38bkA3qGk1veE6qgXH5i5xKBe/l2addnnkdIFeGeKVfnQNG
	 09GhdkDjNIQ7FLEmQ3qxgyMyXQEVjN/gM8bzMZnHdzlLIv1tJphT7f4C0HbEpDSciBp5Y
	 si+CsJblyt/GopATbFXQ6YG409VSFMGGuht2KvQiMrlYzFSalm2tRsZj6vWddXxi7W3xq
	 WsF4iQf/1qLJ46IFND2pRKkaWAdHFmr/FsuiT47k4B8IBQuLKSCmUIrDGNlPWGvT/bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F1371F000DA;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728357;
	bh=lwZxeZtu2+JVOjsAq7ISP3uHp2HxqJstRoaPhnktLvI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Q4T3yrxtuXPaXlJNt7fH9jwrBgOOFWtsTn6fOsYyiiVRRZkIzWwQBtn8T/b5bqp98
	 zTWK1rk2gZxlW/OZjtdQefnYrD8cKE6/ihSnVhDRj7dGGi9/FWJrYPAAgb1B59Xhpn
	 TdSXDgIACc1klajpOarshn/rsGGTuHQZWAIUiqrAsRN3eVvNeLu+pIkjgYrTACljc9
	 ziWTr6EVxIk/vdM1DzEosJv+5FKTgjCPEXZDFdqdXr7EM78KvVGlh/fckuIGp/EBj1
	 kasf8JkTmvbQoW8QtoTM8aDvJyI6IuiQ8CkynAHJdmvgIguPSd8UBzColDvGvgBqGB
	 lQYTJ2OUE63EA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D414F58EDF;
	Thu, 31 Dec 2026 14:45:55 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:41 +0800
Subject: [PATCH v3 5/9] iio: dac: ad5758: add has_dcdc and has_crc to
 chip_info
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
Message-Id: <20261231-ad5413-upstream-v3-5-cdb880ce3280@analog.com>
References: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
In-Reply-To: <20261231-ad5413-upstream-v3-0-cdb880ce3280@analog.com>
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux@analog.com, linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bruce Tsao <bruce.tsao@analog.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=2914;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=7rv0u8hjY6VT45bz5axsvNRS2XQCqKiuQtI8pUbz8P4=;
 b=Bhc5OxjVChee4NF6k2o/yV1kwqE2BIrylWYairok2kRNu2HExwwy1CYd+Jfv4QIppgagHKoKH
 cdqdzrbKmPVCOv+1d6hTdx6jMO7vq4DwdGdN06+xXhKyCD+pG0sDylp
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

Add two flags to the chip_info for features in which the devices of
the family differ: whether the device has a dc-to-dc converter and
whether the SPI frames carry a CRC. The AD5758 has the converter and
does not use the CRC, so its behaviour does not change.

This prepares for adding the AD5413, which has no dc-to-dc converter
and keeps the CRC enabled.

No functional change intended.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/ad5758.c | 40 ++++++++++++++++++++++++++--------------
 1 file changed, 26 insertions(+), 14 deletions(-)

diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index f75cd1f06752..1e5e41d87865 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -96,10 +96,14 @@
  * struct ad5758_chip_info - chip specific information
  * @name:		device name
  * @realbits:		DAC resolution in bits
+ * @has_dcdc:		the device has a dc-to-dc converter
+ * @has_crc:		the SPI frames carry a CRC
  */
 struct ad5758_chip_info {
 	const char *name;
 	u8 realbits;
+	bool has_dcdc;
+	bool has_crc;
 };
 
 struct ad5758_range {
@@ -794,9 +798,11 @@ static int ad5758_init(struct ad5758_state *st)
 		return PTR_ERR(st->gpio_reset);
 
 	/* Disable CRC checks */
-	ret = ad5758_crc_disable(st);
-	if (ret < 0)
-		return ret;
+	if (!st->chip->has_crc) {
+		ret = ad5758_crc_disable(st);
+		if (ret < 0)
+			return ret;
+	}
 
 	/* Perform a reset */
 	ret = ad5758_reset(st);
@@ -804,9 +810,11 @@ static int ad5758_init(struct ad5758_state *st)
 		return ret;
 
 	/* Disable CRC checks */
-	ret = ad5758_crc_disable(st);
-	if (ret < 0)
-		return ret;
+	if (!st->chip->has_crc) {
+		ret = ad5758_crc_disable(st);
+		if (ret < 0)
+			return ret;
+	}
 
 	/* Perform a calibration memory refresh */
 	ret = ad5758_calib_mem_refresh(st);
@@ -822,15 +830,17 @@ static int ad5758_init(struct ad5758_state *st)
 	if (ret < 0)
 		return ret;
 
-	/* Set the dc-to-dc current limit */
-	ret = ad5758_set_dc_dc_ilim(st, st->dc_dc_ilim);
-	if (ret < 0)
-		return ret;
+	if (st->chip->has_dcdc) {
+		/* Set the dc-to-dc current limit */
+		ret = ad5758_set_dc_dc_ilim(st, st->dc_dc_ilim);
+		if (ret < 0)
+			return ret;
 
-	/* Configure the dc-to-dc controller mode */
-	ret = ad5758_set_dc_dc_conv_mode(st, st->dc_dc_mode);
-	if (ret < 0)
-		return ret;
+		/* Configure the dc-to-dc controller mode */
+		ret = ad5758_set_dc_dc_conv_mode(st, st->dc_dc_mode);
+		if (ret < 0)
+			return ret;
+	}
 
 	/* Configure the output range */
 	ret = ad5758_set_out_range(st, st->out_range.reg);
@@ -904,6 +914,8 @@ static int ad5758_probe(struct spi_device *spi)
 static const struct ad5758_chip_info ad5758_chip_info = {
 	.name = "ad5758",
 	.realbits = 16,
+	.has_dcdc = true,
+	.has_crc = false,
 };
 
 static const struct spi_device_id ad5758_id[] = {

-- 
2.53.0


