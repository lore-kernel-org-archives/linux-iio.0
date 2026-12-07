Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601958;
	b=FCi16KzjV9j6DOk8Tke/Qm/DhGmT9UJbMlbtSeZnad3cd914I8Tg2uBpe/44S/3rzt14
	 hYg5cucb5PKJl7IDSfvcmCtfuuhf8cL2kS8dhKBYjDQAAp5DJFFFU6++5g1xmjEr5UUOa
	 dK4thJN5t1p+C6r6qFtBAZ/SGoVygextJYTykrwr8wduRbojZqH2BK8T7p4sjh2l4rBXy
	 UEMxCI74XDFV2SUk0q0dOAuZvTVtGY8HxK5W7BQovZExkKVWOlGTIdmKs3829OjZPpwRc
	 5+xAxQFUw+nZIVq9WibBd7yGTEeB2GDGw8ABSTpuGdbaaM7JoyC6D3Uieo9k2o7XRnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=u+2lEfTSgKB/TLG3qdxfhq1Z2S50g4fTgQpEgJB90mw=;
	b=YoseomMZQ5XajM+CS5Wf8/vITW2+G59zdBzfnEcIxIbkgHPx1Cvo5DnoRhCU9XG567JF
	 1u4jkquysrIdVTcIiTTvEA2utjz4dWH9XsjY39octCW5LK1GoZEg3zoc7GoZoYjOTv/TX
	 Iq/lLaghq0kTWDfAzX7i74+aqZBQyw8f1jDVrpjmihwc2dhcLP9rEM01Q9Zvnl8pvCPhd
	 GRZ1SqA9AGkoqiH8FOaH35fzcyw8VwqMx/rZUewN+IWMDuNfVgikCA7rg2Ub3H6f+B1fT
	 hS+lSGVCMmGONZA6Kr2SHT8wJqdYAeQ7cT9hCZXpV+PUigON0ifvbMamHwf1fckIqgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkmXHnat;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB38606A31F
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 00:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB38606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkmXHnat
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862bb0a189aso1034156a34.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 16:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796601957; x=1797206757; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u+2lEfTSgKB/TLG3qdxfhq1Z2S50g4fTgQpEgJB90mw=;
        b=bkmXHnatudo/EHiVXSiYe1fWRyrReu8tEUB/b3pjrtiw++vAHabH0PhG4VokR7NliM
         bmyD3922OtC6+/7EPW4Yp1wpmghMEfme4YCVyVWC2mRZcWTC1qXnUsgpDg1z9jIhlSvZ
         2CtYfRV6E5f21baY7dui4xJzLVa0OqMUblm64Fp0dlIbeWOo5qCb5iqzlCY2ThU7/Mf3
         eV4lTafNQDnOx7DqIvWgbpbW94kK5kSQ9QmEhuAnn0wz7JMP1VT/gInJOxnS+7n/92By
         fi9ejT3lDYrPXUceVo0NndzWNzssoZlCa1MfFqLTx2CW5XHXk8oVaAV7hKDZY1BqDo5y
         QP0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796601957; x=1797206757;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=u+2lEfTSgKB/TLG3qdxfhq1Z2S50g4fTgQpEgJB90mw=;
        b=HcDaOKDBVEUruCLSztrSsX9UZ0GBRNhXQJIJk+GUpTEcuTHjV1WdHy8kpm5xQOCoZT
         FWdptjTJ64FDiw8dissv9clFFNe6jIutwkZ6SJb81JtCfWsjWQovncTbsRgi0qwFaGjQ
         TuGQuJs3Sc31Es0GWumTTolZkaE/6nyodxd24JPgGU+e0s/IF0EraRDx4eNXlPGJ+jVF
         4CMMuEJsoORUfEqKfo4rO1nDoPEKvQFxZJY60xLu1KKYW4qBlPLRNdNWFIGx+1EjIqoT
         62jZocn6/9UjP1iwcl+PLDGBCJYPKyX5FN0+jmd3DwfxNy0VvfcHYwnPItX8r/sUOw8t
         s7Wg==
