Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798728357;
	b=ZhD3vzWaP+RZsceDgEDZ3ejJygl3YtmqZDDXn1+OhUJJAZF1q7ykR6snRxrZ2KWC/Vp1
	 BJvYHk7J13fmw4zdUskVvlpDKlQ40nd1qkvc5Pz+4cqjibw9oeO57XY8mbKM1aF1Eq8xS
	 NfVO8Gv2aaybpcL56pMMrGp9dR4nYfN7uiuJDkkmiouSHefy9qnpRcYphCAC3IJWsTYDd
	 cPcfYIHMo5jQgybVLxvVoRnbivNbvZNww5r67A/5i0pRqOzBk6rnjLf6b+E0vOuuUKrUu
	 V3SvwPD2lhXNMBVsz8uFQ6u5C3EZdNs6yMRzUA914Vq2lzBf+zra3eKaFk8Q53vK7xA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728357;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bFvn8SviNxu0EPmVvl8dcryTW0Seqx8lNMcW5TE0Nh4=;
	b=ofsKPieUc/Sz2kg65/yV1M0MeDUk4mHIq86hmHiNsQ7etndbgJ17dZMVeT5+AibnlevL
	 TWmGM97REfcr/quprm9HWL1MnauXxsExWaHO2xa0R/mPHw85IUS3fIDrsVRwP5LbzGmQb
	 aezqAogUyV8Yvg/SVYty6dynE3ZUuTr1LYBhItKXFWEE7wHa5JVBcgvx2KhlsyOHfQMng
	 N3LrEGPSY0SoxjmbnkMU57RITYz5wHraMxmc0Kam7lr/vOMgBb/8rlHidalvEu97yib3f
	 pPwmqI3knfKK86vNEWxBEIcB6HVj4VE3A3o3UstUta+do7H486IujYztZAS5RMWlSsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ob5BfbHv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840E4606A6A7;
	Thu, 31 Dec 2026 14:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ob5BfbHv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798728357;
	b=020RjcHlE3HjeEAvWpY91U2W5vKSMBDyqwSGSMPE78Gu9SnFpTVA3o9uB1e2jqT/EjoX
	 xCT22yXHd7u7qMZaoFZCxNpep3r9J4GQenwMJGJyNMD6QccVoELM9d4UyjpIOeRxJd6iE
	 u8H4RRxfzz2xrlf8UnMU+yAWJedUb9LsQ973TFmsgbrFIMP4oDEST6TagjUEHptlVmNvf
	 zBa8il+E8WXY5FM2L6qrqrS0IXfW2gLZk4J7KNwinLsAD9jn0feF2XXPUKVyUtzi65bJm
	 Q411EtnYtfE+n3lCWOqQnYzsPZEQ1DPh+qxOGIXaBwGp24w679pW/ocJPQ+ioe7nPLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798728357;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bFvn8SviNxu0EPmVvl8dcryTW0Seqx8lNMcW5TE0Nh4=;
	b=WqWZwvgjANE84EOzg36zlRqgwbLS3J3XCpFe4C0bretnJx3GLx4pmHQitZ9WBnBDjOyX
	 n49J9BGLCoOcuN+cu8Elln+eZpvLMOgZ3OGCYGX77JqHUeZbz8aVzEmjQbOVyeTxxLY/1
	 k/VMgnrZddOuPvDyDSUhos4GbwmsWnyXRdB9CXN8f7niPdk8fuG2hPH/mzWQ6N9uUPpB/
	 OmWN7JU/vpl3L+cqf918BwvxZNwItpSZSlcmEqmhJQu1BYS/8EenGf9fqdrmTHQAoGq8v
	 wMXWBjQzEOpGOzknftMPXbfhxjt9u4MwYVuvJNbpD4bg9btNHtvhsZImlJgNfu+Cnsg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 956EA1F008B3;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798728357;
	bh=bFvn8SviNxu0EPmVvl8dcryTW0Seqx8lNMcW5TE0Nh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ob5BfbHvcVX6L+svAL+OVmCM/YP+DElxQyHrrd9cYyMJfr/ZfO81JWcoEZJ3mYPwK
	 aLL7coBcuveDBiQWf5vIp/vRhhsEecsgeG6jsSqek6Fx1EnyAi10r0Jd6D2finWf2h
	 Fz/eC4Al9AoVtEg9bqwQZiE2oA8d3dLRkEUmS+kR+HvMyBkJlcRJ1WOkq5NlM0QYB8
	 CUFp+udtQDy8KhTTiMxNbc5/oKKxtTT0MFod1cZv6USZ1xJhk7K+bBRhmEtuvuFJLz
	 x2wONA6mkWnDfvJHaEmKbirC6IIlBCOU5hRvEg/HIMhSevlIlQzTcWayA8blFg1c/U
	 C9b/deniU7Ybg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 207DC58EE3;
	Thu, 31 Dec 2026 14:45:56 +0000 (UTC)
