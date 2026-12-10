Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909931;
	b=q+eX2SIScrBSeH6WWLuO6/XYDYjKfy3Pzd7SYYm8vT+E4UZ57uneht7FJY7G42hWJLHe
	 s9hVq4WV1Mk6SUVHftG2xFmoFB30tgKYnsqWvcqXNJlW0/zzM4JxeZODQi0S93m2rc0+l
	 h+Hv5sluVJqucD5fwKszDdel/MX5pAn9/T5+pYisv6Ct1sLYU1LMkPL0QlhAKGPxX5RUa
	 jQJJvUzqVtn1NBtV6I7YonGtlvbh5p9geYUquxJnSUm2YFWAlCnm2dZe8X/zdJvs1voM3
	 XpfMykKqmpoz0VbfSNcVsDrW3ppDi7aGqXCcQuz+bwD/s6ZjNcWc8Mw/NkADeH3Z0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909931;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=TBXUC0M2kPiWB0UaUeb/SX0gOsOrxXjqQBqrtuor5z8=;
	b=OQ003mRYJpMZSQg7S/u97vdNK3uSMR3H+U+Jw+PfHjHqkc35WBHQZqOkNYwPgYIRxmMP
	 teK1UIAwtxVkxeuHhcMIOZbksntBk2lT6SFYVuWvg2S4gmULsDOG+gTjKFwZTBwvlQ00O
	 TWY/XlHBaqs7qyHMbJGq9359nkHEfENJMNBdqh37gOdXimwvsOsXeK9p7qmDaZfENaVzR
	 4qR5nOOYvD/q8PQjHymd+PNwF7dEceuFOWNwMlBt5/OItgmUoITRCVvuX0FgLbmRmluef
	 ZyYh9oG43n1jQ90fbCYHl5zpQKamICELQnkpPljKqujHMC56Xt8nqZrtFcDc+NOWtBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=MDbrnapq;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF113606A33C;
	Thu, 10 Dec 2026 13:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF113606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=MDbrnapq
Received: from smtp-04.utu.fi (smtp-04.utu.fi [130.232.207.47])
	by fortymile.utu.fi  with ESMTPS id 6BADcSea026887-6BADcSec026887
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 10 Dec 2026 15:38:28 +0200
Received: from ex19-16.utu.fi ([130.232.247.56])
	by smtp-04.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <jaakko.ma.koivisto@utu.fi>)
	id 1xbeLs-00EJEb-5p;
	Thu, 10 Dec 2026 15:38:28 +0200
Received: from lorpotin (91.145.105.139) by ex19-16.utu.fi (130.232.247.56)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 15:38:27 +0200
From: Jaakko Koivisto <jmatko@utu.fi>
To: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
CC: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Jaakko
 Koivisto <jmatko@utu.fi>
Subject: [PATCH v3 5/6] iio: chemical: sgp40: Implement execute_self_test-command
Date: Thu, 10 Dec 2026 15:37:55 +0200
Message-ID: <20261210133756.1122466-6-jmatko@utu.fi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210133756.1122466-1-jmatko@utu.fi>
References: <20261210133756.1122466-1-jmatko@utu.fi>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: ex19-04.utu.fi (130.232.247.44) To ex19-16.utu.fi
 (130.232.247.56)
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWkhZXkguLT4lWFxYWFhYWFBeUVxfSFhISFpdSAIJCQMDB0YFCUYDBwEeARscBygdHB1GDgFIWUhZXkgJAygB
 HEUDBAEGDw0aRgwNSFhIWkhZXEhZW1hGWltaRlpYX0ZcX0hQSFhIWEhdSFhIWEhYSFleSAkDKAEcRQMEAQYPDRpGDA1IWEhZXUgJBgwRKAMNGgYNBEYHGg9IWEhaWUgM
 BA0LAAYNGigKCREEAQoaDUYLBwVIWEhaXUgEAQYdEEUBAQcoHg8NGkYDDRoGDQRGBxoPSFhIWVBIBh0GB0YbCSgJBgkEBw9GCwcFSFg=
