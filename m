Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069257;
	b=5rLUGTITU/wJB4c/HkFMkDmPOpwbEfPSHGuWpoxqnHrn0ovSDtotDjMjVumi/TG/wlTr
	 upkPi9ICdRbAdUdWX80M7Pt9uU76JCuF7LMzT/f8CSAK5goprzNueQPAvVq6EyJe3EuLc
	 rsd6FueY0ypTXohLG5yG4R+cyUkfSgRHW7zKIl0t0r4+Bf3zzntiwAy/yJtimOB1eERBc
	 8SSulZG8qBeOCwKsghupHB1CTQEQu+S5sAMgKzQIMXL9TvKrwtvUiN1JnXPNduosrhWVl
	 gdJGPrxnJPngzutOK8jpAIthEefRdp0YlhMwj9YZE8IK8x0CHKa5ugJlCk36KdRJs6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
	b=taq7IrtfiGmXDMomqCuknAKBK1xAf19qAA1llBG1MUas06oY5bwO7T/WWOEhVXXkrQcV
	 5N8shX8DUhODTSM6MSMqA9Yp7YIUQrB30d33WxvKRyRKllzgUicbkLtuBLWMWOh60MTI5
	 pXdzeVwol6ucBCiko1d5HhvVbt50BRFxJVI0/ZCLbhQtuwxdR0Pa59F+zKQFoa8mNrdp3
	 hl2jZT8oy9mHPvbV1Ob3NRBGxjWDostk5h/q/7nIhPSAd8rHq6X986f7U2SEJ6nlmhxe9
	 9PkxnVZIubyCZnVKdeVk+0b4WSOKyuTMLKdLwUDN6V0EJVo2HuUrj2UWBv2WpMUz/HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owoArjbP;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AF9606A339
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 09:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36AF9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=owoArjbP
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1085009e87.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 01:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069255; x=1797674055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=owoArjbPhA/1x2IZX+OdQ9ZTdFRBh5Mt6CeTUiWn0yv0+pHGCVIVVEMcGg/SmJa/dH
         jWk4JF+wvHaTr75C2MGmw1y8KmAmZAsYNl/l4OL1mHI0gcQwJv1TIFkyqbP0wcdXl0pL
         AgFjuhF8SgA44NmDJNY9ax309TKaw7EZfn5iWopHZP0tJd+qLZu12vgHpFRIJOYU6BWA
         SXEmFhQc1R9/YYSAeLoIiSnMoxJxxopiD2DuG2uBEScSyobtSlc3Cr1gFFfU+GgZzblS
         AoBtRJwX1U2l7eoHbKTpseN2C/zK1euCE86/EygqkeKo6zRwUsP6Sk4oD5VCzeP79YqV
         UK7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069255; x=1797674055;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M4+ucG24lhoidgNa1k5SiKa+GjiZFncT7qqFpQeczpA=;
        b=lZWo3JDJ2vjTQ48iCtBM7RM9fJOau2ryanPSpjCfohtRLg0D4G3Cyiu9sT2Q1ByMJj
         Pp7xKPCnHhc4gL27dkEplabHtrbwsHdgurll7/ENxnImcxPm5y6Jop+J/dtIeWEaGc1D
         cwuVxVlxJGv31J8jWxbJxp6jMI9mIAq8j+li73ch6qStqb+rVNQcbKsDSId3WaTTZ6uu
         FachS5DfnRs68FcxIQDcJjgwieumXZmgeqLNLyb8Ef+MNk3z/tIhcEwDrNuotGkac392
         KIc5wBrfeWt1fpuefwnBd0s5a81hk55W0sLTsb5WWFspXgIPbbh1ajBYNMhBcIWopX6v
         6WKw==
X-Forwarded-Encrypted: i=1; AL+hErFvnabRzdZuQyiq12P8b9oTPQ8aRjosPpWHUSgOVA9VbqBTqbxq8hMDYHoB0lg11x83+dGT0T8wnlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqY19AWNfgGtIsFnKY/IYSHTpJ33hKY49EiEvEPvz5Sqzw7i9e
	wCIMLrU/cn9qSE0+WC4JhPfnBX2ZhldnbIRejFUoQ0eUPrLm/Vp2pGUx
X-Gm-Gg: AZFdTZeFP3mnDs3RyneHrzB911liXCj447Ck93rcLzGjofbFcRcDUN9ulaQObZ+PlVO
	sRQrE5wHtah+xFyojjONqZsG+cAyiZyexmIn/kFwe5o1nw7oy3D3aSmMyBZpyX2iV1rHLoPVjF+
	uAowUeBvNqJ0wvMb2uifNA7NdmxEF9SccafArw1y53wC9wuC3STyNhE1kzWHZb0bUMGZExcsiwS
	CStTxsRZWQamA2u6Ehe5BhBxylT6Z64CFsfSiZjd3jQiZFaKYmPnkY0W0grKMmdVR0YpOhkQN04
	vtmSAqCHjChqYnHXshFjfR46Ls6METEcoeyOFSXMnlQm31saA/9QjFAdMcnb7CbFMk8rLNspqXe
	aExEYADO1MDW9vr9hYvR6zM2O9T+HlF0iiDojffU0pBZeAtnzqum/x29RaM91zyGEjoIkeprJna
	M7dl75D7uwTo1lm6i5TvNb23N9CcLXcRM2HDKWoD5NX+7WkPKV5m4tXYAcVG54TMrOxmEnwqG1h
	o1WfWuNbmqBiAQiDWSN8otfiXkRbY9REwJtNUqFAeuD2MsfcSEPFoZtbE2FqrT2O0PQ3lOhZ7vR
	hAzjhpz5rCTpCwYouDhCykXi8nv2Ri0c+uEKUXQcNfJ0rvSfmeBOHxDJnuVt6ih8hWxzp6aHS25
	fviXLn7Mc41EjD0qql3mTTE5BmV9JuIwtqxQmG4w=
X-Received: by 2002:a05:6512:2214:b0:5bf:ce24:b1a with SMTP id 2adb3069b0e04-5c515f571fbmr237170e87.12.1797069255251;
        Sat, 12 Dec 2026 01:54:15 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:14 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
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
Subject: [PATCH v5 4/8] iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
Date: Sat, 12 Dec 2026 11:54:04 +0200
Message-ID: <20261212095408.134360-5-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212095408.134360-1-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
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

