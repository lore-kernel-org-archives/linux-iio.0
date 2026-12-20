Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724873;
	b=ibp2H/66O9hXKxyFuLNMOMtd2UWGw1EMv5FpDuDoIMhy4B5lTZPLkYNIRHCYpiYCMu1v
	 EMkoL2dHMbPSuUQzBnY/rOURBan+88j6VqVjoZXvnn1zNcBx+6cLkqUxhBQ7bJH9Dmg5/
	 G+rGh2j7L6W95IVJN8ZW92mgcTF2XYIVmaAT3wCt+36cGWJKncFUG20H5qhAzMkd2EWjq
	 HOE4UDoVJw/xHhbkVXchNP0cuYB99DMw+vgjJrd+aHdqVwWHSeoKizJl5ergmU3MQoWXl
	 GH9OnO4sA+I+JvMX3OSiKQom9JY86OMkZKVjGR1VzOwdmZQDRf3EUL72/cGLe77NNWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
	b=48o6RFmT2zYYq454j25wkW+07+4mhyqDRv428t+54NgLCXg+FQ9NIRYWFn7ymtOWIES/
	 eJ7H1WZ9tc98XJ132VzDj/im/20UIwbdryMW8ker9pibouOHEFYgj8iAbV/WcTDL3XJKG
	 CeRAbJxAusxxxKGZwV7YNy+AYfiFhn+VqjwjyptpYmwBH5B2LlU3XILw4cyDrziAv2nOb
	 cg5C7V66E7E5m6x/JFjDFs+e+9VVMxf5gjRltVmTMhUh/iGww/z7WQ90J5pOKMFq4T1g/
	 8oQwEReiNAqT5FDfch76i7OltINGC026qRCCMFxsiHY0rVHBSxCHJjWg5b2JMvBwmYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QEeMGmGR;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C386606A32F
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C386606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QEeMGmGR
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c56e8381bbso1666207e87.1
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724871; x=1798329671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=QEeMGmGRgNzygx0BNSbmhr7W1R4h5N64dRb6tUFDCBerW5KnOwFCixSvY2hj7XO9uu
         aPlUvc0icLAd1iuGHCW+tcBt8geQNd0HoXquMHzegsNkK8HjoXECFTryghvaCOsdajXm
         yqHKIidasj80pWUsySjoFJfqPWSp/UmScSp3rAHGmMYKRg51vG8NfSmwLT9NEkphhREe
         vryN+D7YIMsIdJhiQzJO+oteDwx1zLC8ecVimBFMXbufRZ6YdJsGfjIHLPTaEtCIHdwi
         VF8Zbm7QO5h8k2G8dWTXnoIwpzkpBP6kBbC9Sd4rwbis9APAfVE/H2MVokXeTHeKXZti
         UYBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724871; x=1798329671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=Kadrm0Q8d01yoRIG7Co2dGT6+KPRI2kmBPO7wGgq1SNgIWF1vLUkDM5K+aFngHn/QM
         wJJx9siwCteMB8i0zfUAJtPTzCq38Dv87wA0wyCDhyqjQvvoBZNEv7ak/QX+GcFZUGIe
         d3whL4DfxVEBws1UKSE7gFlHTLBV7dZGmBGALMMu8ToPP6t4O45Kuz2YQ6s0rVNfJwdU
         0E/qR5qr9ZHlpE1NylNOsrGDfN+uSlQgewQDVdRA5AABBScZUGA+6mCpvVzdinaEMvrd
         bqbEaVq83FxhPng9xQQGTEanhJCd5sB5/9n46FMakRvmWeAt69Y6Nb3hESqJB/4cLyxf
         NzhA==
X-Forwarded-Encrypted: i=1; AL+hErHX1IxRSM43qCZx/pt7NV5D2BXqRyAHvsiJwDLBwnmZDc8Jo5HZRU/hG50RgDCCGR+T6ACcOljzsdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRN3ckjbbDAWp1HO+TQsDek0Bs4VGr4DuR2gKRSBWtY1DFFhCF
	wF7BEIMTcXbuh75aNMBAAYbG8PBZOVwPq7tswnLBMiX86Eb23r9eSXjn
X-Gm-Gg: AZFdTZfgU4oCk2nUVP1WfBzdz+/fDUZXb8wjExrbmZdJKfp8fOTnLFRE/huPjvpDyGH
	ykNGC3KJIzk2atsP12AS6tLJa8ibzh2fuMwXg7kPKynRocxY8iIvjGYFkiQ851XiU2ljH1pXpXy
	s0Ie7EEpRvVueXPt1qW8k6MfCvck0pEAkVzPAsreHSI46CphjYBKBMBaGiwjxS5iYRbQK9s7po3
	Pd2bfEghXw+9JJoAC89xv5F/eMACmPIx4fS6Y0VRNhYZobzxh3sTjhcCOuyS05Zwu8tTuaBIWo+
	06CQhdB9K9jZLBSSlwmWUEXaiAW1efKHI7kSGcOvpNdUYCnDXFdoBZDnL/evJXcAbwClXwSHKPl
	mjlDvEcrhpYL79zYetvRKb85zdvWd1J/rahZbjH6ecCshpEJjJeD8q9WePI7ZSbSJKhraMYJwV6
	sgiHjbkYezg57suPoOlaustBnvUatsnpTtKvQM1qS2tiNHdRfxnrdp0Kd9NwhCZmey8iP5pZQPJ
	yoJxMjs4AU9b55w+sinF82DDrq3KXKmhiSArTLrchaQtcW8QQKiXseynKnr62+FviJXmXSyEINb
	cU7X3ZIZd+8qNvqaUkDi2mJyc8STzxhqDvAToxX5EeNmOMCf6ikLGXHkmaToqsVSLHwlKWBnwew
	PVWIGcDaxUXjzlfFHmp9Ay0UHwpT4lbN9qiKjtAI=
X-Received: by 2002:a05:6512:104f:b0:5c5:6c81:fa92 with SMTP id 2adb3069b0e04-5c57973d8cemr721511e87.5.1797724870985;
        Sat, 19 Dec 2026 16:01:10 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:09 -0800 (PST)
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
Subject: [PATCH v6 5/8] iio: accel: bma220: use iio_access_debugfs_regmap_reg()
Date: Sun, 20 Dec 2026 02:00:52 +0200
Message-ID: <20261220000055.301209-6-zoone.rupert@gmail.com>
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
Tested-by: Petre Rodan <petre.rodan@subdimension.ro>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/bma220_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..4c595177688a 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -369,21 +369,11 @@ static int bma220_read_avail(struct iio_dev *indio_dev,
 	}
 }
 
-static int bma220_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			     unsigned int writeval, unsigned int *readval)
-{
-	struct bma220_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info bma220_info = {
 	.read_raw		= bma220_read_raw,
 	.write_raw		= bma220_write_raw,
 	.read_avail		= bma220_read_avail,
-	.debugfs_reg_access	= &bma220_reg_access,
+	.debugfs_reg_access	= iio_access_debugfs_regmap_reg,
 };
 
 static int bma220_reset(struct bma220_data *data, bool up)
-- 
2.43.0

