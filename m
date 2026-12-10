Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943067;
	b=KekRrbBufz2EbIUSh0bQYPjUw1XBrMLS9FcO2nLER8i9m0akfE+DLyjTVsFWSQeXLpNR
	 3fEfcCT4Q3zVahONp0A8JO3N3kk+TRrtolkN14fHFdo72Y64PmYdV/iHJHbH7d1ZKSMBG
	 TGNtP0NyukBCTADPF0BnDdm2n97/nfvqkmu/8TRBezGHuF0jh51tqhdJymz/z8iycYOca
	 +1GT9lKpDo6GWfAFV3LIRiUJj+OD3l9D8vTbMOe2VXOLF2IgFEKC6bCw4pFFkiOOwAxI1
	 oq9tzVhkK8n2+wzII1ReQvMhMbYwXtupixcG0xtgPTMM7rZametbZ9QlxBwV0dOLFaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=9syfsn8R8nPb1qlqunh8mZvW+dyPiwWuqshOj9wm/Yk=;
	b=nKwRerdckI5Ee42Rdl6Q79g+rOBKEUS6QInDfn6Km/p060auyXV0PXmPplXKPtVNd9B5
	 ZSh8D84PyG7Y5ejduo2ouRZ1RN6fVsSk0M1agKIi+F16Xpe1gTtGFw9/ZT91IGr6QOBog
	 V3+H4jeh4/CvrR0V63UytwENiVJrOHHD5hcFTw0Y6chIsM2CcN7Gb1C017SvBB2tGmaCb
	 MP0YZI4wI2IGCGv3TZPDCjTflAbDOlyFIdUPq8wAHEPXxQth2cjmVCvuKggZ2xDWtdHxr
	 y5HZENGNcgUIKVGJ/QaAsSgHBDvhwryYWxDdU6yCQuFqc+offz4cGiIUxpSXBDdefKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GQSIRaat;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2709C606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2709C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GQSIRaat
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71b0d330acfso71881eaf.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796943066; x=1797547866; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9syfsn8R8nPb1qlqunh8mZvW+dyPiwWuqshOj9wm/Yk=;
        b=GQSIRaatx0L810jW3emL5csP5gHYPuDxWm44plYWWxRdMidaD8bohiw5pAkKErX20e
         WNrJNZcEKasXmJ1sgw/Uz5hAN86JgC8QSrN/Ex5NgpxcjYJ/ztt5KWMUPvoNy2Eo2wg9
         owzw2ZG5hZ8GjwKB7Ld+imqQeohacqDeV+ze1t9H2tNZVf0AdneNrDU655VV8zdkF8mz
         ms3NVL5Oa9dVFinROZLQ8kuym6/boj3siBZwFJKiJ/IwqqMHxn+liNMy1s9O7n3QCr5R
         MkQN9TGGUZ7q3Uz2JhdjHHzQxsDL0UibHqpdHL5gd8URyIIoxvBjwBaP1+vbskoE/kw+
         /vAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943066; x=1797547866;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9syfsn8R8nPb1qlqunh8mZvW+dyPiwWuqshOj9wm/Yk=;
        b=D6H3n3whXYFSgrj5e73/e5m6VL4MbnCp/lydhPMcdEPB1S5lEhUoNCpRUbayk4rQFK
         OaHKOryFis3JAQOSUUnBP/CrKhuP4MEox6HMKyqIGG1rq3cWiPr2vkTclWBdzIeIhXpb
         Fj7qWfHd5fCh/mjA/wjVxDdHgYOeIFNn8XQaIKIu49/MgUnZVuF6AXinl3KrEk3MyY41
         SXMuNvScBl1iCOACOxw0ad0vIycGbO4YgRMzXIyAlmIWL1YLeX0RmcS842+mJfAJtz8E
         u7pOvTDr3S4P/+wEl/JOFaVBDuEnZKXx1Ki+Jo9L81ACHzc0gPWDvahAsrqb4HwwhXRP
         3GEA==
X-Gm-Message-State: APuU4Z9A6CH4R5mFA/XjZbs+b+1H5JAn5SDibDf4fJ1Nbxr6qrWws8I8
	XBpaXWwQ+p1mkJXUE2GXue976gDGl2ucQD7NaBswkJT7tUcLEbvbDNN7PWxin/FlM4Y=
