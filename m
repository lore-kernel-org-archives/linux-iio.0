Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997654;
	b=mEiEhgMr9qKKIngetOWMdgJKMDWVTyQtoMB0+M+gWfWtzj1BLzqaD56f5DVxSJBArAUs
	 dgq4xo4NtCWg9E80Gvlvv5GcNnwsd7EpOPHPCzuwf251pH01pINtAKuwzGXAWntgH0tXi
	 2FJtMQB4MGqByHTdUsmp19X6hX0ekFhmltpCVrk1h9NYrW/UWsdC/aA/y8vYpjFaxkt1r
	 OEEnFsnI8iFRpA3lnF6Sf4lJ8Rp3tMWwWLVGG3kpTZZI0+ApulmPf8BeKhR5xYytL/yfb
	 UKLWtlACX7DINXosTft8S6S505VaCyDvDDWl11QpsilOcu1qHPhfem+LeKQr9pXcuAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997654;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ehJ1mF2K0zc67sof/w7t/jB3OFIxiaivbuLns8O20pQ=;
	b=Bm+TeKUFmN5bGoHB9ZCXraJjsSYvCwmLRAPEXba6XHLEXtC6fZnBBsQImwryebLXCfQy
	 y4jmSJ7REinetlUQD8WdRmA0BApmQy7Pqn+EdUN9svvSN+DaiJyjTUlY0LiEpSuDzrada
	 7APFXznx1L8Oux7XNIeLJBJklB2H+k3IcUpF6rToIdNDMjwCn+8+aSTqggGBvd7fi2j7F
	 4aAO3XMV6CHAUTBUUErFUhr3njkSy9AJEcU9wd1okJ4uPs/EVQK6qv39nWHCcE/eb98B7
	 rMgqi1YIxQwabSpRhn/E7gFjuqiXHLFgmAvlLxmT7ASWhKEMLhprQnlo4sfhlRr5hGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8eyQR3N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC2F606A33D
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8eyQR3N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730491F00A23;
	Mon, 30 Nov 2026 00:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997653;
	bh=ehJ1mF2K0zc67sof/w7t/jB3OFIxiaivbuLns8O20pQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=I8eyQR3NeUi+XBIuaq6dMHG5mStqHcDnT1iwnYMqTKQG9X38/JkMXsgQpY9qYk6lY
	 MI63acMKftj4y3VljK9gb4GGhxpvVBmOSBp7sBWS2gKoCdSoYoTgA1gl9mTa/DOZGf
	 AjGtI+aHVZgiYP8eXZXDRZuA9z09tv/PjIWcvOgLS5Ws33p1KExg9tvD/R9rRdr93r
	 yeYH939YntuwdTL0PCnYac1Uyi7W0JZUl6u2KzxdAnmXVLDsYTXI4R4glxeZt0oH8e
	 J6Z94fDOM5/tTNwYfEChfbl60iw9Fjff1LxuuCYhOdd8blBQ2zFqCCAJwjIoM+TGjG
	 WZXdCZ6Z9t5MQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:38 +0000
Subject: [PATCH 13/15] iio: core: add devm_iio_trigger_set_immutable()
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
Message-Id: <20261130-messing-immutable3323-v1-13-f44aa3082603@oss.qualcomm.com>
References: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
In-Reply-To: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3901;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=k/7Ez5YVeGpkLWTaYWNHRkJsaW4SP0zUxGsfN0QC2/w=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+xRVvOCaULPXLEjgX8g9SCbU8xr0CDxf1Rg
 AieD5M5gOKJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sREcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiCLwD/94s0g1FaQT1n3DIBhL7gkTMFdqhtM6DizUjVzWA7kyFJ/
 DREdULveGU0QkssXNGuKdhZ8vQV2lh49Tr8BFM4AOpJMzE4Hz3iBJmrwgrrzW9xVF8wdaE3NJ6P
 0RIjmAOrOmXrKx8H92ZrUXTYbtaSp7PteS5AD0OXuvbcfBjGwj2ey7wSiAduMgwfEhwq6kbIZ9O
 nIkmLwSbyEIt2yjNigWRG2jgJK8BxzYS1dr6ioc/F/n4Tls69Ri+LRMzs0hvOkJ8LkpG8eTrEbd
 /bKQUKOcDuj+qqS0pVNEGjWwNF8Cs597bXTIdqfvl4bBn+qmAlWi6J/H4gqzh5R0epOt3YyBknK
 /vqeOPWM6UqO+q2jDaedZ/KE1UhIzu4zoh7/HbjrdggO4BA79Z0V0cE9NAbIEUT9DvlFGsb0Bey
 lqRgUd3s++G1iP9ajjj0i5gnX2OE0p3HNPxaxhX/aQH0F+XkO+hPCYYITpuRjMrfG58zNSUx71j
 BVh0kMiVu3ync3E+fftE99BLyDQaIrsFVWp1ZFFVZlbGdzHoTRf2DgqW54Zbx+/Ki3N/rPilvjp
 2mwDoWBoZ2Z6kKrXF5psonl4FijLWFg+iPgOg8JQRU9FId1RiiMqtfkE6D4SYgL6zHZJwdAZP9T
 F/uXEgbFGY16/6HFft/oYy/Nu4dEFuaVswtOwng==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

