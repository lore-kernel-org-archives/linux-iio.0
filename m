Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584295;
	b=IMF6oW5yQo0L9wx2uqo0WU1lawdotagF20r+8LpYaPSqHusoNOroMN2+7X1Xk93aqJeG
	 yX3v6f3IxpUSa3CSLFIqSMmAYE3GRnlwMgKS5jf3lvoiKSK6kyeK7yEX3VkLKO8K645r0
	 KrxKEsi2t6TXNJuFydTU4C4ui9E1mT0EITS+2SG8KaR1sHF2epkes2n6cQknAuvNBEllC
	 hRYwd9AeK+sm7z3skh/VIxzz56ZTKYC9k0r1lRpt/0gir2B46RRaKLuuT1YpIhPXKGfb7
	 gWYUoxA3YJY95UsXh/xpgJF9LBtOVCcs0UWZizRQX/Y8KHiaNxC8OWscaYiIOjEndTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Wn8aXet2bD2tglXxNVkpJ1yQmSzvwKk4R3HvaIaAxeI=;
	b=NGJMl0/+XwUvBK39udFyJslq1egUZsGbRpiL9PVnPl4XXDztK9n8T+gqJl7WDQRKEXE8
	 9pfoXZqhQW2oWzY90mRAIgXQrz4VrdgNqvkJ4Tho0dRHJez4bKGRIqMztUUe+QK6DrseM
	 OIpNIbGPkkY4NFJ9e+MeFq6l2zQK0CBioGbFCn+v4ew+OkDoMKSAwrocdH4Aw2lHSd3qt
	 O8nFhYXOCTzUprxTdtpPHdu5lWf3wcvP9dyIeccSb5TGnYZtRtQnBrCQII1WkeTREoru2
	 CrIvWGbq1McbYsNkJm2LcmE5Z0r7lQUkgNhlxbc7GXoGaynh0MSLITmClObBOG7AXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtFsOicc;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC78F606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 08:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC78F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtFsOicc
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so828999a91.1
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 00:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584294; x=1798189094; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wn8aXet2bD2tglXxNVkpJ1yQmSzvwKk4R3HvaIaAxeI=;
        b=KtFsOiccAYF8xrIL9njkVrhZuOuHVQAk9ETy24PWq0m6mwRfzlyU6FzCKVdfcfs6v9
         1QmqPHKVlrzPrFyXNE9etMUIAaF55RYnyMG8W26Jakf8N2mp9LtqBTe7OUz/gAjORWpE
         tvCiPAA+ZD4DPssI80oyAvuZlfCWCvb/hvxpMn6lS4YbIAIMASu6YKr7ecvqNr1Y8hOZ
         isrBsCGPFAykNiMQ9RxOShDZidt1lBGhpkNwh7BCtfutqr/f4RXPtr+NN19/N9OUhCko
         SMtzDGVwjDL2xPb1j3s6sycokw8F0KyY/qzGdXRrkFqszpUFIK8XEPbUa7llYNGQ3za6
         eltg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584294; x=1798189094;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wn8aXet2bD2tglXxNVkpJ1yQmSzvwKk4R3HvaIaAxeI=;
        b=cOuPW8bn4GhbRfmzi0xrIjG4E6wzBfS7/am+co+6RvAQQSRW2rcjfR2i46xpziPTlK
         HCJcAF2QSUq/FvB5ZB3Xt8eMy81YL2aVDNh9QU1sQ7AvO8rhwLLFGEPQ+uh+nymJ9SfG
         e4U+CLNAIubo6Sguif4qFvFniBWePIpEqGeI7w/NuLs40iuPOOHY/L+9AcOW7UTT9ikc
         omFauDkQd/kwHSQtILYjyFOf1QPhaQJKXCBDeX1Afk6k4rdUW1t0vly4UG3ESsaSL2Sj
         jIbBNwF94V33DIMJVtmnQrSltJtPZPbkKy0HOyas6//qFCBt44Sb/h21XiEW7y+uisJg
         kkSg==
X-Forwarded-Encrypted: i=1; AL+hErFzHj2rUyhP9QZvUJb58AkTgdfoCz14pUsBv04GelmL4kVPxCAHepCbhxSjrtzvAmOLieiEHibvIJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwpaIx1cvTjeUNjKGxjkSFkuaraWJFsxldggQqoCVmjTDDasd0
	On+Jtn09gzVHdbIT5MUaaAiTQTY12l8uO984PkwD4Mur8wdFpAF+dNCe
X-Gm-Gg: AZFdTZf0Psm8N8gnFNRMMs0yFUQqPYkXaWLcM9SPXK8vZdNL/iBpENOi/wzGjTh8Kfa
	pKPhRHHmi7B6NW69RBMK4dFTz4MOJ72J6kIP0Z41hwPou5yqs5t3L9vZkWjARS8/iQG5EPqGCVV
	TgbKs9ZiI6fkjC95LcPLcco5/pLF/Yt+TTjtXhFKbq/eCaGqEySDfGPgEGrubGXonTHoURAlXO/
	ZXdiePvn2HNp0ApnT39XKB4Bkyg5leWUF6Z0TMF/EVMh8rfGc8mXA5afiQce9lpz01Yw7zs9rTo
	bQDeqGdt5M23p7F31MWHrDLEBeN7HQ/QHKO7s36BpsrQARypeTdnld3sv4ZW+kGLdn6gJ/RgBGx
	jHcMLMgMkiNpMK0pRBfUCzwjMVwyaTQ56AaDxuG/zuIjS3AcMpeQVx+mqdy5Merm8zS6QCzAPe8
	EBJpT/oCtOxEuSPQPfoiXOo8cYrp+nagWY6a+TXQf54szphC6LI9HT/1nSApEGO8y/HNpEu0Vjw
	VL0AJKeNI0vEjv7xS5Pm5MNazZlRFXuBcgCOjw1hv4Q34oGerfGLTMpTGKCJkdFnIeB9hOZRygn
	zM5RwkyImG5JXyZ1nb+X75GtnE+P8WhU8h+o03YBBNv7xG8GwYuNnhQIP31tSpPqcksaxYMXkBl
	xNO9TQNtLa6ha0WAAL3Uzr9jeJ5kit/mZpaKl5h24etVF5hWk7kMy
X-Received: by 2002:a17:90b:3c84:b0:3b8:adbd:5d3d with SMTP id 98e67ed59e1d1-3b97013410dmr3780468a91.63.1797584294052;
        Fri, 18 Dec 2026 00:58:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20363684a91.17.2026.12.18.00.58.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:58:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 08:57:51 +0000
Subject: [PATCH v4 1/6] iio: potentiometer: max5481: Protect DMA buffer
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
Message-Id: <20261218-b4-max5481-cleanups-v4-1-ec082fa009c0@gmail.com>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
In-Reply-To: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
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

