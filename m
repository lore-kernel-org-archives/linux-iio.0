Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796731529;
	b=KcZu65DzDic2YAUhwLhBBLVTM5HxxhuINeznB9kOcZ/SNIWBIDp1d4LgX+QyOiKMSnFM
	 zNiSp6LWrso64hZ0G7fWP7Fr68wppcB3vlwp9s9MwE7EedV9vdl84n55QQNU/ucB4Wd4Y
	 o6s3vGFodOyspuwZzKXPS9xaZe3eP4HqyW8SslM0eEPexFB5mYQpzmhS3kLkiPi6HTSOZ
	 c2Pwu6drO++8rRdyy4DmtefMEe9traGmjzvQaB+Nx13nm+Ub9jwhA4kzf4MFjEf+mgUFC
	 yPjeQJFPlKCIC/xgBI0CG9Mf3T3WoicAWLT4A8jeZglXNSWv9VWLLsRyecwt1aPIj5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bPJ0rz4K1A1wwxTDT0xGbZ+tAyWvRU1YziyC72CZxus=;
	b=2/KLyyuaxeQFwGzyqhKX4Fdv5maU5SAs+Ium7vGX3ReK6s1pBW3ZT0lZWLmOUJAQvn8/
	 +I1U2H+YGHWtAwY+SW5LHEV9ILHkXatbRHscLpigbWu0IDaWc07gqNNX0iRtid+iuiru6
	 /fcPtI94Cade28kbp+WsMbfhIeLfc33AuyYwTeaCeYz8qIe7JCGe16Kv3t4o3FZjjbUyn
	 H3b9hi5u1w/lWTtzrCwHpvfdTtyl3NxYHBZW6XFfMDm5LTqhm4TYLpytIshWhD1ov0/wD
	 frUii4TmwYdCKZwXmO3TND2cEn1rs5bi5fzeGTiHNimn5/d2oA8m5bYH9ZH01sgOYbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmqOTw5z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C85EB606A33A
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 12:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmqOTw5z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796731529;
	b=UU6AU+j0ehG8yQ3dKla9UEqdfCSolZaPiiORoDEhIt05A+AB4HXQDPJ0uZfIWAXKGKB4
	 BorKtteUxR9agQh+/y6TeWVFf1slDinTrNy6SgIM9ypkoNTiWUlC3B5KI086aYvp0N1m6
	 Mh6xym9AwvDiL3NkmDWOYqbXJsLbQm2CQhbfWc7yiPyT5i6GXei6X6ol+vt8J9jiZ0aJT
	 TTbLfpbaA31iReCKZ2Gh15GKr3bLQNyHtK7Xd7TL8YDKT51nh2qwl2cMtuzf90CnWyzpG
	 WTdhOVpUTZAcEIfKLd74He2vxbhiHYNLkg2rGM+NIdr4c4Ya/a1HZWqkYDlSjbxhqjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bPJ0rz4K1A1wwxTDT0xGbZ+tAyWvRU1YziyC72CZxus=;
	b=vlA9mN156LnGmCJvLrHkqJ3KLrGW3MpO6IACWegyty6b0Ry8E+UHRmCjapxwh6gj6nDD
	 uta2XZeEUZC/y362o8y1i2dmxW1tiGX5CMmoRkYJckfRbgif0hKvPl+F8nFFLUcx8yN0T
	 g4JmGwJUvacywrLn/dVwjAaMFEFPRrn8qtRzy1LCDG7xLhI28VfRFPgxLTnTz6IDp7DXK
	 //sRHw6z7V6FxsYFjtAwDArL+D7TtjcPr6qERytBE7PTMrRlb2NiMkB7z0UjezTUXtcYC
	 HehPF3ZFaiIXzAToFSoU7oInGLiiLWu98I5im6O0vDILlhFdioFa5M5Ql3wRt+Sc8xw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEDF31F00A06;
	Tue,  8 Dec 2026 12:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731529;
	bh=bPJ0rz4K1A1wwxTDT0xGbZ+tAyWvRU1YziyC72CZxus=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cmqOTw5zSso8jB8z0AK9N1l4ynl8Of7IMXBpiD1bws+dEJbWxxhvV4uPN00/MbFPn
	 6MVOAYVKUZnqzu85miuSDcJViOlWu3xwL6Jyhm/17dw/7AEhJj5jBkFL6dVqT12GM/
	 cCnmcFdFPw+r8l4WZgBOC5BgS+yjlWvyPNJjMyWGveA3dYb2z2TJEvvMtkEVw8z1Ej
	 /YoyoV0te3hjXRrZqgth3t1dM4QU6gQsGdF5DdKBzWU2SKkSOY354rtJWwDOOBbjB7
	 nAcRZB+P2Q1GASYWdaTER+OFCGcQhRjq5dYEy42HQsJABP3POFNuVmboV7ffXhgX0B
	 j4NcHLgIj4Rgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67E9351309;
	Tue,  8 Dec 2026 12:05:28 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Tue, 08 Dec 2026 14:05:18 +0200
