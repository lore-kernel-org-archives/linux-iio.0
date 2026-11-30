Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997634;
	b=ZSS4XRTMBeqBR2iI7ZcQrYfSSPOpzDWqHRCbrUkg9QAlF0HvcLJhFPsXpxIM0pEZ4Vf7
	 cztadpbmFThaKT2bmHP/qNMu0BWcj34S8ZYncYvBVIbl9I6l4QtQaI9CmUpboaIAfKs16
	 DQ80Zt5r+P5gvVJa4uJCWz1kaDP3j7VV5cMpPZa6KP2Pc9XbTcqidNDCdfHritdYUxaaq
	 pYXN+xO3AHW6JR7Xq+asgknDhVAWxI4/+eBHcJE8PIWwAkhUDMTp4gDlM11wbWzYX16Pk
	 +zCb+TYddT+kJDyCfji+NY6f5It0j15imLXChwA+foR9pfr3cUpbpcBS+qZP/67qa8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997634;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XgW1kJJuL619u8zo0WcdwQecGIiqhpkWlkdtScYmzhE=;
	b=bR8+BzLiu1ZdtcTe7OZiLN7Pahri+xm9KOFaRcqzMI0zC91U4x+3BGe+Z02o92oaBp3/
	 F0jFZSqm6342KFcx68fyl0t3tVh3/q0g3nEIWginlALy0pMa8iyXMMgHc5o+aElF4Mpx8
	 21ut7t8ooJ3INh8M3qswPRPGoc6n7y4d2Jx+oRobqWCdBwV8VIErIAeWdmQr3p+iWrJnL
	 6zerp52ENCCOnT1s+xk+pjuMLoRd9pNsiSE1ggO0T/e/ygLNYeTtJrEPuSOd08o/vYaiu
	 oIWkzrW8/7oNq1GajjBlb1vvr+8dsc1jOXP+ik433FmA7+jbxrN+AoQpVN+F6Da9pJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQlK9mIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4EE7606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQlK9mIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B161F000C1;
	Mon, 30 Nov 2026 00:13:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997634;
	bh=XgW1kJJuL619u8zo0WcdwQecGIiqhpkWlkdtScYmzhE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=LQlK9mIS/y4M9hKuwdNwfyzCZ9mmD+2aAf4bDnjay4zMpzFGFqokL8HP/2Q0tXoLf
	 l0sdtWxVOANm8TAmjxbDzsyJzLPLHH9XrecjGaHrj/KJuigQCfa4OtfMSjlDM7OzDy
	 O/1hqi/pevVN6s/WOdlGPXJVlbMrhVZHrVQA/3CxHwKwWhN5oMdff6g5tqmwR/CoHg
	 3JrNm6mq+k0Hrr7Faa4MulyBCnQoDw1P/omUV6M+b2S2SvRvsND72rkO685GBLUzoj
	 wZm+9DS48kdxjKf/2sHrcUEv6PBQ52wpzM7MQwctMUuf9uaLwiZO4u808ewAp4br+7
	 mPwGlDKf9rvsg==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:30 +0000
Subject: [PATCH 05/15] iio: adc: ad4691: use
 iio_trigger_set_default_immutable()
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
Message-Id: <20261130-messing-immutable3323-v1-5-f44aa3082603@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4233;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=5wd3J5LCZfBuCRKbj7QIeavTmKHFbHRcZl6qV6vrOHU=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wXdH9n8354iSGTYbB+I/kW7Lu1p6MGRZd6
 sdw7yWRz8mJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiKe+D/0aLsst41GqNJ5+3lR4ctOSme0wlb0o9PzVrPQPm5JaX3K
 lz6gdCINLs+dmGUnG+kV68jNo1vSIGkDAV22d6+ZrX3x6Mq795YCgEHIok1o5o92+CIqZVjfZiU
 tO3wmQvUTMqjpStOQ309wqomr03dVUSTvVXvtyCKG/7cOFHgyNyK0+/qHpdV3vLhrDViudFjbCW
 3p1d6Fh9WSYLDCjrEvbLgGqcArL/ZxTo3NDgj2PNXGy6IlyzwRRoqFteQaxnWNHEOvF31U4UNcx
 /XPeTFqKUfkkLcWEU08dCk+cl1VDb0NCgiJWZiEf27y3fR3X7OpE4HwBzwo7aRdGeqlYLXlAoIA
 cjJxPInFOGPW6zwMasJqyGeFFBgfAnBGC9dQJEPga/JahXN7W/GHMs17/W326KHyZVPDKmlYz29
 0VC3fZQI4gujHLg3w3CAp8t7dYPV71o7Yfc2oCWcYGMpbYobIvQqL4sXDZ3A04OnHOWQ+PmccrS
 SdvtgW03AxLyCgZZq/PzeKNQl7GXjaBxzpF92wxbUXMCWparnNjy0kDxSCmVSR+W2/2GXpZJydI
 HvuVOSUA6uGLytNn9bSFdSouZgugDKKSCMFprI8vy+3zz7jHtWWcP2W1k+DKXeZx8II7dxJaV/3
 Wtl3Mz/NybFvlAsPv4130DagReXPDthztv/k61Q==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Use iio_trigger_set_default_immutable() rather than taking a reference
