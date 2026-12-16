Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797419285;
	b=UGsLorX96B/K+STgNlVXyhsXevuSiA6fSfZ1JNs1AvqZIfGmDE1gdtSAm+6O/Cu6nk0n
	 1p6B82IS0aUUtaa2mJsTgsO4EEsMi6G2P3b25svhF+aCrrOEMzxvTOHSeaCc/u1pFgwE3
	 5ROvE23an+9mkfhbjInvSIUztjYPNgvbS5Lym5uQ3mdi6QjEQXI8bQj4lBVkGOtZPLT21
	 BEp7VqUBXk4wLoqGD9Qd1/YeRNisQMLt4NWTzEfBewy7OwavHxEZKpul/vuWhOEEgHBEm
	 eQgSkcu6ltuJHxqkkyJiNwN/dPoPVNpJkwqd9ERDLnVgTlQPz6z6ziVL1DbbubGLBcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419285;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=njuXmLdKiMXqYoIP1UxOCRzXYGIoPGJQThLLzclaVYQ=;
	b=h/0V8e6KgKQzNPwiULETk2fr99KvbXZSn2em6p/fw3NWX/jgEENQ8Mk7iRawiEtTPHVK
	 5Dv7a0V+/g5ylMLOILvHd1HXyk3nE/31Wzw8jkJ0c8nHjyz+lz9KGi3lYz3niEeYfK8Mv
	 ffKL0c/UJAyy4zTb6tA2jemPE4uMvXleL7AP5zgF2G4LNp5CLmQB3AlBkY1TPvouMEDu8
	 ntX5yIEF7OLWDU0C/g3WR+wl7OkXxL7Cagk07Ci3kZA/mSQ77vcJYgi0nNG+/E2D0hnXa
	 Q++Held082Wot3ImMc2XdACOwpTqalemutbJzn6DEAgSnXQKwryPJYGU2mz98P/MGlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KP7F/7Sx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ADC606A320
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 11:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP7F/7Sx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797419285;
	b=uSyEBP1Zf1vy/poaeCTfsZW/kD+FSqL+C/GuaQt6lCrhEHzUE346SucRghSiY8NqvXwP
	 p6PKK/yQydEs9nr1bv10pcxqLJwkXdT9XurntxTDqENin6Avsy1svLIu5SeJlrygVO3u3
	 P5Qu8rrCV33v8iJJEdnbc8qnM6v8zYq2KsvglMztu38b1zqZxOXTcbPxJz3c/CoY+MazP
	 /Pe1sRPD1LcTADqYjNKnQIRqcnLr/li29uvAYcxgQgtNb5JPvKwzYPN+KueXwUmhuUwXX
	 ibFyjj5q3xen1ClVQBZKqNkfZvnR7hYbAmMxKxvxWgDQtF65p8Jpa1gKIM32ZylLW4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797419285;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=njuXmLdKiMXqYoIP1UxOCRzXYGIoPGJQThLLzclaVYQ=;
	b=jANpD5+ZD2FP1Fgt/q/Z7B5u0kiFUIt+T99UDiC3ProIDnd+npUI+JJv0k8QxSCeeQ7f
	 PiOZqqiSvTyvrQ8lFY2CjhVD9mgERbI8Rup2MOrGQgXee86qCxlRy6NhwhaWchNRazbxu
	 jgALEjKeB13lOZ0i4tlpjrkJXXTNRNr9JacgWVDTh2IN3NJhK3jHUsq3kSIN3o4qP81HD
	 gHWXahzMeC9cVU8fasdRdvmtJgP67/maWdWL0qwYGoYGWDlU/7F1maSfxkqHuF/WW/CMy
	 LdxBIZm8TRo58/EPhyRoY84LnUSesilnAJqxINjIjZDNCs+2p1vGmuON9LnPH2olfkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9FAEF1F01562;
	Wed, 16 Dec 2026 11:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797419285;
	bh=njuXmLdKiMXqYoIP1UxOCRzXYGIoPGJQThLLzclaVYQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KP7F/7Sx9fSlyzaR975kf23ZkNSmJC82A+OjthFIL5iEFlTjHfuXvG8J9dZ0bDn/N
	 hT33IoVq9J85CDv2feEUymWgHG09KBElAV0Ufmwxy1kwmgnQV6buhLdDMeSF20pZzM
	 JsceF9RUoajDejkyBye8UO06zKh8X19AZi80Xm5uVFaOdVS+9cFCyjk5SGm5OTlXPW
	 E9rd5nlSbK8LoCm9kEegyrU7Y5WsTuGlufwkPnDoEfMfI/tcES/WTb39k8q5Uumk+B
	 IpGbGuE2xW3x9GgJ4/EMYyaz2Q35Z8geht5eeFAHczXgLRg59Th1QUvWsk226iV5uX
	 SPJgbMnT4og5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2BA1A54631;
	Wed, 16 Dec 2026 11:08:04 +0000 (UTC)
From: Radu Sabau via B4 Relay <devnull+radu.sabau.analog.com@kernel.org>
Date: Wed, 16 Dec 2026 13:08:00 +0200
Subject: [PATCH v3 1/6] iio: imu: adis: Add a kfifo buffer setup helper for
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
Message-Id: <20261216-adis-fifo-v3-1-10f8af60e9f0@analog.com>
References: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
In-Reply-To: <20261216-adis-fifo-v3-0-10f8af60e9f0@analog.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797419282; l=7152;
 i=radu.sabau@analog.com; s=20261001; h=from:subject:message-id;
 bh=heYyOitZQWCOyvy4t0a3G5HC1pz1Bxhd+9o8dTbNsQk=;
 b=suDCzJxUJt+Xms8GZBPPFYOzsTSCYt5fIKaINkDiUw708sPpWrr3EW+fGUJxcUUtgLW6Xg4qW
 P1/AWtmSfbICqXUm7A9WsfRG+w2KI9V/wHPhbjvu47nmK6nP8UAx3DV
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
iio_trigger_poll() from the IRQ thread, even though that is meant to be
called from hard interrupt context. The capture then also depends on
whatever trigger is selected.

Add devm_adis_setup_kfifo_buffer(): a kfifo buffer filled directly from a
threaded interrupt handler supplied by the driver.

The interrupt is masked on the host, with enable_irq() and disable_irq()
from the driver's buffer setup functions, because the devices using this
cannot mask it themselves (unmasked_drdy). It is a level interrupt, so
nothing is lost while it is masked.

Signed-off-by: Radu Sabau <radu.sabau@analog.com>
---
 drivers/iio/imu/Kconfig        |  1 +
 drivers/iio/imu/adis_buffer.c  | 51 ++++++++++++++++++++++++++++++++++++++++++
 drivers/iio/imu/adis_trigger.c | 34 ++++++++++++++++++++++++++++
 include/linux/iio/imu/adis.h   | 24 ++++++++++++++++++++
 4 files changed, 110 insertions(+)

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
index 9d317b627eba..582dbddfa30e 100644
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
+ * Return: 0 on success, a negative error code otherwise.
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
index 3e6a7af6ab01..e988b40b21f6 100644
--- a/drivers/iio/imu/adis_trigger.c
+++ b/drivers/iio/imu/adis_trigger.c
@@ -104,3 +104,37 @@ int devm_adis_probe_trigger(struct adis *adis, struct iio_dev *indio_dev)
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
+ * Return: 0 on success or a negative error code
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
+	/*
+	 * IRQF_NO_AUTOEN is kept in adis->irq_flag as it describes the device:
+	 * the interrupt cannot be masked in it. IRQF_ONESHOT only applies to
+	 * this threaded request, so it is not stored.
+	 */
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


