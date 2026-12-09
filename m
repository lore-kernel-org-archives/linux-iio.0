Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797985;
	b=0SgVKkizxzq0EpW3+02INoRywjTUsTkqDSerYP6rPoig0i+zHdCk5+qdQ6qNgz0GxQxg
	 4k44gppkeX5QeqFgcY+H0Lf5RuLKIWag7JXFvRIZgZS+kuSS6JiaFdq8diqmBXt+s+Jln
	 EzWo1++jNH83u7LbKnTpTk51IU3MM+5UpVNhchD0hbQ2Xk2Nv/iLg0Yw3lhYcGuDWOrEN
	 YWtptNdOm9vhHJOj6VRsT7YIxgzGN9kIlX+05fDX/2iOS9JKCHKUQpvrwkEBeTKm2CZM5
	 3IO+YkGfGyETiTY0uCQGEHAlHqJ2Vvc7jH6uyR/Ii64kVdv73fykdjtEsxcksjqJkYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lyLrvKwKjnD1ie4lU5aY373ZkGyUTZjWhuRW8Skk1Wo=;
	b=daVEIb7Sbo92mqSJhGXZy3tKB1JL42ccBEPFegbq+BcKfXQZFc5Dyu0RvNoTJgVgthXc
	 TO7wdceb8UUKt4qa2n3H63UGmw5FHmDraXvkwsJTBc8vRaLu7wAJp3+v+Hre6RSNL9dO2
	 8WO4n2/ouyHgbIhA5edNuXtAIghwtw/cRmPHg6xCwQmTODtJbLncQXVGshQhiMMt01AKK
	 zCg1N4zfOhwCX5A7kPcTKY8Yrs0hWmgfLnQWSlJvYbsCMoLeS8reAhnhBlevi1M4Aw5Gf
	 Otspfs+RUrb27uet6yZLACcYCIrdxHTALWinlvZtzig7yob1UShsY8c+zzvScOFzB1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="KG8NGP/O";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01DE8606A32F
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 06:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01DE8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KG8NGP/O
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5578d07096so248748266b.1
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 22:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796797983; x=1797402783; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lyLrvKwKjnD1ie4lU5aY373ZkGyUTZjWhuRW8Skk1Wo=;
        b=KG8NGP/OtBdmQ6uJrt9KeuiEyTj73e1+8uGdEDRVcQOX0m2ZZD9UBmI0zaOA04Jh1B
         /pDctvqSFH9WwiM30FmTbDNKFNaVKFmh7diwQp1ZVW7blHx/BhLu5V5bvuvFpZK81PVY
         rCRnLuvA5B0OIF2qKcH6TVBnex0Lrrfsne637f+iW1gdyocfHgP+s2fNYEN2dwl4K6Qi
         HOkb8GP5mqas9u0UgPaDtQoVibq4DbGqarzLH+z60GxfEJvDONASm90zNbZIeTxigCM2
         HQKo+7Oh/rEokNFwxPtH4kpL1wpxYLz6ErPxMz4lGiEOmYhgrU6qlJSSnsc8kNDGFY86
         GOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797983; x=1797402783;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lyLrvKwKjnD1ie4lU5aY373ZkGyUTZjWhuRW8Skk1Wo=;
        b=kMGU4fuFTs5O8KhMV0u5AThCmJpvJ+l1K2LsJbl1NOrCZo1L8rLcVXHWL7GmjXXqqP
         DrcLkzM7xnka7J+FvQuVjAKvu4/4nVGfhl1qGYGtkwcNb76v77uf2WGojEf7qlb4f2rA
         WeIM/S66g76oVVvgt1c61z0KT3yUqrMXo+A3EFjwW2aj43XCAOw5q4We4xNO5VGgwc4J
         hHLG/3Rci0cRajOkapI789s6eYiu67e+VKs0QhWa5p+uCWCjhmSnZJF/Y3pKS87JnWm5
         +r88msDjlUZvRQR0X32xdR6cSrmoSUNdrfdpC9KfAVT5rdf6o0o1hQNkaPeS9HdeWBt0
         fawg==
X-Gm-Message-State: AB4q+uEPRkMq9go9qmufaDvCLxk1SND8kkN/Z7ockyqAfi+45+TVXv3L
	+eBFiQjO//y7wHe9nHizsvA5JTY92Ht4ZKv84EVZW4puQgBkdyZb8jmZ1PzPLRDttDE=
