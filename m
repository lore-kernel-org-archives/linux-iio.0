Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266258;
	b=r2/i303oun86mN4sRqgmG+IjKqDZ0HFZY9Diz6la//+FQ8i3WmaKmoJaE5p39/rdCGXI
	 4cpV0v8N0RyTjmdSuUzG0kFaV7wqTfXWLZeoKrzt6azVLr0L4KjKog3M6J8o0Rt+zF7hc
	 JXUMI7NsN1CdgK6jmHLmEOOxtug89pYqYUT0za7+bJUqyF3pxVO7Vifj0D6aTe3BgF5LK
	 DqD8q6QM32iDR2/XsRduI+saaSPAg8lIX8pQWEYKPOlCtEkAGQH8G3sCIk/nkvCxLj2gZ
	 BJ1deEqaHYeNZ/y3b7+N0AxJnRHI5PwR8gBKTCt7HThHYPbjk0DM79cOzI9eB0CK4MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=MgLB2/WwMjy+xhRO4qOJRmUGFsxvPrGiL/uNbpNBoXY=;
	b=Hl/03gKBwKbgIsprop0DiFMk9Ay4VVCtv0ybAs1LGoj0jCdEUv2oGC5ue3Kl2rdaH1N6
	 96DDljbFJjNIH25js8vaVBMpOvSpkpIgvRVmqRVTqtLm/wqHywpGkY9AC3sExufOYRa7h
	 LplLwZ4wFsWsgUKWXXqB3VaHLhrh/U4pA7IrKTe1ngQowAFxGPzTnAW+JiXmOiscqgqdN
	 bnZEEQjOA9ndOJAuQc8d9jbz4SoTYMZ6SYOpATcawI4XnD6gRC4vfK4vcItHLEDq3abmO
	 Wa88rBYM54jnWw9rS1egMKzoyQoHDGMWl/IFtv6FjTcAkLaBEBIyT/gGVVkOSfkRQ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYRmBJqP;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B84E6606A331
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B84E6606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RYRmBJqP
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-53ec92375d2so1770888b6e.1
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797266257; x=1797871057; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MgLB2/WwMjy+xhRO4qOJRmUGFsxvPrGiL/uNbpNBoXY=;
        b=RYRmBJqPg/3/vQTy1kiBoBD6UDHDQAKDwz49TcBPzZKujJgN+XFh0IM7EL0+Ze5Fo7
         GaDk2S4MFJ09xYnEDWApo+XBWfojn9Bfingc9GNdNCpH1wJgQtibaXJ3eOZfHrZxbx7m
         PxCTW5zePLhwgW1nBmgcooo0dCey/Rz9eUe/NgEMa7m+9Fwxb6PuAl0Ognqija/2GWqJ
         dIfBWNiT4aBcFcxRp+yBL5Go8rZipU/Qmg2zDWZTd7D3uUJSoEQlNHf/MaR0g4k7Iyef
         21gsIjhRQR3Xx2h5RKUByBsh6bREZAMR0WgtzdEzA0frIX3AOPIhWWC1A6M0elImzU/+
         OGAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266257; x=1797871057;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MgLB2/WwMjy+xhRO4qOJRmUGFsxvPrGiL/uNbpNBoXY=;
        b=tNrJTc7xhoIZXWMHeEi5ZUlU7NQq/6Q7Vr+hdizFevygFiUrJelvkdLxzJu8yOZBSM
         dN/DE7oFP8xWC4PKD0Aq9xAlbheQv5MsZ8LDYEHWshWsU7rRk3U/6yqd7G6HYvKx22WY
         Ha1wsC//m72RDH4ITp5kmxZko4JAM+ozflXLGsPJ1Q41c6GIYVnTH7ZVqBSvi4jzEVZu
         NukLyaSm60v94lysK8A1YDQL/JiT5u6P2UtNiOw885MSRqWEFmVQkq6LmUOyvZ9NvWA6
         NnmeTo3I+Oe8kgQ3ZWDyab3oj1MTTo532zSn3HK0acCBe9VnciWBPJ16baMRYCMyp5nb
         m1NQ==
X-Gm-Message-State: APuU4Z8lrYl+kIzduN4sibzkExzgmYWrThLVzydg5v/4aUE6y8abTC47
	cqNwjTN/edGO/iY8o9Bohe8PDVcLFP/1T2tLir0vq/6lzuwhdK9rjuhM+g+lfUfKMzo=
