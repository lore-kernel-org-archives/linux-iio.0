Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755757;
	b=BIsOfW13gr8IfPXBeLDebmv32Oaei7audxYuwssDyPNPoYMnoNuohXsO6uqamxBPEGKu
	 iMrYVd8L0dC/E1MkV1vJgk0LHEKsVSgeCoXtHHYnagPgYC503+hjSq0ws6ZkYW2jIYUOF
	 jdlHAGDbiufhV8kyEnQCAKoqJb5pNqa40RBKYUdewCll7ocrGDGXcmomOIPCGCb+gUzFF
	 DEefgNxBF9S1pIMksSXvSK1IlM/MXV3VNi3zvbp7VHZh4sii1HmzJy88pCqlXggYamrTP
	 +N+jhaKcreSbDSzHuzcNFRI9y+rJfW9myAHsPQHADAchl26ZeC1wa+cNrpuT+t7mUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755757;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7diyPVchOPCfq7dsi1VK3wSy5FJRLtyAyhQKj1R0jpE=;
	b=Ajpp5phlFRP8m5V2KkzyUA7L5yiWzr3yuWCKnEqTvrnZeNWcH7M4d0JgY6OmPcMC4zW8
	 t9TDFAuVydHo+wyZlUGhaElOR5A6gC99S4fbsRQLhMoI5n0b8Q69MclWH6XDI8Dym8TAZ
	 xdjQxDdQcXLicfCP5wtsZoDWqhhq/2oYNYyu/pqIKlI34mVUrZK0pXieEMDWDn9+vXEup
	 fKysjjrv/yZvtPOYANVwUnXT0vhq/+2LUm4OWklXMXOI8BlsWvC7Mx8W5EJ51XLWzptQ7
	 ylguY+wGh/dtVoJOIZaFk2hocgfHD34QlJqhd9auF2s+9Xn74YSKz0wE52d7RvxvjdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="P/xIwKSX";
	arc=none smtp.remote-ip=91.218.175.125
Received: from out-125.mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0477606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0477606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P/xIwKSX
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RAEYduqzLXV7lzdj/HZxqoLxBVgSmUeIH6XLJ2rzvyY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798755754; v=1; x=1799360554;
 b=P/xIwKSXSvtAHF+xzHZDqEE87nj57n5OrljBsjAh/OmPQn8KPnh/o0yBmAFzFrMPxAUkExOg
 PwbIVbSH/j80XRwAh+x2xgcRHn0wW+BlPhGFGIWbeb/Q8v+qqyZniJX9jlkMp2VdTa2Dq9BPYjZ
 5XTp+wlhR+ypwv98rqBCXFbQ=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 21f73a46b418e4e6;
	Thu, 31 Dec 2026 22:22:34 +0000
X-Mizu-Trace-ID: 21f73a46b418e4e6
X-Migadu-Flow: FLOW_OUT
From: Siratul Islam <siratul.islam@linux.dev>
Date: Fri, 01 Jan 2027 04:22:23 +0600
Subject: [PATCH RFC v2 4/4] iio: accel: stk8ba50: use mount matrix helpers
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
Message-Id: <20270101-rfc-iio-core-mount-matrix-v2-4-64ac5debb4b0@linux.dev>
References: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
In-Reply-To: <20270101-rfc-iio-core-mount-matrix-v2-0-64ac5debb4b0@linux.dev>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>, 
 hexin@hexin.host
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1798755743; l=2080;
 i=siratul.islam@linux.dev; h=from:subject:message-id;
 bh=RAEYduqzLXV7lzdj/HZxqoLxBVgSmUeIH6XLJ2rzvyY=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAg+/WbDJbmZCHSQKMbMrWYNr61BdGVW
 3NQdfyhdtvQb5IAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QNW3xvPGtr9vwC6hb+qi4frh7q+fLdRN38fRRji2x7xJcDa/f+2akIVktHXRmCLKEoe5t/+hK/Q
 pi4zJOrl9+AU=
X-Developer-Key: i=siratul.islam@linux.dev; a=openssh;
 fpr=SHA256:4URYBhQs9vb0OrhRK81uLHzlUhHomCc1AVj7iJwN1OE

Use the mount matrix helpers from iio core
and remove the driver-specific orientation member
and mount matrix getter. The core now handles the ACPI
to "mount-matrix" property fallback too.

Signed-off-by: Siratul Islam <siratul.islam@linux.dev>
---
 drivers/iio/accel/stk8ba50.c | 27 ++++++---------------------
 1 file changed, 6 insertions(+), 21 deletions(-)

diff --git a/drivers/iio/accel/stk8ba50.c b/drivers/iio/accel/stk8ba50.c
index 1ba15ac9f621..c600ade0a182 100644
--- a/drivers/iio/accel/stk8ba50.c
+++ b/drivers/iio/accel/stk8ba50.c
@@ -102,26 +102,10 @@ struct stk8ba50_data {
 		s16 chans[3];
 		aligned_s64 timetamp;
 	} scan;
-	struct iio_mount_matrix orientation;
-};
-
-static const struct iio_mount_matrix *
-stk8ba50_get_mount_matrix(const struct iio_dev *indio_dev,
-			  const struct iio_chan_spec *chan)
-{
-	struct stk8ba50_data *data = iio_priv(indio_dev);
-
-	return &data->orientation;
-}
-
-static const struct iio_chan_spec_ext_info stk8ba50_ext_info[] = {
-	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, stk8ba50_get_mount_matrix),
-	{ }
 };
 
 #define STK8BA50_ACCEL_CHANNEL(index, reg, axis) {			\
 	.type = IIO_ACCEL,						\
-	.ext_info = stk8ba50_ext_info,					\
 	.address = reg,							\
 	.modified = 1,							\
 	.channel2 = IIO_MOD_##axis,					\
@@ -413,11 +397,11 @@ static int stk8ba50_probe(struct i2c_client *client)
 
 	data = iio_priv(indio_dev);
 
-	if (!iio_read_acpi_mount_matrix(dev, &data->orientation, "ROTM")) {
-		ret = iio_read_mount_matrix(dev, &data->orientation);
-		if (ret)
-			return ret;
-	}
+	ret = iio_register_mount_matrix_from_fw_ext(dev, indio_dev, "ROTM",
+						    IIO_SHARED_BY_TYPE, false,
+						    IIO_ACCEL);
+	if (ret)
+		return ret;
 
 	data->client = client;
 	i2c_set_clientdata(client, indio_dev);
@@ -574,3 +558,4 @@ module_i2c_driver(stk8ba50_driver);
 MODULE_AUTHOR("Tiberiu Breana <tiberiu.a.breana@intel.com>");
 MODULE_DESCRIPTION("STK8BA50 3-Axis Accelerometer driver");
 MODULE_LICENSE("GPL v2");
+MODULE_IMPORT_NS("IIO");

-- 
2.56.1

