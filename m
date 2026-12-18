Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552106;
	b=Tx7kByMN0nPVukXsZkT/CKSIhgRT2lVAZTh/M5hUFDDpJ4R7094A8FammVX4eBeHUUvD
	 +k8IVVmjdooFEWOy/rrjJI6kc8aHTBLVezv1ePQCTIFHNKKaGQOI6noK1nnV7PANgasmz
	 sMx6EnAT5+xMcUZRzrbx1tq3hyokBKqYgh47OAD5NVUEtNC0kIFVX/vd8i3yk/DPQd+NK
	 G5IXTnZ00Av+5S7PicSV4x4JeuLl3t7UT8tGp26gOSzTU8c8G+q2s5jSB1ctH3LNAdXTT
	 iZD+cLRl/Bb7SX8vRkSAbdNwHCPVi5WJiwW+i83ugqvFhe4myvCdgFIP/8xLAw70HQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RWdaVAIOhk7r+NiCwuNe74s6qbGygJOItH6NN8r/ZtI=;
	b=Xz+3uwqRng7WdpxaDCs7t0E4iSUkXA79ll987hW85g/X6NL8AtugIuX8jaKUq9KR8a4j
	 TlNKEJiQ9v6BuR/7szwtHj+LyNgCWe1b631ZXXPnKUuxTGNx2ilATttGoqAq8gzqt9JjJ
	 4brwbQIngeGZ8lCRuPZkhn95EcqZCxnW/A9m0wuOYrqVoiCGSiBlkKYe123cK22skXYq5
	 nqrQ/vyw8Q6PKyYauP+ljMGBdiMioD/zs5+FCryaup1ymwR0Zgm0RVTk36K6x56Y+W0OR
	 my7BFVkvD+xbj6rNpi4Z6Lokr+hDdwgvZMpt0SIdOHZK/I+J0fSsg9tkMfkNmEoVkNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UznMdVfS;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0339606A31D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 00:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0339606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UznMdVfS
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso1484638c88.0
        for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 16:01:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797552105; x=1798156905; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RWdaVAIOhk7r+NiCwuNe74s6qbGygJOItH6NN8r/ZtI=;
        b=UznMdVfSWF1MW5z17M2aWvtZg05yQrJuC7TAqIt1+thiOHWaq3VQIYAVTXTdhEJSb7
         5D7ccjOcVkyckyJs3m8zZLE1NPf+VdY2UV8ZNeMruexr+dl3gHm+0TktGSj3g8nKsdKD
         t6HSA6bDnqlNb6XdsjXRUTy1+x5Pf75fMWdvfB0RChNZohlRq+shvtovq43wbyqg6NNS
         3vTNCan5g4hjb51LadKPuijBs2p5UNrUrcsHPp7Ea/IYQwPpGkcymnMcjc8qNldV0X6+
         MhdUH3m/xLM8mWVZUUd1u1r8N8N8liemsfeKVxwKgqjtbYqcsWk1KaW/v5iIBHYyesFR
         3PDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552105; x=1798156905;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RWdaVAIOhk7r+NiCwuNe74s6qbGygJOItH6NN8r/ZtI=;
        b=Pcq+ag28RtWjHOqp5FH2Q/L518WuGkzVz/3/JeBYR1pV/fi0pzx1gn/FTJh66yeRda
         9Ovdu2KM1vs8I3fxNpzFLStGPSxWTDBNqAVoko/7DT51TG7FwNxSNi4g3W/Dg7anQ5mx
         LFWeM9kY6DV4ELz7PSbW1ifGNPBBoSY3ACjGnAm9MrbhTbiM3eT9iF9z+JhU2O6gJ/0G
         We6tfL2zulGtHe4ppwvElm6j4j5q3jhN5qRvAKjIG5KmZA0n4WbJbRyRRwYzwRI8d4/H
         VF2pBTDKWmQ3Xq38PIHPkTWGrBl1YgJc+sMaQBxAifKzudeXw9p4IzDvhR8N0w6LeZsz
         dRGA==
X-Gm-Message-State: AB4q+uFy7THxIqqybX+x4uGowqwjEzrPf5hdNr9hEnUIx2y84PsgpA8Z
	1pEvgHpuBE8fJjx0VDH9AjnYCyrHrLthecIiyll5O/Ou37QH5+gKLGu59VtwJR5T
