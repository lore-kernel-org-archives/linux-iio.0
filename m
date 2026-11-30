Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997657;
	b=XI+8TAR/i518EgUBp6DxjTlvmDV2vaqqbi7k39rANqLLOcNd53t4nruGwIV5bzrg2DsS
	 r4MXxYTz9lTNhqtaOO3/xW13/5J1iVRu7DuaG3udxe4xs+2U1inzOudVEFSg8XskfNVGU
	 Kw/TP78ZKaBov5+L58+VLtOvy7fjaDhY3RYuAjdgEP1VO7YSq2Mxa8IWy9kZ8+vCMW25I
	 W6nHtG55/sX5eTLkOKvVkYz9MxG+UdWWVQwhnkK9ckO8ltwKWgV918NRrmkLWWjXvcOHA
	 JEwkgXoiMG3cA1xjBy8VdpwaKHMD4ESzYl3TLy3lEHKTIHDo7S1Q5Jv0xfFYOftg6JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997657;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Segn84lSNymiN1U6OShtu7xr/Y9l8lBS/3Vq761HI8U=;
	b=jBDnGy5DuvvfD4Z+CKghAYZEu2c6E8s16BQRqFvIPVG3U6U2hckJd0Z8u2uXuKX2i9qg
	 h+TghNtsyfPPzExGogOhjuMh8s1jABLmMRTEgGBd/IHGcjP+lyiDYCV2C4JTFOish5DtL
	 merhj3Ffe9pIMqUl8Hgho9uwhX3JRPicz+/o9Tx+jE7POdr8wJzTc4nuqH42Mw0eiKcb5
	 Nkh3MyDF6rkJjN0ITIQesnl0zF2nEJid9pIol1bbRu995j9VBYKfX6opEJEmCDmhKA/DF
	 QuIFSMu0tuRWRgsUK9mxqTZWRhCGL0TlmYw6n06Ke4MlaZOdMrDfA5Xi6KntZKFs5gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCniPipT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9D7606A6BE
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCniPipT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD591F00A1F;
	Mon, 30 Nov 2026 00:14:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997657;
	bh=Segn84lSNymiN1U6OShtu7xr/Y9l8lBS/3Vq761HI8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CCniPipTVYMbB+pptR1LRD61Ft2L3nyXUyZ4VyboKsnYfpjnmVs0GWtGmElnR0fCI
	 DpMxlzRFa13hWrQhunmVYTU4cSptTV1CW4ImvDAAdebfG6/REFye1UILW7K+FSJvXl
	 Zx7Alz20Bk7gKm/Vtfv6gUvN4+A1QCrUNNPkjzO8ZHiy8kPmB9LgXiIdIfTmxcdSuk
	 XYtOQb/iFc20okYmWwYffpeD3L6zvIrNnC3kl/ZsVTYxtwqdRvrINUS1mhGjwG9R+M
	 9lPndCcb1u2XMupo8ghCG0XEVhwZjmAQBJYfO4fZE34/qF9+rUizXhVmI4k4qYtcgS
	 eGCOBGKcfunwQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:39 +0000
Subject: [PATCH 14/15] iio: potentiostat: lmp91000: use devm managed probe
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
Message-Id: <20261130-messing-immutable3323-v1-14-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4160;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=y6tsod1PQ0ug36T88DGPSOnoWyW/aA2pkIlRIXrAcZ0=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+x5pD9YqcHJ7lVp+N/r0UsaSFnwFS6rRj3V
 UP58nCZY7uJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sREcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiB2kEACoTcSfLSfNBTRi9qTmAVbscXV2lQT0gCpQa2mTGKJonIl
 WbgzmoD+/W+8oVH8zlNdZdCw45uZA++iuyWTle+53X/EbFER2CWOMzZUp3Xsbhtz5Bhk1AWqkUT
 ucuQFLFjt3lCM0GgbgRhrms9nKHTJJ/rOsQrLPnJiTWFNpHqsf5Xkvrjc8FHOQGVGSJ+BvZmSrx
 wHqmAtrWyDDyvPddMo/eghPuHLKLcOKbLmu1wQwyo6a5/1Taa55ZhthfODqZlXDzc+47zA0r3lq
 0ge2pDYYD5tCyZF+yh349OMiU6MUbBFJFhGK8zbQ23XodarAYEsKz0zGGJTqXQOZBMpuJkgQV8w
 Lq1VjTD31rJ3wyOLFgKq7uQjOU0yCHHqva6nCVXEcV5AcSuZxy8insPl20Zjf1pMBQ0cpMAP65o
 KZq1BhMDu9lOi9yqcbFKOE2+LrhhdNEhweCWiY+nwuI9XOwKtRFgiQqvogSxJ53McCLAVN4X+eE
 7qlFPF9vh6324EyboPjyXhI3NzOcZc5Ch3o5ji5zK9uWshfvEHdUsY1cpCSyvtNHxD6/2uaAIV6
 G3WKOusE1f88N8OmIcoouCNDMkyCfA7yixd8YVnHsMiNXoT7EhnzvHQ8pE9choS6FbKR0Phn9SA
 f1mY3Dgk7zv3fqrkpL2xtaxDE7AjODOOlRDI+DA==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Convert the remaining calls in lmp91000_probe() to their devm