to the trigger in probe(). The IIO core now takes the reference during
iio_device_register(), so it is not leaked if probe() fails after the
trigger is set up.

In CNV burst mode without SPI offload the driver only works with its own
trigger, driven by the DATA_READY interrupt, and used a separate
iio_info with iio_validate_own_trigger() to enforce that. An immutable
trigger gives the same guarantee.

Dropping the trigger_validate() callback makes the two iio_info structures
identical so drop the duplicate and move the set to where the code
paths are shared.

Potential userspace ABI impact. Previously in CNV burst mode the trigger
could be cleared by writing an empty string, or any name that is not a
registered trigger, to current_trigger. That now fails with -EPERM,
as does selecting a different trigger, which previously failed with
-EINVAL. Writing the name of the current trigger still succeeds.
Whilst unlikely it is possible some userspace relies on this tear
down behavior.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/adc/ad4691.c | 34 ++++++++++------------------------
 1 file changed, 10 insertions(+), 24 deletions(-)

diff --git a/drivers/iio/adc/ad4691.c b/drivers/iio/adc/ad4691.c
index f63a68a009f8..40aeec52181b 100644
--- a/drivers/iio/adc/ad4691.c
+++ b/drivers/iio/adc/ad4691.c
@@ -1613,23 +1613,7 @@ static irqreturn_t ad4691_trigger_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
-/*
- * CNV burst mode: only allow our own trigger (driven by DATA_READY IRQ).
- * Manual mode: external triggers (e.g. iio-trig-hrtimer) must be allowed
- * because manual mode has no DATA_READY IRQ to fire the internal trigger.
- * iio_trigger_ops.validate_device = iio_trigger_validate_own_device is
- * correct in both modes — it prevents other devices from hijacking our
- * internal trigger; the distinction here is only for iio_info.validate_trigger.
- */
-static const struct iio_info ad4691_cnv_burst_info = {
-	.read_raw = ad4691_read_raw,
-	.write_raw = ad4691_write_raw,
-	.read_avail = ad4691_read_avail,
-	.debugfs_reg_access = ad4691_reg_access,
-	.validate_trigger = iio_validate_own_trigger,
-};
-
-static const struct iio_info ad4691_manual_info = {
+static const struct iio_info ad4691_info = {
 	.read_raw = ad4691_read_raw,
 	.write_raw = ad4691_write_raw,
 	.read_avail = ad4691_read_avail,
@@ -1841,7 +1825,6 @@ static int ad4691_setup_triggered_buffer(struct iio_dev *indio_dev,
 	else
 		indio_dev->channels = st->info->sw_info->channels;
 	indio_dev->num_channels = st->info->sw_info->num_channels;
-	indio_dev->info = st->manual_mode ? &ad4691_manual_info : &ad4691_cnv_burst_info;
 
 	/*
 	 * Manual mode relies on an external trigger (e.g. iio-trig-hrtimer);
@@ -1870,7 +1853,14 @@ static int ad4691_setup_triggered_buffer(struct iio_dev *indio_dev,
 	if (ret)
 		return dev_err_probe(dev, ret, "IIO trigger register failed\n");
 
-	indio_dev->trig = iio_trigger_get(trig);
+	/*
+	 * CNV burst mode only works with this trigger, driven by the
+	 * DATA_READY IRQ, so make it immutable. Manual mode instead relies on
+	 * an external trigger (e.g. iio-trig-hrtimer).
+	 */
+	ret = iio_trigger_set_default_immutable(indio_dev, trig);
+	if (ret)
+		return ret;
 
 	/*
 	 * The GP pin named in interrupt-names asserts at end-of-conversion.
@@ -1935,11 +1925,6 @@ static int ad4691_setup_offload(struct iio_dev *indio_dev,
 	else
 		indio_dev->channels = st->info->offload_info->channels;
 	indio_dev->num_channels = st->info->offload_info->num_channels;
-	/*
-	 * Offload path uses DMA directly; no IIO trigger is involved, so
-	 * external triggers are not restricted (no validate_trigger).
-	 */
-	indio_dev->info = &ad4691_manual_info;
 
 	if (st->manual_mode) {
 		st->offload_trigger =
@@ -2038,6 +2023,7 @@ static int ad4691_probe(struct spi_device *spi)
 		return dev_err_probe(dev, ret, "Failed to get SPI offload\n");
 
 	indio_dev->name = st->info->name;
+	indio_dev->info = &ad4691_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
 	if (spi_offload)

-- 
2.56.1

