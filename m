Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551419;
	b=2ZCeovCdtZUs7m2OJG1xMMyn3NNMl6bWpL+hAhm+GL3R+G8qQ1T7a/jiSRJqD2sS/ulS
	 OUXNW8452qnWSVMRJiQIqlxX65Tp/4HWF/Ammd7U4fOzinzb374vEE3L/DPn/6vUwTlqj
	 M7C+f0fsFWUsodOKhCw/kfFCfDhbTc1qbTc6q/ZpfiG/lGs662UhbFsCAEtwBbW740UtG
	 Othe6Nb2Hee4jZAJ2E/Gl6jKaFpz89ZlZLCmf8tz9klpOpRxwExiQhAOtlmvKPb/hF8Lv
	 Da7L+VWty4ZkxVDveLewGGMudhn71Ybjil3GQ9JFHmj8evQlrMzyd8e4TD8Axtse8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
	b=E2aDBHW4flTZOktMTRKRJueRL0OIW5mGaP/esLKJuH7dUjbw34Nt3dpMNI1n/7nqe35q
	 6Je4xIzV/TN0OwBljlZ8ifWnDpvvO2Ez3T6sKyq/2TDXFbTXiI1nxNIv+n1Flm/2xYWNb
	 yY5pm4CxOqYog64be7CYaKe+ZBw/JXHY+XvAQo61izZZXq1xUvdT7ir836aCzARKlCopr
	 Mq0ZspkTCdv5d1U4hZpdtxSNtWfh6kpcBSDyBstijy4amzV0D7phbIlw38NM4A7+NKUEX
	 Jy83fARs0wpP5Lvwq2aCwlo+E8uuIENQHQFs8oyonB3I3Sw+czQlwqoaLGQEEZBGzIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKl5iIvQ;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03542606A322
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 10:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03542606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKl5iIvQ
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c39d7480d3so36211e87.2
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 02:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551417; x=1797156217; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=CKl5iIvQvXf90bjfQ52YhJy0QGiRUf/Lasy/95OLB6ddQDt+R22o/+78770omxg9L6
         nRLrnrv17L+EF1A3Eg12QeaiUHQjeExnZNOt9/3WU0AeTP83JMJM+Z10nK4F99rE1U5C
         QGtYrFJd4umqNI7beR3T2CD6nlva6nmUd9zhysPmq+sJFe0yIMUZo9MvNxhwHsyv8LBD
         lSSx519FT066fdWX0IMHTIdFULfp7dCJ30B//YlwbSzI/CMYbZC1K/6jPbfjpxqrN61d
         qJQoj2eJJQqhuLlqBwrpbE+anuGQWIuUicil+MeV+ZllSfeur5TuCZ2bGIdjuycdzXTh
         zc0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551417; x=1797156217;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VUn670f7vEIKG2p8uuS9rHj5ise30PKMjarCjYc8P6g=;
        b=CFE5FId+4a8b6WoI1Lb0PT8Tml1sJQ0OVuuNRVnpfewD/vZnOPltYa/Z4SWic2C/6B
         OzyA3jwQOx05qDJyNtanDMLANTuS3RtLzrrMD1VCEN4pbUEfsyqeImEtCXNI3aiqj5U0
         AvYJwyPOv6eQxDrU4NF8/7TeD5MhiVSKp3hwZDMSuAfE5E3ylbjFOLP3DcxELUEeP4Qb
         1dHolqOTjOWJqm86haYV/KZbJJfut67zi/PJ29VDWGUWX6Hy8cVWSXriPr8mFh1sc7Gm
         gapc3eKa2q/WaDoUS8bSwBU6Rh9HvZvsjP8pY06t901tPYeBh31MDiuoy0BumPVQYZnW
         sK8Q==
X-Forwarded-Encrypted: i=1; AL+hErFoLODs7KLwcTok+wFAHQsAMSRg+Ktiq6nMRWPseDJ+BcNHDovdkJpbsyLLKmfZg07DrykUsf/AVV8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaAmCOOD7Cfh8blkx6TzKsJvmRQnH5mCnpq3XDeqg0m0P45GGq
	vGPuyyFxQcfYAfViSuGi44ekJ8wA0Q49XJ736ZgqMfezZKPfI1iByNrT
X-Gm-Gg: AZFdTZcg2Rafb3phSUDrLriTaB4pTPmDYC7G8JE0Ox92i3iTcl4hGivb1v+SaQrb2Qu
	q+94EhgTetl5qUSi6s2YtflhbMDCqWip8vVFq6W8KTKEwXJhMabv0e5VVi3rZT0fZoddPiyHiMD
	72wui2r3g6zfoX93zuzB1qXaT7ph8fFUI4FiWn0TnnRGcZV4zUuyQiOJtfqr8AqFvhonxNW0biq
	B+rpouNx2zEgusq61OeAlT2IJh6WPq9eNLkP1Hfox+4IEYWUJAHxIjZEGhinPhKoyB8FajKVCmT
	8OXY89v4KjBx7AvZr/Qcj3wkbpgB4/A9sFPZLYPkbtJAag9on48noeqTjimRIcHBGhSCDCp4TNi
	TMf1CPMf1QGEU4HdhJG0c53R284KRlZZBFo/SudUsE7S9XJRc1ZrJq37hQaq8uEG2Wz7C0FRjCz
	l5dJ5vv7Jg+fn/3lYXPhWBYDILsU9CJMLY91LQEU2IEK4G7tJ4qDMeqKdVtKtZr0EnS00BwUdKF
	rJPQqbTMxaelfNkKFB3QF/Ec2n+Z1vn3wTSvssdw4pW2uZehzCisWzNm4hQMsQbvXI1j+TwJCKh
	+9i90Wc5pL6FqQ1iABeIp3VcRrprbeXmOc9BYnLK6kHvHLquIPVa7cQqL1VJM3SWybmeesCTdZv
	ffRnccPsQzGwWfXnS74k=
X-Received: by 2002:ac2:4e12:0:b0:5c3:9e64:6e51 with SMTP id 2adb3069b0e04-5c39e64708dmr1766e87.2.1796551417110;
        Sun, 06 Dec 2026 02:03:37 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:36 -0800 (PST)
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
Subject: [PATCH v4 3/7] iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
Date: Sun,  6 Dec 2026 12:03:22 +0200
Message-ID: <20261206100326.45569-4-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206100326.45569-1-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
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
 drivers/iio/accel/adxl313_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/adxl313_core.c b/drivers/iio/accel/adxl313_core.c
index 6dc918c4ae17..4f4336a9dc11 100644
--- a/drivers/iio/accel/adxl313_core.c
+++ b/drivers/iio/accel/adxl313_core.c
@@ -1131,16 +1131,6 @@ static irqreturn_t adxl313_irq_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
-static int adxl313_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			      unsigned int writeval, unsigned int *readval)
-{
-	struct adxl313_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info adxl313_info = {
 	.read_raw	= adxl313_read_raw,
 	.write_raw	= adxl313_write_raw,
@@ -1150,7 +1140,7 @@ static const struct iio_info adxl313_info = {
 	.write_event_value = adxl313_write_event_value,
 	.read_avail	= adxl313_read_freq_avail,
 	.hwfifo_set_watermark = adxl313_set_watermark,
-	.debugfs_reg_access = &adxl313_reg_access,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static int adxl313_setup(struct device *dev, struct adxl313_data *data,
-- 
2.43.0