equivalents with the exception of the immutable trigger (next patch).

The explicit iio_channel_stop_all_cb() in remove is not needed:
iio_device_unregister() disables all buffers, which stops the callback
buffer via lmp91000_buffer_predisable(), and direct reads stop it
themselves.

This is a precursor to using a devm managed helper to undo the setting
of the immutable trigger on the ADC device, which must run before the
callback buffer, and with it the reference to that device, is released.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/potentiostat/lmp91000.c | 62 ++++++++++++-------------------------
 1 file changed, 19 insertions(+), 43 deletions(-)

diff --git a/drivers/iio/potentiostat/lmp91000.c b/drivers/iio/potentiostat/lmp91000.c
index 676e5e962a93..b32608423c58 100644
--- a/drivers/iio/potentiostat/lmp91000.c
+++ b/drivers/iio/potentiostat/lmp91000.c
@@ -292,6 +292,11 @@ static const struct iio_buffer_setup_ops lmp91000_buffer_setup_ops = {
 	.predisable = lmp91000_buffer_predisable,
 };
 
+static void lmp91000_release_cb_buffer(void *cb_buffer)
+{
+	iio_channel_release_all_cb(cb_buffer);
+}
+
 static int lmp91000_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
@@ -308,7 +313,6 @@ static int lmp91000_probe(struct i2c_client *client)
 	indio_dev->num_channels = ARRAY_SIZE(lmp91000_channels);
 	indio_dev->name = LMP91000_DRV_NAME;
 	indio_dev->modes = INDIO_DIRECT_MODE;
-	i2c_set_clientdata(client, indio_dev);
 
 	data = iio_priv(indio_dev);
 	data->dev = dev;
@@ -330,69 +334,42 @@ static int lmp91000_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
-	ret = iio_trigger_register(data->trig);
+	ret = devm_iio_trigger_register(dev, data->trig);
 	if (ret) {
 		dev_err(dev, "cannot register iio trigger.\n");
 		return ret;
 	}
 
-	ret = iio_triggered_buffer_setup(indio_dev, NULL,
-					 &lmp91000_buffer_handler,
-					 &lmp91000_buffer_setup_ops);
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
+					      &lmp91000_buffer_handler,
+					      &lmp91000_buffer_setup_ops);
 	if (ret)
-		goto error_unreg_trigger;
+		return ret;
 
 	data->cb_buffer = iio_channel_get_all_cb(dev, &lmp91000_buffer_cb,
 						 indio_dev);
-
 	if (IS_ERR(data->cb_buffer)) {
 		if (PTR_ERR(data->cb_buffer) == -ENODEV)
-			ret = -EPROBE_DEFER;
-		else
-			ret = PTR_ERR(data->cb_buffer);
+			return -EPROBE_DEFER;
 
-		goto error_unreg_buffer;
+		return PTR_ERR(data->cb_buffer);
 	}
 
+	ret = devm_add_action_or_reset(dev, lmp91000_release_cb_buffer,
+				       data->cb_buffer);
+	if (ret)
+		return ret;
+
 	data->adc_chan = iio_channel_cb_get_channels(data->cb_buffer);
 
 	ret = iio_trigger_set_immutable(iio_channel_cb_get_iio_dev(data->cb_buffer),
 					data->trig);
 	if (ret) {
 		dev_err(dev, "cannot set immutable trigger.\n");
-		goto error_unreg_cb_buffer;
+		return ret;
 	}
 
-	ret = iio_device_register(indio_dev);
-	if (ret)
-		goto error_unreg_cb_buffer;
-
-	return 0;
-
-error_unreg_cb_buffer:
-	iio_channel_release_all_cb(data->cb_buffer);
-
-error_unreg_buffer:
-	iio_triggered_buffer_cleanup(indio_dev);
-
-error_unreg_trigger:
-	iio_trigger_unregister(data->trig);
-
-	return ret;
-}
-
-static void lmp91000_remove(struct i2c_client *client)
-{
-	struct iio_dev *indio_dev = i2c_get_clientdata(client);
-	struct lmp91000_data *data = iio_priv(indio_dev);
-
-	iio_device_unregister(indio_dev);
-
-	iio_channel_stop_all_cb(data->cb_buffer);
-	iio_channel_release_all_cb(data->cb_buffer);
-
-	iio_triggered_buffer_cleanup(indio_dev);
-	iio_trigger_unregister(data->trig);
+	return devm_iio_device_register(dev, indio_dev);
 }
 
 static const struct of_device_id lmp91000_of_match[] = {
@@ -415,7 +392,6 @@ static struct i2c_driver lmp91000_driver = {
 		.of_match_table = lmp91000_of_match,
 	},
 	.probe = lmp91000_probe,
-	.remove = lmp91000_remove,
 	.id_table = lmp91000_id,
 };
 module_i2c_driver(lmp91000_driver);

-- 
2.56.1

