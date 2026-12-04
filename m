Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382839;
	b=RtuTofxif1qSD/dZEYi1W0xZu77Yj1LE9jUbHVpEgacaQ1UHMAdG0M2JUct3qnimG7uJ
	 SaCVTb9qB/DMfJYAKBd/K6Cw6B4f+8gXkCTdg298dKhZwf35duQN36aYNRtvfd5TxzyTc
	 4tvURCTlXL9Ta9R5H7gjHf6VmlNXyod+J0iJL7LnkDZFC7Yo7e6wCdSIUgNsv1oo76gEA
	 fnOsKazN9bgTM4DQQiMg2CWvWQ54J9ip6DcvdPuPm+axGRG9kzlODjiszdJ54WVVbDip4
	 0xNAMCwhJAifrKsTT2K+aRkqmuqDDoiq6ikUhhE6uwLgGkggO03yPKYMWp6plc6anCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382839;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dG3BcDXOqxuvh9fAQ1/j4WOPDRXqWTNt0ws37cIxj90=;
	b=A0gD6M0PvGQezJLcedEW/bg1lYO9l2WS8LA4ZW2pyrQbVdwUzxXULN8qYcoIgonf9mNp
	 6nXR5APp+qMfIayyXIZavL49uOF1L79J54ogCwgc7YvsMs+XibnRdkBwn+xJL/ob96u3U
	 D5zw+P5SubXRndLysrAUTKSMJnYS5w2HvG5DxXM1jhJfWElYlyzr1+9lhd8woewPToMDD
	 kwyfhz0XZ2NPOTMgo2/B1bvSYBO71ykgAZzfcgv3YHoUoe40ccNS3i1n1mTIqCpi5vkOr
	 +1vo/SCsJmBhFMdXRELlrg1UF93KUusYZ5YbhOJIjbumGZWzhSqgnSOrIlAs+dd5ONA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpgqUFkJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775EC606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:13:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpgqUFkJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382839;
	b=UQt+gaENg/M/cncYKeDmVTn0rtRMqhWVTW3sg/rKGhOFAS5O9VmNGoxN0Unb9qRD6PLx
	 c9FndAtsoiEeO1LEMs2zpii2d4NYAuwu/5MVPx9Cr9nhVEdgYYkqAibU3LPGYmW7hakUy
	 4cTXTguk1bOt/q0ugKBCxBMhlb4aCr290kj9JsW/pmIxE4gWUML53pN8+HSKblFLAkZrC
	 pVVggc7sizJGfDS1zL8BDECnDp/VJgD65vLN9pKqIUY3qAvyxSz0fOIKEeJFlgc5+yGbi
	 iuMyi/J6dPGfV0coBhvA6F3l99eWr6Wr4jNYSx7Tkv9KMy4+iNdmGMmAV0+mRZ0yvVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382839;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dG3BcDXOqxuvh9fAQ1/j4WOPDRXqWTNt0ws37cIxj90=;
	b=Y2O2F5FMI+oFqPEQbxqR//ru2p0Zsx2nt18e3KUUc8OWGCYgXsq4/cwuBuHSKc2MwDab
	 VIskIxkEEe718w8jF85taBBauR79wMinabY7hZpBUK+gb5Ffh+TdPOTHCuTJ8qIaqfccs
	 6LtHCLtCYH49UtRMHzadZO3+K/LHeIyvhROBDuPvuXLve/KXU0zqdgjrMa/TJPqKaedb7
	 ZjyTEDQg87yLenMR+59wxM4Np4mAaeUkOymrIUULjSHBymFB+BlnXdtvWtGvu/qNnVtiU
	 nQx6FTAFbW8vHm+sMM2VTdfdkQMI3unsAE6fesenAQWzdC+R+589u8Kw2Y2PEZTgLQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD5471F0092C;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382839;
	bh=dG3BcDXOqxuvh9fAQ1/j4WOPDRXqWTNt0ws37cIxj90=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jpgqUFkJp1iVd/snAelj8f2WSkhb5g1h05uVpeyqjcI5Zq38JFEInmBoyu8TLhvqx
	 FAlxasjWeSh37eCx6Qr5Z/bU6aOuvSClpZTnviBbVacWl4BiD0FjzooxtgQTaB11y2
	 VuseF9az94kiOuDBbw5GrziGE6iF7j3T0cI5qLn5SsWF6MI6Tb+IvOshWneXv0XtpK
	 rkk8NZufvNn2TK/QqgpeT5Y6Xqs0Yh1CKQWad7wxy3FnpCyT1XdSvnOwhkIDYkYje8
	 eQbvshP0x59DQkI8tecRatN14foJX9d00JMmh6/vWtuJDxqCGOuk9ugQXmvtBCBY5W
	 IerSzz970Ta/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3CF8A4DA51;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:12:52 +0800
Subject: [PATCH v3 01/18] iio: accel: stk8ba50: support mount matrix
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
Message-Id: <20261204-work-v3-1-c7b74b9bc63f@hexin.host>
References: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
In-Reply-To: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
To: linux-iio@vger.kernel.org, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2155;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=2YB/IMhLNBuO+/ZLHRDywrgvSIjSHSaw76ss3ruVwFI=;
 b=2mn2zOQTNkeaJiqV3oBA7PkNjpsMvAYb/a2hA0qjZz3FiArptaOQkz4fcT35XqOhdj1zD4GTv
 CAvTwVjpgTPDpnmFJ0l5H6s/6qT2Pybw88soHFsPwLkPQ7j/t0GSvb0
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware (ACPI _DSD
"mount-matrix" or the devicetree property), so the orientation reported to
userspace is wrong whenever the sensor is not mounted axis-aligned with
the display.

Read the mount matrix at probe time and expose it through
IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

Tested on a tablet whose sensor is mounted rotated 180 degrees about X:
without the patch in_accel_mount_matrix is absent, so iio-sensor-proxy has
to fall back to a udev/hwdb override; with it the matrix from _DSD is
reported and the orientation comes out correct.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/stk8ba50.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/iio/accel/stk8ba50.c b/drivers/iio/accel/stk8ba50.c
index 6c1e286c0a..f64ed8d3d6 100644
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
@@ -395,6 +411,13 @@ static int stk8ba50_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(&client->dev, &data->orientation, "ROTM")) {
+		ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+		if (ret)
+			return ret;
+	}
+
 	data->client = client;
 	i2c_set_clientdata(client, indio_dev);
 	mutex_init(&data->lock);

-- 
2.53.0


