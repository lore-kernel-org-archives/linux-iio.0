Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812855;
	b=I3IF46dgYYCQ9PKgQ5GR8YBVSDeYIctD2VVLjOunjR/j9bkuSgHQDBe+JQDnWz8O5Lxh
	 zKQlN5Et83KZFXOFRlbKvdNRu8cMbdjLW4k3BUJR4hCpHHxRy+NQGb7O4tcsPuPTvJ45S
	 iswv4XKMdpl6k2Gukr/VcUaclWswgzjQY1XYRN3tg5MvE6cMdk93Mn4Kl/B+2PRrjDAj/
	 Z0TuYXf6cATw3vWPxyIzqL0+lD/6mxizRVguzw/P79rYKVTpm3/jBISzMglOTGlZS3NiI
	 A372GjbyeuvRfYr8ioD35IU2kqxB5sU1u4A8TeHjUpbatJXxJzahhgK9NDZtlJlpYqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lHWQ9ShtdKUva0W+BHo9xJE8wgG7upJfcqIIqx3jMxw=;
	b=wSRP8h4cjAtW4REGtHzsGeCbx/CGa+cR/g7BkIZRBIqgR2Ivwbysb2QkPYbw4ozpbl5e
	 zbkJ6RKPld72mlndZolCFn2ZEHbIcYZAMf/3eOJhKjnMajnjuuxSFDFTO9KM4i+vraurR
	 4lMeix8Iqw68WprFr5gK0JNW3l3b3Of9eG9AjkFM4RGCkd2g34qTIlNqANIzZB40I8h6q
	 fJ85QI1fFwg5RslbsfKjLK1to30Tg9eDUr1qHpLbQNvKBb/Fi/paDxtCvFWekRjqOG0te
	 T2nc72ENQ5aUx+boJ04sW+aKJ1yQHgyQsH3HQ+mG69iZYnn9eS0d/F3RK26wX80ITQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C5JF3lBh;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0896606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0896606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C5JF3lBh
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so3166197b3a.3
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 06:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812854; x=1799417654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHWQ9ShtdKUva0W+BHo9xJE8wgG7upJfcqIIqx3jMxw=;
        b=C5JF3lBhrg3IanbNXveen48FZHNSGQCIMXnlyE45Eiy4wHiv+v0FtMcxK+WHbFndql
         Y4uIS6rKqSrmTCIuPEpOtTcKnVwomZfMyEM/AIoggkheKST/6zdVSx9LVzdfQ8hYB9BB
         rEZTJer/5l2gEIwE9EYF628Q7v9oxumOTstaH8emUUJZAGHdj+P9s1HY+N7sOtfFrqgf
         JMCTtwfzonNa5/o2UGLJVItwDhvGROY+2H0ysxcrOiqINcPzb2mdp22CA1GXS3E9WpIi
         /sGrOyIjNhUc81nuiHdd/NGU0uDY0mX4n1RU8PTYUJFaAPDqQs5LHJtERGyLWZABd7fH
         LMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812854; x=1799417654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lHWQ9ShtdKUva0W+BHo9xJE8wgG7upJfcqIIqx3jMxw=;
        b=KnkWc7/5GLKpzU11hudk1LbKUrMAB6m29CfiMvifTYPCQSOUlE/XepEpInDqxsYuTp
         kMZuYHpGA7Eq9zII9rAme3T4sTY6KJrH+rw5+n3f/CBjgbpzAMhnTHXIVhUUUf8astXb
         2GS40sQdfn+do1BYml26cJuEhHCXskD2LnAh6E7mku6SOt+jm5U4IcYmVchSG5FKhmis
         ekM7Tqgf3JmeEueQRPMuu0I+wLBY/TRkGbr4+LL70wDdM7Q5Z3SY86bJGvn2o9fqNkdn
         PWQsLHJQYmAq3V0LTTy5nNvEyBOLZ9A2Uug+iH11AWSiYWNW7Ezrmrhsu8o7sTHhUGLW
         VP1g==
X-Forwarded-Encrypted: i=1; AL+hErGWH2Z+j9eiYd7V4N1J/oJJWVhjc+EzK1osg3xgh7Gu8a9ZY6b41sNNyokB7ISwcBCzWjO2Q38O1uI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp+BU9LDIWofZy/z/87yexkcYUE7dWSiu4l1qfOntkhwldKloV
	PcyaWqFHqUkxGgw1uueDfQxxcbXYdtZ+OL5WVp49Z0R9t9RuVPvqpe05
X-Gm-Gg: AZFdTZdfgLJyRmE0OCcyFay+wsNOXtI+kylEKsiSkWSyS9B83D/wJAMozKY3XYg+c0R
	6XLv+XSvNAiCp6XRrLUQjw2aO1yYKfsAY2AL9h1hGnsD5AeNjBj2GDlvnfYma7dhvSLtTpesDEP
	e8bYpaDFrO4gFD1Ye+nKRrCAKyHnWjuTwL6Jy7KNAtnUkhL+hyaEiZDM8LeXi2TdYm4kSK+E2p2
	8kIdjFr2IrwZ9Gt5/BrW9TJUhIZtMGKMiAutciZu1oY4hRna2NRt688Ab5189hiuMj5SlcFn22J
	JUe39k07i4Qj4cvKOagQq0Qz7VyGxkbtzoCUkQD6mCC9ytXQLIu9RWbEsc+0YZgo9ckH8pux3dU
	CabF8DheY4ZCoAEt7Roy4nxcDPQNsa8vdNBrpQPwxQE/osks4HCsrFCsRK1QTc8JVfD4UMBoww7
	WeS+QVly4fOAttFF0ylJeqBIq6w0Yy+EUH7TutUdP0ekkUOLBgABPea7u24FxDZTk0TR0K9wQrT
	7DH83sFbEQ7sWpwIpQOoet0H5OtTeksRFb+R9eQUhVV3Cz6e/yjwfTctsy1z8yWVGt3KDg91tE7
	1q0+XGsbiZm6AE3IE74qgPqEs41DLFb0Lsu/zfyI5PL2J8Y3ng/RutR22Q/tQgMhUf9YNbfeGpC
	TBHePBoTFgeyaMwVX8O+O5fN4J7ox4n9M1PXJxDCMaKVBI7q+deKaHMZyRMbLQQwPkF9ySg8Zos
	jDP5odNmEUjpdPHPiTWQ==
