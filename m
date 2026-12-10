Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938135;
	b=GuP5Hc1u6/Smb81fQPvd+uLiLf9yWT7ktv4LAySo4O+uzzzEhp86OACL83+fn4Nfilqe
	 YNFWy4xknHHm2CfbBHzEA7nEQImabvdy2qXT37MDthQuXkBZtWxY4GYJqSjkmvs/KkKT1
	 oEQxm/yUFnquMsQ3iEITOqmyUcJcb3v6NIjd+xJBQAsdZWXrcNFkc90Tfn11CcZCtHYiB
	 KnLDHNkqSr2OWI3i6FgdDy6jMYNYCGImvqjay/4581kWoKFuLw9NFszNdGcEwI9JCvhEN
	 P1F09bGv16r4VHgOFQGtw4AhxGgdnxVMic3NyEPYYs5Z9dBPhK1oPwbTXLPfYjhlNOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Wn8aXet2bD2tglXxNVkpJ1yQmSzvwKk4R3HvaIaAxeI=;
	b=Dr4iBuQgXjVxfOXBW+m966QgCr9BTKiuYcFw977Defde+qZ7emXGW9iQ4y2YttAFq9kt
	 1za+WvNvZHws/AMolV2eAiSdwNSoVpO7x3IvbQYLFR1FHPhqD0i7LYEx1LAegX9hKfWTU
	 HzGE1H0eDKyVzzfbfA53FhrYEgRdmBDO2Wz2Z+OP+YwDExQ07FLVpa9aW7AwfsXdVpNio
	 Pi/IQcAQSElrDS4GiRqyT8Qh6Ow+eD0XyBPXYW/YjVOC+cwN6nvB8YKTNyN/eYR97mACH
	 At3x9VZ0K4OWonnD9JDWVQU4U3tVQDDZfQq/yLtEDLGAEn/y8Kkm5Kuk4vBzBfQ5/WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ6HQPA8;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC5E606A31D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 21:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEC5E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJ6HQPA8
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04e3bf46dso1254515ad.2
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938134; x=1797542934; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wn8aXet2bD2tglXxNVkpJ1yQmSzvwKk4R3HvaIaAxeI=;
        b=EJ6HQPA8Hbn1qtvqyFhvDWjeIln3XBrg7rCPEp7GJ4f3Lu/bnkOCn5wc5m/yuLpk+e
         VLawnBJ5psYQQKAxDqIBNsRSh+FJWT6C5xy8POcqEN6ybJdXWjqLy71D55oKAAKbANa/
         jdx4ah65eEZx+mYk5GHP1fE8BY3j7h7A3vQcxUuPEzvhcCbifBtm/goCyxBi8IJpyK1F
         FR+kY8Quyp0vbFvI8FWrv7afaWHoanh3OOuJX9rTUKYb7kZYF+neVaiOjENz4Y1qBMcd
         pyCx3mKBIky0x3ci0VWqoOmEi1PVDERfvh9BvxqYYQJQ41qfgk/+XsLvpj/2OvxqsjFB
         MhtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938134; x=1797542934;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wn8aXet2bD2tglXxNVkpJ1yQmSzvwKk4R3HvaIaAxeI=;
        b=L8ZUPmHsm/cB3i1ahq82YM319G+wdMMxR9TEaPHx6cem2KaXJUOfyJTYjzQgGISd3B
         YChO6SVfIxfIFx3+EBhkSqmINIwh+tTvLj4pgLkFyOkB+hhg0BcWHWm+NJfTNmxIIGE7
         LlrQPWHenXANjjUGxaYzbbEUDAIy1vFMPvYrzAizstq34KjYyNncidvLJVDAEhSOQmwj
         GH/KqLoIq0pPP62sjo9yBzf8o1DBv1u0Bsh/fHSKjEblEvNTlfI9g4/itPXFQVYwUoYO
         1JOerGGp3zJ6Pp1TiTUola+ewCqgDzcUMjRLpIhvtafsTxhwSakd5VtQcO9IgGt+F3Pj
         tqoA==
