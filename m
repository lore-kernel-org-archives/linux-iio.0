Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401720;
	b=BqbnKT7K6J9jWhYlyyuXKznL+cFfS2ltngalLCdbzI7MrnM8CUmr1OXsBEtXWx5TYL8u
	 z/XjcGSnsrkzKdGLEDFkPM6hi/KiXMrrb1vIyB2RZZQ2dxQkhBm4+7n/UDdFZDWI+rKQ2
	 t0Ex5RDIiQql4UHC/7EhTHFlBUh1e/SAlbxtkcKJftXxm9yc8xVVEBNxEh4jThQ4cgu0r
	 i+CjAJmN6xJpBkzBCru2AovEp24WCyCevCrvVq+om7vERcxYz/Pd1GvoBUZBvhYGxibr4
	 61avJYPqEEPsI4tdWKw74PahWEBr4x5wsjoEkcdUzsG2d+Z7eYM44SnoFykZ4ABDTWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aL/DeVyNTKMw0c3iy5WyIV2d6JenqKjhWbymn+bFfHI=;
	b=O+LSzLBjBkAbMbkT+FFA0ov8YflVnQTebm4iwknHSoEYg/bPJbG/Cnzz/RRM+96c1D/2
	 3QqkYAX12/K5eVRAkTD4bUly744wue57eW6VaKP5Ua/ULFQ9taYwcpM/sMtc+EFru3IOS
	 zoxPizNIda5FsakqaboD2FnGidxGskHzacSzHIy84kaqg+BI82QUv/Gf7EKL8aVi6Pk3U
	 udf4QDGBgGpw0JfT9xL09dKunzbYI4KZRBiUfoYMK2zTr3dqJW3UnFCGHaZtF+1HYT4jU
	 VT1V498IqBXu6VfiqiPlYLDt1ykPKI6bY+xRWR39a+rX0OWws2L2C3eJrIKGkV5xwiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/JWd/BX";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC94E606A68E
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC94E606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/JWd/BX
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so74444eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401719; x=1797006519; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aL/DeVyNTKMw0c3iy5WyIV2d6JenqKjhWbymn+bFfHI=;
        b=L/JWd/BX+9HBeJxrMboEQFlI0XeiaaJBw/yRZM7cAZinQg365eM79iQC1yP4+HbX/+
         38Nc0E427VW7jfLwH3ru6Z+7Nj5315pnTCdGqeOafzIbHPiAM1HAJmAWG4Kb3vvrrAmZ
         fRXA+zUJv/UMBPSEQRg3loIkFx9507VsofXAkxRkq2KyyyFyLWB9YwYpcSEKCPAOF1vm
         izfAYWWzYAdec9Y2FZzEZ44HzMUqOQ1rq2bCzUADPj5fX95YiRMgiwfcykvK4OXEU6ba
         gmDkamRb5Ifto6YjF5u5MXfUOzHLV0+JaVu2mngcCpPh4hDxJZskBa0JN4/N8MSL9urC
         UXsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401719; x=1797006519;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aL/DeVyNTKMw0c3iy5WyIV2d6JenqKjhWbymn+bFfHI=;
        b=fcftgGIz5gS3lIDbUyXIykgNq9R9tjNgouTni0ajMMcFOG0uMONlVElVkJao3Ol8HW
         uJ2uD1baDPhhkcSGqr/B8rDReYwPHizPdX5Qo4lobIH/Brz+Q8nYBqhuI82tCtsgaDEI
         N4Qv9UMUPjNZIVN/e7QlN6ltYm8d+cJ23wT+eqwV8bitQLVTo3fKA8VTyQDHr+91j6vg
         yhzJvXMD6gj6lH4gTWvqPNeWAPQmx0hhDaAWpGLho0fSqLLyWI3KY7K2MLv4kWRlsA8M
         vJjQzEDJQYMqQxPi/0vXJ8wKo4ekI1hlq61sk6O45GiFszYQg4JGGlzztcvVjiX+m2Tg
         7Bsg==
X-Forwarded-Encrypted: i=1; AL+hErGAhZt2L3hZWyQGJ7mfRGLZ7oWhK5pCzfddia30up3FvZhJjUsqgeGcw0lJI1B1WkD/5FZAhrolfsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIPjFrdRGjDNHq7QyyNAUioaOnDQijkq+wXLDpqJoWwqx+pcvh
	ire8UN9KGpg/b/RCtOQYhldstvFeRso5pvHY8jQ2Wm+UJXsXJdBc54Eb
