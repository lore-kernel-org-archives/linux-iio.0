Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798308277;
	b=bF8feopi4fXFu7AsVjg3bBLCq5lJB7Rbwma0u3x1sWy0NSerO23v7AZ6Dkh7OPIwrN89
	 ZIPrMjFXsS0/LwsO5PVK8CujieCWeTUOEA+AVeHs6SbGDJpPhZm6VxBqV0hDjNEQ6Uf88
	 4p0uLAAck/MKX7wyAdPXO31Ll5QBfbjd0LQpWCXqVUqBUST5Kh6I13hyINZ+pfvV4Cjh2
	 TxNySUcAozbTOylSsLC52tcZGx3e6jF+YUUuTn1c/WojHHfq6sQWptQl7764rEI9ojFnr
	 7zefRYHsHGprsWUiErBD/NEWR+xX1H8DieomG9gRGIGlYl9gxkZRuvf7JTWwb59P6mQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798308277;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u3GpWzy8ve2H/FqocbAIsMXZxuHNaRguG1nwblt8wH4=;
	b=qmgNZl2hISFH4yejrQTAHvEvNthOLyF4iaaHMooC/QwaDZktLQ4pF+UmepSuxWvkr9c6
	 8SQClGIfEc4VGVChU7c4Z/dZlKYqHfLGcE0XhIbdKK9oi6y9hfAJSfooe499KlPYKSkCP
	 mILqbwpnDOcUrMNQ8ZpM6Q8/TF+YYa9cuwxQcAPWJuPURuwMmRTqU1g4fGsYB707BfruD
	 xNCdjwG3K0sgca1NbYse4iBGJO22wZtsZ2TPVc92m1082hgTSJu3afzr5OHLT+NWd5Mqw
	 kNb1K8CcdggqMfEwyQ5lI57s+tHtZrxUDJ1wRTalU17fk+vfiovneX4y816wUf0qhwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aC6psQ6q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0BF4606A31A;
	Sat, 26 Dec 2026 18:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aC6psQ6q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798308277;
	b=BoX5FPvyhAqr/FjvSn3nk5myzeuZfGGlZlYnfLMfpLWlViWSKBB8OjrgmgW2kI+YzIBK
	 B1E6IUveNmB8ZBxrZ08REf+eOkplDUgUyXG4T1gTVcIYKJTM189Fhc1DsWVBA/yYQcCJ/
	 RJMzygJ/8busLpLrlsOodBXDWIDL46B9vHst5H6pukCZNti8m4Ko396TmSFEkrRZP7q9T
	 4RBeLlPeY4voG5CZiZE/u80ZGGnpSZsv3R8RcD+d5N9iJNeYIIFgv7FalBTq+Adjh8rVL
	 FBNRT2YOaEF/EWrDCYlcVixZ5o8s/UsN2memoWy/ZyX6rVir8E0n8IsgAI6MexhA9Eg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798308277;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=u3GpWzy8ve2H/FqocbAIsMXZxuHNaRguG1nwblt8wH4=;
	b=mzk+cj4RP7zZGWRHEiEfqb2eFfE07fExMKGt1xmtsIhjv5l5eJoGDWXTJ/60ZnzyqS5w
	 o/O9hfhsF/gD4AqUZWfDgc2wM+BgUxE9mvz8W84mDaDDUJ7ECVwVhBkVT04nT+ZGrmQRY
	 UrOoqgPFA66PXIelFWFs2HxPydzoEv4tnjq3WbU7pL2irj+f/Ca75nZxi6DkjDvQmZ5Eq
	 cS17DxO0o2ZvAUk0t+qjnmdG5oPyGohSSnlrwQuRFSBJkX6mopm+jF1mLMInoDYJDoN/y
	 OecTZLzNTRYjbJvJv9UQIN/HK5a/jXrvnC/1cmiwfW6hEJjM8mGjrGHOonirron+dQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2FED1F000D9;
	Sat, 26 Dec 2026 18:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798308277;
	bh=u3GpWzy8ve2H/FqocbAIsMXZxuHNaRguG1nwblt8wH4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=aC6psQ6qbYPbwp/x6rjMeaCHHadYtblUtErirRi2Hm9r0CJHALhk4pSgGK6tNKMls
	 72OuHMb0QWcTLWmJkX53xYkxcqvtBxjQwxl27yMGjK+GW+HAKFGC2gLiCvBAm0uOEs
	 5yA+urM3MysSSjr5A7UDystlcEV43ZP4l194qhLaSsInRbz3drnLuOoQgyXIb2i3jm
	 88FEh47HNFTUnXBezhQH76fMU96cEJ0r5XGwVFqd4gks7DVp7PFaNMfuAxZhvFpXim
	 6w81bYP5Tda+uBzNSMRQ0iYbdkblNQjaUaNYc6RkyBA8xBhu0CEEkFL2p5vOgX5fsA
	 JQ/AMe/Uh6HRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 63B2F57DAB;
	Sat, 26 Dec 2026 18:04:36 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:04:34 +0800
