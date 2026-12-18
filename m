Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584297;
	b=ezXzUY+9MMQKrLDpr5QLz2y5crmbdiLkh0/fa/82pyby+/kFD5SCzqMJTh+FxWDjeFlD
	 PggUXG1Tr3UpEiCKQcsLuztljqlMu3q6m5bI7tSvSk4NvWJgDLqERlxyHPYHTpwtvi91W
	 ER0Fy0AGDqZn3yCL2w027KRCPl8hplKZ3IgFtTA1p7KhrvBr63w0dDuoOESHtxxTknDyf
	 MXNBqelQos/jFQo3HGKMXdIaERnZExsGgmR0xCvED0dd483m3Bi3EhasCdAPZurSY2FxJ
	 t4WZzLd52fLayAj+dKf4VZm8rCTfT/AG0Y1F+mHFmw/rQjvX+hg0KD+Yrj8k2HePuug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tSbF/Ktx8hWes4vWw/Yxvny3KIE5XmitpM5rFlJz6bI=;
	b=xu7NVF+Q1jYtjnCJ5kXI4hh48/Ow7rUAFEp2Ya4AY+NwciGmjJQ2WIYl+ps8Q3ZfX5fO
	 Ai+sMbbfdK1oG6+rdiJUoe0cS9h6jzV5KFHywiwynH9HUFtbvCqljWAGWqcemijQirddu
	 TjIqjygUngL/mPYXjZ1reTbsu40FNrT66Mr7nUccYGA+j+KTo7T3OlYoEjfnJIk3IhEyi
	 xQXbXdTQBKnIFPuNwS66yVaLRYyzQcHcZAok9ygealsV50YMMcLVQJYqBf+JxQlmKP0TC
	 nyPwp5CQRSN+1QDmnwnK5chnQTqJAjL4IOn12OmzW9fhDz+UwZCuoMcWrErInTwV68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNVmfPvD;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB23606A32F
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 08:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB23606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNVmfPvD
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d1aec63541so698859b3a.3
        for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 00:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584296; x=1798189096; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSbF/Ktx8hWes4vWw/Yxvny3KIE5XmitpM5rFlJz6bI=;
        b=TNVmfPvDMrXwTJkEHrDXzk5vtLVK0isbj7lr+B6TJQsZ2i7Eegr/jsB9/j5MVsogq3
         z/49byjD6gtsKJi4wFI8X68Y7ob0igVD/sjNZP+m4ennkjS0dOXJS8rUuLCjFjzrsht0
         SHUtoAd13iDQp1/KqOJ4PX3xqUT40aRjKjgPCEIx3azHFAePU1pDyguwjo0cyNtAevj9
         SHCyQgnaJVOjr947pYN2YFesj4x1yLBE/UAl7W8Gu+0R9708mu47UwjgXRHfxXWnHd6R
         eXEJ965NNsgLCBVBPKdJJQVEmYAyTg6JvzOdTwaZVC7F3ck7hBcAeel0g4MGYNdO4c5q
         mfNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584296; x=1798189096;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tSbF/Ktx8hWes4vWw/Yxvny3KIE5XmitpM5rFlJz6bI=;
        b=VUr4nFB+0XYpLw0bS2z8gihgYlQue8HlApocxyBv9vzDtLq1qzmPWqz0mu9b7zesFp
         xDRzyGTnpwY+WH0jzV+hPiKEPyML60EeZwkfzdxRMqraeKvrywRdFKsJNIxDOl7AORJo
         ZuT/X8BF11PXmCSxKrBt9FM4J/GhYxN6owgCQK4/JcrEUOhtRiUb30DzeZ4mzlOViDOg
         rNH5jLH3ORdiv31L7jfI8uWQrnXDGqQpTHBs3R4NvV6TS8uLsckIeyafNaDfuWYdulhw
         iuctyuGqE0k+xLtlsj29lq+tpjm/vPlcsZV6CFe6qteOH6HDKbnv+jDqrjciKyw8/eYS
         o0wQ==
