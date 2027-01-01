Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812859;
	b=rA9eTWLc/a7wWtYZzzuJiqOeg5M5/p8j+B2Ff96QdNMRYmyUEbpujeMCDLK6YUe542rK
	 wiCjap4q5W2TmD1VzTcL10Kdd5rafeFFsDAYp5cFSnBD0NztmWlsVdL8VkTeQmegYr2pU
	 /oguYLIW2tCPMeMdSFoXWu3NdkTV8vt20XxarnNUsPycHdr0Qs+V/su0Ij34tB5mwCM37
	 BlgTpkR4UkQSQ3LOhDm+ryfChO1rYFEa4f0oUMis9zyrzRfR8rhGPVnYkJHSqtL19MnFW
	 wsei+cVzgzxNxeYBYDfI7WE8KY+ET+okdAxgpqaV+PIv14Yj8BRmiPZcSOII2jcrHhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q39aoKXm/BWu2RRoYshg/61/lyAFERwzbZdw7orOWXI=;
	b=jqq2W+bXfHihEBt2NR3Rn/kHG6pZESwotqxegzjKJ9jevIFNtelxWJ1Q9ygNevBiamo6
	 XLK6r+eMRdbs6SOUhMNSYM0WSGqXdRY9XO4uRwfNuQiDytKzKlXPA/Az02kJ6luWPhklf
	 BY8MsOfUuMrqnVmebCXnt+szb75zegTF7B/6Rc/wKvVPCsXD+8uI5OfWAXu/Jp/dO/rHe
	 4n9oOH9WVa3+1BvaIwnxinXewbDh9GWzfGBGydlTrbw6IV7f4pm714pW9nQWWlefZ6F7t
	 u49iPhEsXTqtZ6K4mYC3ayJqxqb4CPRT8OoBs6Xsjnobfm5Z2+eI/vja6SGErWV4FOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khfgAzEd;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4E7606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A4E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khfgAzEd
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f24950ad78so3446993b3a.0
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 06:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812858; x=1799417658; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q39aoKXm/BWu2RRoYshg/61/lyAFERwzbZdw7orOWXI=;
        b=khfgAzEdevcK1YiNql5afSDWO+1G2cZ5VssI2nYBpvLG3+LzHv87PitVlA5BffImlB
         glq97IaGfSW3qWuuiJW/sh8JbJCnB5PYkvkQD4LTZaIQkQFv5QSeGtwi90k4vbW3mZwY
         AxQdPhV9G/oh0i9Ik5RDUfHhUpQsRj8xPZSem1AlH7JsVm4gxVtyxDSL5A1c8I83uS8C
         7zmwnCVe65/nmFGERV7TgNA+ML6p23L2ipURLzWFX2+CzTfUPOzWRwdVjqbyNSdVVNdQ
         yRd/PUCTypOFjqVhukN2EzHeHnKusOBjBxfsrSjh0hP1PGLLx51nmGAS9XI5GRHbPmWy
         AMGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812858; x=1799417658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q39aoKXm/BWu2RRoYshg/61/lyAFERwzbZdw7orOWXI=;
        b=IgvuSLf6iil3Trx7irmNrEvrWDCnkfDsERi7l7oJDg1OqGIgSaqEIMpSLLtpAoMund
         Y+zUsN8siyQ/3h455W3rB8FPCKaZrB3T09IBIe+irMtyxCfT0n1WSENGPJDSFDa9/Jbu
         j/cSc1hMuO90F1bfMbrJwOsar7/bti2nT/pXrOoKiYtDAwzcbnxTZLaXmAJGtba7ZWzt
         +JczjKcmdi0uTfni73ax3yEjVDQLjE5Bw7uxEaposJiU5HInPezpXcrr/PA16m27OLzI
         JptLifZPAHZIkoSax4V3oHxrTiwLjixyJkyYU00EM9PT1FnUBfbTNX/V30ACnSOpBRtE
         UavQ==
X-Forwarded-Encrypted: i=1; AL+hErHMd0TXTFT+vmlj5iEgek36nEpeId69906XH5dhddKRBLHDMJz/+NQPWZObKQBQeKY3R59aCFA3vcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHagYPSN8egbKFVac3oUrWoLm4vT/wwdyLSLjHl4YVfLBiKpAsj
	NBCeV2cqJCwdG4l4pH17Ii4zI3S4BpI5J2JPS3IMIMUE1gunbg8lHomYTB8rbejdthx3kyn1
