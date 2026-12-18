Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605631;
	b=IPaYdrfyYXpEKuHOOE0fp03kInTLKMrBWJr/O3CVX6rEOwnEQXoj1Vm8aWegYAj4pvtS
	 qoCLAHOcxRQQQMeRvdEolbbV/FQBOxdNJ9QXmVYwylnRer9Xlw/jYFGDXpF/k4NwRArYb
	 xg/aiETkjt9RzEoWVuHTDU3sM7LCo7kq6l4rbtyehauE9ymm79eksLlqM/n4bTClSEaEv
	 8LjgNanjs2AvnDYGsB9mAwbmoq1JuT4fq66ThMfrh2l4jtBmJBpvvjEu2CYGmI5dMOqAJ
	 XLnv+9d2MKLGz/fCbf3qNHwCSk61E5p6C65oKik4oUt3prrJrIZcx8JoNgwncw5L3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605631;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=2d49WFgi9Z8ezCf7jof4FOg8FwNfILSN2oBdLSnwmpE=;
	b=s4x2YfErlkgT8hm2gMd4u8R27AFTsM+oGSPKCWTsfqaymKM/G5jL5VbmfSJCqVub05Pq
	 V/lZNAnynxZu7GRjze5bLRayKnlM9d596LE7bXVlUF6ARJweSGYri6eFnTDg8NAtJ/zku
	 //OMhmXUizA7zGNjt1qS7Mg0Ip0ET6SsxTiKBlpi0CnjaInynjpg3O0NrqDsjxhNRQ3lu
	 waOP2SIhey4MbGwEcLXFncX+GDQUOie8jhho580d3tBEx6VkZoN7ov4N90Dz2U7CYOIMS
	 Z/xZIAFVBuLTLlheHnrK4s6qSZlxBBhxGWjpwG4xLUYekaz8XKY/bqRt88EFYWB50Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U5u+Q8yA;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0593606A332
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 14:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0593606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=U5u+Q8yA
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 75D08C072BC;
	Fri, 18 Dec 2026 14:54:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 73A206044E;
	Fri, 18 Dec 2026 14:53:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EB796103C1974;
	Fri, 18 Dec 2026 15:53:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797605624; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2d49WFgi9Z8ezCf7jof4FOg8FwNfILSN2oBdLSnwmpE=;
	b=U5u+Q8yAcnjhJH0pjFbpNj/ih99WJS2yurPHL9vWGcZs1tkYTj1VTbRpn/yVoTxl8BF+oo
	wA+NZ5QheHbuLATQKQ28r/+mb3Rq5g+FVggFTEPXD6HBWANCBgVBv12m+1GemTVB0enc8X
	7gFjXBZAEvIBzpmNTi5TJyHbR+wR1gumeGfUt7ugqlmkqPKEJHnvU+maSc7UnBEYUhT0UF
	t5JmPp9sse6YQiAjPosU/2l3Mn2MiBB2L/XxLs5neCPlSyV1fSkHHhzs0oUcDL8l7zL6Jk
	QsOWqZ/pWvyOeYWB6SwNESvA3bA4p9I20anGe4qWi1xTuHDJkvJlQPl+uf2b7w==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Date: Fri, 18 Dec 2026 15:53:33 +0100
Subject: [PATCH v2 2/2] iio: temperature: tmp117: add support for HIGH and
 LOW alerts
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
Message-Id: <20261218-add-tmp117-notif-v2-2-7e817047dd35@bootlin.com>
References: <20261218-add-tmp117-notif-v2-0-7e817047dd35@bootlin.com>
In-Reply-To: <20261218-add-tmp117-notif-v2-0-7e817047dd35@bootlin.com>
To: Puranjay Mohan <puranjay@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5519;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=bixHketq/MoPjd+RYuTsP9hsXZAwogwsnL4mtFac2wM=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWSrerxjri9pvMWon2Z74pmgVu7r+YdEX+1Ztbk0+s3Om
 J0bM3PndpSyMIhxMciKKbJc8E8tEVh8wjglPWwizBxWJpAhDFycAjCRBS8Y/opIz4zjvzBRamK4
 44LZL58HLllx4sUm4fY2lagLZ69wx+9h+MMh8CfJ6zX3ydzyObZ/PwnsWHNl0xYlz8mrpwvLp+/
 sruECAA==