X-Gm-Gg: AZFdTZd4c8lRwwB9Z/7RHWsswIT30D5zjEvOTA+ZoapfAFqlRFxTJnJbfC+kruHscZq
	qjzh8hRaHBsH8VRVFsNrPpt3x0twBKejpAGKGBlwHSiMdM05qPA2+wRza0PLkVVFn7Hrda/7Cw/
	UgC/woTVpdmUmpcob1qZQLhCCTatRLR38zXkcr5mZg+W6YzqClt/eZWYMst0Z9hsYfaHauVC9pL
	w9kCKLskoU5LjSidYsk6ZWMo5WKD/jH7vOJ3170m/8GM6aUfmEhD3mvDVsARqz4XnpFLXxktyu6
	Jk60RUGrwZqPn1kC0A+GbjzXrOJEvVFD9lABxCO5ehDD69LDJTkT6GN1BwDbJFHwVwBT1zDV7ox
	NkaGMtmsfifutEqQmCk4OO4scsbE/8cOicQ4uyDt57+9EOIje/VqWjQZYw+vbGHTkwOztMhmDQc
	d+KVioDfF9VErj1Df4m7b9V9T2HCksnjzN1yqoA0QCt4ljfBROnyYOfDi0Hr25Wrh3j+9xdCaHx
	QPZjY5ZHK/Qde1CVOO5A+K92POHDedP1Oy0Xp4N6gCHOemtHgTP0CvN1WKEd3PsHl+fIPsGnC8n
	CVI+Ps4arPuFMmJprkuRRerbgiYfugZZz8U4gsX5T1CJt1zQuFDxnQ0fMHm9AOXQATBNLvgrkRV
	mNKQ2gijt8CJn9bSiLidBjC6QBJnybMMX99eTZjIJ+Vb8vH0vE+1QhR9gxF+vW/AyBT+TvWOqCt
	pvk83t0EcprYzLj8wxHPuRWf0IxFAo1AIO1GhXHEx+eQ==
X-Received: by 2002:a05:7301:4603:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-38752130035mr2328033eec.18.1796401718669;
        Fri, 04 Dec 2026 08:28:38 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:38 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 4/6] iio: proximity: hx9023s: reject out-of-range threshold values
Date: Fri,  4 Dec 2026 21:58:01 +0530
Message-ID: <20261204162808.923774-5-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

The proximity thresholds are 10-bit register fields in units of 32.
hx9023s_set_thres_near() and hx9023s_set_thres_far() mask val / 32 with
GENMASK(9, 0) instead of checking it, so a value out of range is
silently written as a different threshold: 32768 becomes 0, the most
sensitive threshold, and -32 becomes 1023 * 32 = 32736, the least
sensitive one.

Return -EINVAL for negative values and values above 32767, the largest
value that still maps to the field. val >= BIT(15) catches both, as
BIT() is an unsigned long. The low 5 bits are still dropped, since the
field is in units of 32; add a comment saying so.

Fixes: 60df548277b7 ("iio: proximity: Add driver support for TYHX's HX9023S capacitive proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index ad1944bf6f6d..b534d3c9f10b 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -442,10 +442,16 @@ static int hx9023s_get_thres_far(struct hx9023s_data *data, u8 ch, int *val)
 
 static int hx9023s_set_thres_near(struct hx9023s_data *data, u8 ch, int val)
 {
-	__le16 val_le16 = cpu_to_le16((val / 32) & GENMASK(9, 0));
 	unsigned int reg;
+	__le16 val_le16;
 
-	data->ch_data[ch].thres.near = ((val / 32) & GENMASK(9, 0)) * 32;
+	if (val >= BIT(15))
+		return -EINVAL;
+
+	val_le16 = cpu_to_le16(val / 32);
+
+	/* The field is in units of 32, so the low 5 bits are dropped */
+	data->ch_data[ch].thres.near = val & ~GENMASK(4, 0);
 	reg = (ch == 4) ? HX9023S_PROX_HIGH_DIFF_CFG_CH4_0 :
 		HX9023S_PROX_HIGH_DIFF_CFG_CH0_0 + (ch * 2);
 
@@ -454,10 +460,16 @@ static int hx9023s_set_thres_near(struct hx9023s_data *data, u8 ch, int val)
 
 static int hx9023s_set_thres_far(struct hx9023s_data *data, u8 ch, int val)
 {
-	__le16 val_le16 = cpu_to_le16((val / 32) & GENMASK(9, 0));
 	unsigned int reg;
+	__le16 val_le16;
+
+	if (val >= BIT(15))
+		return -EINVAL;
+
+	val_le16 = cpu_to_le16(val / 32);
 
-	data->ch_data[ch].thres.far = ((val / 32) & GENMASK(9, 0)) * 32;
+	/* The field is in units of 32, so the low 5 bits are dropped */
+	data->ch_data[ch].thres.far = val & ~GENMASK(4, 0);
 	reg = (ch == 4) ? HX9023S_PROX_LOW_DIFF_CFG_CH4_0 :
 		HX9023S_PROX_LOW_DIFF_CFG_CH0_0 + (ch * 2);
 
-- 
2.53.0