X-Gm-Gg: AZFdTZeGTmAZXZpsQNtcIM/4cbv0aDJkfgGAsp6TcVbWaHgFG1r+2fWa+QjVp942iBd
	HumtcTO+ro/1Iu/SjlP3OLfqju0YY2U8T2tfbPFdnQdDWLQnSSYrUGbwYzbVr7k7FCcBjMECBU6
	M3EqxPEgBS3uM9tE2OF3r+llEtPBPS3SADCE298fI/ClnN6AI9yN/Z9gqMORiBBcA6zO5rYTnSB
	N9VdLRkGcgF1Iq0S5sVSQ0cdMfu7JoQpvWji/7TsHMWbWGe17A9gQYt8v+bJVMb93QV5mylcHMN
	cPjCp0hJ8DcYkSon5nBrlpA8EBjjCEa0am4mYpYWyT0WMPlzVrCl9P0zitoyGCr8W/ZGhq/up+m
	IB68mZ1aEdlJCIdLe8su+ciCU9QEPzfFAh9GUn85VUlxW2jfLkxWosTG3k1DeD59yN2EofbfhI9
	+brsoQr/VrH+PRNckKP/4wIDW0+3gzxlnZMUxiOpzJswucdtjN7IsmOEC7gboPK0MQw7bIxjqze
	BSMnDAlRMPAuJ0SHtOl+jYf769JAH+dBgmrQUHNnQ9r6S2jrzxyLvlNZcQez/ViZRuoQh2vGlH1
	U+4ZwUA1Gi0/+6WKaxtLNLB42je4C2PJUEGz8154fEZpaM/7GnlzTXHJAFv0FcpGsvYLyyTWFaS
	CMI7CYqP2/XIg5TnGm6H+iPqLo+gYv3qL
X-Received: by 2002:a05:7023:d204:10b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1bc0a40d726mr3429063c88.9.1797552104630;
        Thu, 17 Dec 2026 16:01:44 -0800 (PST)
Received: from dev-oss-0.tail8d7c7c.ts.net (c-73-70-201-200.hsd1.ca.comcast.net. [73.70.201.200])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bc19604856sm6830757c88.15.2026.12.17.16.01.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:01:44 -0800 (PST)
From: Qian Xiao <heyheyco@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andrea Collamati <andrea.collamati@gmail.com>,
	Qian Xiao <heyheyco@gmail.com>
Subject: [PATCH] iio: dac: mcp4728: Update cached channel data only on success
Date: Thu, 17 Dec 2026 16:01:42 -0800
Message-ID: <20261218000142.2516396-1-heyheyco@gmail.com>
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
Compile-tested only (x86_64 defconfig + CONFIG_IIO=y, CONFIG_MCP4728=m,
W=1, zero warnings). No MCP4728 hardware was available, so this was not
runtime-tested.

 drivers/iio/dac/mcp4728.c | 45 ++++++++++++++++++++++++++-------------
 1 file changed, 30 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/dac/mcp4728.c b/drivers/iio/dac/mcp4728.c
index 1fe184d49fc5..21d33ed40a8d 100644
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
 
@@ -333,7 +332,8 @@ static int mcp4728_find_matching_scale(struct mcp4728_data *data, int val,
 	return -EINVAL;
 }
 
-static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
+static int mcp4728_set_scale(struct mcp4728_data *data,
+			     struct mcp4728_channel_data *ch, int val,
 			     int val2)
 {
 	int scale = mcp4728_find_matching_scale(data, val, val2);
@@ -343,15 +343,15 @@ static int mcp4728_set_scale(int channel, struct mcp4728_data *data, int val,
 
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
@@ -380,20 +380,33 @@ static int mcp4728_write_raw(struct iio_dev *indio_dev,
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
 		if (ret)
 			return ret;
 
-		return mcp4728_program_channel_cfg(chan->channel, indio_dev);
+		ret = mcp4728_program_channel_cfg(data, chan->channel, &ch);
+		if (ret)
+			return ret;
+
+		data->chdata[chan->channel].ref_mode = ch.ref_mode;
+		data->chdata[chan->channel].g_mode = ch.g_mode;
+		return 0;
 	default:
 		return -EINVAL;
 	}
@@ -462,7 +475,8 @@ static int mcp4728_suspend(struct device *dev)
 	data->powerdown = true;
 
 	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
-		int err = mcp4728_program_channel_cfg(i, indio_dev);
+		int err = mcp4728_program_channel_cfg(data, i,
+						      &data->chdata[i]);
 
 		if (err)
 			return err;
@@ -480,7 +494,8 @@ static int mcp4728_resume(struct device *dev)
 	data->powerdown = false;
 
 	for (i = 0; i < MCP4728_N_CHANNELS; i++) {
-		int ret = mcp4728_program_channel_cfg(i, indio_dev);
+		int ret = mcp4728_program_channel_cfg(data, i,
+						      &data->chdata[i]);
 
 		if (ret)
 			err = ret;
