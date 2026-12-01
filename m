Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796153227;
	b=wbGurtl45xST9cnkyFEI++AS4AIpHZYdSO8Vi8Vz9k3buEpc/Dqj0tf2XuzbUHzYAiPT
	 hHwZhRQNK9DUi9qRECXDdX3/NVmde6yq3gKx9qnR+kxVzEpMvkhKQR6CFWoVbIiGJ5PYS
	 aNCi45Doq3oFGrQDV++V8DiIyFbrZJev9y5/a0d3PuCm5Vz+EsZC8sEhswPzBndzgyfD/
	 D7uGEkj8a6Q9DOS74zL1AwblDln4jjbPIUX9ZDTU68s/y04psLXoHPgmVIGerm9c4AX/d
	 DGiOS0y4RX/sbD7IYN0R3IGFGkXBdVo+znAhxZ+BaicUYXpvCfqTBQG4oe7tuRNgbXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153227;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VXUTSPzhoEcGSwSklZojwFJulAitc6ty+H5UC5+khP4=;
	b=MwndUq6LBJYVvbR6pgdmU9dinpBjd7VEiwXbJV30C68VeS83P/0O9szMSWRpDcRizZCs
	 uNbkmtKTdD8YxHXYIBB49tb9a28wgH5DquUymWfcfzCXBj82TGjDYG35FjObXlOaAYTFF
	 jRKc0Vf7lv1WwRX7uXBGCc4FaBib9QCHRoqJDkG8uOXEI81FJR3Fx2HwCjbeRfRWoIzpm
	 uQ+3m6e0QaOwpkX8A7iiA9DKFCTbXzHNQ0cbKW1HfgMBGfqOCYzJFjgxHy/3cELaab/Gq
	 tMk+ixa9IT4CgkRHGGQAtlbBVjPiiGlPlUUvJDpYyOIofk4de2o1vbHPs4tBuNWFskg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e49cSPAN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E00606A320;
	Tue,  1 Dec 2026 19:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e49cSPAN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796153227;
	b=qOg4Ah8NhPA9GvjXSkEVoeRkJs1wY3OLQh/LyKnhWxHZpZEnQ/HRIjSfAQltOIWAZStZ
	 EKxSkGdMIVLK/xY0STokE9flSflAjoYUIGm6t+unC6NjRvf3urtbb+v3OsCKrgx1L5h/Q
	 RJq96KBPlyghBwS8pPbJbk7ZK8l6hy/Q3vKNKXgW17wqjf6qTz+5A7Yh6p1zSbedtcJ5j
	 xSO79Nw+Et/bOlipiQr127adTAzwfdU66k5oqIssOo7nrKjjY7j4AXWVSD5w9mb99kMQ4
	 Ah08rhO3LQhcqaF60Y3VNwYjQEE4hYScoLxL+OPdkpW8FzYzQNiyTlsP9/44b+Sz20A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796153227;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VXUTSPzhoEcGSwSklZojwFJulAitc6ty+H5UC5+khP4=;
	b=qDrLzKAdVUfFWkutwArQR7rGE0ZUAvYn/dup2cmxE6uDNGzJIzQl/V0x/BLZvoOCYHkg
	 7RA1oupsSHJV31e0x3bNvFby5pXOdQ494vlN1FtHjNBCYMObe4mWW2Ip/pUqEwNcsVg6O
	 foPXzByFJrkPkpBmE/WYxFUIObC0wYneJEJBMKnqMu0tYyXL5GfH1I+z7DEhjJrRukNDU
	 uJ1eaGYudv26DeJk1UIRekQzGECfJoNKxFaQbOWOupPWIBpp8jpOy0vAfGVLHo2rAxzPX
	 m/1V5PGzaWSJl8Y3BHWiRx0RJ+DSYAq5b2ZsnrTo9oOiFV3ZmQdW4wq2/uitIcDRQAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 106301F00893;
	Tue,  1 Dec 2026 19:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153227;
	bh=VXUTSPzhoEcGSwSklZojwFJulAitc6ty+H5UC5+khP4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=e49cSPAN5VcIf4eH+OjTddvw/0AHVmQ+FhV+Srnc6ajDV7MIydK1VIytmflDZWRuH
	 jO7okpCXyecPKHFKaYRBXVpFwDlkN9HSLd1l/SP6woIGV6W2g/c8xeCkJQ1ABtj3I+
	 HW+S76g7EcIRWsHE6Zbyunx7/ebtQKVNr3j33lts/ba+X7+GyIt/2mSq88GT4tz5tZ
	 eJCyNf/DQDEJ9fDx2/IVfFnU4SSq4Z1XverT+zYItkv7nXU7s7xyEz8nvPjkmUEFoI
	 wFpio5GqFLbsNWXmnh06bCFL85b7+INUF46nCYhQw3Tk8t9z2WgKDzN0lSFwSwh2sM
	 QjDKFZTvWiOUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 942FA4F021;
	Tue,  1 Dec 2026 19:27:04 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:27:02 +0400
Subject: [PATCH] iio: gyro: fxas21002c: Get the regulators from the sensor
 device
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
Message-Id: <20261201-s2p-lpr-iio-v1-1-dd9309a0c65d@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3WKjAt2cgiLdzMx83UTTRHNzC4tky8Q0cyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgAt38tKbwAAAA==
X-Change-ID: 20261201-s2p-lpr-iio-a5a7788c9af7
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Rui Miguel Silva <rui.silva@linaro.org>, linux-iio@vger.kernel.org, 
 stable@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796153223; l=2173;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=LpkPQBUeDO+D8i8kLdIy0poJiSFdmKi/uYb27Ugl8jk=;
 b=tlqtTTnE9Hd5nlIUH3pxOVHwMS6mz15FQYnHyKn9yf+LLaX91D3KpujOeXms6EnLToN3eD43g
 psxjBrW7WO2CnIyWJeh67HMFB8Aor/53eHeKMRni/QNFyPTytV9ppMf
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

fxas21002c_regulators_get() passes dev->parent to
devm_regulator_get(). dev is the I2C client or SPI device, so its
parent is the bus adapter or controller. The vdd-supply and
vddio-supply properties of the sensor node are never used, and the
regulator references are added to the bus device. They are not
dropped when the sensor driver is unbound or its probe fails, so each
probe adds two more.

Pass the sensor device.

Fixes: a0701b6263ae ("iio: gyro: add core driver for fxas21002c")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
The supplies are looked up on the bus device, so the sensor's own
supply properties are ignored and references leak on every probe.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.
---
 drivers/iio/gyro/fxas21002c_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/gyro/fxas21002c_core.c b/drivers/iio/gyro/fxas21002c_core.c
index a88670207cec..aa12783579c1 100644
--- a/drivers/iio/gyro/fxas21002c_core.c
+++ b/drivers/iio/gyro/fxas21002c_core.c
@@ -912,11 +912,11 @@ static int fxas21002c_regulators_get(struct fxas21002c_data *data)
 {
 	struct device *dev = regmap_get_device(data->regmap);
 
-	data->vdd = devm_regulator_get(dev->parent, "vdd");
+	data->vdd = devm_regulator_get(dev, "vdd");
 	if (IS_ERR(data->vdd))
 		return PTR_ERR(data->vdd);
 
-	data->vddio = devm_regulator_get(dev->parent, "vddio");
+	data->vddio = devm_regulator_get(dev, "vddio");
 
 	return PTR_ERR_OR_ZERO(data->vddio);
 }

---
base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
change-id: 20261201-s2p-lpr-iio-a5a7788c9af7

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


