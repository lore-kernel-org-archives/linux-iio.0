Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797372898;
	b=D75Q9GWRJMWwBu0tSx4q2S1L1EoEwvo1f6dgUR55FimGEHXE+Csb9M8cGQmhP3vS+Yhw
	 PI5OLYJ2REQlMXSGb317HQrN2GSu4UgjkM+geI3gQWOJ9z2EerUylhRMQqtI/0GoYIDMM
	 ue7GSS8NlC6z79f/KnLqAzPeoIZdNueWIscDB+YKjt4Nc+i15LSYttZFemDqw323CMT0r
	 r6yF5FU5fEQEM2n/l3D5mkpWTErR3x8CGoveoZQDjfuTxQ5s/FZX4wJuT+FyKMb5IdFMy
	 905kByhhFHGoKWQpjDFswU0QwylScnM4Fr4oEZSVHvryXIya3H3KIuzsCzP2RPbKqzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797372898;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YLLfPNJhV7amJq+ZaX4PHomlXAKyQwY08Rl50S0xg3I=;
	b=G3MVgE+MTHoiSDTZ9onL0shNG4VoKZvDpN1/2PQqiffKTeDjKSby0kjysWQn5WGClMKc
	 g3FEyiNl1DKtu9QF9B6L/e65n19iz0Txh9woyRFwz21yav6IgU91E3gVRFGzfTmpuwadt
	 qb015Dsfh7JfSyfG0JnTwBKgeeCedjg8LC+TNqx2YCBaMaL6zsAAJFEz5Uc/gNmx4c57s
	 nwWILIwOc8vgENCVf1aXqxhPDaJn33YPAi3QcOFq+S269UifcQiOTUTWYc+MG61dDqPpa
	 43s43fG7M3BIUyYKv3R1vM0yL9ZLgIGtSNNvdfakkbLP+pjIOtoRJv0u1B9F0NC5XnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TqqX8D1K;
	arc=none smtp.remote-ip=91.218.175.28
Received: from mta0.migadu.com (out-28.mta0.migadu.com [91.218.175.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99760606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 22:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99760606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=TqqX8D1K
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=T8lF6yRKwwRbKmgSgAvLZJevZ450iP8zIjjmTRlx+yc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797372895; v=1; x=1797977695;
 b=TqqX8D1KYtci7F3jn0UZQzKJziaiE+wBad0UtvQXXcMFc4/rC9MSjbUtiFMRsdCT7zDdXUA6
 ODimVJpLnhT0WS7u/s+jFOjB7d1OLGRMynstSm+ul4JGoi8QYUX/XsR0moIaHUUzUUCh0p9cYpk
 HsaTQbRT5240+v8NJNyveHPo=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 791ae1c7129c6585;
	Tue, 15 Dec 2026 22:14:55 +0000
X-Mizu-Trace-ID: 791ae1c7129c6585
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Date: Wed, 16 Dec 2026 04:14:10 +0600
Subject: [PATCH RFC 4/4] iio: accel: stk8ba50: use mount matrix helpers
 from core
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
Message-Id: <20261216-rfc-iio-core-mount-matrix-v1-4-6401b319bd8e@linux.dev>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
In-Reply-To: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1797372881; l=1615;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=T8lF6yRKwwRbKmgSgAvLZJevZ450iP8zIjjmTRlx+yc=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QCwKFjPrf8Pc8W2re24FPcD45xpkuj7MDXmCsF8QU9LAisDiKYEW0kjO1MKaXSq9Uxv0tkGID1z
 vIa84GFwegwk=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

Use the mount matrix helpers from iio core
and remove the driver-specific orientation member
and mount matrix getter. The core now handles the ACPI
to "mount-matrix" property fallback too.

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 drivers/iio/accel/stk8ba50.c | 20 ++++----------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/accel/stk8ba50.c b/drivers/iio/accel/stk8ba50.c
index 1ba15ac9f621..c6c3bf21fe53 100644
--- a/drivers/iio/accel/stk8ba50.c
+++ b/drivers/iio/accel/stk8ba50.c
@@ -102,20 +102,10 @@ struct stk8ba50_data {
 		s16 chans[3];
 		aligned_s64 timetamp;
 	} scan;
-	struct iio_mount_matrix orientation;
 };
 
-static const struct iio_mount_matrix *
-stk8ba50_get_mount_matrix(const struct iio_dev *indio_dev,
-			  const struct iio_chan_spec *chan)
-{
-	struct stk8ba50_data *data = iio_priv(indio_dev);
-
-	return &data->orientation;
-}
-
 static const struct iio_chan_spec_ext_info stk8ba50_ext_info[] = {
-	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, stk8ba50_get_mount_matrix),
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, iio_get_mount_matrix),
 	{ }
 };
 
@@ -413,11 +403,9 @@ static int stk8ba50_probe(struct i2c_client *client)
 
 	data = iio_priv(indio_dev);
 
-	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
-		ret = iio_read_mount_matrix(dev, &data->orientation);
-		if (ret)
-			return ret;
-	}
+	ret = iio_register_mount_matrix_from_fw(dev, indio_dev, "ROTM");
+	if (ret)
+		return ret;
 
 	data->client = client;
 	i2c_set_clientdata(client, indio_dev);

-- 
2.56.1

