Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997631;
	b=sJIYkKbAZViE+V3/fXfMXW6C10NkS9mfvlH7idw9/nmXowhOaHHyRYA1e10gBcriXWa/
	 f1HFhtSyvTFGKBOhacNeoswBGqixZdeXfOfSOQdOqhelukAAt83Iz5Miz2A1xwOxFVV3q
	 kB89sl5auvSi+fWTrNlcQ/Ox1I+c2/R9lXWbKX7TfM9pPOYAP57UnQZoVkvFo/HFtgRzM
	 Hc0Ojr1d9LTvP2XCFSEnvzpsiKNSp0/8OBKf8ttCrOigwkvZZZ9qjEYi1P/NC4TIr/P6h
	 s+SF/tRaZnnlAhPMwyocRB/KJPYUDUcZRsoYsQUo/0GrNoqSZsZ3KokyB2t8/vYGaWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997631;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xg91b/HetvZef82/DfKgPfU5xQctIQrJosqbM4x3dBA=;
	b=pDnYORjfFAZGqoCQ2VHg8HLQdJmbZsCVmyrq4hCfv4fd0W2T4qfsCFyPKV/F96CYsx5K
	 XNryYBeBeo6kxY6BAtycVwqMMGF1oldxfTmZan99UM5zZIWPZaVjnkC8TMcWFzOqIEc7+
	 KORIgUUi+wa0HPDIelZLAM46NnH9mgggbgHW/oVaf7Lgj3doyLpz310GyJCGvyGAwrepr
	 vcEm0DQLfmAT2hIkHElNic48/9uh9eXMfdWt5E617JvMH6WWNRAU7pLRQsbyHzj3neKjw
	 +VHeEQxgPV3spmg6llGUkZrIsiZ6qjR5BVT64DCa9TnLBd8DurR7F86vafWulBHlo0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWxsKj76;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239A1606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWxsKj76
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788051F00896;
	Mon, 30 Nov 2026 00:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997631;
	bh=xg91b/HetvZef82/DfKgPfU5xQctIQrJosqbM4x3dBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lWxsKj76pPNOZcz5/K4o+94UqeejI27GbX2gYmcO/4MBghDnTUuS6vwtBZiCHt38g
	 6S98SV7441+egNzdYh/pG6yK9I3GjZ4p/7VYD0y2MXqNpiwp9WOsCX0gBifOjnugQf
	 7oHM8doXddQwCSwGzCrhCG8LlF3tXkWhaZExWazg1HJ+wFNt/NAVDAmyOOrfVtJBzo
	 00/Df5I/f5sfJlZe0fm40op2C+4b8sjEAVDIlwqotWxkmsrqnTJTZiEUQ75EpCiaco
	 wk2ocsVKsl2rq/5rH4F7wCTzY6LYRIYjLYncd+4Dr4WrdJIFDLFSOmagHTo0702zml
	 uTY2uq3g83KYQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Mon, 30 Nov 2026 00:13:29 +0000
Subject: [PATCH 04/15] iio: adc: ad7606: use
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-messing-immutable3323-v1-4-f44aa3082603@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3733;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=eshjWO4ZhVcc29lvnwsy7o++oSIFXbuxyFVrHbFiCow=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+wiXpZMMmF8K4kFCyTrqAe5FBuGvymgkoGc
 Faz66AkkxiJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/sBEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiLknD/9ywXmXF4Lrfb18CtOu5atAfQiJ5/VTviv+OgtThEwhktm
 2BVMhjkUmn4XiuY2lX9uUNFS9sDW+FBaFGReMSO+8woUnV7UFdNWQ/fyJ9rFjO+tdJkj8TdS4Rh
 X3e7NdsA8AM3D+NVPA+gjrKFNgDeS4Rum7Umuf9iYONY1daNXRS0dbX+Ax1OtHWrG4k345dbw7g
 heie1f7Qsx/YyJIlq01bHhwSwTi4guLuU7w5LzzOkFTKn6fdTOgjR8dHd9OpDNHWXqbs1ChzFb5
 LMsMUuiPo1pcp+n9X8xLjyLJk6pEuvTU4vnEbe+hlDR5rPclNsK6CHaK4ZsPvnU4I0tA1i/cDSu
 5iAOldFFmb4H4UN3a/x5jDODIr7iTcTSaC42t+d99APnqhae/oaEFqKBAwkGgicK/k3JspdUM7g
 KNWK5sEy9vnpd4cST8YTiAAvq4RkjuGIPB/WSlJc1SV7Yd8COHp/Ji0dY86ACKMTAucqzaw6frt
 eskdpybLlArUp90IoOIchsFhzT8+eRw2pcFTWHzYuzckLDnvrpuxeSCMvO3NZjnSbYPmF4JNZ2M
 BKsHk7cMZtvN5TsB41kPBIK75+VPVzFmN1wU5YgYnEepHjq0J7DzxgMv8+cTMMZM+5seg+nmpeI
 dRhxx9iWHEvQJ83gMcytJaLYksfykue+Tr7MjcA==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Use iio_trigger_set_default_immutable() rather than taking a reference