X-Gm-Gg: AZFdTZeCGP3Bd9hAwKquoXIPsiBrZCGIZkrCap5Ty+pCkQ5AsYfqzY2c5HIbYaOhrTK
	Y0uXaDuzU58hbcHTeHc5pHEoBEspbI8S9EdkwEat4MwWH766LUgbERGBNAJtmquTL5EqcHFG09n
	f7GIk2ePadvgsCjgSS918DLqQwDfcbPiQ4a51rhSY4ZaNJm8nKxZggAOh/dFSSr9G11wdTsss+n
	To8b4OxumSDEThwAFQZM6rKgchTDmX9/ZeoXcHtkhqg7DYgnnARtDReS+c7Yleb5O54H+9PazGP
	Sd/J2F/rIySIrAgcDg8cPi2nu2T7KgijZW+TLzbIGpPZVNxFKGc5QlzqFCBsg6wRiT361Kv6h6i
	ucjo9D5RhHTnjjwOUxbCniwBuL/lL9+/DMtyArUJh/BmVwpjb7f6P2wSyO9f8EOdYtHhrLQXc2I
	SnmxAEWH7VPbGTSMRKFTP6ZIT2qEfnyz8luuIIOdWrfs4wXPGkKpLEYiTG91uKoN/VdIIDX4Jnj
	LsqHMcrAcLBtG5NiyqaW8uQbTr9d12MbQAy2dt5jTDZHiDK6j+D3dsgiQTP5su5e7w3/noW1DAH
	2vJQ8/eRYvwqCkZYIjE+OTAJZQ4ane0sZVAhw2ExCdV9sL9PGRXuu+coS3Q6q1plaRVFvXa4OG7
	RH1En26CNxr4CX++QYw==
X-Received: by 2002:a17:907:3f28:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c5595fc0a8fmr149880666b.9.1796797983301;
        Tue, 08 Dec 2026 22:33:03 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597983fe2sm52808966b.11.2026.12.08.22.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:33:02 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 06:33:02 +0000
Subject: [PATCH] iio: inkern: check info in iio_read_channel_label()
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
Message-Id: <20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org>
X-B4-Tracking: v=1; b=H4sIAB32GGsC/x3MQQqAIBBA0avIrBuwCUK7SrTQmmooLBQiEO+et
 HyL/zMkjsIJBpUh8iNJrlDRNgrm3YWNUZZqIE19S9qgyIUSDo4BT+f5xN5oa4nmtfMGanZHXuX
 9l+NUygdPtSsMYgAAAA==
X-Change-ID: 20261208-iio-inkern-label-6809922cf3b8
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Sean Anderson <sean.anderson@linux.dev>
Cc: linux-iio@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

When a provider is unbound while a consumer driver such as iio-hwmon
still holds an iio_channel, a subsequent label read through
iio_read_channel_label() triggers a NULL pointer dereference:

    Unable to handle kernel NULL pointer dereference at virtual address
    0000000000000030
    pc : do_iio_read_channel_label+0x18/0x70
    lr : iio_read_channel_label+0x2c/0x60
    Call trace:
     do_iio_read_channel_label+0x18/0x70 (P)
     iio_read_channel_label+0x2c/0x60
     iio_hwmon_read_label+0x30/0x48 [iio_hwmon]
     dev_attr_show+0x28/0x80
     sysfs_kf_seq_show+0x90/0x128
     kernfs_seq_show+0x4c/0x68
     seq_read_iter+0x10c/0x490
     kernfs_fop_read_iter+0x40/0x60
     new_sync_read+0xa8/0x1a0
     vfs_read+0x1b0/0x208

iio_device_unregister() sets indio_dev->info to NULL under
info_exist_lock, but iio_read_channel_label() passes chan->indio_dev
directly to do_iio_read_channel_label(), which dereferences
indio_dev->info without checking whether the IIO device is still
registered.

Lock info_exist_lock and return -ENODEV when indio_dev->info is NULL,
as iio_read_channel_raw() and the other consumer helpers that call
into the provider's iio_info callbacks do.

Fixes: 0214b27fc949 ("iio: Add iio_read_channel_label to inkern API")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Reproduced on a Pixel 6 on next-20261208 with iio-hwmon as consumer of
the Samsung S2MPG10/S2MPG11 power meter driver (not upstream yet). With
fw_devlink=permissive there is no device link between iio-hwmon and the
provider, so iio-hwmon stays bound when the provider is unbound through
sysfs:

  echo s2mpg11-meter > /sys/bus/platform/drivers/s2mpg1x-meter/unbind
  cat /sys/class/hwmon/hwmon7/power1_label

Without this patch, the label read oopses. With it, the read fails with
-ENODEV, like reads of the value attributes, and sensors shows N/A.

The patch applies to v6.18 and v7.0 with fuzz. v6.12 needs a small
backport, because iio_read_channel_label() has no buffer check there.
---
 drivers/iio/inkern.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iio/inkern.c b/drivers/iio/inkern.c
index 565beff763a8..dc4322d5a27d 100644
--- a/drivers/iio/inkern.c
+++ b/drivers/iio/inkern.c
@@ -1041,11 +1041,17 @@ EXPORT_SYMBOL_NS_GPL(iio_write_channel_ext_info, "IIO_CONSUMER");
 
 ssize_t iio_read_channel_label(struct iio_channel *chan, char *buf)
 {
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(chan->indio_dev);
+
 	if (!buf || offset_in_page(buf)) {
 		pr_err("iio: invalid label read buffer\n");
 		return -EINVAL;
 	}
 
+	guard(mutex)(&iio_dev_opaque->info_exist_lock);
+	if (!chan->indio_dev->info)
+		return -ENODEV;
+
 	return do_iio_read_channel_label(chan->indio_dev, chan->channel, buf);
 }
 EXPORT_SYMBOL_NS_GPL(iio_read_channel_label, "IIO_CONSUMER");

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261208-iio-inkern-label-6809922cf3b8

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