The lmp91000 uses iio_trigger_set_immutable() to set its trigger
as the one used by an IIO device belonging to another driver. This
is then used to drive data capture which the lmp91000 uses via
a callback buffer. Nothing undoes this when the calling driver is
unbound or fails to probe, leaving the other device with an
immutable reference to a trigger that has been unregistered.
That reference also pins the module that provided the trigger, and a
subsequent call when the driver binds again hits the WARN_ON() for an
already immutable trigger and overwrites the earlier reference without
dropping it.

Add devm_iio_trigger_set_immutable() which registers an action to clear
the trigger, mark it no longer immutable and drop the reference when the
calling device is unbound.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
There are other life cycle problems that need looking into for this
unusual device, but they aren't the scope of this particular series!
---
 drivers/iio/industrialio-trigger.c | 31 +++++++++++++++++++++++++++++++
 include/linux/iio/trigger.h        | 20 ++++++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/iio/industrialio-trigger.c b/drivers/iio/industrialio-trigger.c
index 62adbbeb36f2..444a1cff1f7f 100644
--- a/drivers/iio/industrialio-trigger.c
+++ b/drivers/iio/industrialio-trigger.c
@@ -128,6 +128,37 @@ int iio_trigger_set_immutable(struct iio_dev *indio_dev, struct iio_trigger *tri
 }
 EXPORT_SYMBOL(iio_trigger_set_immutable);
 
+static void iio_trigger_clear_immutable(void *data)
+{
+	struct iio_dev *indio_dev = data;
+	struct iio_dev_opaque *iio_dev_opaque = to_iio_dev_opaque(indio_dev);
+	struct iio_trigger *trig;
+
+	scoped_guard(mutex, &iio_dev_opaque->mlock) {
+		trig = indio_dev->trig;
+		indio_dev->trig = NULL;
+		iio_dev_opaque->trig_readonly = false;
+	}
+
+	if (trig)
+		iio_trigger_put(trig);
+}
+
+int devm_iio_trigger_set_immutable(struct device *dev,
+				   struct iio_dev *indio_dev,
+				   struct iio_trigger *trig)
+{
+	int ret;
+
+	ret = iio_trigger_set_immutable(indio_dev, trig);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, iio_trigger_clear_immutable,
+					indio_dev);
+}
+EXPORT_SYMBOL(devm_iio_trigger_set_immutable);
+
 int iio_trigger_set_default_immutable(struct iio_dev *indio_dev,
 				      struct iio_trigger *trig)
 {
diff --git a/include/linux/iio/trigger.h b/include/linux/iio/trigger.h
index 56731365a8f9..081febe21690 100644
--- a/include/linux/iio/trigger.h
+++ b/include/linux/iio/trigger.h
@@ -155,6 +155,26 @@ void iio_trigger_unregister(struct iio_trigger *trig_info);
  **/
 int iio_trigger_set_immutable(struct iio_dev *indio_dev, struct iio_trigger *trig);
 
+/**
+ * devm_iio_trigger_set_immutable() - Resource-managed iio_trigger_set_immutable()
+ *
+ * @dev: device to which the lifetime of the immutable trigger setting is bound
+ * @indio_dev: IIO device structure containing the device
+ * @trig: trigger to assign to device
+ *
+ * As iio_trigger_set_immutable(), but when @dev is unbound the trigger is
+ * removed from @indio_dev, it is no longer marked immutable and the
+ * reference to @trig is dropped. Intended for a driver setting its trigger
+ * on an IIO device provided by another driver. The caller must ensure that
+ * @indio_dev remains valid when the action runs, for example by calling
+ * this after obtaining the IIO channels with devm managed release so that
+ * they are released after this action has run. Any buffer using @trig must
+ * be disabled before the action runs.
+ **/
+int devm_iio_trigger_set_immutable(struct device *dev,
+				   struct iio_dev *indio_dev,
+				   struct iio_trigger *trig);
+
 /**
  * iio_trigger_set_default_immutable() - set an immutable default trigger
  *

-- 
2.56.1

