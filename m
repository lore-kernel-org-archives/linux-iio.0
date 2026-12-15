Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372893;
	b=SxhCuPZ5wXSsmJz+aueIgz/I4YnUGKqeoEfsAB91qqxD7uHYN5bDsjhlBmh+t0fx+Ot1
	 3MWZG9pNwE+jfNTzoC1xJxe0nHiQg9F/dIQkJVVuttkriaIO8dP7H/RoadM3+GtbKPay1
	 26hHk+dUcYvhV9VaCUAb10bStr8P7gHrigzGeZEOycF15dmgirT/eZWC32OM5hlLI5/PM
	 fl463xgugizSqwTkN32s5CDtiyNna3QMCPuyyQghDsWuoraqFynwoPspno4AkRif3Q+pG
	 f0mBB+BYWCGgbXg/FxgZ3995HTUBq63UdTaGLgb0NyoOmFw2tAPuWISM0PrRzI+gGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372893;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=rfBw02KZASkOtnQUxbca1jwibP2Cz2GauKLGIuV/49Y=;
	b=XdTZUj2UB2ItYVsOAkuQku9PRm5QgOyBh0rapr99l1KXOBK8o6sGtZTzDONHSeRGvFDN
	 8zVKkppd1zSjpNEOkZMHr3cOaf56xzchZ1pmL4VcBvxWzXmRJVXCURrzdrv1XQ8yxuyNq
	 A6uO2zdozTxwfvAZy9ToQnzPRTzjYwrUrzEWKALTNuHbs6LlX35Emihgx4PQXmPQiDEKI
	 7bwl+MF+DqZnCTs91hLZxzsn73MQfLgKTQ0umcL9rQB45pLvPdVEBs9UZQ4GqbMQvGIph
	 9vnLr+ghxC3Byo8rAwJdOs8aChoxizBEHaepfjkjMZPaOa2AEkcmVg0nZYxrFx+kO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IC+q4pZz;
	arc=none smtp.remote-ip=91.218.175.24
Received: from mta0.migadu.com (out-24.mta0.migadu.com [91.218.175.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94244606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 22:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94244606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IC+q4pZz
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OcAIUE0I5bT68ownt5FC+sNmfp7VHPnpoEhqdPgUv1E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797372890; v=1; x=1797977690;
 b=IC+q4pZzM/kXGg/H5Qsl8fqqCxgjB/w05jPjfo3/uzBYnOc76V01N7/S4o23qZkAROqjsR2r
 M9woz72fAGTBmynu1vNzOj9wxN2bo8fwg6kt4LT9cIS15UKXGSCoJS6OEpOVjk/jso71oSv50Q6
 Tpr1F03jvjRVBeKbhbWPMoi0=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 76939a15c8a2f2ce;
	Tue, 15 Dec 2026 22:14:50 +0000
X-Mizu-Trace-ID: 76939a15c8a2f2ce
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Date: Wed, 16 Dec 2026 04:14:08 +0600
Subject: [PATCH RFC 2/4] iio: magnetometer: mmc5633: use mount matrix
 helpers from core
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
Message-Id: <20261216-rfc-iio-core-mount-matrix-v1-2-6401b319bd8e@linux.dev>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
In-Reply-To: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797372881; l=1634;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=OcAIUE0I5bT68ownt5FC+sNmfp7VHPnpoEhqdPgUv1E=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QHT6OJqvaXZwBC4oBgrcI0DJ+AAnLOku/jHLGaakn9YaSaVvpW1nVtEB0iXNYVpRGWqZMJIgn/z
 s1zzH+Rwqkw8=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

Use the mount matrix helpers from iio core
and remove the driver-specific orientation member
and mount matrix getter.

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 drivers/iio/magnetometer/mmc5633.c | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 26c99db1a13a..77b77600a52c 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -95,7 +95,6 @@ struct mmc5633_data {
 	struct regmap *regmap;
 	struct i3c_device *i3cdev;
 	struct mutex mutex; /* protect to finish one whole measurement */
-	struct iio_mount_matrix orientation;
 };
 
 static int mmc5633_samp_freq[][2] = {
@@ -105,17 +104,8 @@ static int mmc5633_samp_freq[][2] = {
 	{ 6, 600000 },
 };
 
-static const struct iio_mount_matrix *
-mmc5633_get_mount_matrix(const struct iio_dev *indio_dev,
-			 const struct iio_chan_spec *chan)
-{
-	struct mmc5633_data *data = iio_priv(indio_dev);
-
-	return &data->orientation;
-}
-
 static const struct iio_chan_spec_ext_info mmc5633_ext_info[] = {
-	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, mmc5633_get_mount_matrix),
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_DIR, iio_get_mount_matrix),
 	{ }
 };
 
@@ -498,7 +488,7 @@ static int mmc5633_common_probe(struct regmap *regmap, char *name,
 	if (ret)
 		return ret;
 
-	ret = iio_read_mount_matrix(dev, &data->orientation);
+	ret = iio_register_mount_matrix_from_fw(dev, indio_dev, NULL);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to read mount matrix\n");
 

-- 
2.56.1