Subject: [PATCH v2 1/6] iio: imu: adis: Add a kfifo buffer setup helper for
 FIFO devices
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
Message-Id: <20261208-adis-fifo-v2-1-7641a629553d@analog.com>
References: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
In-Reply-To: <20261208-adis-fifo-v2-0-7641a629553d@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796731526; l=7488;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=GjYpXMz+5qcM1e8QjqoyE/CpvlVfoIeXf+DjK5087SI=;
 b=wW4+bk3WwR8kBH8fW6mwqOIhpD9SOq8/ZC7zqx4fLGx3CZCVr2n9oBIWqkiioutNP/ZV3SYYO
 YecMqd57W/jBECUuDE63SxI17/9Ncspq+2XSJh8DOcbBd7dZi6hW/4C
X-Developer-Key: i=radu.sabau@analog.com; a=ed25519;
 pk=XOZSO/Ut8qfYw7khL8lUF65Pgl+VLihISyS+Iy9jY8c=
X-Endpoint-Received: by B4 Relay for radu.sabau@analog.com/20261001 with
 auth_id=1094
X-Original-From: Radu Sabau <radu.sabau@analog.com>
Reply-To: radu.sabau@analog.com
Content-Transfer-Encoding: 7bit

From: Radu Sabau <radu.sabau@analog.com>

Devices with a hardware FIFO (has_fifo) currently go through the
triggered buffer: the FIFO interrupt is requested with
iio_trigger_generic_data_rdy_poll() as its thread function, which calls
iio_trigger_poll() from the IRQ thread, and the samples are read from a
trigger handler. iio_trigger_poll() is meant to be called from hard
interrupt context, and the FIFO then depends on whatever trigger is
selected.

Add devm_adis_setup_kfifo_buffer() for such devices. It sets up a kfifo
buffer and requests the FIFO interrupt as a oneshot threaded IRQ running a
handler supplied by the driver, which reads the FIFO and pushes the
samples. The interrupt is requested disabled, and the driver enables and
disables it with enable_irq() and disable_irq() from its buffer setup
functions. This is done without the adis lock, which the handler takes.

The interrupt is masked on the host and not in the device because the
devices using this cannot mask it themselves, which is what unmasked_drdy
says. It is a level interrupt, so nothing is lost while it is masked: the
line is still asserted when it is enabled again. The function comment says
that the helper is meant for such devices. It also fails without an
interrupt, as nothing could fill the buffer then.

No driver uses the helper yet.

Signed-off-by: Radu Sabau <radu.sabau@analog.com>
---
 drivers/iio/imu/Kconfig        |  1 +
 drivers/iio/imu/adis_buffer.c  | 51 ++++++++++++++++++++++++++++++++++++++++++
 drivers/iio/imu/adis_trigger.c | 29 ++++++++++++++++++++++++
 include/linux/iio/imu/adis.h   | 24 ++++++++++++++++++++
 4 files changed, 105 insertions(+)

diff --git a/drivers/iio/imu/Kconfig b/drivers/iio/imu/Kconfig
index 8b91426f60d0..b00acccab061 100644
--- a/drivers/iio/imu/Kconfig
+++ b/drivers/iio/imu/Kconfig
@@ -151,6 +151,7 @@ config IIO_ADIS_LIB
 
 config IIO_ADIS_LIB_BUFFER
 	bool
+	select IIO_KFIFO_BUF
 	select IIO_TRIGGERED_BUFFER
 	help
 	  A set of buffer helper functions for the Analog Devices ADIS* device
diff --git a/drivers/iio/imu/adis_buffer.c b/drivers/iio/imu/adis_buffer.c
index 9d317b627eba..cb0c39364850 100644
--- a/drivers/iio/imu/adis_buffer.c
+++ b/drivers/iio/imu/adis_buffer.c
@@ -15,6 +15,7 @@
 
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
+#include <linux/iio/kfifo_buf.h>
 #include <linux/iio/trigger_consumer.h>
 #include <linux/iio/triggered_buffer.h>
 #include <linux/iio/imu/adis.h>
@@ -222,3 +223,53 @@ devm_adis_setup_buffer_and_trigger_with_attrs(struct adis *adis, struct iio_dev
 					adis);
 }
 EXPORT_SYMBOL_NS_GPL(devm_adis_setup_buffer_and_trigger_with_attrs, "IIO_ADISLIB");