X-Forwarded-Encrypted: i=1; AL+hErGZGTKnozTQC/sgoRiPPIrysSWUtLuymnC7Ch4de9aUVrHOrcUHidqE36FCBFdm2v9WsX6sUfryBgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1OKJa8M0/P1vCazTxTnedMq7p2MAt5/f95/ey9j2dVrGpw0Ri
	aTgnE3RyJKN8s5/TkJfY1/RTt0XPM0Z/fh5B/54A9S6N+xwqGuU63iQf
X-Gm-Gg: AZFdTZdNDJvsEa+viBaIlO8PcTAy2OVSqKSufYcfL35z4wDzrygPGBwdqCMfx8NfV/7
	IrZH2c14ul8AG0ZbPDLq0wAeop6s0t5DhGeqhLWvtVKAsGp/Ioa/+SXmHE2An5VbOOQzDfYNJdR
	K+LQ4cGfxQtgWqFa73rnc0BxtPpMU83cB1f2chM92PDcWFiFRHav43Kw8iZ85holFaD1FrVA0jA
	Dpf5/tZNQarERoUCs+4P5gRujIPhYbimlRSELkeXVUwGBgAjdZoRJN4rFeD/J2VDcjpj7/5F2k+
	iU4W/XhBtfGbECFLPjNtQDK7mfiq/XIH8tN3eU0QBRq7LdtmKdEeVH75RGzqUk24TfJaqHNvhjZ
	YRaZ2xt8kAnYESTSpyMGYLwTB9jLFcYg5WTywfD8oaEqAYuFb45TU/gWUPshQaqOBkUo1JyyywM
	67R3TywqjRMEvlzkya+9apNU7hSk4JeGYJqn4jOEHlxMGA64CJK1Fe5IKaLtrDJ5UECDHKGC5pQ
	2UIjVdYMhaMgz4TyPQ0NroEAmR73PIm4g4Z/PrDHBM+3219MA4fquXo4zIp7fm9S1srsTrM8+nj
	kANAjdAce2D6pQea383Bwsg67OiLqmUjMh0kc+K7tN10mSQQMMaR32IsLLIyp8jTxlaBLO56Xct
	I8OH4TTASMGTrpDzggYuON7lmIUotfIU=
X-Received: by 2002:a17:902:ec8f:b0:2ef:efae:e8e7 with SMTP id d9443c01a7336-2f47b4b85cdmr6415615ad.0.1796938134315;
        Thu, 10 Dec 2026 13:28:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm1451615ad.54.2026.12.10.13.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:28:53 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 10 Dec 2026 21:28:18 +0000
Subject: [PATCH v3 1/6] iio: potentiometer: max5481: Protect DMA buffer
 with a mutex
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-b4-max5481-cleanups-v1-1-3a00f695be41@gmail.com>
References: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
In-Reply-To: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
X-Mailer: b4 0.16.0

Serialize SPI frame updates in max5481_write_cmd() with a mutex so
concurrent sysfs writes do not corrupt the shared DMA buffer.

Fixes: df1fd2de118e ("iio: max5481: Add support for Maxim digital potentiometers")
Reviewed-by: Siratul Islam <siratul.islam@linux.dev>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index ec1b7bdc7..6216347ba 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -9,7 +9,9 @@
 
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
+#include <linux/cleanup.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
 
@@ -42,6 +44,8 @@ static const struct max5481_cfg max5481_cfg[] = {
 
 struct max5481_data {
 	struct spi_device *spi;
+    /* Protects SPI transfer buffer msg */
+	struct mutex lock;
 	const struct max5481_cfg *cfg;
 	u8 msg[3] __aligned(IIO_DMA_MINALIGN);
 };
@@ -62,6 +66,7 @@ static const struct iio_chan_spec max5481_channels[] = {
 static int max5481_write_cmd(struct max5481_data *data, u8 cmd, u16 val)
 {
 	struct spi_device *spi = data->spi;
+	guard(mutex)(&data->lock);
 
 	data->msg[0] = cmd;
 
@@ -144,6 +149,10 @@ static int max5481_probe(struct spi_device *spi)
 
 	data->spi = spi;
 
+	ret = devm_mutex_init(&spi->dev, &data->lock);
+	if (ret)
+		return ret;
+
 	data->cfg = device_get_match_data(&spi->dev);
 	if (!data->cfg)
 		data->cfg = &max5481_cfg[id->driver_data];

-- 
2.53.0

