Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382854;
	b=fDlDyfAN5nyLMhmYeJUJG3j8skvs34Ns4k99kL4Sjs+kLQRp8U3wY5eJGcu2kOnKs3N3
	 Mr1J0BCXBqSVlie6y0Q8DviVQDHUUEUIBG0j0g9SO9/r/k5SKSZwwxGgS+cMhOmjnHbce
	 bULufWPvBcDU7pjFsz+DNKY+JVEh2/X2z1mUeECZHNl00GIWdp5zwZaGV4HPUnqezxWhM
	 OmNoBy7Qp7tM/gey3B/66bRr/n2bUC5to9mH1Rp27GA/gdtkQuYTw/1e92F5g6FwkA7vX
	 Ff/GQSeTmFCON8W7HGdZpKuCeTZPLOEhozI5DSTJeUTMIj34BHU6Qo53oOidNnQYjjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382854;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2F/yv2zxDooiswvRUla7mKHSeuiN+SwsHpfUlPoHP9Q=;
	b=sVILV274veJWZGyMAJceLRbxRKjCMvFHIItvbGBS+oMlSDd9uqHGdh1/ekQeMUkxuCIc
	 r0Obg5cq0wss4a+4LZdXWKAg5nIIKRVHce4zwN5Jprxx6XzD1Yh2soUxwLyXYJFSymeD/
	 tAC+Byk/KKEgp4+Yn+aSbJBHphWfwHpM/GQRT6ab6FWeJOF22kJ0yxhCRSV0aO/1pNPHe
	 lh7q96qN3RFF6E2aIVCBfjHkojHcL/1WCLkcX8/1y1mE5hruTzcSphpyhnMQG1MQlJoZS
	 7iDev3xwz9Z0oq1O211YRr21jMa+92Ch19kQ177MMTYTjV3to8Gebe9Xg1774GC9Nfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBvTrDA6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5008606A332
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aBvTrDA6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382853;
	b=ouuD4FwRflYswIUkvmG1hz2dlFRkR7mmFmwp/yIbSAnaZRDontxzBfr8kLRpU8rh92Cq
	 5FT3xRIVwhhzhAsrZ/F3rWfaymSgAs7i0gEMKeAyVu/FcFnFxG2h9t+7EjxX3YDEMZrvT
	 euGhQ/EUWpm+Zqlbes+ij7DVpfHfkBB6KkxDRu9BLlxz36Xg+D4Tep6DVoBqL2V57/2at
	 yqTtlALDtxAZ93QTND03NSkFetqiFlWb73KqjUUxMEmEuZcgwwTtPgNs0v4KGOrXZbPDg
	 C8Dh+tmBWVxqhsBRGt/eqDuT7CxolUPJvLJGB1sKOSsrxuCP4bMsrqRnMtV170CbMVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2F/yv2zxDooiswvRUla7mKHSeuiN+SwsHpfUlPoHP9Q=;
	b=dxT/1id0mWZ0XxS0XBnsqZMs4aUA7009rXARSnGFfYXoUZOi0BAG66bVfjxcMrItWZ4e
	 c3gbwGjnWy6VIQyZl2vRmhLadJJ0T8m6UUoCqdK09yqPTOfqcPUPk+gKMHYYu2TD4C0bx
	 xlcTni/eG59JukzvPcppRPmcUbL7vl5qyfAVilwN9d5IOT4jDiSAvZQ38UnAv0Da54BIa
	 GU4qZjdwVmNBqsFD63VVfm7kaUM4/ZMlEvKXiXuYg/HanmrExjRLZMoZWaw0vcy2HM0zC
	 kqpQNY6QWMmmkH5c8krtIHLX/KYjQWibCm7p8gaA07USF+VCV5Cwk1vlX5pem9ajFng==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CFA41F00935;
	Fri,  4 Dec 2026 11:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382853;
	bh=2F/yv2zxDooiswvRUla7mKHSeuiN+SwsHpfUlPoHP9Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aBvTrDA695lZfVA64ganOnuX26mJuGrlXtRqWlSB5zth0t6w1p+D0dwpkQ/vzuv3j
	 cuZmWT+1XGgtT7aWAZ6X/VKlOfsjHMzbXWTrC/Kk7Dur9mb/eR8aCy0zf4+fE7zwwA
	 Vhtm0Tb/0orHHfkPxuNyb+dJEXgYxff9h6Ydm5fDPZA+VXH1n4ItiKbEWhhDehaKtE
	 7CHYeDil6Ac7djW2vLXrxIG8JBwSq7B05juycwAJ1XpF1QxeI7zq4S+X4Cz/uDIKOd
	 HENV1xF2yY6EYS9beLXIAfTTfFiyTCmpQCLLQ11qZlt+BfXRWuBnnCtpZxn9hxuDOK
	 e716AVhywzZNw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67D3D4DA8B;
	Fri,  4 Dec 2026 11:13:49 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Fri, 04 Dec 2026 19:13:06 +0800
