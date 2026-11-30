Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796020218;
	b=DW9QPc/cUloSYrixZBZNSe9h9LJKegswoCGoc47N0P/GGqK7ebPlTzFHs6TdI5OeWH9N
	 D1ttd/OL5ivlw8S67LV45qIpB3Wnw5qa57aJTmdhntvdIDjJHRy8MYnKOYX5HkpMDz/EM
	 dNZiIwhS4RsMWgtlWn0zFamPSEa0QoxF3iZ4pGt8+DPF/jTDBSH4+N3mU3eBLMUzTa64N
	 HuKR1z+y1UzBSW4ubok25CXuPs6vPEj2oNCoAq/TFBzv1J6NxN8/A/W0ba7jKQmCsgMYR
	 M2Gs+GWUbQwonxbP/NzyIkygr77cL1+n7nRasemYmszOsFVmsOF67R5rofwYdTR39eA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020218;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c8GOVSj+iRh07bOPM1fkszBQxmZh34Rk/54JGHfOEBg=;
	b=FBklzYiQGvjkSDXRiiI065Xjgpiyu6miQKQ0FziTtArL6hHeBq9flb5iZaLOmFzusZVo
	 IVqWCj+oOUe1XPONNISy2DsEHZ+Bu8vLqeh7LdGF1I55OAJH4rkS3tue5fzugWjWXIoRE
	 XSLTh6ZTV0gqLNbrOF3hrMcVSwpFAQsRWdgHYgx60RaDspuXGVpOSiYl3TTFypkiwn7lV
	 gFvBNLnPisercofz1FfNn9uEK1BN3ztu/mZYbc5P77YBc2Tmr/+rHecg6KO+2yYwS80g4
	 a8RYLvxCtLdVZbUj9QZCl60+7ZmTdfnXu+XQSseDdxExM+L3hFGU8nVTIMzlccbNz+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aER5Ke8j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464E9606A69D
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 06:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aER5Ke8j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796020217;
	b=s5Ztl8nuhUn+7CmWDbv18ZPTeP3q/o7Ew+tRT3Hrh1SisEClWHHNK2tQKhdjgW06bS2X
	 gGwI5PG99/RW3xnXMoXoc6idBcW4EAyebRpofgVCu7xeT6pMyuuw/Nj7YkHjFWdzZ4qLH
	 u8iDLR4trHXyZQ4znyDH6lu35xpiFfb5nSkTeeWZSyL9moxxV7KWLZPobIuRNRCakjpjV
	 jMf5Hy8c43HpUTMMTf0SgRkWmFt+3mT03XCA397nV4LPiLfvO9mBdgjY3eWAOXMviSv5b
	 t+77E+oad6CJjUeDCKAZ/aY4y6eL42zlud8xHpuStkREOC0C5z5db3ZjNspCBs/btzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796020217;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=c8GOVSj+iRh07bOPM1fkszBQxmZh34Rk/54JGHfOEBg=;
	b=U/deMTPrkJ9ggKFgS/5dD31bgjSq0Y4oBqwlrAwjKgJ+2V8sVxgWWvBhkK2Y2wNOomrR
	 Pxed41gHp4oes3QIcbjxA7oH9QDguaCZR2uMvokGGptU3AwtUr6c7SKJG+qxQF5JQ2t01
	 4J5ta8AJRdI4yKwnbyk3KBuhgh1Bx/tX370P0xRAaJNxUQYxc38e0zAB1paBgBzFShaeN
	 K1JowNxSMDexARDbPfJgBOSRTBqudHxmTg13y1IfJu0GRbwUKin0pVa5wgC7oAfCQU3Fe
	 Gp5cHIpVuKy1f4XvQpEu4uVLfw2JQQFFjKUGdXO1j6CEwGdUo4Zhm2rYnu7O5QcmfXA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0B19C1F00919;
	Mon, 30 Nov 2026 06:30:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796020217;
	bh=c8GOVSj+iRh07bOPM1fkszBQxmZh34Rk/54JGHfOEBg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aER5Ke8jTNxsihvT+cMGTkMiPvWYIWNzqAq05SdHgNnMYUcDNzmTwoAOY80XbDgLM
	 iWNin3ih144qguKv8PdpeeKiKEZNvZxhbCJV4X+a62+NwE9LqbaHHvNCJ5H4iIzRCc
	 h4bCD9wHYYzvzOf9TByw8MCcId8oQTblXliCkeBNTSdgoVW0n6DME98TdLDI9xjEXT
	 4Wqe3nDIEWZiZLRuyYPYX/hm8Q2w85b1uc++W3AOOVe23DhAxVWjfVHweUI90f+3nd
	 vyaVW2S81MjsatYpaCEvsul6bU5HthKB0Je0JK9EyWw3RwG9fP5ixIasu2BTRDPqRH
	 AT+9rNrWaEXBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F4F74E712;
	Mon, 30 Nov 2026 06:29:56 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Date: Mon, 30 Nov 2026 14:29:39 +0800
