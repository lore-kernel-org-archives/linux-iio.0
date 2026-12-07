Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653041;
	b=OLqlDxJNy2l8bB/Cft9sTIjCyGCnaErq1LHLOCkYWz/YDSxVWSaU8q/bVp2adrbXia1C
	 88/6JXeMaQAUy1vPWc9NSPtWbJjDcRy4L04U5fJwZdEhmh4+gNARjljkM+jRWoDte/Ev8
	 LPzk5rUv/Wd3ielanB/S81QraXWMLm+2eF/Wtcklq+Aam2h6I1kBkjhdnZJSwGHCcvkUA
	 sc6fqPX/8fNs5FyVtGcZoUTvpXTS4rWxxjjd5i/ikXOja4QeZUt8rXmNtlNbk/Su+h6e7
	 5UB7dF8nW6kEC9nIT27WrLoCKroASGtbzjeD8oMcVSWx2sLeLo55Woz7slfEpAiRh0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653041;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VEkUi8AFyEJFLOuI8ZIcoLsUVAexEl2teBnCexLHbZM=;
	b=AqstJWG7cYvtOrLwDiW0t/++5SkY2YB2Dt0koLIr/JLEKSM1IhKV909Q+xaPChC04y5B
	 /DbKKGXNmsObhernXeAmYSkRwacMrbWxnnmN8NAy9N+0KDqgogd0+kPYdVua3RPiyxaKN
	 FZ0YseIKJIJQAFfDpQ2mH9dCQJ3wj0/re1ptRTnBbqPfzGguLXsLw8Nq2pBbMU51Fzlej
	 witbd3qB9SZXLg+iEHOOpqNYpN2eP2iYbk1+bQphB0QbTDys+oXxrUQyRZv1WlKXEmzkD
	 VolKBwGkwySD23z9ePoBHWJwhK52WaPHqWNlK0B65/PhY54aTV49wf9+UaUEMZ/4SwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiF9PBqf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D69606A684;
	Mon,  7 Dec 2026 14:17:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CiF9PBqf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796653040;
	b=y9MOIe6SYJSUnsh/gCmhMxDEpl1j5APtHlttlXtkfGSKBaHvsdGIw3gvl1dy59baF5Y1
	 kJNff9hnOXcHtVlSVfsjAQPowL8apq3ey8w/SmB/P+6ccXHBe79/ELKSsxElR2lh3dHHj
	 xnByA6+G0wfcCol1Z7MQTkx8jy9rdKerorrwnezZvTNkAhOJhyO/N39o+15NTJ/vajziN
	 qettnUTH32U4z9bXj++ybPYw49u15YHSrAIHf7lyDpZIFJg8HtHubOmtNLRbvKw2kVAaV
	 a46b++Ho54WF1lwS0jT6xMCHNIuTtfmWr6vdXdv5px/XsU1i8dQItyFRzv36QYg4Acw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796653040;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VEkUi8AFyEJFLOuI8ZIcoLsUVAexEl2teBnCexLHbZM=;
	b=AFI+8YnCZGucv2Eu+FtkxbX8PFDwJ6stAnEUlimjeiIKxHFnvcsgcQbvU/1HVmMAazJC
	 dO/DgleBWzpkNad3NlnA7RQNk/s8yoyCGzolgweDl05/nciLJUE9lmck/G3MrjgBzUeke
	 POW04oEzS/2Ns0LP+wBWgw4GECjsFWdaMiJE8tpX+HPDkOBfT4waud41kOfxFQ+dh3L4U
	 kh0Cv+LnYGmMf1NSxqlWahz8kLPoePau87MeInNQAGV8E2ZkOpQbCCPKy5qcSt/E5OVVK
	 CPOu0WIE5CDzOCOkUSgQUC8pNOiP6c/Vu1pEfD/7pehF0x+W+mOZ/VP2HFXRc5Hto6A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE3341F00A24;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653040;
	bh=VEkUi8AFyEJFLOuI8ZIcoLsUVAexEl2teBnCexLHbZM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CiF9PBqffzuVqAwclVxBvS/Jey+KIZnNE/+N+tjBbifTEpcaozyMIi5iPikyD+uPQ
	 Ivh41LssRE5Ws5lHoJf2owEH0dBRM2aVYi/+Wg9g5qwSudUjrH/U9gi8CeGdreqiHO
	 RSadx49GpwU1uEqz1DPmMI1ygdBmwRMxPMajizXPQHDPMVBI2hiFgn2U8Pm4HtQsj7
	 zLWqDI88swP4HSJ48qMmfd4t/Fu7G4c9GOm8plcF9wlInRVsVYEmq/3kLW+xMCf66Q
	 JcZ6vuJ94eizuPhU9cTHYIRIQi02uNWtK8y/8NR5D/9KGYE/M3kX7roURKNBEFEmsx
	 FBLbSG2FgmSUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B78150D8A;
	Mon,  7 Dec 2026 14:17:19 +0000 (UTC)
