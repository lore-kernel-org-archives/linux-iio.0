Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798473380;
	b=y/JDmzHyQ0wq/Gif34fOnthOP1pV59OTmhe+IUaEyhhcXPKvr5A3ed93xeoMks3ntcgP
	 +rb2897URuEMQgpsIephreWA2+s6r1QI4GNziXGcSTd8UsvvivgBXkjhJ7NXNW69wXxb5
	 pByiPBI0alKSxhFsvHgm2fK7FRurVBl2jLlzLshlLhL1SwtmNwGEzVYc4YT5fWWwZPX1K
	 G9dryJVFIeCTesK3PqIU6xu1baIECwqPK9Bug8zfFhxvRv/o/o0Irymzptn9UfoDK8Bkq
	 i890XznGUpAY/lum+hM4HWjAFvJKVwKH9GJZIlP5SmWCln7BQf+NBgfdLPc+1ULtR1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473380;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yYWmCxDaF1zENtHygh4kP8gBdh1BnXdB7rz4MX58Czg=;
	b=Zkbe01bor6BTe9Vj5kNKykIIMUj0vgT0KIDBLWYBn1j3J47nC97/iNdkiJ0Y541o6Z1Z
	 xVXsjbN1pdfesS+DOqkXA6Pc59aSklACy2zQwEPwJyko8PRo8n5Jvbh03vWwAjbG3JF7L
	 3I9ek7DPr/PJeTlgfWcRbqjtvj/dBtWflbq0UlbzituSjsflkApjSPp0q8vFXM/wf12AE
	 9jAeI2mzsiVIBldIANEFlOHMBRor3tHSi/Ya/7ehqmf74LUOH16XvY2OtnbDQ3ItkDEbO
	 yQW20Zr66HQkUY51d8BGCkPLjJh35z+u59ie5+MOUyGtQS7ZADzHvp4oayGqF3ym8gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZ8qenkt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09FE7606A335;
	Mon, 28 Dec 2026 15:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZ8qenkt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798473379;
	b=YqRD+o/IgQ8JG302gfLPAWH7iOnL/kv27gj96+Qzidwp0oTw1Tx1TsHg9b1Vv3Fk+Bat
	 HYfRYJEkUH5S8zh81gus41Nu5m7sxuJsKhuwZQL+sE41ESZQlXpXGq7L0UjOushCtukjm
	 OAAJXTJYx+XppvOZqfk/0EWFJ4CiUxBIUaiK/7E3pKbc8wcvnzWaAD5gsGtKBnK97YtG7
	 hytI8bBxDYiwJaMvrka33u2Z+ty+c+NpkwNfaCTORmWGfioSYYUNcORAx8Uiwav88lbmY
	 0SXkp1jO0sTk/9EQRVhSPYMkC48geqDdV+PSsF6jHou0XBNE9KHxe75EVCvW+sY7PiA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473379;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yYWmCxDaF1zENtHygh4kP8gBdh1BnXdB7rz4MX58Czg=;
	b=TeQsWCchn5bhsa3tPVqxwvGk8f6eDs50Bjh3/UMlNIpquRn3e3L0yZzUkHC2jugOyYKl
	 q8zToHW1STZ++YBl/l/NhXMzUDPOawA07zow7gYWZOU8fkCgfvPAzOIcC6OswoBAdkP6R
	 kmET65GnTpav7fj6L0lp2hb10q6gqt1ypMPzmDCbLyo7sWgcAjl84Qxan6HUo0Dn6vurt
	 r53MdaU1G6PPituowkzaAQ/qEDSDaXKI8+Z/mqk3zRBe+nRHzbc2lV6lDa55DETLa9sNa
	 BBBcqsaHq4wHVstgO/VovFPUHWBAWiRDFx2q4iZHPo42zNYoyif/9ttlkp73OJJr89w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39A861F000DB;
	Mon, 28 Dec 2026 15:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473379;
	bh=yYWmCxDaF1zENtHygh4kP8gBdh1BnXdB7rz4MX58Czg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oZ8qenktc027eJ+XYeuPGl9NQ2KK51e9uVd4eoUHPnw/Y2DOb0ghqALxXWdJbQIdJ
	 1cobieo4E6DFSvnSew3V9ZEsr+6ktEEmjh3TXLJjagzFark8V0+eP4836k/AZqDwOp
	 Eyx1CJXKDFK2XDPEKvbc6kjllIQYnxJJLQ8OOhZhXhud4XrHRD0o12RYz0ag10oyOJ
	 HYB0L9wCPGcbVdbMOrCLkCdNMh/M9RaV2K5UnXKvNOO8FCAfgme6EYDcMF8IVFkYdd
	 y9ESIdrIgRguYwo/rI0oDai4UrbBE4e0ZrQLqliPDBCNgDZqe92/KTfM8DqBPL6WKI
	 jI/BbePEY9Wxw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85BAA583A4;
	Mon, 28 Dec 2026 15:56:18 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 23:55:58 +0800
