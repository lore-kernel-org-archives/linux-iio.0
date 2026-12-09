Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823082;
	b=d8Wb8jxF59CjCmc9Q0W1SqlVsRoD8lYDs5AnUTv++2EPv2fcnyikyMdwXAPowJNZAcAR
	 Hiw98l75z2NI4G28D6SxMZiMpou85m7I2jeB7ZhbD5Fqed+fc2Rj3i+W44zNDklqRcqp3
	 1mwhpx21YhRYodTk+5zl0cigZolVEIazDsHpAMo4SfyG3D0M54oTusK0rKh+eEa4mjEb/
	 hUn0Wt5MHw26sATtZ4hEHltlAF1z16RU1dlON7rkbAH2q+GGp/y+db9pmPWN5NMeWph8Q
	 x8jj1MJFaMSCItZAWmd6AQrwwfEgw6zlazpdwQg/cHjwgwiv0y3gh56IT2WKQIUqNgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=BnLojbyAwWueEvxgwUqBrCGmhJk1rv2r0JsACJWk4RA=;
	b=FvP20Dxsd8uTjyOODYfSUWuH4SV9kqYUKSv1gEdb+/5+wT5i8aUqObqr1dPyAmhHdCrh
	 MOKDNnBBAZMdoDtk14N+zsqi24NZrDMGkY5g5VOBWNoQE1suTOu867RjUiu4ZlbBZ9vBR
	 OLi1XlYV6nceNvKuWXcLUlQC3HUaBQDUXAf0pxZ6XtjPgLYRddeXM5bOeK6odmr+sTTMK
	 D8snEQalKEeY3vrXUrTYGh2rTJt2VPMbX6RrSd/yx0LVDok6E9Vlbp7plbnYIqXdo6AZ2
	 0XYcqQFu/yAiu02X/GUtpZMqKzdq0/1h34agsAXZmhW/GIuyHkglF6EU0Mwdrg3xI3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DG73i4++;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDDD606A33B
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 13:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDDD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DG73i4++
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso1328685a12.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 05:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796823080; x=1797427880; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BnLojbyAwWueEvxgwUqBrCGmhJk1rv2r0JsACJWk4RA=;
        b=DG73i4++VB5aC1ija0eBZ8rmNRE+bcSXz2t0TXMRaltUHaVswIRaKU9xaewdCArZGp
         x5P+fpc7xlpNGhVaFL54oQZLGTvqU+SXqzPn3seHmzbZu1mIhOUd3pjm6x1+bibS2t3L
         zdrGQuAj/YMs0H0PwlavXPsnfpnPYEmXX7E2ir/gcw/cb+Jzzr5SK87SK3fP3zRtR7hO
         /w2RSACgH+9BewAomjLyiMrd5bFdBEQ+10prgydQKjmcF4m3cn9tra5lg2Kbhb4tCOpi
         Lmuf7YBND6TAPre8t3MjoirapqFcXoGx0FtRKoP1S8oln/cv3wM2/UsSwfEEj2KveMgW
         l4yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796823080; x=1797427880;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BnLojbyAwWueEvxgwUqBrCGmhJk1rv2r0JsACJWk4RA=;
        b=tSNeet4RpRni6Ejgp3etROR9idx7vhqxdMwgh/3rH8bsuhTUU0Z2UU7DWHsptgemzT
         jC7lwJ8wsnSI5xHhi0Aby9/rqvUwEJSjO8uNpxQVppMRcn8QqEN3iGFQbSZ5n/Z+dUu3
         9853mt2CUlnwg2IUfWILmdRayi5dExbxLrurbAk+4a8pOBrfMqngHykptyLik4y6HJJt
         RVnqr1yYQ74b50MqnHsRBjm5XFeetTeLua5o/8BeCkw9HVYruTxjTXFGwpAc/JsGRmL2
         cPn6Kv0sRJnFSpFiDSdcY2w09LjsMnBxIJXNCm9mBfzU+r4nlpU4ika5LPtlS5HEJZJU
         ptHQ==
X-Gm-Message-State: AB4q+uHJeCGsjwpCyI1kbYhE4zEvp5vaPkHolhbnYBXjUBSKZV7lNIg3
	Qh0mzmz7mntg0Nh/Ov5TeYlYxRtumUPwkjoimWpO4WWBm+ZA0H00s53cBkUiBXDOSmUIzLgTPFQ
	jh0lHGdM=