X-Forwarded-Encrypted: i=1; AL+hErFUO29SxNPSXFptu42X75FQ9KDPuD4ZLhKpgV9LBUU4Tg3JO4qe6bpyCXG4pbJwRxGpHDiL0YRzPEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf26DPiG9fT/kEkrVfjDlQ9ggepHRTrbANBT9IuU91yquw+azD
	jG4REV4ZMsIwBw8Yr6Kl24ZkVxPAXEh5oVh9YZIW7AELZ6CtwfDZJn18
X-Gm-Gg: AZFdTZc9C1ZrzZASbVMvIHVCpM3RTKEeNgBqp/UV6RcU71s4esO2iCQVVpFAxrSxWEf
	XhyeSYd2gAin32Zg9+4nA49zBjBt8A5MMvaIFmP8mMYXcStjcWOjPBKop6eX4WexYKlsdsRiR4F
	yBn1zKwbKMJlsKWJcFQmWMa/cvS4URzv4wTi0hBXxC1MzEWJuJAIil998lozPRPXlBP1XiaA2XS
	HkTkdl8xAM3Vb9Wni9Ija1Aol5v0fBJExXGSm/p/W3+T+VYmLwTnx26edm2z4vxkSGSzhf3UkaQ
	WdrJojg7aeJFYdRUn0msOtPss652d/visQJLYVX/4epgtQD6KGyKmBSJsbwb7B07uIz110nM5qP
	owUq/99N9C3TfdaiZaCP2oFRkZutVbdsd4gaHSyMU4rqwIszVn+rPpwWHWWw6wcHggUExteqJME
	68uOTNS1Jx4KXLJDrIXR/uoEwKuORo/LgdWLqR1BYCyswqIGB44YTo18si84rfaZBMLNeWysQOI
	1mC5S+clLeV4aQmz3V9lHmiXugRxM5RSE6T6C623u/5C72Ba+RS0ESjFVJeky60UeEFy5yxrFLs
	x31JheAcWmURWrwPG8zAGFsZhn2C0A8KPIinZNC7aj6QDgqQlyKmoMoD8rUWyLbyszGkRV9OQCB
	6FMvjumlLcz3P+aNvWiaVj9TTZOG0M2fpcn5uKcJqMWXgxjcwSI70
X-Received: by 2002:a17:90b:224a:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b97013dd43mr3865824a91.17.1797584295789;
        Fri, 18 Dec 2026 00:58:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20363684a91.17.2026.12.18.00.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:58:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 18 Dec 2026 08:57:53 +0000
Subject: [PATCH v4 3/6] iio: potentiometer: max5481: Add direct header
 includes
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-b4-max5481-cleanups-v4-3-ec082fa009c0@gmail.com>
References: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
In-Reply-To: <20261218-b4-max5481-cleanups-v4-0-ec082fa009c0@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.16.0

Include headers for macros, error codes, integer types, and OF/SPI ID
structs used directly in this driver, and drop the unused sysfs header.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Added headers by symbol used:
- array_size.h: ARRAY_SIZE()
- bits.h: BIT()
- device-id/of.h: of_device_id
- device-id/spi.h: spi_device_id
- errno.h: integer error codes
- types.h: fixed-width integer types
---
 drivers/iio/potentiometer/max5481.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index ad105e1de..af4297574 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -7,14 +7,19 @@
  * https://datasheets.maximintegrated.com/en/ds/MAX5481-MAX5484.pdf
  */
 
+#include <linux/array_size.h>
+#include <linux/bits.h>
 #include <linux/cleanup.h>
+#include <linux/device-id/of.h>
+#include <linux/device-id/spi.h>
+#include <linux/errno.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
+#include <linux/types.h>
 
 #include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
 
 /* write wiper reg */
 #define MAX5481_WRITE_WIPER (0 << 4)

-- 
2.53.0