X-Developer-Key: i=thomas.bonnefille@bootlin.com; a=openpgp;
 fpr=D04F657410A3C83364675691DCB1F04923B3C43A
X-Last-TLS-Session-Version: TLSv1.3

The TMP117/116/119 chips allow the user to set an alert if the
temperature reaches a HIGH or LOW limit.

Add support for setting the high and low alert limits.
An IIO event is generated when the temperature crosses either limit
thanks to an interrupt on the Alert pin.

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
 drivers/iio/temperature/tmp117.c | 119 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/drivers/iio/temperature/tmp117.c b/drivers/iio/temperature/tmp117.c
index 74cb8d62bef3c..ca90a8b71586a 100644
--- a/drivers/iio/temperature/tmp117.c
+++ b/drivers/iio/temperature/tmp117.c
@@ -22,9 +22,12 @@
 #include <linux/regulator/consumer.h>
 
 #include <linux/iio/iio.h>
+#include <linux/iio/events.h>
 
 #define TMP117_REG_TEMP			0x0
 #define TMP117_REG_CFGR			0x1
+#define TMP117_CFGR_HIGH_ALERT		BIT(15)
+#define TMP117_CFGR_LOW_ALERT		BIT(14)
 #define TMP117_REG_HIGH_LIM		0x2
 #define TMP117_REG_LOW_LIM		0x3
 #define TMP117_REG_EEPROM_UL		0x4
@@ -52,6 +55,95 @@ struct tmp11x_info {
 	int num_channels;
 };
 
