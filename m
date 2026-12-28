Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499288;
	b=j89oF1IyuI+XncwRaUo2v/UmLv7cVGq8hKKyYkTGwnOjYQc21NTLSa1mSJlNh3mJQ+3O
	 G3hbBoeXhH+NwPp4BKkYdX+xw/sR+GFcKm0LFWOTJuOpSiSJMkdAOw4vTG1BUtCweuXYG
	 w9nIHSrAalVu6HnnHLQDyYrv48gpWBwMVdQdP3ApGAbPDoCXfMoh08ogVLj2VMYY/wj+g
	 ksh+PXJNWLsj+inx1IGyemcDJA0Jhm8ij96RmxUNmpOQinbm4QYqNm1/dBrk6O7n/aBm8
	 TPUoCWPgi6acgxq2EjNvWPPxKjiFvfj25GOV+bX8j2eBjggy33Lyfp/2i6QYha4OI2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OhAD3yaOjbOAgJMKRR+4jn1RIyn3GWG21iEVjLSwzTE=;
	b=zI8nD++HIabpzA5NkdE4PvEjaPJczEgIgpt3wkBGHubeV/nVoVjnlIwuAEj+jWD2FD+8
	 gccd9MJugqpvYpSp7Zzu1qcOU/45JfQFA7Zr2xCTCagR7VwCI6NdK6uWDIlFypHidoE2+
	 BrL8luRoAX4qa1xMGPqkvYQW6WCxM7R7fIn2nGsrb1g4mrBcBmdHPgrzR62C+xnkTssne
	 zdMfaGJ4edn6xCn5JWDWNeGRJkGkE1AX7pterIHj/oY5ho8tLNoM7L+QCSgCA+u37LNlF
	 iuRgrDNftfW9KwaSWK/7ZbiP0Yv7aRzASxBdzrM7Z1jkStebWGizzNITGIsWEdOLxtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXYl0i+V;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10419606A31F
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 23:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10419606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MXYl0i+V
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so39942585e9.0
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 15:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499286; x=1799104086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OhAD3yaOjbOAgJMKRR+4jn1RIyn3GWG21iEVjLSwzTE=;
        b=MXYl0i+V9USCSS7xmpdCjLei5gRjbgctAV/pmLV3+jNFL9WYeqjTEx5qvCzMkKjuy/
         jwrYw/B5W0sbtU8rFOmSqL6J/No1VA/R53N57QE12hOM1BHurTSiZlz8t4up8FidEUxR
         aLTM7cGfIolF+5liKlKY4wpJRVsvZZAHv2iEgA7bmN0MuA38xFFDJsHmHOjatnxJzNAY
         NkqdCkMfxk5Up9s9KRQAHi4IWId/7ZMN85BBfEvt6/xvr/0Pa9IB1fM7jHDM+CERJq6N
         Ct306iBZBVY15sE1U/FluXgO233gDhKUA4H+OcKyZYwX5ek0Rhu5+CUmzvnkmMuyOhGx
         UVxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499286; x=1799104086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhAD3yaOjbOAgJMKRR+4jn1RIyn3GWG21iEVjLSwzTE=;
        b=Nl8TsqliybqCoDWecOz1xsqCqgU5KgE/TamSRLsCcdctc/KHJ5G17grG57pwOkSAz7
         xtzkjdTawnnSH82I6MvC35DXyIu6Xmnt20NzobzxHXA3tQVBkKiRwf7A9b+1zZtgR1no
         EdrjTs3g0T1R5a0ZstAP8dPxqLPjXKdoGu3Yk0DeWePGp8fnxdLSL/uBLIqphKrungLZ
         LYttE8Ezvy//+k8WNmcKOI/+3Z3Z2P+HRrvvpIFti6nIjY10uu9znGWNOs5S0aWIdofz
         DI8KrhDZTOvEHSKEOFpwkYENO8WHOK2eOhUynF/v2SHD+8gSRLyH2VmmdLd/hP42JstF
         wVjQ==
X-Gm-Message-State: AB4q+uEk1+7iru1Um8B56i4Hg/Z7earlzP6kce4hSGuyHpdKum86DX5a
	6SQFwlFcWH/OP3Q9ZdCWdhzq2cwTkMC0hpppePuZak0uGsxwU+SlHv4RHR/K0TdB3lD0Bw==