Subject: [PATCH] iio: adc: qcom-pm8xxx-xoadc: Assign amux_ip_rsv for parsed
 channels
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
Message-Id: <20261227-lumia-02-xoadc-rsv-v1-1-0950a874fdd0@gmail.com>
X-B4-Tracking: v=1; b=H4sIALEBMGsC/yXMQQqDQAxA0atI1gbGMGjxKqWLOJPWFKsyqSKId
 +9Yl2/x/w4mScWgLXZIsqrpNGZUZQGh5/ElqDEbyFFdkWtwWD7K6Ai3iWPAZCuyrz0R30L0HeR
 wTvLU7T+9Py7b0r0lfM8THMcPCHzejHYAAAA=
X-Change-ID: 20261207-lumia-02-xoadc-rsv-a46422a8cd4b
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 linux-kernel@vger.kernel.org, David Lechner <dlechner@baylibre.com>, 
 linux-arm-msm@vger.kernel.org, Andy Shevchenko <andy@kernel.org>, 
 linux-iio@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798308275; l=2262;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=+aWNADxt/9kmOs8SQbBCt/XylkrHCApyzjZ9DWWajMw=;
 b=MMIzvPNBExpuUkG6cy81LAERofIjN8AlifpPAAEG8vS9C3wUHzoQ8YK0BSQ5OvwkVrooKOUjE
 p1L22TMCr4hAu4qVLLkWdzdeAVCcy6RlvSGOLJmeQIcuiwOYFJ5tJMi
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

Initialize ch->amux_ip_rsv from hwchan->amux_ip_rsv and update it with
rsv when "qcom,ratiometric" is present.

Tested on Nokia Lumia 1020 (MSM8960 + PM8921).

Fixes: 63c3ecd946d4 ("iio: adc: add a driver for Qualcomm PM8xxx HK/XOADC")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
Base: linux-next (next-20261221)

Tool disclosure: an AI coding assistant assisted with investigating the
PM8921 XOADC miscalibration and drafting this patch; the fix was verified
on real PM8921 hardware (Nokia Lumia 1020 RM-875) running Linux 6.12 and
rebased onto linux-next (next-20261221).
---
 drivers/iio/adc/qcom-pm8xxx-xoadc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/adc/qcom-pm8xxx-xoadc.c b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
index bb86b2f3a..464f84367 100644
--- a/drivers/iio/adc/qcom-pm8xxx-xoadc.c
+++ b/drivers/iio/adc/qcom-pm8xxx-xoadc.c
@@ -776,6 +776,7 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
 	ch->label = hwchan->datasheet_name;
 	fwnode_property_read_string(fwnode, "label", &ch->label);
 	ch->hwchan = hwchan;
+	ch->amux_ip_rsv = hwchan->amux_ip_rsv;
 	/* Everyone seems to use absolute calibration except in special cases */
 	ch->calibration = VADC_CALIB_ABSOLUTE;
 	/* Everyone seems to use default ("type 2") decimation */
@@ -791,6 +792,7 @@ static int pm8xxx_xoadc_parse_channel(struct device *dev,
 			dev_err(dev, "%s invalid RSV value %d\n", name, rsv);
 			return -EINVAL;
 		}
+		ch->amux_ip_rsv = rsv;
 	}
 
 	/* Optional decimation, if omitted we use the default */

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261207-lumia-02-xoadc-rsv-a46422a8cd4b

Best regards,
--  
Bin Kong <0x200kb@gmail.com>