X-Forwarded-Encrypted: i=1; AL+hErGCGYZptLN9P5Q66UyMDk0slxg3oivNTAbQqGmTyPBcxNoLSi1ad0GLPisMYo/B6nCZ1nKzzRUpfK4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/E4vt7d0DmtEEFIs9ayZVI/+8YEH26Fzvwk5JivwPc56ykO+E
	c2LI3VFDvOnkmkOXNzlD3HdafnCv6l8ThGf340+6Gjkqnv0h0FHkZUIV
X-Gm-Gg: AZFdTZc0fJSHMVL92lGlNROI4alKXAkS1biXKjCTwqdf0TE+UVtaZPjMXHqlzktkbnY
	TACpUuAEnwzzJf56kHZzwcmy3YiFAsHG3QvL4846CH4CiT1bXrIkNsTVKMX8mHd7zoUZh/AkZ5X
	ZeNZ7tgeNMnppjc1R1vlUI0HyC6jWBDJI1r5yAX+aQyMTin0DzP9jSoK6Wtv6T8ZtY/yym8ZinS
	9pyPCfgljdp+mK1ksjUgGQrS4Iv22Ia4HML5bJyZVuw1tW6iutl9JBIC+tGufFaZLY2Ku649Vzw
	MkvaM/VWu2Llu7Z4ZjLRh3qmoZaEAE9Z7Z6rcD+k2tIylXYHSexrONHj/97mA1QaCncWl6zNBtR
	yR89IeVHlXvWA+QeenGVDcKm+zDA7VjNx3ZdTSAUhKNoN10XBG0K4E9OkWnqVLthaRniqt/lgP1
	xJTtHBwUYL53BlvQgL3iFfXCKozouYtSdIq5TINZ/NsTMCQ0yM+W3XcjP97ExBn3SI5GIjbrnNw
	qB95If5urCHt9jRZIYY/+MfMBvXIkAfKmioMArTrChsbOeB4d0Ts5dXP3hjkS5PVJCie8zVYUf2
	pxDXzXG2h9tCuGQu41CdaW0qsaaVY9sERRJKJWJTcTNbHdMx9wKwPqeLN5AXhMcW79ODcv2srdB
	KdaiIrnUFScPVcc14UTgx1B9Acpy6Ql+1gA==
X-Received: by 2002:a05:6820:560b:b0:71a:e696:71bc with SMTP id 006d021491bc7-71bf204c641mr4719721eaf.36.1796601956946;
        Sun, 06 Dec 2026 16:05:56 -0800 (PST)
Received: from [127.0.1.1] ([149.106.86.150])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f833092dsm9179676a34.19.2026.12.06.16.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:05:55 -0800 (PST)
From: Eric Westphal <bonanzaeric@gmail.com>
Date: Sun, 06 Dec 2026 18:05:40 -0600
Subject: [PATCH v2] iio: pressure: bmp280: fix bmp580 buffer channel order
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
Message-Id: <20261206-bmp580-buffer-order-v2-1-3c1bd8b59845@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBCF4VeRWRtIxxjEVykujJ60U/DCREtBf
 PfGdnPgW5z/oAQVJGqLgxRvSbLMGVwWNDz7+QEjYzaxZX9j602Y1rqxJuwxQs2iY97a+QoezlV
 sKT9XRZTPr3rv/k57eGHYrhSd5xeD7SdfdwAAAA==
X-Change-ID: 20261206-bmp580-buffer-order-5463e6e44320
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, linux-iio@vger.kernel.org, 
 stable@vger.kernel.org, Eric Westphal <bonanzaeric@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796601954; l=3775;
 i=bonanzaeric@gmail.com; s=20261206; h=from:subject:message-id;
 bh=B2lhkDEGqWy3aJcA63W1FJFzwjUP8w1hMxwTEkrlD9c=;
 b=rMzuKtzhZM30GpX/wCxgop7DVEDRSGm8P9hxyCzdWYegl7QcP02Y9BjbDQo4sEN4l6EgjjIdn
 DkuAUT4a8hYDzJKJCZYFUSuL00aACvXVfap3uXwzdsMCM8n1K+kjCgd
