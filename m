Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797751633;
	b=PSOlmyPMwhBlgzd7G8F4FPViEJr6qxVeC5eSdBL26omIIKjktsaISInAXVkzWQJ03rgT
	 l0Q3iBCF2RwKOolLLMJKwImbC6AYrGS9HRObW6IRAGAznDF1WiWK1/bPnW0kA63D2+NTL
	 GWrp6qxnhLY09zwtIWwfzoYXtIaA1kCPCbk4v5QyP2zdpbNa+HkgxWTmTNSAXF2nQ6mra
	 FrA+9yHKwycUH/fQx2tdP5H6FfO+slmKzvfnEi+XDVg9LvGLkpuW17OaxSNPmUeZ5Y8wa
	 LVUDFh5TbWHiVTCC6o0h0juIFJVowL+fKN/u6KuGH45JC/DLLeZBQDvxMRvH5zcL4Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DEMUtQnwGf0gWH4HIuENU7NyIuz0cznnC6LbMfAJeps=;
	b=na+G2x5nGrM17q7ukjTradYj/3ifMz01eU9j+4BZyN4VGplrYMr06edXZjLBVCawskl4
	 p5PY8GEtSMumvymTMkRhuY4CVJaBOqXsi9FQHryhxagZaP+j53tM3lxfqpIq32Rx6eSN4
	 +UstLDZ+gLR2XDKejJ8bZQaUdQecgdChe5oUIBiewLihkNKL2B+QUrl8fOpcWh9CLP308
	 erVUiegF4VqmtTUAzOJ52tgGCYvgw3jm4G4GVAwyC0NyTUahXaWKdXIKdx0o7PIKkQMdb
	 4r7UpPYpwYmRCicMmQT4kG7MXQMKJUcixALe4WMevLAMPmmh62/Yt8I5nChm038Avcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbdYfkjr;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB75606A31A
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 07:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbdYfkjr
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b546061d58so8281690c88.1
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 23:27:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751631; x=1798356431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEMUtQnwGf0gWH4HIuENU7NyIuz0cznnC6LbMfAJeps=;
        b=RbdYfkjrRsd7QagCx8hHXxkKG89rfTJmSxs0yRmSRihOaWwTrFGezwdoJKxRzucaVU
         gJmy6+U0BUCji9wVCw9zAzrYLryswTJsTXyP2ZSfkppS+jiPmmao+GTN6qOPA19fPkhV
         HPTrjvjRznebInpHAE9MVIAbarYxq8KgsqKWuR/3eJtEqyXc+fFpv7g7tdJINwyr7dnZ
         1ZpBq3LmZlRq4tPyrBhWcjAFqAga6w92L9AIk95TOKwy0rYV0i93LsOHJ7MthnXJMB99
         qBspMkrYINMLGzYLMkAQxERzsEvx8aOTPxv1HIgHJVg54KVFCd7sfB6KhsXyH0kwnW/N
         BK9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751631; x=1798356431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEMUtQnwGf0gWH4HIuENU7NyIuz0cznnC6LbMfAJeps=;
        b=fp/vLzZoSC6w5DhfoH0jKOsAoveXBdncrz5E7sXatqc9InFhgXk9RPNDIvfCZy4B1s
         6oxdpjLexADj0aCvU9vEcyGgxJ23nsqUKgYVBu05a/4QOmRMhmHJl2B3D8+rDTS/eDXa
         vc1COeLJlN4PQRPMZYblV+Zpc8IMhe9RWDnpyiubtmBpHVzzchS0XsKwFJsdo+/M5L9N
         SBD4ah/vCEYpRa3CddoBSgIy3AODREE5mlMO6y9ohKYtegNXUyQlXDasSGubVsp+gFSu
         neVihRTiTjj3JF30uYToOi4sDaATka2JC0KlAccTZ/hTnRb6w0cPgPv17jt9D9VV+Jds
         oikg==
X-Gm-Message-State: AB4q+uFHEjE7vC2LduhiTVlJxFtLfDO1yvqUylSDJE6C6DsFAHgGlf55
	eBr/4dD1JqbrI8ehi9tc6SWA9H6tq1Kyuhr9JLNFKnaowN4LYBb93zU4
