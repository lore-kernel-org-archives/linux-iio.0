Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790553;
	b=NPKMGl9fmSWNpfiWLgeznfjrGhA2eHDidEm3lwiq1URaiSaq6tLXa16LkdmJxZsjFWFQ
	 IsBtsdWxzZwB+RfxW84S0nvtxxdInjdGRox8JrEFaLZIHpGVlDPxgPHclcyc5gmjnscdz
	 hZyPUNZ5O72+/Dy4ZjI/gvA9PihxmVUGFjvmmBmfKlCnzw03yjEid3DW4U45x2P6GRkem
	 1LVdGL9zR6F22CbhLn4LEsCm/dlynXKduwTC3Wne3sjgbdvvyvOkl7UlQhVHNXwShoHnj
	 nMh4qh36QpgaAD1dycLoplx+49NoMVXOd6iqSNkkCUcoSZbj1Yyy+EZpKnqvELyy1Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kI+Zi6u1i2S30qz3hIbro64fj5EfM1TKiYEjgzfmWsI=;
	b=EKNysxX/8lxsCDST04dNUDOy7PnGMysha+vh9wQBDGTiltYc9RfQfvy0k4u1uwpks0ei
	 EiXDYnYgozNZr7y4Niq92WtwVspaLHUN0WHNAcY5IxTeubESjewsdxklbW6VvjqbER6Q3
	 +8Al9bLS5HtIeH14Lmsj2ufz/iDxXsnTYWfx04NHm0sFFg/7fS8W3qMGSOEb7HAaEzgHL
	 Ma/G3r3MajO23KNT81LJR4K1XPzsSvrDMhiT7eCuKeqshnKXxdkmYTSjAVqsBda6dJV1A
	 lbXkrS+E+RgLrUd8isrUWZUAZN0D5sIju5wGEMw/XFptUFeeY5cZA10PYuDytQTB8MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COZxgJY3;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC30606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 08:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COZxgJY3
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3c4a50a7f89so60828821fa.2
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 00:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790551; x=1799395351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kI+Zi6u1i2S30qz3hIbro64fj5EfM1TKiYEjgzfmWsI=;
        b=COZxgJY3zsre997ebMCuxwqc/wvo1PlP3Pyxp64LGQPRCM9GRyYDH5gN+x2oODRqer
         ixU2jTX/wAqsNzkyx1PaP2GnPUWU8HBiHHNremLD/+Ntn6SY49hSWvkFcFO+AwgAtB2C
         GCkYhHbvKMHlB7wVHkwXbAgB0e4weGbX1lHi9hiMWHS8wMtedexoNwFYcMaECh3LjUjR
         QyJpn/zGjrP2QA14x4+qqdRTGK17pbcsvKu5rH+cgvn+TDbk17RxedFMbwM/StuoqU1N
         zkyAulhzTmVUMjaRuKfOugXlHpUv7Izy94GGAPlc/8aTsU+ifvxZ++ZGwnd0CIujAuEY
         tqCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790551; x=1799395351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kI+Zi6u1i2S30qz3hIbro64fj5EfM1TKiYEjgzfmWsI=;
        b=qHmB7VUQbMqgcSIWDl1zUa++Hxw2pneXEYpz4JemCZllXu73gvYJKbSO22prezAlN7
         dqtnDNDat/ezxX+FPJ0HQY7hQQD1r1riBQCkFEwVGTDGoTbPZppIvAaiyvHEqD5hgFAe
         cu1713UNoESD+eCo6nBYZUIclRPUqJI0YMRI6rBK8juP9V/Yyz4Yx4g0UYKD1S6IoJMn
         CCv7NTyhhPcdS0YLNR6szNSR8zT4zAnPJI83FEE3S+GG81DFUi9UYo58Aisv5EW2Z/bU
         JtugizKZ4q+l22YWo6LAFbgnIVD7h5/QKEAalua06ELZYSrxAl47UIE9Wec8KFtm6GPM
         74dA==