+
+/**
+ * devm_adis_setup_kfifo_buffer() - Sets up a kfifo buffer for a FIFO adis device
+ * @adis: The adis device
+ * @indio_dev: The IIO device
+ * @thread_fn: Threaded interrupt handler which reads the device FIFO and
+ *	       pushes the samples to the buffer. It is called with @indio_dev
+ *	       as dev_id.
+ * @ops: Optional buffer setup functions, may be NULL.
+ * @buffer_attrs: Extra buffer attributes.
+ *
+ * Returns 0 on success, a negative error code otherwise.
+ *
+ * Unlike devm_adis_setup_buffer_and_trigger_with_attrs(), the samples are not
+ * captured from a trigger handler. The device FIFO interrupt is requested as a
+ * threaded oneshot IRQ running @thread_fn, and the data goes straight to a
+ * kfifo buffer. The IRQ is requested disabled and the driver enables and
+ * disables it with enable_irq() and disable_irq() from its buffer setup
+ * functions, without holding the adis lock.
+ *
+ * The interrupt is masked on the host, not in the device, so this is meant for
+ * devices which cannot mask it themselves (unmasked_drdy). The interrupt is
+ * level triggered, so nothing is lost while it is masked.
+ *
+ * The device needs an interrupt: drivers must not call this without one.
+ */
+int devm_adis_setup_kfifo_buffer(struct adis *adis, struct iio_dev *indio_dev,
+				 irq_handler_t thread_fn,
+				 const struct iio_buffer_setup_ops *ops,
+				 const struct iio_dev_attr **buffer_attrs)
+{
+	int ret;
+
+	if (!adis->spi->irq)
+		return dev_err_probe(&adis->spi->dev, -EINVAL,
+				     "FIFO devices need an interrupt\n");
+
+	ret = devm_iio_kfifo_buffer_setup_ext(&adis->spi->dev, indio_dev, ops,
+					      buffer_attrs);
+	if (ret)
+		return ret;
+
+	ret = devm_adis_request_fifo_irq(adis, indio_dev, thread_fn);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(&adis->spi->dev, adis_buffer_cleanup,
+					adis);
+}
+EXPORT_SYMBOL_NS_GPL(devm_adis_setup_kfifo_buffer, "IIO_ADISLIB");
diff --git a/drivers/iio/imu/adis_trigger.c b/drivers/iio/imu/adis_trigger.c
index 3e6a7af6ab01..1f0bad2564c7 100644
--- a/drivers/iio/imu/adis_trigger.c
+++ b/drivers/iio/imu/adis_trigger.c
@@ -104,3 +104,32 @@ int devm_adis_probe_trigger(struct adis *adis, struct iio_dev *indio_dev)
 }
 EXPORT_SYMBOL_NS_GPL(devm_adis_probe_trigger, "IIO_ADISLIB");
 
+/**
+ * devm_adis_request_fifo_irq() - Requests the FIFO interrupt of an adis device
+ * @adis: The adis device
+ * @indio_dev: The IIO device
+ * @thread_fn: Threaded interrupt handler, called with @indio_dev as dev_id
+ *
+ * Requests the (level triggered) FIFO interrupt as a oneshot threaded IRQ. The
+ * IRQ is requested disabled: the driver enables it with enable_irq() once the
+ * device FIFO is running and disables it with disable_irq() before stopping
+ * it, without holding the adis lock as @thread_fn takes it.
+ *
+ * Returns 0 on success or a negative error code
+ */
+int devm_adis_request_fifo_irq(struct adis *adis, struct iio_dev *indio_dev,
+			       irq_handler_t thread_fn)
+{
+	int ret;
+
+	ret = adis_validate_irq_flag(adis);
+	if (ret)
+		return ret;
+
+	adis->irq_flag |= IRQF_NO_AUTOEN;
+
+	return devm_request_threaded_irq(&adis->spi->dev, adis->spi->irq, NULL,
+					 thread_fn, adis->irq_flag | IRQF_ONESHOT,
+					 indio_dev->name, indio_dev);
+}
+EXPORT_SYMBOL_NS_GPL(devm_adis_request_fifo_irq, "IIO_ADISLIB");
diff --git a/include/linux/iio/imu/adis.h b/include/linux/iio/imu/adis.h
index c9016f636530..d84627942cb6 100644
--- a/include/linux/iio/imu/adis.h
+++ b/include/linux/iio/imu/adis.h
@@ -569,6 +569,14 @@ devm_adis_setup_buffer_and_trigger_with_attrs(struct adis *adis,
 
 int devm_adis_probe_trigger(struct adis *adis, struct iio_dev *indio_dev);
 
+int devm_adis_setup_kfifo_buffer(struct adis *adis, struct iio_dev *indio_dev,
+				 irq_handler_t thread_fn,
+				 const struct iio_buffer_setup_ops *ops,
+				 const struct iio_dev_attr **buffer_attrs);
+
+int devm_adis_request_fifo_irq(struct adis *adis, struct iio_dev *indio_dev,
+			       irq_handler_t thread_fn);
+
 int adis_update_scan_mode(struct iio_dev *indio_dev,
 			  const unsigned long *scan_mask);
 
@@ -590,6 +598,22 @@ static inline int devm_adis_probe_trigger(struct adis *adis,
 	return 0;
 }
 
+static inline int
+devm_adis_setup_kfifo_buffer(struct adis *adis, struct iio_dev *indio_dev,
+			     irq_handler_t thread_fn,
+			     const struct iio_buffer_setup_ops *ops,
+			     const struct iio_dev_attr **buffer_attrs)
+{
+	return 0;
+}
+
+static inline int
+devm_adis_request_fifo_irq(struct adis *adis, struct iio_dev *indio_dev,
+			   irq_handler_t thread_fn)
+{
+	return 0;
+}
+
 #define adis_update_scan_mode NULL
 
 #endif /* CONFIG_IIO_BUFFER */

-- 
2.43.0


