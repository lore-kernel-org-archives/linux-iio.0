Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724872;
	b=pmWaKdr8HzsZuwtYRoMqUyEpgP6Jo636EVTFzc3KLV+MI2q3k38JsUodNwg15iOHckrx
	 unezdzaYVdvC8hNFEbVae9ssTrBOcC96ahlexPfPmmEMAZm+9f0NJcVUSQ+GX06GPPahy
	 tYsPJDQZkE77UJOXY7YpPQYxsfNCZQsWr1rH7i/qCLpqatyC91WltzXd6PxG/ehSyxP8/
	 CyI8mSGzLl6KeDMsqLVddraoKnyimq/yGbCfeK1+H/zxb2Yor1aPexYybCL7ejX71AFg5
	 bvZy8Cgwu4yiA2tH15T5vfc9E9RWs8JtyK/VBBpbhseVHB2rPlidZW/xqoXxsP8JsCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
	b=eBOhwAdmmh/QZiiPHmMC+5yCBDdZzangEkvevRoDNniQzO4T4nrC9oPdOOaeq+wzl+3h
	 9uz0wn3+84OPt2d6aRcugwbZtjyjMBu+ioSaHZGw+RSoESu3LAEeyLePkgdSrQXs+pOTg
	 VySWki907UNbP/rQE6vuHdrM34NwiZelX6qtr292b8o75JArvy48hAR6UfDlcWMiSsMGE
	 W9l0JbMEhLmOwisofwOx1N5ED6J6pLLQQj87IVqr2bksLrQ1qN8I64HhKqQAXylVi7ifv
	 3dy04baxccgj/7Os3V6hLZMQVidfme08662VUswNHojBfk9pxbTqe+glNug6vg0qQBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGsSXHMe;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591EF606A32F
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGsSXHMe
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so2771651e87.3
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724869; x=1798329669; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=FGsSXHMeUBFO9SJRxAPT7hnHJih85J75H6BJvBTKQM/n3KeBqnlnvl0ySk2i3uGzCb
         xQDJRxKuDQIuok8r9vR0lSe+LjSYVy2MME2mfY0NPwmrYNCyK08fC3+POf7n2rO6umOG
         ukmJfpt6v5KCFb47nJqMO5PAaP+9O87x2jx4EcDThoE6lLI2MdF6cTdKxMTH6rii4nNM
         BXtMZ5UVk1iYURareeuIXkoTvORAa+eytvCmcReYRoHHgvJE5xuGoIgwXdP0K3jW95Sx
         Awp3G4DIlFfT9/g2PYYNRBSIKbURroeN13xXs2maB7H4iEVUaVKjJ5B1db36T7z4v4Pr
         Uueg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724869; x=1798329669;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=DkjkKqYYog82DxzRAjQq9w7dwmvjsY4lYtxwGL8/TRUCwjNIlAZFDiCJODeSdycbnI
         Xbb+GtKj+yLdj5V2Fvmp2vWKLhy7UHrXUHxRi5O4jJrovNdtGFQJhRrgqivdPKzWbkbx
         5UISH8pOlkZdVtKogeAOykWzN5emMAReT8E8J/XM5UFzDjtSceub1ROCOaQw7SVj2Fom
         N/7jwtKAIg08h79/zoHC/7QjyMkEoL4mbwjI0/xC4DqxsRs6E4ksSulJ3OMdp57lUm+k
         bL5lJNw2xUuRwBDgGu9JVm3HfpMbeAEqV86T1R49l9ALufzNJJZdvWc0Npz20INOoMZs
         cPhw==
X-Forwarded-Encrypted: i=1; AL+hErFdzy+pUe3t7pUzvfDeDHIYTwWO87mks0ObeqCuEuoG2B4QmfZmGmlPemMoMTdKxR20F5EyuuVBm1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOWWBW3zP7n3Jo72+IKsARk8Ep0+Ez2jKtLZaiAl1E8RrUdg0l
	UwEL7IL1x76c8N+GyV8Cgt4ZFf6vbckD/by2fDWvLv4x1iYgT7ypKZj3
X-Gm-Gg: AZFdTZeO2/WixV1A75DDBkyNYDn4a3/xZ4CZjVXpRYOwR7nwD+af5he+3sxv1iQxdvP
	Vta3NOH7D0l3MfrduagceaWiRoFJf6b3Zpiwqdv38ESo6BNlKK2O99HL849rQOq5gEPqOGsNfFp
	0XjO97neVQvB2u4rbWT6MHkVnv/MPZlR17pXKHcELGLT/lpp3kHratbpo2xsIQAjqaSs25Oa/4H
	2r0qSt1zUMosShvteLNt2LwcDzJSwPtIfN6FPISZK+X3siw9plZfcpPgfIIr0PFyp2dsTzlJ7iI
	Rmb90TqT+rE2j85o46O4W8P+JIhMLQXwzs4U3RyMpSkbYLv54R4rPIJj/SbGYdK0zrXxH/RfLzd
	NdE9DTjcTK9PWFZE/zNlIh3gfjNYXVZvLJ0sORJzBsOmRhCana891yal5SAjGcAA1ObUhPrU3j1
	S0JwNWLCaKLWkuqJyEACAaO1S0wKE98vQnxZ89MSS0lJxDwj6USA+3Ey8Dnlv/7LSXtOqjZ/7Mt
	Zhd+Y75IACbRdDCozMQzY7BDwMmN1cNqbyy1FX3jjQjg1G1ryka3VCpF+PYEUBr6xGRb6koAkuD
	GiIlm+mCyBBpMDreBZymiXvSM4YqzDkjf1GkC5Ha4oDbKlN9y+a0ZMiXDuzudf/S5nTHyshae2c
	K+O5DAxM6V2+bxx8OcaujrjZd02xIEkkd1uYP+Ls=
X-Received: by 2002:a05:6512:2306:b0:5c3:bbf6:48bb with SMTP id 2adb3069b0e04-5c580a1add9mr563174e87.11.1797724869335;
        Sat, 19 Dec 2026 16:01:09 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:08 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v6 4/8] iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:51 +0200
Message-ID: <20261220000055.301209-5-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220000055.301209-1-zoone.rupert@gmail.com>
References: <20261220000055.301209-1-zoone.rupert@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/adxl372.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/iio/accel/adxl372.c b/drivers/iio/accel/adxl372.c
index a880ff4bfce1..cb9c424d3298 100644
--- a/drivers/iio/accel/adxl372.c
+++ b/drivers/iio/accel/adxl372.c
@@ -806,19 +806,6 @@ static int adxl372_setup(struct adxl372_state *st)
 	return adxl372_set_op_mode(st, ADXL372_FULL_BW_MEASUREMENT);
 }
 
-static int adxl372_reg_access(struct iio_dev *indio_dev,
-			      unsigned int reg,
-			      unsigned int writeval,
-			      unsigned int *readval)
-{
-	struct adxl372_state *st = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(st->regmap, reg, readval);
-	else
-		return regmap_write(st->regmap, reg, writeval);
-}
-
 static int adxl372_read_raw(struct iio_dev *indio_dev,
 			    struct iio_chan_spec const *chan,
 			    int *val, int *val2, long info)
@@ -1221,7 +1208,7 @@ static const struct iio_info adxl372_info = {
 	.write_event_config = adxl372_write_event_config,
 	.read_event_value = adxl372_read_event_value,
 	.write_event_value = adxl372_write_event_value,
-	.debugfs_reg_access = &adxl372_reg_access,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 	.hwfifo_set_watermark = adxl372_set_watermark,
 };
 
-- 
2.43.0