X-Gm-Gg: AZFdTZf+ihfW7IXyL887sQc1vU2P0rtvZeRa0gxHWoTDBSgUpQFIxh3Pak7jY5cvZSb
	dGwqN8HkMb4RT08DapesxTcX5/lrQ/+d5D822xSlzpd/t3KDv5i0SefI+19vuuP386zN48rkqgA
	NxBdJYVRsKqTmcSlm0B3shp3RUt+ScAsrOdLx1WsfFaOBd4Kwlb90gzDlYeoXzczH35GYoCXnQv
	2ND6LLH65/t3sAEW0hBvigy/1N1g0vR2KI8fYP106JCBupbdCYARSVSXXpK4ISGXdbK+EtzgheZ
	wYxenDiztq1q8YC5knVKb7IUhQjLemfp6q6MV2kv96hjgoOeOl9iL8l2Lw+6t0Bg4l5WGOGVfE1
	2VRKD0FU7QRyFfZOkL4hz2oLY89k9J7Fj6xjUKsheNYTsiW4wWLcCAKkUlPMmaZnfq9H4Znqf1I
	Et+CK5J3Bux26DlGUcFhOoOG6Ly0CobLM12ZYRUGyWYpAHVpGHP6joXH3k7lAFkLp2AkiDw97gK
	WxqvUU3VhL/NR4ZuMRYe4RWSJWtOAgfGkvwzGHBEJuOVdkb6bs1MwXTeh8DWII50p19YavPF3JB
	/aB/AooytJbmQqCPG3zX6FUJDbV2+eQ8hw==
X-Received: by 2002:a05:6820:1797:b0:71a:fcbf:2484 with SMTP id 006d021491bc7-71c4cf7d35dmr318274eaf.36.1796943066054;
        Thu, 10 Dec 2026 14:51:06 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d5ff378sm305336eaf.10.2026.12.10.14.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:51:05 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Thu, 10 Dec 2026 16:50:55 -0600
Subject: [PATCH] iio: adc: ti-ads1018: enable vdd supply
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-ti-ads1018-vdd-supply-v1-1-6c982ca730c6@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQrCMAyA4VcZORtoAh3TVxk71DV1EZml2YYy9
 u5WPX6H/9/BpKgYXJodimxq+pwr6NTAOIX5JqixGthxS0wOF8UQjRx1uMWItub8eKN3vk3Jp3B
 mhtrmIklfv28//G3r9S7j8p3BcXwAmpMjnHkAAAA=
X-Change-ID: 20261210-ti-ads1018-vdd-supply-5056ff5fa922
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
 Patrick Edwards <pedwards@ti.com>, Jonathan Cameron <jic23@kernel.org>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1726; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=E9209Y5SSws8GuIqZlGkJAEAZ3vF4ge67qElpw2GPTc=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGyzSvQe/HQKQRN5mWI5hii4xP5bm6xcg2Vm+q
 tAiJa31NrWJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxss0gAKCRDCzCAB/wGP
 wIBkB/9BwHn3L9tUwGcYraRGmgIr20mR28mQfdrtLjDzIk1DkK9O3E4n4XfMpvvfemSZTA5s4O5
 ZKJB3fEY/Cy1WMlPD15RJFWbUnYsj6FVE3UVTJa1z87pziysIprsNIWBXwnKzl44ux75hkJWo4e
 c4COdf9NNJOXy1/eDI4NLx64EvJCAE/5lzWl8cX6RSFwr9HkylP9NUUeYPM914fo1NBeJsRbv/T
 nlQlwAHdQ6DPuF6NHDvwGL3C8WXxc0Jnaa8xtNXne6y9y4mvle3EcEwydDgakYH+LLxrNtm5ON8
 iZlh+WObtTUK2N3RvI/YejdtY3WjA4BgzackhR7f3gZv4zWY
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Get and enable the vdd supply in probe, and wait for the power-up reset.

The devicetree binding requires vdd-supply, but the driver never enabled
it, so the chip only worked if the regulator happened to be on already.
The datasheet says to wait about 50 us after VDD is stable before
communicating with the chip.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 drivers/iio/adc/ti-ads1018.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index 8f2d03eee77b6..14fb8f35d9445 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -8,11 +8,13 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bitmap.h>
+#include <linux/delay.h>
 #include <linux/dev_printk.h>
 #include <linux/gpio/consumer.h>
 #include <linux/interrupt.h>
 #include <linux/math.h>
 #include <linux/module.h>
+#include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
 #include <linux/types.h>
 #include <linux/units.h>
@@ -634,6 +636,13 @@ static int ads1018_spi_probe(struct spi_device *spi)
 	if (!info)
 		return -ENODATA;
 
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
+
+	/* Power-up reset time */
+	fsleep(50);
+
 	indio_dev = devm_iio_device_alloc(dev, sizeof(*ads1018));
 	if (!indio_dev)
 		return -ENOMEM;

---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261210-ti-ads1018-vdd-supply-5056ff5fa922

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