+static irqreturn_t tmp117_interrupt_handler(int irq, void *private)
+{
+	struct iio_dev *indio_dev = private;
+	struct tmp117_data *data = iio_priv(indio_dev);
+	int ret;
+
+	ret = i2c_smbus_read_word_swapped(data->client, TMP117_REG_CFGR);
+	if (ret < 0 || !(ret & (TMP117_CFGR_HIGH_ALERT | TMP117_CFGR_LOW_ALERT)))
+		return IRQ_NONE;
+
+	if (ret & TMP117_CFGR_HIGH_ALERT)
+		iio_push_event(indio_dev,
+			       IIO_UNMOD_EVENT_CODE(IIO_TEMP, 0,
+						    IIO_EV_TYPE_THRESH,
+						    IIO_EV_DIR_RISING),
+			       iio_get_time_ns(indio_dev));
+
+	if (ret & TMP117_CFGR_LOW_ALERT)
+		iio_push_event(indio_dev,
+			       IIO_UNMOD_EVENT_CODE(IIO_TEMP, 0,
+						    IIO_EV_TYPE_THRESH,
+						    IIO_EV_DIR_FALLING),
+			       iio_get_time_ns(indio_dev));
+
+	return IRQ_HANDLED;
+}
+
+static int tmp117_get_alert_reg(enum iio_event_direction dir, u8 *reg)
+{
+	switch (dir) {
+	case IIO_EV_DIR_RISING:
+		*reg = TMP117_REG_HIGH_LIM;
+		return 0;
+	case IIO_EV_DIR_FALLING:
+		*reg = TMP117_REG_LOW_LIM;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
+static int tmp117_read_thresh(struct iio_dev *indio_dev,
+			      const struct iio_chan_spec *chan,
+			      enum iio_event_type type,
+			      enum iio_event_direction dir,
+			      enum iio_event_info info,
+			      int *val, int *val2)
+{
+	struct tmp117_data *data = iio_priv(indio_dev);
+	u8 reg;
+	int ret;
+
+	if (info != IIO_EV_INFO_VALUE || type != IIO_EV_TYPE_THRESH)
+		return -EINVAL;
+
+	ret = tmp117_get_alert_reg(dir, &reg);
+	if (ret)
+		return ret;
+
+	ret = i2c_smbus_read_word_swapped(data->client, reg);
+	if (ret < 0)
+		return ret;
+
+	*val = sign_extend32(ret, 15);
+	return IIO_VAL_INT;
+}
+
+static int tmp117_write_thresh(struct iio_dev *indio_dev,
+			       const struct iio_chan_spec *chan,
+			       enum iio_event_type type,
+			       enum iio_event_direction dir,
+			       enum iio_event_info info,
+			       int val, int val2)
+{
+	struct tmp117_data *data = iio_priv(indio_dev);
+	u8 reg;
+	int ret;
+
+	if (info != IIO_EV_INFO_VALUE || type != IIO_EV_TYPE_THRESH)
+		return -EINVAL;
+
+	ret = tmp117_get_alert_reg(dir, &reg);
+	if (ret)
+		return ret;
+
+	return i2c_smbus_write_word_swapped(data->client, reg,
+					    clamp_t(int, val, S16_MIN, S16_MAX));
+}
+
 static int tmp117_read_raw(struct iio_dev *indio_dev,
 			   struct iio_chan_spec const *channel, int *val,
 			   int *val2, long mask)
@@ -112,12 +204,27 @@ static int tmp117_write_raw(struct iio_dev *indio_dev, struct iio_chan_spec
 	}
 }
 
+static const struct iio_event_spec tmp11x_obj_event[] = {
+	{
+		.type = IIO_EV_TYPE_THRESH,
+		.dir = IIO_EV_DIR_RISING,
+		.mask_separate = BIT(IIO_EV_INFO_VALUE),
+	},
+	{
+		.type = IIO_EV_TYPE_THRESH,
+		.dir = IIO_EV_DIR_FALLING,
+		.mask_separate = BIT(IIO_EV_INFO_VALUE),
+	},
+};
+
 static const struct iio_chan_spec tmp117_channels[] = {
 	{
 		.type = IIO_TEMP,
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_CALIBBIAS) |
 				      BIT(IIO_CHAN_INFO_SCALE),
+		.event_spec = tmp11x_obj_event,
+		.num_event_specs = ARRAY_SIZE(tmp11x_obj_event),
 	},
 };
 
@@ -126,6 +233,8 @@ static const struct iio_chan_spec tmp116_channels[] = {
 		.type = IIO_TEMP,
 		.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |
 				      BIT(IIO_CHAN_INFO_SCALE),
+		.event_spec = tmp11x_obj_event,
+		.num_event_specs = ARRAY_SIZE(tmp11x_obj_event),
 	},
 };
 
@@ -150,6 +259,8 @@ static const struct tmp11x_info tmp119_channels_info = {
 static const struct iio_info tmp117_info = {
 	.read_raw = tmp117_read_raw,
 	.write_raw = tmp117_write_raw,
+	.read_event_value = tmp117_read_thresh,
+	.write_event_value = tmp117_write_thresh,
 };
 
 static int tmp117_probe(struct i2c_client *client)
@@ -208,6 +319,14 @@ static int tmp117_probe(struct i2c_client *client)
 	indio_dev->num_channels = match_data->num_channels;
 	indio_dev->name = match_data->name;
 
+	if (client->irq) {
+		ret = devm_request_threaded_irq(&client->dev, client->irq,
+						NULL, tmp117_interrupt_handler,
+						IRQF_ONESHOT, match_data->name,
+						indio_dev);
+		if (ret)
+			return dev_err_probe(&client->dev, ret, "irq request error\n");
+	}
 
 	return devm_iio_device_register(&client->dev, indio_dev);
 }

-- 
2.56.1