From: Bruce Tsao via B4 Relay <devnull+bruce.tsao.analog.com@kernel.org>
Date: Thu, 31 Dec 2026 22:45:42 +0800
Subject: [PATCH v3 6/9] iio: dac: ad5758: enable the supplies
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
Message-Id: <20261231-ad5413-upstream-v3-6-cdb880ce3280@analog.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798728353; l=2050;
 i=bruce.tsao@analog.com; s=20261017; h=from:subject:message-id;
 bh=VglHVGU5dg7mSnVhwUlGvPL2Dl8BUbWo9KMo4tLacFE=;
 b=N+HHy1YsEthdcCwqwtWaIPkJy1LMwPbXXobEz7aiXqsj1eyvDddqwu9k/v13nLT3em1hhDFFC
 Xm1DRpRYF0HDdWolh3r5UIj0kPZJXwziTubBd9/r9av0Pnds0hFFMv+
X-Developer-Key: i=bruce.tsao@analog.com; a=ed25519;
 pk=dT7qI1i91oYvnYmY2ljmdZ0ZQoCZIzrQ8hnsyjuBedg=
X-Endpoint-Received: by B4 Relay for bruce.tsao@analog.com/20261017 with
 auth_id=1215
X-Original-From: Bruce Tsao <bruce.tsao@analog.com>
Reply-To: bruce.tsao@analog.com
Content-Transfer-Encoding: 7bit

From: Bruce Tsao <bruce.tsao@analog.com>

The AD5758 has four supply pins, AVDD1, AVDD2, AVSS and VLOGIC, which
the binding now describes. Get and enable them at probe, before the
first access to the device.

AVDD1, AVDD2 and VLOGIC are required by the binding. AVSS is optional
for a unipolar current output, where it may be tied to AGND, so a
missing AVSS supply is not an error.

On devicetree systems a required supply that is not described is
replaced by a dummy regulator, and a warning is printed.

Signed-off-by: Bruce Tsao <bruce.tsao@analog.com>
---
 drivers/iio/dac/ad5758.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/iio/dac/ad5758.c b/drivers/iio/dac/ad5758.c
index 1e5e41d87865..3658552ec800 100644
--- a/drivers/iio/dac/ad5758.c
+++ b/drivers/iio/dac/ad5758.c
@@ -12,6 +12,7 @@
 #include <linux/math64.h>
 #include <linux/module.h>
 #include <linux/property.h>
+#include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
 #include <linux/unaligned.h>
 #include <linux/gpio/consumer.h>
@@ -865,6 +866,12 @@ static int ad5758_init(struct ad5758_state *st)
 				     AD5758_DAC_CONFIG_OUT_EN_MODE(1));
 }
 
+static const char * const ad5758_supply_names[] = {
+	"avdd1",
+	"avdd2",
+	"vlogic",
+};
+
 static int ad5758_probe(struct spi_device *spi)
 {
 	struct ad5758_state *st;
@@ -902,6 +909,19 @@ static int ad5758_probe(struct spi_device *spi)
 	else
 		indio_dev->channels = ad5758_current_ch;
 
+	ret = devm_regulator_bulk_get_enable(&spi->dev,
+					     ARRAY_SIZE(ad5758_supply_names),
+					     ad5758_supply_names);
+	if (ret)
+		return dev_err_probe(&spi->dev, ret,
+				     "Failed to enable supplies\n");
+
+	/* AVSS may be tied to AGND for a unipolar current output */
+	ret = devm_regulator_get_enable_optional(&spi->dev, "avss");
+	if (ret && ret != -ENODEV)
+		return dev_err_probe(&spi->dev, ret,
+				     "Failed to enable the AVSS supply\n");
+
 	ret = ad5758_init(st);
 	if (ret < 0) {
 		dev_err(&spi->dev, "AD5758 init failed\n");

-- 
2.53.0