X-Gm-Gg: AZFdTZcbVpIPXxI4EH2AELdwDKiTSHWCuwdL8PJn6G5n6VVLcdJYSZHXozLtFpEOJ43
	sJR4nD0W0FfBwD9zMsMuvO3tJ9K3QIP9lO+7wK6TWXi5FaqOS9RmWrz9XhXdIjHJrboMhuku/5y
	2mfvm5ABTASMGLlfFwRdIQoyp7uX0dQWEEdZd1zC5AaF0DXa24/8xJUxhY4N62/5e3GS6BoEULV
	2X106HENU2RCb+Ur1dHo9t5xtSGwYY+K9Wm7uL4DAW3QUfKvwOg5uLuSShcHyK/GT0TUOJf+ZpX
	nyFi0511RARjvPkgvjaETkr+9c7Sa24Jcz0ZBBqxr3iUfzhO//qUxpcrKvEfMb5jLC+9PohfkYR
	DNruUYOoob+lpNlBZHZl+rkm+eNubdbIQcOqh/Xb91z5uIBoVuYcln1+dpd3I3jw8PQpvy80yqq
	8UxJZ3JUUrU+AP9i2q+aRO4tnXTWr5i1iuVekBsu4tLCV+qjmMIGDrwpbMnFa0J81P0XecVYuVN
	tr0T0oBxdC/M3MkPFEO+0gW/xZbDG8QmyTmySrKjoih+KZhOAa5aTWXU8c86p/Qyxz7jYO1whQm
	JKFR5l8CrWBywNex2gnLgIANmgb46nOnmr4NXtXeegaHgPMs6EXS7EhYXRgyED35WcqpbHHNSfq
	SG/Md0m6K2cdXxzyxsfGtkjYptK/2DBdo
X-Received: by 2002:a05:7300:578d:b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a9cfd8ff9mr5512414eec.31.1797751631170;
        Sat, 19 Dec 2026 23:27:11 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm13332278eec.13.2026.12.19.23.27.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:27:10 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andrea Collamati <andrea.collamati@gmail.com>,
	Qian Xiao <heyheyco@gmail.com>
Subject: [PATCH v2] iio: dac: mcp4728: Update cached channel data only on success
Date: Sat, 19 Dec 2026 23:27:08 -0800
Message-ID: <20261220072708.3690592-1-heyheyco@gmail.com>
X-Mailer: git-send-email 2.53.0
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

mcp4728_write_raw() mutates data->chdata[] before
mcp4728_program_channel_cfg() sends the I2C transfer: IIO_CHAN_INFO_RAW
assigns dac_value directly, and IIO_CHAN_INFO_SCALE updates ref_mode and
g_mode via mcp4728_set_scale(). If the I2C transfer fails, the software
cache retains values that never reached the DAC. Subsequent readbacks
report the failed value, and powerdown exit, EEPROM store, or a later
write to the other attribute on the same channel will program that
uncommitted value into the chip because each Multi-Write frame carries
all channel fields together.