X-Developer-Key: i=bonanzaeric@gmail.com; a=ed25519;
 pk=B3YFZx6Ts/NOqjnnO+S+5GfacSFfikABvrAyHtFU0cU=

bmp580_channels[] declares pressure at scan_index 0 and temperature at
scan_index 1, which is also the order of enum bmp280_scan. Before
commit 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array"),
bmp580_trigger_handler() filled the scan buffer in that order: pressure
first, then temperature.

That commit replaced the array with an on-stack scan struct, but
declared its fields as comp_temp followed by comp_press. The memcpy()
calls still target the right fields, so the buffer pushed to userspace
now has temperature in the pressure slot and pressure in the
temperature slot.

This is visible with triggered-buffer capture on a BMP581 (chip ID
0x50, IIO name bmp580). On a Raspberry Pi 5, running kernel 6.18.65,
the buffered samples decoded as about 26800 Pa and 98 degC, while the
sysfs in_pressure_input and in_temp_input attributes at the same time
reported 100601 Pa and 26.2 degC.

Put comp_press before comp_temp so that the scan layout matches
scan_index.

This only affects the BMP58x triggered-buffer path. The scan struct is
local to bmp580_trigger_handler(), which is used only by
bmp580_chip_info (chip IDs 0x50 and 0x51, BMP580 and BMP581). The
BMP085/BMP180, BMP280, BME280 and BMP380/BMP390 families each have
their own trigger handler and are unchanged. The sysfs read_raw path
is also unaffected.

Fixes: 872c8014e05e ("iio: pressure: bmp280: drop sensor_data array")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Westphal <bonanzaeric@gmail.com>
---
Changes in v2:
- Resend using git send-email via b4. v1 was pasted into a webmail
  compose window and arrived mangled (MIME headers in the body, split
  diff header).
- Fix the Signed-off-by address (v1 carried a placeholder).
- Expand the commit message: full Fixes commit reference, the symptom
  seen on hardware, and a statement that only the BMP58x
  triggered-buffer path is affected.
- Based on iio.git fixes-togreg instead of mainline.
- No functional change to the code: still a two-field swap.
- v1: https://lore.kernel.org/r/CAJP9nBe5HnVDvU0Uqb2=sonJLk=4JzY1r97nOQo+iaAcjT9m-Q@mail.gmail.com

Testing: tested on a BMP581 (chip ID 0x50, IIO name bmp580) on a
Raspberry Pi 5, kernel 6.18.65+rpt-rpi-2712, over I2C. With the
unpatched in-tree module, sysfs in_pressure_input and in_temp_input
reported 100601 Pa and 26.20 degC, while buffer frames decoded in
scan_index order were about 26830 Pa and 98.24 degC. With the patched
module loaded (built out of tree with W=1, no warnings, no reboot),
the same capture read 100599 Pa and 26.19 degC from both the buffer
and sysfs. Other supported BMP chips were not tested; the change is
local to bmp580_trigger_handler() and should only affect the BMP58x
family.

Tooling: an AI coding assistant helped to locate the regression and
draft this change and its commit message. I have reviewed the patch
and checked it against the channel and scan_index definitions in the
driver.
---
 drivers/iio/pressure/bmp280-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/pressure/bmp280-core.c b/drivers/iio/pressure/bmp280-core.c
index 3940b8e61..6f3c3a894 100644
--- a/drivers/iio/pressure/bmp280-core.c
+++ b/drivers/iio/pressure/bmp280-core.c
@@ -2625,8 +2625,8 @@ static irqreturn_t bmp580_trigger_handler(int irq, void *p)
 	struct iio_dev *indio_dev = pf->indio_dev;
 	struct bmp280_data *data = iio_priv(indio_dev);
 	struct {
-		__le32 comp_temp;
 		__le32 comp_press;
+		__le32 comp_temp;
 		aligned_s64 timestamp;
 	} buffer = { };
 	int ret;

---
base-commit: 23c47e17ad8c18057f17be2a5beeccde9b5ca112
change-id: 20261206-bmp580-buffer-order-5463e6e44320

Best regards,
--  
Eric Westphal <bonanzaeric@gmail.com>