Subject: [PATCH v2] iio: adc: qcom-pm8xxx-xoadc: Assign amux_ip_rsv for
 parsed channels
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
Message-Id: <20261228-lumia-02-xoadc-rsv-v2-1-52a1544a7177@gmail.com>
X-B4-Tracking: v=1; b=H4sIAI2GMmsC/22NwQ6CMBAFf4X07Jp2UwE9+R+GQ2kLrAFqWmgwh
 H+3oEePk7w3s7JgPdnAbtnKvI0UyI0J8JQx3amxtUAmMUOOuUBeQD8PpIAjLE4ZDT5EUDKXiKr
 URtYsHV/eNrQc0kf15TDXT6un3bQvOgqT8++jGsW++wXwbyAKEMCvF67KQjbG8Hs7KOrP2g2s2
 rbtA/0mA9XGAAAA
X-Change-ID: 20261207-lumia-02-xoadc-rsv-a46422a8cd4b
To: Jonathan Cameron <jic23@kernel.org>
Cc: Andy Shevchenko <andy@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 David Lechner <dlechner@baylibre.com>, linux-arm-msm@vger.kernel.org, 
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798473371; l=3065;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=hjog4UQDYPZjb6mqDlxjXRdIcAm0tRFoGYeApDFN+X4=;
 b=6qwJOisl0ZFSsWlQem8I234vY29CyGoPqDTi2AQk7Pn0GrSCBbP/fQLsi62Ugqda7NPa97ebH
 ReAYcfrUZ+jC4hfR9VITt3vZmSyaV1kxdd5bYcyKShWXSnm6lHx4fKu
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

pm8xxx_read_channel_rsv() uses ch->amux_ip_rsv to program the
ADC_ARB_USRP_RSV reference selection bits on variants without
broken_ratiometric (PM8018, PM8038, and PM8921), and
pm8xxx_xoadc_parse_channel() validates the optional "qcom,ratiometric"
property into local variable rsv. However, ch->amux_ip_rsv is never
assigned anywhere in pm8xxx_xoadc_parse_channel(), leaving it stuck at
0 (AMUX_RSV0) for every channel instead of the channel table default or
the device-tree override.

Check for "qcom,ratiometric" with fwnode_property_present(), propagate
any property read error, and assign ch->amux_ip_rsv to the validated
override or fall back to hwchan->amux_ip_rsv when absent.

Fixes: 63c3ecd946d4 ("iio: adc: add a driver for Qualcomm PM8xxx HK/XOADC")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with investigating the
PM8921 XOADC miscalibration and drafting this patch. The v1 fix was
verified on Nokia Lumia 1020 (MSM8960 + PM8921) running Linux 6.12.
This v2 was compile-tested for ARM.
---
Changes in v2:
- Check for "qcom,ratiometric" with fwnode_property_present(), propagate
  read errors, and assign the default in the else branch (Jonathan
  Cameron).
- Link to v1: https://patch.msgid.link/20261227-lumia-02-xoadc-rsv-v1-1-0950a874fdd0@gmail.com
---
 drivers/iio/adc/qcom-pm8xxx-xoadc.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/qcom-pm8xxx-xoadc.c b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
index bb86b2f3a..482f4651b 100644
--- a/drivers/iio/adc/qcom-pm8xxx-xoadc.c
+++ b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
@@ -742,6 +742,7 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
 	const char *name = fwnode_get_name(fwnode);
 	const struct xoadc_channel *hwchan;
 	u32 pre_scale_mux, amux_channel, reg[2];
+	const char *prop_name;
 	u32 rsv, dec;
 	int ret;
 	int chid;
@@ -781,7 +782,12 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
 	/* Everyone seems to use default ("type 2") decimation */
 	ch->decimation = VADC_DEF_DECIMATION;
 
-	if (!fwnode_property_read_u32(fwnode, "qcom,ratiometric", &rsv)) {
+	prop_name = "qcom,ratiometric";
+	if (fwnode_property_present(fwnode, prop_name)) {
+		ret = fwnode_property_read_u32(fwnode, prop_name, &rsv);
+		if (ret)
+			return ret;
+
 		ch->calibration = VADC_CALIB_RATIOMETRIC;
 		if (rsv > XOADC_RSV_MAX) {
 			dev_err(dev, "%s too large RSV value %d\n", name, rsv);
@@ -791,6 +797,9 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
 			dev_err(dev, "%s invalid RSV value %d\n", name, rsv);
 			return -EINVAL;
 		}
+		ch->amux_ip_rsv = rsv;
+	} else {
+		ch->amux_ip_rsv = hwchan->amux_ip_rsv;
 	}
 
 	/* Optional decimation, if omitted we use the default */

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261207-lumia-02-xoadc-rsv-a46422a8cd4b

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


