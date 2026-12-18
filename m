Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584299;
	b=uPojj024RXEJbGC0pOoqfCjvKrsgWGTpz0llJjCCVhhvKKHQdMwDwRteeRuHZd58W2/J
	 0vEQ2i+ACGQ0LCCYRw3YuTVZmLbC4a/N6ud+rBD4bONADaC/2OkqSZk9jIUoLCuRaxgkE
	 rKm2smFFrVhy84dInEYF78R0hpBRMsE/b+yXvHO28Ute/9Dd5gDU74K0sU9zaZbxBlWVR
	 b14Us2fWp9KITxAEVVZR60x1XBtxA4hlDsHGe/lvpDmtDClnqadqWKXCw+WuQvovJz/mC
	 ypH+sBPIcmELYhe4AMtgwH9+yoArPcnOUHS83yqOUg++AdecvuThMd+tVPL6cyChwMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=L35mldMdhO32MnsNXBpDFePCXQSRQQVqb3iJNq+3kd8=;
	b=2Syrp6UYMVJo1UsTdI/jHU2sTUntbUDmdfAalHyevKpAJBpH8cuohhMqjYj3dp4zTL41
	 KdEgPyThGUqMa5LM+SlWpmjL+iupERXCdmXQy61XwenLWupICJntMtkR0llujy2cHayoX
	 XWir4eHelIDgG5TmiPQybn7RY1GHraCqkw6H4hoDqwMmI7d89bcTDHeW33wIeq/3K4a27
	 BlNUQDF5LeP0K3hEkV0S8YIBJXnHe10JZm8OeQYB75Tb912A5KgIG/+gssmojNsPFFu+v
	 AVztMUd1hnFNANs11NmRrZNFSAct6R0ALfT5vDwZPcLbyyO//apHQ4Ra2psyNe46FGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2VljYgU;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64361606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 08:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64361606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2VljYgU
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so792991a12.3
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 00:58:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584299; x=1798189099; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L35mldMdhO32MnsNXBpDFePCXQSRQQVqb3iJNq+3kd8=;
        b=F2VljYgUfD/rYrwPKpkjsGKONbFE9ZJKZcLZUSGshnoKMnF9tp2Kcy+Bdsj8n7rTUc
         rH0iE4VcsPXs4GeO7MWMr9hBjKOkdN9/L4Y3UNCfVVkK9MWWR3eNttwumoc1q2MAUKLr
         hOqTokha5twi2jSDVJIik1MAy2O+KulpyS+wt1AqtMGGIiqdVItA6gKrpWsVhe/kB2jq
         z1WaEuWHfwVdjwsMW7WKpahvtSfCzcjG5KhlAq6UcczhgyOm25+KmEocZGy90OVazeTa
         H41d1UQZoegPOO67tPwS73fx6n8G7BuOmWKfOJW1SKNNc0G4jqhJixzef3w5ZR1kMWzz
         aFtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584299; x=1798189099;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L35mldMdhO32MnsNXBpDFePCXQSRQQVqb3iJNq+3kd8=;
        b=Ez/sljN6kp5xtcB/nZHV0uxlDuK3RPXbWlDHdJYMG1Lwwd0SMYzaibc/fQpBGF7myg
         IneAsCLfUTn4qU96RA9h3UooFTHkp5I/5Cbb9VitwfIc6+vygaVyu/DTmobHMPAF9Obk
         bUTMwcXzhPHCuCFa3uyJT6X52rmw/bPVBdG1afZb0Pkj7IdZTL34t6TIo9XWkDkingfH
         3smXBRleuX2W0KBz+1Bx5rC+NrhDEIFIhAPquakvhqNO1zo0oW8W5liMzCYGIFpwYX/6
         4CEWkGX8ByKapJ4le8k1bjzQW+bia2xikUOsNafv6I0MrKQe+uWbZR7uLAiIGUwa+etl
         /rUQ==
