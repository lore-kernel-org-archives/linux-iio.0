Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797121679;
	b=iFFL7uXBcwHn8xBGT/f8DaO3AUKAR3hPOx6pOkwZ/frDjygJCxko4LsZmMAH+XIY3gcf
	 LfIwdEbPjvRLPfBDqMcptCPe1t36ZkSFtW1bAP9PTdJce88jcFLhWUObBM0WXPelTlfVn
	 EseB9Ns5DFzzDTNo2m0Rkn9TBdfBeUOhNr3J6WAskpt54/Mw+roelerm3YM8eXRkmHtjM
	 d0lbNl++EuMMEERklANhW8hhXC8JGnTTZFWcvll5NTRA2CwqxJHrnaqgKjzq2hk8kyKxD
	 w6ocxBEkkZ1G1rw9EvZd/tJtVQDzBdRc6R8TxX9FjhOJI6saFUDBVSSoI8avCLZaDGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KMDjxTHvNRFSfRP431XclU2cxeGemJBJgaMADtT9BLo=;
	b=kL+fZ9zEpD/7gmiSpVG2i3JikZQVvwfrfXdr4UW35hJVwKGYnByqFd/SeQSjYprYelCk
	 k2+Nke7REzhgrQkSK6L2Mqq9V2MPrHVJFRXVQ9gTU2dFV5TtXOchnEFPoutRzz+vwnt1S
	 hDkldJ7SdxDaoB51jj5Nddb66QDSh4gNtsCMU7L524SOy5eKj81VkEXkhQJ4p/EDL/n+/
	 riT+CCxwF4UQ6QrMUYkvUGzX3Z/6hGQoexP1rBLk0w4q4IZapyHl+MXkSu1YbFJiwwnEX
	 wdF7+8lv84Fwgd6wW8rS3rj8onS1IbrmyK/o6vvqipnZ45PIkNh7LalR94UP9BLzHLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pegtcRE0;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C7A8606A31A
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 00:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C7A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pegtcRE0
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so1811830eec.1
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 16:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121678; x=1797726478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMDjxTHvNRFSfRP431XclU2cxeGemJBJgaMADtT9BLo=;
        b=pegtcRE0RXyIkbu8uZg6flfFSR11WJ5mT7MOX4kXxmXoFBTehETB8x2z2K5nTjHFjJ
         jQg/xzi+F04nKRwVFv2XeqzFdVniu/gegVv+ltyxNkIFYSRCH4OEarjTpVTwch9vwPEF
         jvUtihnsZobPkodeLOTzR/NtFyZb42YvRxxrP6XlOV3h2HglnTjpy4hxOcmRDkKx5zbv
         T6iKqjwq/fIN0cOltiGVDWg2Nb3QlcwSVvyjymNpSzxHrXfQB1rsBGz7wssjRmrxN/WZ
         1Dh+p2BYWDjsXvncqKV1Wtqt5wUgjEnxu9Upm5VCGDbwhFQP5WlUcFcI3SXeG0Gpy5lg
         lpjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121678; x=1797726478;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMDjxTHvNRFSfRP431XclU2cxeGemJBJgaMADtT9BLo=;
        b=K3nlqCZZQkpJXVukbISxMvGEU5JVT0c47cSZpEeX6q8epaxxXwrMX8H8bYnIcoTSM3
         NqxaAWsr+frR4Ahc++S++HbHLXUpSuEW/kMNobLZ8FP1+c40cK+kiwQoVKeBjb8Ta55t
         xWA+IG3k8xrj45JrhGsTY1TMjLUOjnFFBJUhmQlXERNARoNXLkvCMMDZmV7scE2HGmDV
         b8Zaqe6lN1IvF/UnPOP9LUoLY6oRsVTfHzRVIWtNIX+BOLHVFIAuPvVde5Wh3wYbMYOD
         Qrb5h1rey4PXXRu8ddf2WdWIkM3Gie0PzxGSEiq/VZtA+VXMra6rJg9NeOCdGRszSpCG
         PMfw==
X-Forwarded-Encrypted: i=1; AL+hErErYPzicYpbu0stiiSFx7GZj8v6jrtj02gE39db57EAkWYAUfAzkimBuQhQ+ZX1V8u4DjXnQsYpNzs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHw1wCbPsw37XGugsAF3lXeymyhYCEuTXkcoQtdBrS1wLbv/28+
	hjSC0lmAbRQR1RgeQy+/DgTabzq39oVcqSL0qrEVQGCrqVh7WaPRcqQM