X-Gm-Gg: AZFdTZfU3TzzGodwDF/hj8+TPpAgkxxK0yZ2Zpw19kwtXI6o+LRIP3CN9QZM8ZwFgUp
	cDOUbSnjS4lAEjASpIEceieluwvQyx0pPzoxQ2VYJID2WmKDxDFq6u+yU4R3GzaIFTNdtevUOnV
	dJR8XpkNgZdmH6I1M7sDzLO2omc8iCj0ihGA5uKhV+toePg2PbepJWUgu3L5bb5cfoozx+zYCZF
	lEYRMT367RGRNVi+5hC8OX6X37lbRKD27HA5FsggHMEZhxBLXeXDpobwVvXdEO2TzczXJvJLEFB
	VU6ljocv/goNkxyWih+yKXFCLWQyoP7us2JoU8gRoNoTjVVbYORd+hbDgVospAxTbcIN+qQNrs0
	c019Ir8YPmqQitOlD8awy4Wnt1871hGxQ+wrP+wyH+tis6GiFEEGm9/QcHpLYqaLlUc1LAKc7ZI
	LdyKGp3epcEc3YFFWP5ERswneio8fh79VD8Ytmm74X1858hLPfVMOB1PZDApJ5p3nq/YZoPyn3d
	dbgwt6v+qTOgFgioUmu1qz9YeHkgF7dpVgSt3Q+iR6pn/BA+Xl9q8Xsd3Xuvh666dznL13Nxoye
	SEpU11jEaARf3SmA69Qd8otZkuKSl2pjsSrkWyC3tjPhhF5h8aqp14Lb6V+bFjFpk85DcTZxd8I
	Q9ljiCcSaqDG4vEeD2i39EYtg7q8VS4KgdaIbD91iYt0kLfF/QuSWjYKuPWL1fPzEndtQr1482l
	RA8QwIBnnZklHC/JtM1Zv0YvhUad8BUNVtupllYwQV8hAq3g4nQ1MkHLzGBwQzrw==
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdcf8cbf4bmr362346085e9.18.1798499286198;
        Mon, 28 Dec 2026 15:08:06 -0800 (PST)
Received: from istiaq-Laptop-13-AMD-Ryzen-7040Series.. (p200300f0172027002b10407774b64840.dip0.t-ipconnect.de. [2003:f0:1720:2700:2b10:4077:74b6:4840])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm752587495e9.6.2026.12.28.15.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:08:05 -0800 (PST)
From: "Md. Istiaq" <istiaqmahbub84@gmail.com>
To: jic23@kernel.org,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: linux-iio@vger.kernel.org,
	linux@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	l.rubusch@gmail.com
Subject: [PATCH] iio: accel: adxl345: Restore measurement after event write errors
Date: Tue, 29 Dec 2026 00:07:45 +0100
Message-ID: <20261228230745.50257-1-istiaqmahbub84@gmail.com>
X-Mailer: git-send-email 2.43.0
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

adxl345_write_event_value() puts the device in standby before updating
event settings. If a register write fails, the callback returns without
re-enabling measurement. For example, an I2C error while writing
TIME_INACT leaves the accelerometer in standby.

Reject scale writes before entering standby. Once standby succeeds,
always attempt to re-enable measurement. Preserve the configuration
error if both operations fail and report the restore error if the
configuration succeeded.

Fixes: 7478933f0361 ("iio: accel: adxl345: add single tap feature")
Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
---
Tested on arm64 in QEMU using a mock I2C adapter for ADXL345 and
ADXL375 with injected configuration and measurement-control errors.
No physical hardware was tested.

 drivers/iio/accel/adxl345_core.c | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88..7fbb817a1 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -1408,64 +1408,54 @@ static int adxl345_write_event_value(struct iio_dev *indio_dev,
 				     int val, int val2)
 {
 	struct adxl345_state *st = iio_priv(indio_dev);
-	int ret;
+	int ret, ret2;
+
+	if (info == IIO_EV_INFO_SCALE)
+		return -EINVAL;
 
 	ret = adxl345_set_measure_en(st, false);
 	if (ret)
 		return ret;
 
-	if (info == IIO_EV_INFO_SCALE)
-		return -EINVAL;
-
 	switch (type) {
 	case IIO_EV_TYPE_MAG:
 		ret = adxl345_write_mag_value(st, dir, info,
 					      ADXL345_ACTIVITY,
 					      ADXL345_INACTIVITY,
 					      val, val2);
-		if (ret)
-			return ret;
 		break;
 	case IIO_EV_TYPE_MAG_ADAPTIVE:
 		ret = adxl345_write_mag_value(st, dir, info,
 					      ADXL345_ACTIVITY_AC,
 					      ADXL345_INACTIVITY_AC,
 					      val, val2);
-		if (ret)
-			return ret;
 		break;
 	case IIO_EV_TYPE_GESTURE:
 		switch (info) {
 		case IIO_EV_INFO_VALUE:
 			ret = regmap_write(st->regmap, ADXL345_REG_THRESH_TAP,
 					   min(val, 0xFF));
-			if (ret)
-				return ret;
 			break;
 		case IIO_EV_INFO_TIMEOUT:
 			ret = adxl345_set_tap_duration(st, val, val2);
-			if (ret)
-				return ret;
 			break;
 		case IIO_EV_INFO_RESET_TIMEOUT:
 			ret = adxl345_set_tap_window(st, val, val2);
-			if (ret)
-				return ret;
 			break;
 		case IIO_EV_INFO_TAP2_MIN_DELAY:
 			ret = adxl345_set_tap_latent(st, val, val2);
-			if (ret)
-				return ret;
 			break;
 		default:
-			return -EINVAL;
+			ret = -EINVAL;
 		}
 		break;
 	default:
-		return -EINVAL;
+		ret = -EINVAL;
 	}
 
-	return adxl345_set_measure_en(st, true);
+	ret2 = adxl345_set_measure_en(st, true);
+
+	return ret ?: ret2;
 }
 
 static int adxl345_reg_access(struct iio_dev *indio_dev, unsigned int reg,

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

