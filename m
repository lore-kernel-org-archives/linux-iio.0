Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796811565;
	b=xUWeOI8OSd4zbNtFR81zUnOtpXMPEDSX/1yEHZUjhkuHcqsZigumptiOpLJpft3bqPNs
	 cd3zds9bVcIpOAUGcG9oxDB4nf4JZToGXDYm1jXw5c6kxEfsYOrh1QLJXZlbG5odR2rcm
	 AUjFk1BWnLrHt9zPh/5+vDY2U7uRpj8+piJQ8HirAV21NjUhvtgFWHth7DH4CjiYCt15j
	 nVQBPV9xnZg6JIdthG57/D0lCXShlrHtoL/xMWey5a24quJwH/wYo6Kd/ksaFbs4fylXa
	 7rJWD3L0/rZECF0Ds8IASW3HXsafcj+mkuqsaK/jQJSSC6j4PMNxyA76KzQoylryh3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811565;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hfq2MxXvhCxfbGpcI8kUcKhl+Lk5rOnWL87SnjsRhPo=;
	b=284mJTdjIaaG2cNN3tTO0fl6+b9EJIhvIh0TpQ7tnpduLvjPLcqYU1KoBlH0yRJOLsbB
	 wDB8gnG25WclaLkfGMr9XpYieqgY+tSIPp3nmopMqin/xCt8URPshrTS+aLcrbOrY399m
	 jtvvDDQKJ8uVzp06Xmzi18nzaDUIbLsc0AtfjyZHt07rF5etuPp/rsj/Jo4BMVXpu3Gtm
	 zdwk1bEXnfb5hpFNEPhOiRXmqkDcDdTWlErAc2Jw4CZrfq56UEsl/vQq+F/ZnbUUJdK+2
	 lpe6Fyy68Cq5YChx1DAfLb1YCI5BJ7W3bA/dfKo3NqapbX4e69kNDgw5VnzegxH/gzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1XbljEg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627AD606A330
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 10:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U1XbljEg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796811565;
	b=dNvozxdnQJGgLi/jzUKxS/73W38l5o+nR25HyDX7wlK7t20obuZtT/nmO+o1qLuJNZOR
	 Z5ly1AG2WpzfpuhjnPtTklQ1RP2xgssaJTNUDySOtdqNEMqkiK1TKsqOl5ZXM9mundPZe
	 eZUsDUzYMKZwuz1NSVOwfoKZDi5lAgkWWMT5aRe8wMVfmAZt84Va1Yf8K43c1nov3IQb6
	 YvSMeIf0sXR2oLjyQ58j723vwk09V55JRrHCRXUGh+Z7t0sl2s3bDfha6t3vJs3qP79ML
	 +VyHslItiVQubg32gr+L/6OdLYm8Pl2O38J+9YNAzk0w5ErNOqZpX3An+OYxWcu/bLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796811565;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hfq2MxXvhCxfbGpcI8kUcKhl+Lk5rOnWL87SnjsRhPo=;
	b=x0/mfrVw0qTQYYsOMD5FxCDoVMwyK9RISS2EIJt5oST6nbZ8+KeM6oAfG1fJV/1PXtVD
	 x6b/1IQ/BS9RNVNQ5s/usKhQZUCFQondfMNiZ4Ooz6gujLvzYUDT4MfIWfkgiM2nV08xH
	 hrqepJB5UBQIxW9t4dw8KV/rx8RgSq5Ik28nMqP60bps9D0qA4/hHtL57U6PTcxH44ZQD
	 pcWUW5NjYvnNGkeIx2fZBvCj11QbPvRNGMiKPgKkyfiZgiRPkVHVqAICaI+h6Pz3rzIi7
	 zNFrYNlBq8n1yJqfd9JdfoutXI15cBLj4HMgjN6jYr9gF6nj/RxthVcyAaR5EHNTw5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AED761F0092B;
	Wed,  9 Dec 2026 10:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811565;
	bh=hfq2MxXvhCxfbGpcI8kUcKhl+Lk5rOnWL87SnjsRhPo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=U1XbljEgURrGjATAMgBxkllnsbnkKKAMVizzwB4gpgtnQ4rQl0tCriwr7qNqPC+sg
	 AQ0/lRA7T1qvBYEHtM8OrfstZyB5ZzPKqV7hhSqJ6LEFvG9oSRxR/DJPlGnCSjHnoj
	 8jWp5rjWmWyMaxelh8O7pLI0DGPrFJHD5yEg+6TgNoHD5mKNaMsZRY2hHEUEnKuXEJ
	 DeLEJG5ifLi5VtJBDj15fCq8xBnH3vsWrGAEJ1xgKHcHa4wXrSieUTInXeQkwth+ix
	 FsCPs4hrKSZcd/CzGvx9MHw/jHRJ6k9a415t5ep3GZWj6UtYEQ6PHOFXHdOZ538WqV
	 1ADUgn5xsWG2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3953B51842;
	Wed,  9 Dec 2026 10:19:24 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Wed, 09 Dec 2026 18:19:06 +0800