X-Gm-Gg: AZFdTZfpXmz2TVUD55/gyZ07/a+Sow3ausU+0zHY7ieJ7MLfNM9UJwSwgqSBvNOzJjT
	/kPqLfsgc/RQdm+dgJdPTpY0MPtuTfXh20dMojNogINz1xnYFFH0zEt9UeO08BZMr0RkbJQpeKv
	P4miEzOZ85nDa3h2b8HA1uH7BRdX0wpc1o0MgRzpK2SMdUBepKyruJvFEsXWKnkJIR1Kifypte1
	0LuQHlHtu+JkzqykA1yJ7c8MB1EX0/PHbZOUaz3I+QAJZj7bCFYT9XnnWzfh1rtd8iQHp27Z2rG
	AiSv3WiAnbBEvM9OmxvKxk4BIoOT20L6IVtwLqPmdP4V3qR94qK1843GDrGaCstvAUZ2aiR0Gvn
	k+z0zWuNTuqVokBJcb6IArcKT8CSj8VlHAQs40Czhxf06hmuPQKBU2fnY/dhktFxw+CiJB1ctj8
	qi7KXn2xTQT1wwEScUPeIElfpuMs7rW8825ZUNGDuwa5A2CMFNduU096jz7AEj0sv/BSzpYzSa/
	yUtTprhvOOKvhc/kRcBYrOphYew4g/xHasIC/O5belOI73eljf/SoS2+LjDcP1ByyhZ9qHFyPih
	xrbjXIqIrQHpYE7x9yFib8eOnM3Wdwd79PPcBvv5ZZf7vPI8Vk0QI63EtFe9Gvo+5nAhskk1D6W
	jPThcsp836RJyT4wxyLzHuoDoMq4iZ/eLuPs+vsB3MxpGm46Ur5f03O1PUawWE0XYZym4teLhTT
	QxessHdFAC6kHKcsk9b9uW+9dKizOoz+j0mppOY1hOpYc=
X-Received: by 2002:a05:7300:190c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389f4c1c5b2mr4117297eec.7.1797121678373;
        Sat, 12 Dec 2026 16:27:58 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm21718935eec.14.2026.12.12.16.27.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:27:57 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Ivan Mikhaylov <fr0st61te@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v2] iio: proximity: vcnl3020: reject invalid threshold values
Date: Sun, 13 Dec 2026 05:57:47 +0530
Message-ID: <20261213002750.224928-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

vcnl3020_write_event() passes the threshold straight to cpu_to_be16(),
which keeps only the low 16 bits. Writing 65536 sets the threshold to
0, 70000 sets it to 4464 and -1 sets it to 65535, and the write still
succeeds. The truncation is the same on 32-bit and 64-bit.

It also ignores val2, so a fractional write such as 100.5 is stored as
100 and -0.5 is taken as 0, although the threshold is read back as an
integer.

Return -EINVAL for values outside the 16-bit range of the threshold
registers and for fractional values.

Fixes: 3363fbbe19e5 ("iio: proximity: vcnl3020: add periodic mode")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
v2:
- Also reject fractional values (val2 != 0), as Jonathan suggested
  after Sashiko flagged it; subject reworded to match.

v1: https://lore.kernel.org/all/20261212214501.20923-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1, checkpatch --strict clean); I don't have
VCNL3020 hardware.

 drivers/iio/proximity/vcnl3020.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/vcnl3020.c b/drivers/iio/proximity/vcnl3020.c
index 768870127ff8..57412f9c6d8a 100644
--- a/drivers/iio/proximity/vcnl3020.c
+++ b/drivers/iio/proximity/vcnl3020.c
@@ -10,6 +10,7 @@
 #include <linux/delay.h>
 #include <linux/regmap.h>
 #include <linux/interrupt.h>
+#include <linux/limits.h>
 
 #include <linux/iio/iio.h>
 #include <linux/iio/events.h>
@@ -330,6 +331,9 @@ static int vcnl3020_write_event(struct iio_dev *indio_dev,
 	int rc;
 	struct vcnl3020_data *data = iio_priv(indio_dev);
 
+	if (val < 0 || val > U16_MAX || val2 != 0)
+		return -EINVAL;
+
 	mutex_lock(&data->lock);
 
 	switch (info) {

base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