Subject: [PATCH v3 15/18] iio: accel: msa311: support mount matrix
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
Message-Id: <20261204-work-v3-15-c7b74b9bc63f@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=2525;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=/aZdYCX9BtGXasD+d0gkPb1n1tGXedPfzKb/KQSPsCE=;
 b=UXoXjydrNOgqKDYh5QY+HSHsaqqSySm9v/MJAiEi4i+Eyuf6b2ipCJXVryUUoFqXoVtKVpgt6
 zTi62Sv9Cf7ADkWtCIvJmgC0rGp+HX+QS+zfT4K+zQjHoW+DeiD7n14
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host
Content-Transfer-Encoding: 7bit

From: He Xin <hexin@hexin.host>

The driver ignores the mount matrix described by the firmware (ACPI
_DSD "mount-matrix" or the devicetree property), so the orientation
reported to userspace is wrong whenever the sensor is not mounted
axis-aligned with the display.

Read the mount matrix at probe time and expose it through
IIO_MOUNT_MATRIX(), as several other accelerometer drivers already do.

Signed-off-by: He Xin <hexin@hexin.host>
---
 drivers/iio/accel/msa311.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/iio/accel/msa311.c b/drivers/iio/accel/msa311.c
index caf9b1b639..611c29fe8f 100644
--- a/drivers/iio/accel/msa311.c
+++ b/drivers/iio/accel/msa311.c
@@ -351,6 +351,7 @@ static const struct regmap_config msa311_regmap_config = {
  * @chip_name: Chip name in the format "msa311-%02x" % partid
  * @new_data_trig: Optional NEW_DATA interrupt driven trigger used
  *                 to notify external consumers a new sample is ready
+ * @orientation: mount matrix describing the sensor mounting orientation
  */
 struct msa311_priv {
 	struct regmap *regs;
@@ -361,6 +362,7 @@ struct msa311_priv {
 	char *chip_name;
 
 	struct iio_trigger *new_data_trig;
+	struct iio_mount_matrix orientation;
 };
 
 enum msa311_si {
@@ -370,8 +372,23 @@ enum msa311_si {
 	MSA311_SI_TIMESTAMP,
 };
 
+static const struct iio_mount_matrix *
+msa311_get_mount_matrix(const struct iio_dev *indio_dev,
+			const struct iio_chan_spec *chan)
+{
+	struct msa311_priv *msa311 = iio_priv(indio_dev);
+
+	return &msa311->orientation;
+}
+
+static const struct iio_chan_spec_ext_info msa311_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, msa311_get_mount_matrix),
+	{ }
+};
+
 #define MSA311_ACCEL_CHANNEL(axis) {                                        \
 	.type = IIO_ACCEL,                                                  \
+	.ext_info = msa311_ext_info,					    \
 	.modified = 1,                                                      \
 	.channel2 = IIO_MOD_##axis,                                         \
 	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW),                       \
@@ -1149,6 +1166,13 @@ static int msa311_probe(struct i2c_client *i2c)
 		return -ENOMEM;
 
 	msa311 = iio_priv(indio_dev);
+
+	if (!iio_read_acpi_mount_matrix(dev, &msa311->orientation, "ROTM")) {
+		err = iio_read_mount_matrix(dev, &msa311->orientation);
+		if (err)
+			return err;
+	}
+
 	msa311->dev = dev;
 	i2c_set_clientdata(i2c, indio_dev);
 

-- 
2.53.0