X-Gm-Gg: AZFdTZduG7Z5ifsX3N8vCF0XsUBJiXDeHhTvfrIJ3Q/fRPC4pbX25LZVU3qxqSbHmxF
	u/GgjB1LdK9VRBcvHExOfsfYtCarrhPbBScl7y4AjO+7Gm25bW8cw6MSp7syjTg1ZL1p/WoT8X+
	PCZ9qdxCqd1RLsy5XoF1vB+20g0QSfnu4sHAKamqpuZGuoXLJ6l6CuWfwHnsH9GJ4jNTC44eRvo
	MF0mmdPqVvrvYLP0yZYYwwRxgBwG+9X/MC3x++U1WXjMkgXFfCgl2eHrZbKbC+h95MqDat0B+bw
	iXg15dd/7cL0MKBNBfubUEL3donZPPPckx6c34HABMnZvwtLItV/gcVO/3K9UakRkoJOr9Jhdgh
	/5tbzbl8TQkbVT1jo/9gKcy71Rdw7ErJsmCUN1FClgb22RK2nyq8Z4KGmpzoxOexypFCeg0Dqnu
	NKwTlqNAChXDjjYgODMvaced5CdqkJXGUDqJGBxn1PZXZhApDMppdv8sLwfsnOuGM/IUAor/ad1
	i3RtULVasv8GkN7eyhR2fx4t4dTPY95SsXFsyk3Knntrq5AMfbxqF+vuCXY43eOTfhFRnuDa3zQ
	GjGp4wIA3ZalSPjAnkKK22vhEM8r+BHfqzz/1Bs14Gfg+5g15+A92aU=
X-Received: by 2002:a05:6808:6705:b0:57f:870e:fb06 with SMTP id 5614622812f47-57fe9c38603mr7878947b6e.68.1797266256664;
        Mon, 14 Dec 2026 08:37:36 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5a2f4920sm5587009fac.4.2026.12.14.08.37.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:37:36 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Mon, 14 Dec 2026 10:37:13 -0600
Subject: [PATCH v2] iio: adc: ti-ads1018: enable vdd supply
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
Message-Id: <20261214-ti-ads1018-vdd-supply-v2-1-214c636f3c92@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0K6dkxnDBVceQ/DovRHxiCQFhoJ4
 e4CHsDlS973vkVEF9hFccsWEVziyH23AZ0yYRrdPR2w3ViQJIWEEkYGbSNKLCBZC3EahnaGXOb
 K+9zrkkhs2yE4z5+j+6h+HKf65cy4x3aj4Tj2YT6OE+7ev4+EgKBMWZDR14s06l7rueU6uLPp3
 6Ja1/ULTz4Vl88AAAA=
X-Change-ID: 20261210-ti-ads1018-vdd-supply-5056ff5fa922
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
 Patrick Edwards <pedwards@ti.com>, Jonathan Cameron <jic23@kernel.org>, 
 Joshua Crofts <crofts@kernel.org>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2018; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=D8A0D9blHnMy3Ol2h1p+CQO3o5bjl4e7P66+BIq68Ko=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrIBtJlr9qdTjrOBwqnvCb0QlX4QSfqysS+/3uK
 LAKpzS/j2yJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayAbSQAKCRDCzCAB/wGP
 wKYDB/0R2fJyo2D44JeM1IzMslGE2/l44t4qVJkkLyrgJTPDCBg6Q7pVTHPx/oKWioWldJ1I0KF
 WDsyP3QOWJDQRw3m33lDKEskn8N76kf6HSAnIJ2BOQGE//GuExGU8fgFPTY0xIrS+0kRg6TUrdL
 pdIBR+IcLbIPgk/vkQa4FqNo/3dwI6aPM92JzBRSe/yGTTgpDFCMetvbp3ORVCj0HgLiuPyZ3Ma
 0f6b4HZw2rsdHdPyC+2DpdljBFTFctpGzQGla/RIdFztUDMoO185MfDPvdwiv6f4TedPF4M8sYr
 FlwnmCfk8N0y9xlJk+ueDpYaYTDHZr8iVBM3JyIqBWkODGAZ
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Get and enable the vdd supply in probe, and wait for the power-up reset.

The devicetree binding requires vdd-supply, but the driver never enabled
it, so the chip only worked if the regulator happened to be on already.
The datasheet says to wait about 50 us after VDD is stable before
communicating with the chip.

Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
Changes in v2:
- Cite datasheet section 10.1 in the power-up reset comment.
- Picked up Joshua's Reviewed-by.
- Link to v1: https://patch.msgid.link/20261210-ti-ads1018-vdd-supply-v1-1-6c982ca730c6@baylibre.com
---
 drivers/iio/adc/ti-ads1018.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index 8f2d03eee77b6..252be5ede7b6c 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -8,11 +8,13 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
+#include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/math.h>
 #include <linux/module.h>
+#include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
 #include <linux/types.h>
 #include <linux/units.h>
@@ -634,6 +636,13 @@ static int ads1018_spi_probe(struct spi_device *spi)
 	if (!info)
 		return -ENODATA;
 
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
+
+	/* Power-up reset time, datasheet section 10.1 */
+	fsleep(50);
+
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*ads1018));
 	if (!indio_dev)
 		return -ENOMEM;

---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261210-ti-ads1018-vdd-supply-5056ff5fa922

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