X-Gm-Gg: AZFdTZfR9t20qEaWRj8hiqh9xvAjA7WuIGBKjKNN/KLUdAqtB8o2jsxv2Kdbfhbpciv
	9gvrRtkIQfbBDCgGzLhzwcwePNAxvuStTtNFB1/mNgtSoB0iuHoOG90BrCfeDOKedJBYGiahO9q
	ygvukveywAADos2I+nt2Gj1Rto2j3C1B1Fs0b3EYW4+CV2m/N0wP9bVIa09Q1I+M0uUjUoGy995
	QpYNLSjQ1/A7daIdgU6a//olzH9zGkmkJWWCV/O1thr80ogiDMcLBnbnBz6rAjtrZN583AxIekj
	cA8TWRhQgud0uL1H5ih57zdsZyuv8hMJ+6QogxFfK7xbTcpKw0IBjbeY9EgyFJVd03slibMhYBS
	LlsBzU7jhmcI7oAgEIPAR0LPaJUqT05/k6rKp3tQJP5jzF5BbnsHoutDRbkKsoSoFAQTR9PAZB+
	o4i7r3n6Wza7uvbQPq7MJbBUoDoy/goOPlE8qlr0Y/C841rMaG3WzYZv5p7O34DzdBO3Gh4ePnK
	7k6r45Rbt1TLI04/RBTpqVzbbuqXBs7SXP3zj5ByyS2hT3ABtG0hSNUIULSsXH/sJzViU8/d7Dx
	bavgdh7BNXA2gauOw8kdkuq4vvf3+poO2SX1ZnR7R3ljY3Jb3lq8fZbe/kftUf+oI+9bdxYkiiv
	1a3UYYx/m4V2MqAddaQ==
X-Received: by 2002:a05:6402:2807:b0:6b7:bffa:6f24 with SMTP id 4fb4d7f45d1cf-6be5d5c83fdmr1726158a12.0.1796823080471;
        Wed, 09 Dec 2026 05:31:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66671583sm673416a12.32.2026.12.09.05.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:31:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 13:31:19 +0000
Subject: [PATCH v2] iio: inkern: check info in iio_read_channel_label()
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
Message-Id: <20261209-iio-inkern-label-v2-1-93d6bb75ca0a@linaro.org>
X-B4-Tracking: v=1; b=H4sIACZYGWsC/2WNywqDMBBFf0Vm3SnJiDZ21f8oLnyMOlQSmRRpE
 f+9qdBVl+fAPXeDyCoc4ZptoLxKlOAT0CmDbmr8yCh9YiBDpSXjUCSg+Aerx7lpecbSmaoi6oa
 8dZBmi/IgryN5rxNPEp9B38fDar/2F6v+Y6tFi7kpXG+6wl7I3WbxjYZz0BHqfd8/iPw4d7EAA
 AA=
X-Change-ID: 20261208-iio-inkern-label-6809922cf3b8
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Sean Anderson <sean.anderson@linux.dev>
Cc: linux-iio@vger.kernel.org, stable@vger.kernel.org, 
 Siratul Islam <siratul.islam@linux.dev>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

When a provider is unbound while a consumer driver such as iio-hwmon
still holds an iio_channel, a subsequent label read through
iio_read_channel_label() triggers a NULL pointer dereference:

    Unable to handle kernel NULL pointer dereference at virtual address 0000000000000030
    pc : do_iio_read_channel_label+0x18/0x70
    Call trace:
     do_iio_read_channel_label
     iio_read_channel_label
     iio_hwmon_read_label
     dev_attr_show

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
Reviewed-by: Siratul Islam <siratul.islam@linux.dev>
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
Changes in v2:
- Trim the backtrace in the commit message per submitting-patches.rst (Andy)
- Add a blank line after guard(mutex)() in iio_read_channel_label() (Andy)
- Collect Reviewed-by tag from Siratul Islam
- Link to v1: https://lore.kernel.org/r/20261209-iio-inkern-label-v1-1-3058d0c51728@linaro.org
---
 drivers/iio/inkern.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/iio/inkern.c b/drivers/iio/inkern.c
index 565beff763a8..ed2a7aec483f 100644
--- a/drivers/iio/inkern.c
+++ b/drivers/iio/inkern.c
@@ -1041,11 +1041,18 @@ EXPORT_SYMBOL_NS_GPL(iio_write_channel_ext_info, "IIO_CONSUMER");
 
 ssize_t iio_read_channel_label(struct iio_channel *chan, char *buf)
 {
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(chan->indio_dev);
+
 	if (!buf || offset_in_page(buf)) {
 		pr_err("iio: invalid label read buffer\n");
 		return -EINVAL;
 	}
 
+	guard(mutex)(&iio_dev_opaque->info_exist_lock);
+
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