X-Gm-Gg: AZFdTZfsmNdaHgSLFC/K7TKpoa9vIpEWwjEHZFtwYQpjpaF9vYOnbPmkYgfGHFAZlon
	IhI4DYFe0fsc2pVHvjxi9Valnu6WCIlVLWpse/iV0AM7a03cKhxxirko/a9mv44WKbmsSHAe1P7
	iXxROYIwAqgUvINA01ek6EOJ3eVUo6fp8CJBGpQI6Swu/rFlbdN7sf7x70yIquyDpo8cxh0+hJY
	4njiJZ/4jNQtxJRt7/SS2HMcNOil+mnh6LnH+SpjFQNrbrHDO4PlL1DiVgyqa4BnAC0Ra99nsq7
	KQvtaFAJyNinBo4Ldg6ufb7XcWnWEL3s1vlVHosDpr0KKjaMo6AwqlcmSzdywLIhZO9T7UoC+iW
	LQaXbeA0+TQdL9tV7UQP7UmyUIZLjitieli3EJvNfUS1yFhhFJN2UNGLcYCiQHUGT6bdUcBudel
	1M1IsXWXoPRN/Y26nqir+fYhVYs+4NKc36X3d6Gh6gjE6M9mLmlDavtmMt41AhaDSR1CBvF02tk
	e+0juKlPSqevnKpJaUHd/B/5MMVQm+azbPJ9oPERnqZTzZfboKyNHxu/hujidytIEUgmKwV57HE
	fSsfMQRS2aakIF7tepZ32hIYhTlF2fnHvS3YZ0fCxi4wc/6B0UiP6eIfwDL3zaXoVqXYXlCER2u
	9M6dGsa0I0eXk8hPi4Gk9q+Y8W7JEE8JXophhJ31ILlrCY56FH+iCfNneCSOoYDFTNqYGBOEUIc
	SETMA+VOgMpVnuJNNcDw==
X-Received: by 2002:a05:6a00:600b:b0:8f2:4261:3761 with SMTP id d2e1a72fcca58-8f274d80117mr23943390b3a.11.1798812858544;
        Fri, 01 Jan 2027 06:14:18 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm28131955b3a.5.2027.01.01.06.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:14:18 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	carlos.song@nxp.com,
	rjones@gateworks.com
Subject: [PATCH 2/4] iio: imu: fxos8700: Validate the sampling rate before standby
Date: Fri,  1 Jan 2027 23:13:54 +0900
Message-ID: <20270101141356.66-3-carsonwhite060@gmail.com>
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

The driver clears ACTIVE before looking up the requested sampling
rate. If the lookup fails, it returns -EINVAL without switching
the device back on. A failed write of the new rate can also leave
the device in standby.

Validate the rate before touching CTRL_REG1. Keep the original
register value so that a failed update can attempt to restore it
when the device was active. Return the original write error.

Fixes: 84e5ddd5c46e ("iio: imu: Add support for the FXOS8700 IMU")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
With CTRL_REG1 set to 0x19, a request for 75 now returns -EINVAL
without a register write. A simulated failure writing a supported
rate returns -EIO and the recovery write restores 0x19.

Coevon helped trace the driver callbacks. Codex assisted with the
analysis, changes, local tests and write-up. No hardware test.

 drivers/iio/imu/fxos8700_core.c | 34 +++++++++++++++++----------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
index cd9e0f221..a3d505e94 100644
--- a/drivers/iio/imu/fxos8700_core.c
+++ b/drivers/iio/imu/fxos8700_core.c
@@ -479,37 +479,39 @@ static int fxos8700_get_data(struct fxos8700_data *data, int chan_type,
 static int fxos8700_set_odr(struct fxos8700_data *data, enum fxos8700_sensor t,
 			    int odr, int uodr)
 {
-	int i, ret, val;
-	bool active_mode;
+	unsigned int ctrl, val;
+	int i, ret;
 	static const int odr_num = ARRAY_SIZE(fxos8700_odr);
 
-	ret = regmap_read(data->regmap, FXOS8700_CTRL_REG1, &val);
+	for (i = 0; i < odr_num; i++)
+		if (fxos8700_odr[i].odr == odr && fxos8700_odr[i].uodr == uodr)
+			break;
+
+	if (i == odr_num)
+		return -EINVAL;
+
+	ret = regmap_read(data->regmap, FXOS8700_CTRL_REG1, &ctrl);
 	if (ret)
 		return ret;
 
-	active_mode = val & FXOS8700_ACTIVE;
-
-	if (active_mode) {
+	if (ctrl & FXOS8700_ACTIVE) {
 		/*
 		 * The device must be in standby mode to change any of the
 		 * other fields within CTRL_REG1
 		 */
 		ret = regmap_write(data->regmap, FXOS8700_CTRL_REG1,
-				   val & ~FXOS8700_ACTIVE);
+				   ctrl & ~FXOS8700_ACTIVE);
 		if (ret)
 			return ret;
 	}
 
-	for (i = 0; i < odr_num; i++)
-		if (fxos8700_odr[i].odr == odr && fxos8700_odr[i].uodr == uodr)
-			break;
-
-	if (i >= odr_num)
-		return -EINVAL;
+	val = (ctrl & ~FXOS8700_CTRL_ODR_MSK) | FXOS8700_ACTIVE |
+	      FIELD_PREP(FXOS8700_CTRL_ODR_MSK, fxos8700_odr[i].bits);
+	ret = regmap_write(data->regmap, FXOS8700_CTRL_REG1, val);
+	if (ret && (ctrl & FXOS8700_ACTIVE))
+		regmap_write(data->regmap, FXOS8700_CTRL_REG1, ctrl);
 
-	val &= ~FXOS8700_CTRL_ODR_MSK;
-	val |= FIELD_PREP(FXOS8700_CTRL_ODR_MSK, fxos8700_odr[i].bits) | FXOS8700_ACTIVE;
-	return regmap_write(data->regmap, FXOS8700_CTRL_REG1, val);
+	return ret;
 }
 
 static int fxos8700_get_odr(struct fxos8700_data *data, enum fxos8700_sensor t,