Pass the target mcp4728_channel_data into mcp4728_program_channel_cfg()
so mcp4728_write_raw() can stage updates in a local copy and commit the
modified fields to data->chdata[] only after the I2C write succeeds.
This matches commit 098a4c37dc88 ("iio: dac: mcp4725: Update the cached
DAC value only on success").

Fixes: 7b24a034ad90 ("iio: add MCP4728 I2C DAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Qian Xiao <heyheyco@gmail.com>
---
Changes in v2:
- Wrap mcp4728_set_scale() parameters on logical borders (Andy Shevchenko).
- Declare err/ret separately from the mcp4728_program_channel_cfg() calls
  in mcp4728_suspend() and mcp4728_resume() (Andy Shevchenko).

v1: https://lore.kernel.org/linux-iio/20261218000142.2516396-1-heyheyco@gmail.com/

Compile-tested only (x86_64 defconfig + CONFIG_IIO=y, CONFIG_MCP4728=m,
W=1, zero warnings). No MCP4728 hardware was available, so this was not
runtime-tested.

 drivers/iio/dac/mcp4728.c | 50 ++++++++++++++++++++++++---------------
 1 file changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/iio/dac/mcp4728.c b/drivers/iio/dac/mcp4728.c
index 1fe184d49fc5..8f661aca43f3 100644
--- a/drivers/iio/dac/mcp4728.c
+++ b/drivers/iio/dac/mcp4728.c
@@ -182,10 +182,9 @@ static const struct attribute_group mcp4728_attribute_group = {
 	.attrs = mcp4728_attributes,
 };
 
-static int mcp4728_program_channel_cfg(int channel, struct iio_dev *indio_dev)
+static int mcp4728_program_channel_cfg(struct mcp4728_data *data, int channel,
+				       const struct mcp4728_channel_data *ch)
 {
-	struct mcp4728_data *data	= iio_priv(indio_dev);
-	struct mcp4728_channel_data *ch = &data->chdata[channel];
 	u8 outbuf[3];
 	int ret;
 
@@ -333,8 +332,8 @@ static int mcp4728_find_matching_scale(struct mcp4728_data *data, int val,
 	return -EINVAL;
 }
 
-static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
-			     int val2)
+static int mcp4728_set_scale(struct mcp4728_data *data,
+			     struct mcp4728_channel_data *ch, int val, int val2)
 {
 	int scale = mcp4728_find_matching_scale(data, val, val2);
 
@@ -343,15 +342,15 @@ static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
 
 	switch (scale) {
 	case MCP4728_SCALE_VDD:
-		data->chdata[channel].ref_mode = MCP4728_VREF_EXTERNAL_VDD;
+		ch->ref_mode = MCP4728_VREF_EXTERNAL_VDD;
 		return 0;
 	case MCP4728_SCALE_VINT_NO_GAIN:
-		data->chdata[channel].ref_mode = MCP4728_VREF_INTERNAL_2048mV;
-		data->chdata[channel].g_mode   = MCP4728_GAIN_X1;
+		ch->ref_mode = MCP4728_VREF_INTERNAL_2048mV;
+		ch->g_mode = MCP4728_GAIN_X1;
 		return 0;
 	case MCP4728_SCALE_VINT_GAIN_X2:
-		data->chdata[channel].ref_mode = MCP4728_VREF_INTERNAL_2048mV;
-		data->chdata[channel].g_mode   = MCP4728_GAIN_X2;
+		ch->ref_mode = MCP4728_VREF_INTERNAL_2048mV;
+		ch->g_mode = MCP4728_GAIN_X2;
 		return 0;
 	default:
 		return -EINVAL;
@@ -380,20 +379,33 @@ static int mcp4728_write_raw(struct iio_dev *indio_dev,
 			     int val2, long mask)
 {
 	struct mcp4728_data *data = iio_priv(indio_dev);
+	struct mcp4728_channel_data ch = data->chdata[chan->channel];
 	int ret;
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
 		if (val < 0 || val > GENMASK(MCP4728_RESOLUTION - 1, 0))
 			return -EINVAL;
-		data->chdata[chan->channel].dac_value = val;
-		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
+
+		ch.dac_value = val;
+		ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
+		if (ret)
+			return ret;
+
+		data->chdata[chan->channel].dac_value = ch.dac_value;
+		return 0;
 	case IIO_CHAN_INFO_SCALE:
-		ret = mcp4728_set_scale(chan->channel, data, val, val2);
+		ret = mcp4728_set_scale(data, &ch, val, val2);
+		if (ret)
+			return ret;
+
+		ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
 		if (ret)
 			return ret;
 
-		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
+		data->chdata[chan->channel].ref_mode = ch.ref_mode;
+		data->chdata[chan->channel].g_mode = ch.g_mode;
+		return 0;
 	default:
 		return -EINVAL;
 	}
@@ -458,12 +470,12 @@ static int mcp4728_suspend(struct device *dev)
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
 	struct mcp4728_data *data = iio_priv(indio_dev);
 	unsigned int i;
+	int err;
 
 	data->powerdown = true;
 
 	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
-		int err = mcp4728_program_channel_cfg(i, indio_dev);
-
+		err = mcp4728_program_channel_cfg(data, i, &data->chdata[i]);
 		if (err)
 			return err;
 	}
@@ -474,14 +486,14 @@ static int mcp4728_resume(struct device *dev)
 {
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
 	struct mcp4728_data *data = iio_priv(indio_dev);
-	int err			  = 0;
 	unsigned int i;
+	int err = 0;
+	int ret;
 
 	data->powerdown = false;
 
 	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
-		int ret = mcp4728_program_channel_cfg(i, indio_dev);
-
+		ret = mcp4728_program_channel_cfg(data, i, &data->chdata[i]);
 		if (ret)
 			err = ret;
 	}
