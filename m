Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909932;
	b=LlLEemH3sGFg83zyq5zBvfOaR3IqRpPT+ekggftMAI5nCJowWXNJdodgymF+qGOltNiK
	 hY0aOc1l4L/XXViC79LKm3XU/vkT1xZIyG7lHY0cVKIBLtiNWpk2gr657iK/KekvMkGM7
	 3hLOlHt2NLfX9z5BncRbSDD1V/q+TUBGOVhCO7tEMsxcAO3nhIiEwFa95aW7hRTNYAwze
	 NSqxFD7C65ROnWYA7v99f7OFVbkPuSs8c05D2Z5mlve3eVmT2sOZH4kyIlKAB48nR6fmK
	 sFwUg3peUph9RapW33EHXrcUOHfbinn1ttKPRtQry5qZ2xddeGRZg3B9RnSQ70Z2/4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909932;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=UDXDESQO1gXrXuabXcnEUUhTgryCeV3OuU0I/A+uxVY=;
	b=0oD5iEZS47hDN2q8itDDFcuuv6LNPdPDer75dyg04mqU4Hh05d4TbLvk+C+9h0BrFCyV
	 cpT2cQMvb3fiHdvPOvvgq1BhR1Ktw6neZKFjOWWlhEFHXNOsprOVZ3Yb1t+kxm18lakd6
	 jRLL4W3GvRtKG4Z8Tzg3gKqDoRiUH6baNZKR+aUl4WNwWvnbiTaDSscbQx1BxOJvqp0iM
	 CdNtQJcojNhQCiEu7yYppxqMolANgpGNzc9OXR6ATUhjZTXqoqLYf+HAnEmvrILYx2N1s
	 hhDG+CfwAadAhu6pmPOHFmYl5gx6ecT/hG+gAS4PxvzwB5/fYKnNojxza22K/pEzgaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=Fe1acLpz;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE78E606A699;
	Thu, 10 Dec 2026 13:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE78E606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=Fe1acLpz
Received: from smtp-04.utu.fi (smtp-04.utu.fi [130.232.207.47])
	by fortymile.utu.fi  with ESMTPS id 6BADcSXj026877-6BADcSXl026877
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 10 Dec 2026 15:38:28 +0200
Received: from ex19-16.utu.fi ([130.232.247.56])
	by smtp-04.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <jaakko.ma.koivisto@utu.fi>)
	id 1xbeLr-00EJEV-VY;
	Thu, 10 Dec 2026 15:38:27 +0200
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
Subject: [PATCH v3 4/6] iio: chemical: sgp40: Implement get_serial_number-command
Date: Thu, 10 Dec 2026 15:37:54 +0200
Message-ID: <20261210133756.1122466-5-jmatko@utu.fi>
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
 bh=UDXDESQO1gXrXuabXcnEUUhTgryCeV3OuU0I/A+uxVY=;
 b=Fe1acLpzZcRx9sWOgxeG7JXZqtjSxLg8FhIURm24N5Zr9VvHQNmYhWf5+6cYK/8iQ5RtowUW3L+E
	8rkFaSYAFKFU8QtjsOvNrOx6bWRHMw+dLWiTS3Nh0zKds7gdqLSchV+lFRvbGCT0AUWaJ+jo6ggP
	NJExaxRw1CS7VxGLDHQLO3Es1cq8LZedmMFHqM46WuCyZe9QPlgsRPtgbLhB1r9Qg6tEQfUar+dB
	jaA3qRr7DaK6HNie/QaZ2MPhft4vKLvZwdN0I5wpTheazgPxUoNKHlCuPAEo11kWsf6QFseZG9/A
	wG2szP0HAWAZkUU8jsVzfSqTJ0Dy5qwNANOAPg==

Add functionality for retrieving SGP40 sensor serial number and present
it to the userspace using serialnumber ABI.

Signed-off-by: Jaakko Koivisto <jmatko@utu.fi>
---
 drivers/iio/chemical/sgp40.c | 85 ++++++++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index e421e50e09d1..60d4e454fee3 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -43,9 +43,12 @@
 #include <linux/errno.h>
 #include <linux/i2c.h>
 #include <linux/iio/iio.h>