Subject: [PATCH v2 10/18] iio: accel: da311: support mount matrix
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
Message-Id: <20261130-work-v2-10-9eccecc71702@hexin.host>
References: <20261130-work-v2-0-9eccecc71702@hexin.host>
In-Reply-To: <20261130-work-v2-0-9eccecc71702@hexin.host>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796020192; l=2048;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=eE69FVc6k9hPlB892Iaqpa3HqtbFUckfERfmRH68JsU=;
 b=2T3KiyKztL3RCMYCoAds2Atw7HMXl5j0Gys6eGn7XlUn3SwUOKLGScWLEzTY+AzqlsVjPAWYh
 w4gUTFsvyNZD4VeljjD9NYt6Zs2Rws6ne9ckYZTaG9Ix16vyFdkx4VO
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
 drivers/iio/accel/da311.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/iio/accel/da311.c b/drivers/iio/accel/da311.c
index dcb69c8eaf..a3d0105428 100644
--- a/drivers/iio/accel/da311.c
+++ b/drivers/iio/accel/da311.c
@@ -77,8 +77,18 @@
 
 static const int da311_nscale = 9580078;
 
+static const struct iio_mount_matrix *
+da311_get_mount_matrix(const struct iio_dev *indio_dev,
+		       const struct iio_chan_spec *chan);
+
+static const struct iio_chan_spec_ext_info da311_ext_info[] = {
+	IIO_MOUNT_MATRIX(IIO_SHARED_BY_TYPE, da311_get_mount_matrix),
+	{ }
+};
+
 #define DA311_CHANNEL(reg, axis) {	\
 	.type = IIO_ACCEL,	\
+	.ext_info = da311_ext_info,\
 	.address = reg,	\
 	.modified = 1,	\
 	.channel2 = IIO_MOD_##axis,	\
@@ -95,8 +105,18 @@ static const struct iio_chan_spec da311_channels[] = {
 
 struct da311_data {
 	struct i2c_client *client;
+	struct iio_mount_matrix orientation;
 };
 
+static const struct iio_mount_matrix *
+da311_get_mount_matrix(const struct iio_dev *indio_dev,
+		       const struct iio_chan_spec *chan)
+{
+	struct da311_data *data = iio_priv(indio_dev);
+
+	return &data->orientation;
+}
+
 static int da311_register_mask_write(struct i2c_client *client, u16 addr,
 				     u8 mask, u8 data)
 {
@@ -232,6 +252,11 @@ static int da311_probe(struct i2c_client *client)
 		return -ENOMEM;
 
 	data = iio_priv(indio_dev);
+
+	ret = iio_read_mount_matrix(&client->dev, &data->orientation);
+	if (ret)
+		return ret;
+
 	data->client = client;
 
 	indio_dev->info = &da311_info;

-- 
2.53.0