X-Received: by 2002:a05:6a00:2c89:b0:8e1:3ccf:bc3f with SMTP id d2e1a72fcca58-8f274ba89b6mr24626498b3a.1.1798812854122;
        Fri, 01 Jan 2027 06:14:14 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm28131955b3a.5.2027.01.01.06.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:14:13 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	carlos.song@nxp.com,
	rjones@gateworks.com
Subject: [PATCH 1/4] iio: imu: fxos8700: Preserve the sampling rate on scale changes
Date: Fri,  1 Jan 2027 23:13:53 +0900
Message-ID: <20270101141356.66-2-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20270101141356.66-1-carsonwhite060@gmail.com>
References: <20270101141356.66-1-carsonwhite060@gmail.com>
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

Changing the accelerometer range requires switching the device to
standby. The driver saves CTRL_REG1 but writes only the Boolean
active state back to it. This clears the data rate field shared by
the accelerometer and magnetometer.

For example, a scale change turns CTRL_REG1 from 0x19 into 0x01.
The selected sampling frequency then reads back as 800 instead of
100 even though the user only changed the range.

Look up the requested range before entering standby. If the device
was active, restore the full register even if writing the new range
fails. Preserve the first error and leave an idle device in standby.

Fixes: 9d61c1820598 ("iio: imu: fxos8700: fix ACCEL measurement range selection")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
The local KUnit test checked all 48 rate/scale combinations, a
standby device and failed register writes with a simulated regmap.

Coevon helped trace the driver callbacks. Codex assisted with the
analysis, changes, local tests and write-up. No hardware test.

 drivers/iio/imu/fxos8700_core.c | 34 ++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
index 9d2eb6fba..cd9e0f221 100644
--- a/drivers/iio/imu/fxos8700_core.c
+++ b/drivers/iio/imu/fxos8700_core.c
@@ -344,8 +344,8 @@ static int fxos8700_set_active_mode(struct fxos8700_data *data,
 static int fxos8700_set_scale(struct fxos8700_data *data,
 			      enum fxos8700_sensor t, int uscale)
 {
-	int i, ret, val;
-	bool active_mode;
+	unsigned int ctrl;
+	int i, ret, restore;
 	static const int scale_num = ARRAY_SIZE(fxos8700_accel_scale);
 	struct device *dev = regmap_get_device(data->regmap);
 
@@ -354,6 +354,13 @@ static int fxos8700_set_scale(struct fxos8700_data *data,
 		return -EINVAL;
 	}
 
+	for (i = 0; i < scale_num; i++)
+		if (fxos8700_accel_scale[i].uscale == uscale)
+			break;
+
+	if (i == scale_num)
+		return -EINVAL;
+
 	/*
 	 * When device is in active mode, it failed to set an ACCEL
 	 * full-scale range(2g/4g/8g) in FXOS8700_XYZ_DATA_CFG.
@@ -361,31 +368,24 @@ static int fxos8700_set_scale(struct fxos8700_data *data,
 	 * chip behavier. Set the device in standby mode before setting
 	 * an ACCEL full-scale range.
 	 */
-	ret = regmap_read(data->regmap, FXOS8700_CTRL_REG1, &val);
+	ret = regmap_read(data->regmap, FXOS8700_CTRL_REG1, &ctrl);
 	if (ret)
 		return ret;
 
-	active_mode = val & FXOS8700_ACTIVE;
-	if (active_mode) {
+	if (ctrl & FXOS8700_ACTIVE) {
 		ret = regmap_write(data->regmap, FXOS8700_CTRL_REG1,
-				   val & ~FXOS8700_ACTIVE);
+				   ctrl & ~FXOS8700_ACTIVE);
 		if (ret)
 			return ret;
 	}
 
-	for (i = 0; i < scale_num; i++)
-		if (fxos8700_accel_scale[i].uscale == uscale)
-			break;
-
-	if (i == scale_num)
-		return -EINVAL;
-
 	ret = regmap_write(data->regmap, FXOS8700_XYZ_DATA_CFG,
-			    fxos8700_accel_scale[i].bits);
-	if (ret)
+			   fxos8700_accel_scale[i].bits);
+	if (!(ctrl & FXOS8700_ACTIVE))
 		return ret;
-	return regmap_write(data->regmap, FXOS8700_CTRL_REG1,
-				  active_mode);
+
+	restore = regmap_write(data->regmap, FXOS8700_CTRL_REG1, ctrl);
+	return ret ?: restore;
 }
 
 static int fxos8700_get_scale(struct fxos8700_data *data,