X-Forwarded-Encrypted: i=1; AL+hErECun+nSpKOR6vWjawuogcIPvVIvZKKa8HAV4DWyVDrf97+eqLI8DdoSkX15dLokWjKOiq/gY8FPCI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4logNTLuYkO09BHsL27/fSVX8XpBVNG6ecM54zEq1gEOevuMM
	qmqvq5itZGk7eI6cwFhV7Yz7qP+Axw8mfMcNlPyJOIZltxaKKJyXkxmM
X-Gm-Gg: AZFdTZdY14GjmEPeIoEnPdCFZQg7qtUNxe+DwjXldUjn0jceQe9pdRwRPfZcmmzMvy5
	f0Bv72F/DULBtkVMrYrWnzhon2kUaLKGQ6e/vJeXC1Aq/4EB/iBMytLBBkiZuhm8qREdW/MAo7x
	sKSmMX//is70SW7Pt518OXtzj17TLl2FBWTHexF2CkrxbfkHOty+02Ip0t7cJTC8oJLK2yW4BBk
	oUnY1QTfLT3JbxY2Azg10n7jwAX8729gNFoyEWjAzjBZ/vCnTV1fqA26wle0bPnnR5Y7KGUme2K
	bmvB8NR5hrWAI5ul/KbwmGvQSl1Z/FmKBSyRctpsIjJ3NvTSUljb3dVI2zgZn92ApQ7BX65kW/M
	qV4qegT4XNZW9PPhActPY9vxTlIGiPTURTKKjiGr1WJFT34qLxdgxOtB3CSSJD+pcx355XfhYIm
	IZPZhwlRSaIUFsfH7LLU3GdMtzULxbtWA8lntKoADJnAFJibcC3rCaiBpXS3vX7z4+afrl4oIJz
	7Fd7ZKKPwy+hSDU8QK8ijblRcKRNTQMtaP+LYZLGPF17JwsD/6pruQgryEcgJnWr26h6k22D6FO
	aJcACavn3+mzqTABb3S4jCr+Vkx0O5YutpKEN/OzBWNyRm6ruTQGlMt7jOGCoEHsYdmUCV66NMr
	QLn4vHwd3W/LFu7Hl0WAEcpUd4e3TG9jU4WBU9bqh4QjXZkL7MtZU
X-Received: by 2002:a17:90b:5407:b0:3ac:7556:8eda with SMTP id 98e67ed59e1d1-3b98f68edb9mr1202025a91.26.1797584298734;
        Fri, 18 Dec 2026 00:58:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20363684a91.17.2026.12.18.00.58.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:58:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 08:57:56 +0000
Subject: [PATCH v4 6/6] iio: potentiometer: max5481: Use
 spi_get_device_match_data()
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
Message-Id: <20261218-b4-max5481-cleanups-v4-6-ec082fa009c0@gmail.com>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
In-Reply-To: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.16.0

Drop the fallback lookup through spi_device_id and return -ENODATA when
no entry matches. Without either a firmware match or a matching SPI ID
(such as sysfs driver_override), id is NULL and reading its driver_data
crashes during probe. Remove the unused property header as well.

Fixes: df1fd2de118e ("iio: max5481: Add support for Maxim digital potentiometers")
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index c9f0688be..dfc1a4074 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -15,7 +15,6 @@
 #include <linux/errno.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
-#include <linux/property.h>
 #include <linux/spi/spi.h>
 #include <linux/types.h>
 
@@ -151,7 +150,6 @@ static int max5481_probe(struct spi_device *spi)
 {
 	struct iio_dev *indio_dev;
 	struct max5481_data *data;
-	const struct spi_device_id *id = spi_get_device_id(spi);
 	int ret;
 
 	indio_dev = devm_iio_device_alloc(&spi->dev, sizeof(*data));
@@ -166,9 +164,9 @@ static int max5481_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	data->cfg = device_get_match_data(&spi->dev);
+	data->cfg = spi_get_device_match_data(spi);
 	if (!data->cfg)
-		data->cfg = (const struct max5481_cfg *)id->driver_data;
+		return -ENODATA;
 
 	indio_dev->name = data->cfg->name;
 	indio_dev->modes = INDIO_DIRECT_MODE;

-- 
2.53.0