X-FEAS-Client-IP: 130.232.207.47
X-FE-Last-Public-Client-IP: 130.232.207.47
X-FE-Policy-ID: 3:5:2:SYSTEM
X-FE-Hostname: fortymile.utu.fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; d=utu.fi; s=out-utu-v3; c=relaxed/relaxed;
 h=from:to:cc:subject:date:message-id:references:mime-version:content-type;
 bh=TBXUC0M2kPiWB0UaUeb/SX0gOsOrxXjqQBqrtuor5z8=;
 b=MDbrnapq6/m3sZuqmVpkNS5n64bCROE/1O+nE/ylYdRJFK3fFreUCK02UOImXkM7eiLeP6EUuLsj
	hvcmq/iSZM83muV7fdnVrua9vAbDUoCcBL3teXnzQVuX/s8uNnj2NY0BX7UveWbXYti8j8Nlhzmn
	qJJMSYknIBHgrEdYXwtkloYwydx0E3aplKnb98E8ulJ1YwMiXS7lnsKWeC+E5XJJP902birsGd1B
	og/fKQ6rKdqSPIMNYYd9mnHuDFgftFlt0zCe+pJR1sFqxbjkBBvlUdCfMua7pFKpVvmbISSMibmd
	QawbxKrzg4Bp2oXraoLGrvycxDC5KUTMZk+TfA==

Add functionality for running the SGP40 sensor self-test, testing
the heater and MOX-material.

Datasheet does not clearly state if the chip is completely unusable if
the test fails. Because of this the driver will try to use the chip
normally even if the self-test has failed.

If the test fails to run, the driver probe is aborted.

Signed-off-by: Jaakko Koivisto <jmatko@utu.fi>
---
Case where self-test reports FAIL was tested using a MCU
mimicking SGP40 instead of real device, due to problems finding any
failed SGP40s.

 drivers/iio/chemical/sgp40.c | 59 ++++++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index 60d4e454fee3..27d94ffdab02 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -97,6 +97,19 @@ struct sgp40_serial_number_result {
 	u8	C_crc;
 } __packed;
 
+/*
+ * Datasheet table 13.
+ */
+#define SGP40_SELF_TEST_PASS 0xD4
+#define SGP40_SELF_TEST_FAIL 0x4B
+
+struct sgp40_self_test_result {
+	u8	data;
+	u8	_ignore;
+	u8	crc;
+} __packed;
+
+
 static const struct iio_chan_spec sgp40_channels[] = {
 	{
 		.type = IIO_CONCENTRATION,
@@ -233,6 +246,48 @@ static int sgp40_get_serial_number(struct sgp40_data *data, u64 *serial_number)
 	return 0;
 }
 
+static int sgp40_execute_self_test(struct sgp40_data *data)
+{
+	struct sgp40_tg_measure run_test = { .command = {0x28, 0x0E} };
+	struct i2c_client *client = data->client;
+	struct device *dev = &client->dev;
+	struct sgp40_self_test_result res;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = i2c_master_send(client, (char *)&run_test, sizeof(run_test.command));
+	if (ret < 0)
+		return ret;
+	if (ret != sizeof(run_test.command))
+		return dev_err_probe(dev, -EIO,
+		       "i2c_master_send ret: %d, expected %zu\n", ret, sizeof(run_test.command));
+
+	msleep(320); /* Max duration for self-test command. Datasheet table 8. */
+
+	ret = i2c_master_recv(client, (char *)&res, sizeof(res));
+	if (ret < 0)
+		return ret;
+	if (ret != sizeof(res))
+		return dev_err_probe(dev, -EIO,
+		       "i2c_master_recv ret: %d, expected: %zu\n", ret, sizeof(res));
+
+	if (crc8(sgp40_crc8_table, (u8 *)&res, 2, SGP40_CRC8_INIT) != res.crc)
+		return dev_err_probe(dev, -EIO, "CRC error in execute_self_test\n");
+
+	dev_dbg(dev, "self test result: 0x%x\n", res.data);
+	switch (res.data) {
+	case SGP40_SELF_TEST_PASS:
+		return 0;
+	case SGP40_SELF_TEST_FAIL:
+		dev_warn(dev, "Device self-test failed, check data validity\n");
+		return 0;
+	default:
+		dev_err(dev, "Invalid self-test response from device\n");
+		return -EIO;
+	}
+}
+
 static int sgp40_measure_resistance_raw(struct sgp40_data *data, u16 *resistance_raw)
 {
 	int ret;
@@ -444,6 +499,10 @@ static int sgp40_probe(struct i2c_client *client)
 	indio_dev->channels = sgp40_channels;
 	indio_dev->num_channels = ARRAY_SIZE(sgp40_channels);
 
+	ret = sgp40_execute_self_test(data);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to run device self-test\n");
+
 	ret = devm_iio_device_register(dev, indio_dev);
 	if (ret)
 		dev_err(dev, "failed to register iio device\n");
-- 
2.56.1