+#include <linux/iio/sysfs.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/stddef.h>
+#include <linux/sysfs.h>
 #include <linux/types.h>
 
 /*
@@ -82,6 +85,18 @@ struct sgp40_tg_result {
 	u8	res_crc;
 } __packed;
 
+/*
+ * Datasheet table 16. Serial number is given as 48-bit value 0xAAAABBBBCCCC.
+ */
+struct sgp40_serial_number_result {
+	__be16	A;
+	u8	A_crc;
+	__be16	B;
+	u8	B_crc;
+	__be16	C;
+	u8	C_crc;
+} __packed;
+
 static const struct iio_chan_spec sgp40_channels[] = {
 	{
 		.type = IIO_CONCENTRATION,
@@ -175,6 +190,49 @@ static int sgp40_calc_voc(struct sgp40_data *data, u16 resistance_raw, int *voc)
 	return 0;
 }
 
+static int sgp40_get_serial_number(struct sgp40_data *data, u64 *serial_number)
+{
+	struct sgp40_tg_measure get_sn = { .command = {0x36, 0x82} };
+	struct i2c_client *client = data->client;
+	struct sgp40_serial_number_result res;
+	struct device *dev = &client->dev;
+	int ret;
+
+	guard(mutex)(&data->lock);
+
+	ret = i2c_master_send(client, (char *)&get_sn, sizeof(get_sn.command));
+	if (ret < 0)
+		return ret;
+	if (ret != sizeof(get_sn.command)) {
+		dev_err(dev, "i2c_master_send ret: %d, expected %zu\n",
+			ret, sizeof(get_sn.command));
+		return -EIO;
+	}
+
+	fsleep(1000); /* Max duration for get_serial_number command. Datasheet table 8. */
+
+	ret = i2c_master_recv(client, (char *)&res, sizeof(res));
+	if (ret < 0)
+		return ret;
+	if (ret != sizeof(res)) {
+		dev_err(dev, "i2c_master_recv ret: %d, expected: %zu\n", ret, sizeof(res));
+		return -EIO;
+	}
+
+	if (crc8(sgp40_crc8_table, (u8 *)&res.A, 2, SGP40_CRC8_INIT) != res.A_crc ||
+	    crc8(sgp40_crc8_table, (u8 *)&res.B, 2, SGP40_CRC8_INIT) != res.B_crc ||
+	    crc8(sgp40_crc8_table, (u8 *)&res.C, 2, SGP40_CRC8_INIT) != res.C_crc) {
+		dev_err(dev, "CRC error in get_serial_number\n");
+		return -EIO;
+	}
+
+	*serial_number = ((u64)be16_to_cpu(res.A) << 32) |
+			 ((u64)be16_to_cpu(res.B) << 16) |
+			 (u64)be16_to_cpu(res.C);
+
+	return 0;
+}
+
 static int sgp40_measure_resistance_raw(struct sgp40_data *data, u16 *resistance_raw)
 {
 	int ret;
@@ -323,9 +381,36 @@ static int sgp40_write_raw(struct iio_dev *indio_dev,
 	return -EINVAL;
 }
 
+static ssize_t serialnumber_show(struct device *dev,
+				  struct device_attribute *attr,
+				  char *buf)
+{
+	struct sgp40_data *data = iio_priv(dev_to_iio_dev(dev));
+	u64 serial_number;
+	int ret;
+
+	ret = sgp40_get_serial_number(data, &serial_number);
+	if (ret)
+		return ret;
+
+	return sysfs_emit(buf, "%llu\n", serial_number);
+}
+
+static IIO_DEVICE_ATTR_RO(serialnumber, 0);
+
+static struct attribute *sgp40_attributes[] = {
+	&iio_dev_attr_serialnumber.dev_attr.attr,
+	NULL
+};
+
+static struct attribute_group sgp40_attribute_group = {
+	.attrs = sgp40_attributes,
+};
+
 static const struct iio_info sgp40_info = {
 	.read_raw	= sgp40_read_raw,
 	.write_raw	= sgp40_write_raw,
+	.attrs		= &sgp40_attribute_group,
 };
 
 static int sgp40_probe(struct i2c_client *client)
-- 
2.56.1