From: Aurelie Fontaine via B4 Relay <devnull+aurelie.fontaine.tdk.com@kernel.org>
Date: Mon, 07 Dec 2026 15:17:14 +0100
Subject: [PATCH 6/6] iio: magnetometer: ict1531x: add magnetic reset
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
Message-Id: <20261207-iio-mag-ict1531x-v1-6-e64942d73e49@tdk.com>
References: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
In-Reply-To: <20261207-iio-mag-ict1531x-v1-0-e64942d73e49@tdk.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aurelie Fontaine <aurelie.fontaine@tdk.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796653037; l=2801;
 i=aurelie.fontaine@tdk.com; s=20261207; h=from:subject:message-id;
 bh=YeH+QZrykXiiIh5WIQojVWzVfY0vVBi940hp26+Y3HM=;
 b=mQl7ts1Wdsc2ml5jOKF/KRKyZvOtJMes2PPe6YI6KKAynjV5qL6XrDzNLy1waZWjgx55PCpqZ
 iuEY16P0QF0B5iJOQqCvcoaKMAzxqhmAanQWnuGExs6ey5dTtMCqHII
X-Developer-Key: i=aurelie.fontaine@tdk.com; a=ed25519;
 pk=pv0WyxZm5hYkO8AL1UtIgOYL7E6rg8MOBfqHD+5ItyM=
X-Endpoint-Received: by B4 Relay for aurelie.fontaine@tdk.com/20261207 with
 auth_id=1776
X-Original-From: Aurelie Fontaine <aurelie.fontaine@tdk.com>
Reply-To: aurelie.fontaine@tdk.com
Content-Transfer-Encoding: 7bit

From: Aurelie Fontaine <aurelie.fontaine@tdk.com>

Enable new ICT-1531x attribute magnetic reset to set MRM mode
and trigger a magnetic reset of the TMR sensor element with a
pulsed current.

Signed-off-by: Aurelie Fontaine <aurelie.fontaine@tdk.com>
---
 drivers/iio/magnetometer/ict1531x.c | 50 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/magnetometer/ict1531x.c b/drivers/iio/magnetometer/ict1531x.c
index d51d99f3db6b..19618d59e011 100644
--- a/drivers/iio/magnetometer/ict1531x.c
+++ b/drivers/iio/magnetometer/ict1531x.c
@@ -98,6 +98,23 @@ struct ict1531x_state {
 	struct ict1531x_data sample __aligned(IIO_DMA_MINALIGN);
 };
 
+static int ict1531x_do_mrm(struct ict1531x_state *st)
+{
+	unsigned int reg_val;
+	int ret;
+
+	reg_val = ICT1531X_MODE_CTRL_MODE(ICT1531X_MODE_CTRL_MODE_MRM);
+	ret = regmap_write(st->map, ICT1531X_REG_MODE_CTRL, reg_val);
+	if (ret)
+		return ret;
+
+	/* wait 10 us and go back to sleep */
+	fsleep(10);
+
+	reg_val = ICT1531X_MODE_CTRL_MODE(ICT1531X_MODE_CTRL_MODE_SLEEP);
+	return regmap_write(st->map, ICT1531X_REG_MODE_CTRL, reg_val);
+}
+
 static int ict1531x_do_single_meas(struct ict1531x_state *st)
 {
 	unsigned int reg_val;
@@ -313,13 +330,43 @@ static ssize_t ict1531x_samp_freq_store(struct device *dev,
 	return count;
 }
 
+static ssize_t magnetic_reset_store(struct device *dev, struct device_attribute *attr,
+				    const char *buf, size_t len)
+{
+	struct iio_dev *indio_dev = dev_to_iio_dev(dev);
+	struct ict1531x_state *st = iio_priv(indio_dev);
+	bool mag_reset;
+	int ret;
+
+	if (kstrtobool(buf, &mag_reset) || !mag_reset)
+		return -EINVAL;
+
+	guard(mutex)(&st->lock);
+
+	ret = ict1531x_do_mrm(st);
+	if (ret)
+		return ret;
+
+	if (iio_buffer_enabled(indio_dev) && st->odr >= 0) {
+		ret = ict1531x_start_pulsed(st);
+		if (ret)
+			return ret;
+		/* init frame count for ignoring 1st value */
+		st->frame_cnt = -1;
+	}
+
+	return ret ? ret : len;
+}
+
 /* do not advertise 320Hz because it is not possible with single measurement */
 static IIO_CONST_ATTR_SAMP_FREQ_AVAIL("0 5 10 20 50 100 200");
 static IIO_DEV_ATTR_SAMP_FREQ(0644, ict1531x_samp_freq_show, ict1531x_samp_freq_store);
+static IIO_DEVICE_ATTR_WO(magnetic_reset, 0);
 
 static struct attribute *ict1531x_attributes[] = {
 	&iio_const_attr_sampling_frequency_available.dev_attr.attr,
 	&iio_dev_attr_sampling_frequency.dev_attr.attr,
+	&iio_dev_attr_magnetic_reset.dev_attr.attr,
 	NULL,
 };
 
@@ -460,7 +507,8 @@ static int ict1531x_init_chip(struct ict1531x_state *st)
 		return -ENODEV;
 	}
 
-	return ret;
+	/* launch MRM to finalize init */
+	return ict1531x_do_mrm(st);
 }
 
 static const struct regmap_config ict1531x_regmap_config = {

-- 
2.34.1