X-Forwarded-Encrypted: i=1; AL+hErEZgq35bHbT6+dTQBto6Qe0m93aYZgWKGCUVYNO3QZdCuAWq2HPZUHiBlLqxSbgC4gMnEjZS8ulXRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2DAeZbf5LCISyh/CD8NxI6d8EMT9vn4xFrSBtzsxhCKGzQPDa
	SaB1Ipn2wB4l9RZGSJ/0ZK3VePYThZTTrK0vQ9adoyMYb0zr/CKsg/So
X-Gm-Gg: AZFdTZcPDR5WvrAVYDbvwzzdOCHGpZuBQGO6HE2vNNygSh08GSowoVsokCuPaZle3Qa
	Xfg7mgZI6miVp25cNFg7Q/70lUZsrFRbdU7SgC+WIUQxqbIvceM87gOvKWqOmsWngWmn9tGcCQX
	RQQyZyfo8gCWot4VdzqAw9TDfqYNTw0X84cEdtMHMb3Mnw3MYTRnNwhm/4JtJkFR6WkMFblXpWq
	NX/Rj9x0bUYOMQkwlEY1i02Di6vJ0bXArDP1w+oiVbLxuRFT2sZi+RPkK1Ia1Csl0A0a6vT3XBS
	WQUeqK4mPb0wfOZM/zkwXNJhuRZRC+EitZYJqV1mfyewHIMUc1Qj/JNVee1R40ELPGRgD/b60Bt
	J2T/w+cOrvCUbXGHLpevtXWSLTmjN9rWzBKIYc1Gi2sz6yQy29EhtlmvFd7Vz9ThTigZyNqEkij
	HUowscLF7eSpO8/o1bZysApW5ymoNxnPDeCVAEvr591tMR5MgutomVAPBm4BPsD8oeEKikSD4Uf
	fDQG9gpCwvXc4uy5Oq2pwImThPC9mPae2zUET3kO7Jis/ragJiTS0FiJkMd1xZC0m9wJIY0BgRM
	lQOS44rX87fgzZ3T2BOgoXTaRi5lq6Ewol9UFe2bwyXevG+dr8Q=
X-Received: by 2002:a2e:bea1:0:b0:3c6:414c:a536 with SMTP id 38308e7fff4ca-3c6414cb2d2mr52744701fa.1.1798790551325;
        Fri, 01 Jan 2027 00:02:31 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:02:30 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: magnetometer: ak8975: handle runtime resume failures
Date: Fri,  1 Jan 2027 11:45:58 +0400
Message-Id: <20270101074558.534-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

AK8975 runtime resume enables Vdd and Vid before writing the
power-down mode. If that I2C write fails, the callback leaves both
regulator references held while PM keeps the device suspended. A later
resume can acquire them again.

Attempt to disable the regulators when the mode write fails. Direct
reads also ignore a failed runtime resume; use
pm_runtime_resume_and_get() to return that error before measurement.

AI helped review and draft the changes. QEMU injected resume and
mode-write failures without a magnetometer.

Fixes: cde4cb5dd422 ("iio: magn: ak8975: deploy runtime and system PM")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/iio/magnetometer/ak8975.c b/drivers/iio/magnetometer/ak8975.c
index 5e32a61aedb4..c18844d919fd 100644
--- a/drivers/iio/magnetometer/ak8975.c
+++ b/drivers/iio/magnetometer/ak8975.c
@@ -742,7 +742,9 @@ static int ak8975_read_axis(struct iio_dev *indio_dev, int index, int *val)
 	__le16 rval;
 	int ret;
 
-	pm_runtime_get_sync(dev);
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return ret;
 
 	mutex_lock(&data->lock);
 
@@ -1094,7 +1096,10 @@ static int ak8975_runtime_resume(struct device *dev)
 	int ret;
 
 	/* Take up the regulators */
-	ak8975_power_on(data);
+	ret = ak8975_power_on(data);
+	if (ret)
+		return ret;
+
 	/*
 	 * We come up in powered down mode, the reading routines will
 	 * put us in the mode to read values later.
@@ -1102,6 +1107,7 @@ static int ak8975_runtime_resume(struct device *dev)
 	ret = ak8975_set_mode(data, POWER_DOWN);
 	if (ret < 0) {
 		dev_err(dev, "Error in setting power-down mode\n");
+		ak8975_power_off(data);
 		return ret;
 	}
 