Subject: [PATCH v2 1/2] iio: accel: stk8ba50: support mount matrix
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
Message-Id: <20261209-stk8ba50-mm-v2-1-15588f022d0b@hexin.host>
References: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
In-Reply-To: <20261209-stk8ba50-mm-v2-0-15588f022d0b@hexin.host>
To: linux-iio@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796811562; l=2789;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=P6RbyvKTElVNdJ/qP6WJbQg7nXb/kQmSWQi+WqaEHdY=;
 b=azmAYihjWmKHJCgUt+TTVaS8f9FqTMfwpooGSnzfkjHSTxGBuCO6iSy8j8wSM2ZC2akuseDzg
 LhtTblVraxoDEFO6c+WKhV3oLtqSgVGzNGYKx0eixQEQdcTe/cXKAm+
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware, so the
orientation reported to userspace is wrong whenever the sensor is not
mounted axis-aligned with the display.

Read the matrix once the private data is allocated: try the ACPI "ROTM"
method first, fall back to the "mount-matrix" property (devicetree, or
_DSD on ACPI platforms), and expose the result through IIO_MOUNT_MATRIX().

Firmware shipped on the Phytium D3000M tablet describes the orientation in
_DSD "mount-matrix" instead of the pseudo standard ROTM method used on
other ACPI systems, so both forms are supported here.

Tested on that tablet, sensor mounted rotated 180 degrees about X: without
the patch in_accel_mount_matrix is absent, so iio-sensor-proxy falls back
to a udev/hwdb override; with it the matrix from _DSD is reported and the
orientation is correct.

Signed-off-by: He Xin <hexin@hexin.host>
---
The other accelerometer drivers that ignore the property are not part of
this change; they can follow once the generic handling in the IIO core is
settled.
---
 drivers/iio/accel/stk8ba50.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/iio/accel/stk8ba50.c b/drivers/iio/accel/stk8ba50.c
index 6c1e286c0a..69bbcc0478 100644
--- a/drivers/iio/accel/stk8ba50.c
+++ b/drivers/iio/accel/stk8ba50.c
@@ -102,10 +102,26 @@ struct stk8ba50_data {
 		s16 chans[3];
 		aligned_s64 timetamp;
 	} scan;
+	struct iio_mount_matrix orientation;
+};
+
+static const struct iio_mount_matrix *
+stk8ba50_get_mount_matrix(const struct iio_dev *indio_dev,
+			  const struct iio_chan_spec *chan)
+{
+	struct stk8ba50_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
+static const struct iio_chan_spec_ext_info stk8ba50_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, stk8ba50_get_mount_matrix),
+	{ }
 };
 
 #define STK8BA50_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
+	.ext_info = stk8ba50_ext_info,					\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -386,6 +402,7 @@ static const struct iio_buffer_setup_ops stk8ba50_buffer_setup_ops = {
 
 static int stk8ba50_probe(struct i2c_client *client)
 {
+	struct device *dev = &client->dev;
 	int ret;
 	struct iio_dev *indio_dev;
 	struct stk8ba50_data *data;
@@ -395,6 +412,13 @@ static int stk8ba50_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	data->client = client;
 	i2c_set_clientdata(client, indio_dev);
 	mutex_init(&data->lock);

-- 
2.53.0