to the trigger in probe(). The IIO core now takes the reference during
iio_device_register(), so it is not leaked if probe() fails after the
trigger is set up.

When neither an IIO backend nor SPI offload is used, the driver only
works with its own trigger and used ad7606_validate_trigger() to enforce
that. An immutable trigger gives the same guarantee, so drop the
callback.

Note that this has a potential userspace ABI impact. Previously the
trigger could be cleared by writing an empty string, or any name that is
not a registered trigger, to current_trigger. That now fails with
-EPERM, as does selecting a different trigger, which previously failed
with -EINVAL. Writing the name of the current trigger still succeeds. As
the buffer cannot be enabled without this trigger, clearing it served no
useful purpose. It seems unlikely that any userspace will notice, but
it is possible something relies on this original behavior.

Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---
 drivers/iio/adc/ad7606.c | 20 +++-----------------
 1 file changed, 3 insertions(+), 17 deletions(-)

diff --git a/drivers/iio/adc/ad7606.c b/drivers/iio/adc/ad7606.c
index 3a941c900f45..d20984e4275d 100644
--- a/drivers/iio/adc/ad7606.c
+++ b/drivers/iio/adc/ad7606.c
@@ -1097,17 +1097,6 @@ static irqreturn_t ad7606_interrupt(int irq, void *dev_id)
 	return IRQ_HANDLED;
 };
 
-static int ad7606_validate_trigger(struct iio_dev *indio_dev,
-				   struct iio_trigger *trig)
-{
-	struct ad7606_state *st = iio_priv(indio_dev);
-
-	if (st->trig != trig)
-		return -EINVAL;
-
-	return 0;
-}
-
 static int ad7606_buffer_postenable(struct iio_dev *indio_dev)
 {
 	struct ad7606_state *st = iio_priv(indio_dev);
@@ -1207,7 +1196,6 @@ static const struct iio_buffer_setup_ops ad7606_backend_buffer_ops = {
 
 static const struct iio_info ad7606_info_no_os_or_range = {
 	.read_raw = &ad7606_read_raw,
-	.validate_trigger = &ad7606_validate_trigger,
 	.update_scan_mode = &ad7606_update_scan_mode,
 };
 
@@ -1215,7 +1203,6 @@ static const struct iio_info ad7606_info_os_and_range = {
 	.read_raw = &ad7606_read_raw,
 	.write_raw = &ad7606_write_raw,
 	.attrs = &ad7606_attribute_group_os_and_range,
-	.validate_trigger = &ad7606_validate_trigger,
 	.update_scan_mode = &ad7606_update_scan_mode,
 };
 
@@ -1225,7 +1212,6 @@ static const struct iio_info ad7606_info_sw_mode = {
 	.read_avail = &ad7606_read_avail,
 	.write_raw_get_fmt = ad7606_write_raw_get_fmt,
 	.debugfs_reg_access = &ad7606_reg_access,
-	.validate_trigger = &ad7606_validate_trigger,
 	.update_scan_mode = &ad7606_update_scan_mode,
 };
 
@@ -1233,7 +1219,6 @@ static const struct iio_info ad7606_info_os = {
 	.read_raw = &ad7606_read_raw,
 	.write_raw = &ad7606_write_raw,
 	.attrs = &ad7606_attribute_group_os,
-	.validate_trigger = &ad7606_validate_trigger,
 	.update_scan_mode = &ad7606_update_scan_mode,
 };
 
@@ -1241,7 +1226,6 @@ static const struct iio_info ad7606_info_range = {
 	.read_raw = &ad7606_read_raw,
 	.write_raw = &ad7606_write_raw,
 	.attrs = &ad7606_attribute_group_range,
-	.validate_trigger = &ad7606_validate_trigger,
 	.update_scan_mode = &ad7606_update_scan_mode,
 };
 
@@ -1638,7 +1622,9 @@ int ad7606_probe(struct device *dev, int irq, void __iomem *base_address,
 		if (ret)
 			return ret;
 
-		indio_dev->trig = iio_trigger_get(st->trig);
+		ret = iio_trigger_set_default_immutable(indio_dev, st->trig);
+		if (ret)
+			return ret;
 
 		ret = devm_request_threaded_irq(dev, irq, NULL, &ad7606_interrupt,
 						IRQF_TRIGGER_FALLING | IRQF_ONESHOT,

-- 
2.56.1

