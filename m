Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407875;
	b=a7jMsMtKnwaF3gLwENchhff0KjpCJtpTxbEd/jptdt16byQE1i5W75/1T1xz3DYfwFZD
	 vndYfysa1Q+nK5yJB64nuRaaHHskkczFHuMIdjn5C3wjNPmLPT7AfUaRYsGroQllDg3Rv
	 EkbNsHWj/SLvPzOPNdAl40RSSNNXechl1tzfBAciFRfqpdDUOqMDbMJoAtlRYObvJy9eu
	 qmkJKkmf4cvwFjCqaO6PI4AMsl+mjtkDlEfcD7b5W4FxySqmgAzQyGSfBHd18dyssV9e2
	 yN2TGnDYOPVdzG2atdjEK7B3eaigQmDtBhGwn8vfRF88w9iXCaaKkQWMsey3Gg0JcTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
	b=pMsUENmE3UbCfXPaQU9wRd06lwoTBNJUNXEshT0DCxsNEumg06LII1nJm/T4YfmoVpfU
	 dCB8hziDsYwIguu1kVNCbVp9zUugbkAIHPUu3A8wNEUTiK1QMq4ZzZDu7XJIr21zyVRgG
	 hqBuuygp+ed0EbOXxB42Z8f3kg0Wmo+jBShlTyWMZi98dn/zX73bryrGI5nNZTfRC3R57
	 UfvtzBulTKEm4Zp4KMp9a8DPt4qhUS8PFQm+XVzxq6Fz7yDQK/zG4g1A3fm0P0JsMZPpz
	 UX3UQ2j0DonspQ/LrV0hludYuMDItqcHS4J9FwdRiCac+wYKwrwxarajfPsr6f8FoJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBTr2uL9;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CECC606A335
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 18:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CECC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pBTr2uL9
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5be4fea434bso2233146e87.1
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 10:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796407873; x=1797012673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=pBTr2uL93h2W4IkzwMTRD1RtwYkuTrzjUju8S2nwFd6Kee4GadhwxBtqhmv9Ap3T2w
         /fyoz8KDPGvK+FMk2bIXpnu71vVwOmCQfmOREBEnpj2htAq1DACe+jEE5rCJL1t9uvUl
         s5bJa5YrVprhwyqCeVZqvnU2QdXQU0VSAqzL7B0R5um8CUeasGP3jfmo33RTjnPqdZcN
         u5EqNmtRspG48NRYygVeZr1BW/+mM/Fz7kC06ylq6NY6JlBuTfk7u8cx0JBNhCUM/Ij+
         xxXoRVkmAuwzYS/JPYMZzG9ITcdr0ha2LoRfzZiHlrsdIqCy7ky9HpCWQt2SY28lTpK6
         YneQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796407873; x=1797012673;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=y1YHd5PrNWcuva20YLtU4ckRPo/1NplXCtJiEKDweKk9ZHGZavMH5wHbo6mbk14mrM
         LtgViLkqjfDO+jgyzFJ+6ewlOI3gnwad90q9W7xHJhvq90jsYDa7WqeQe3i9h38x2tyc
         W2ID3X4M/w7WQdUOQkrFO8zoGJkdrfG8S32fWnnT7/f+DIbbXHUg6QHGFbbxB7GwyaFz
         5HfC2x9Mu5/jq5CI8qNFhcZySq7XzM4lgt03suj7YHgAG0SElB1rKnGYZWb4yK5hRRlW
         no2Oou84gHdsiFcS5jUoJjy6eFiR1QdWzBn+sDMo3A9Mnx8o7OuO3+m6AWOjzmBzl7lV
         AbiA==
X-Forwarded-Encrypted: i=1; AL+hErGqeNZdpSUBDKkBrXpgZyQsSzFZRKn89wyj2RE9TdkEip6ydmYSPKs8tHqTymqPo/osCnEQ36Oqh60=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ul5e7+p6hEtFLf/Dw6OfNSLYim6iTg5AuWbi5xn40FxzQRO18
	7x/T/QEjZVeodi1oDjzlIxalT6QxflVoRUvSJL9IAlX9XtBcRuvszgMB
X-Gm-Gg: AZFdTZfp4PF3tBriQykcho7XtK16bXMVX36SGMB1LffNNHBz9+0Bkyde/cvVWxqN86S
	taL7STW6HbQZe/B6P6wNi+cHhz2KrZTviRbC6FaD04J8idbdFbfcVdEU4KRwuYveJL6i2W10Ng8
	kY8eeb7llNuNgAFuDw5BHS6rE0r/XJ3RDmsT5OxBH8ACC6d1uPANU8F1Aah2Pcyn4EDqLxcUtZF
	t/O2KRNOvGLke0NVBmE+k4qWfBQLGHLkbjWQrtyI36paNUKb6LjpPDCJrTxeqo9tepVS7SYmYGy
	gLLM3iL9K8/RcWhsQoAQeS/w9+mVJQqwHUSzeJXLzfS+hKoNtklgI2Qmx6RPUdU8M1K/tEXXnkm
	fq83lRzWie1//0tRKB+LTjmO90vg3yNAk9XqgMg75uXEzWHMxci9D4mbXnvGGm5GcFfvjCxH9GN
	OQCJCLwkbYvBrhKiCH3MZnA7hAovTTaa2MirU+Nc3EKqFgf1wYXsfOqTieKECoZtMHGDDOCEh+9
	kNjI+OZQax5KdFRn/vRbga0fvs50EHfhigawdMEOKGZlkIoh/Ev5n1cypKtO81xnDlAa7rp6eYr
	1BGQ2ZS0Cj+lxGOq07BS/HVdSfji6bXMaE5KU5SQ7c3FHPiaYekOVnGd2flttiYwiN9EXYtYSOH
	tAw1I9DWqrx5hH8lJBJ9TjuoKQ2fEzB7eCqMYn/0=
X-Received: by 2002:a05:6512:b1b:b0:5bf:ca51:e25d with SMTP id 2adb3069b0e04-5c3861768edmr631470e87.11.1796407872630;
        Fri, 04 Dec 2026 10:11:12 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa37a3sm790311e87.67.2026.12.04.10.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:11:12 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>
Cc: linux@analog.com,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v3 3/6] iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
Date: Fri,  4 Dec 2026 20:11:02 +0200
Message-ID: <20261204181105.150419-4-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204181105.150419-1-zoone.rupert@gmail.com>
References: <20261204181105.150419-1-zoone.rupert@gmail.com>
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

