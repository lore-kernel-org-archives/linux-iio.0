Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606678;
	b=cxMmQ/Om4NGIIgFFCIS+YeVY4IoSaKkBqgljLsRGO0XSh+5ciDzUqqZ1eOcXBIaNavFQ
	 VDn2U5JiUOMdr9MQSLHzuwDiqPjloKMGF7s5geM65XNPwUdaH7dlk2L7SBBOdC9t7C3Yv
	 SxBd2St75ISYtQFl4VbXg16zR09Y8Cj2Rj6Tz7sCJf+4KuLLwl4bdWnzVcuLOMiDWwZgd
	 udYnIvSH9taHMmUNwm40Dp6SAIOq4tfNh5pwduYoR5pgkcKF71+4eNnasTkyL/3waH05g
	 eTUoVlABmfQoO+UY34Fv9tS46m1zsz4Egl3JNhBCmYIR/DH3VXB06996Q3B5kPsecWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606678;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wV8e5z/Kch4MIK8GVFHT9ZXEaG46A0bLbRYc3ds2pM8=;
	b=kDPqruuPGyLtDGEZNvG2M20ittY35yjtqbcNusOBSXFEacrzaqI4XpfZMoBS9MAkdUG2
	 5AX0v0DukEI3eUk9iRiYy47nKk42CBtsqUsn6M+G263B4N507YNyFgnvkrSbVoqVK8h1q
	 QMZaxgdCHdIT7txFWMUE+AV7suypzIeFLX7Rz0gFP+qAawZVH0zi0efT1+Z66rqSf4gIV
	 GaYNIRlK/qA7KGp0QDiNLiISRxYvlwHk6aU6/Vl4x78RD007EPgs9pD130v255zzlsNHi
	 Kl0qal1A47XQIhx8E6dxw3kcZiNGOLGld2HXsaXj0lKjOfHxz22pWTYloFnR3FK+r/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b="hyn/6M1p";
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ggDuXGPH;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8424B606A6AF;
	Fri, 18 Dec 2026 15:10:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8424B606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=hyn/6M1p;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ggDuXGPH
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEfcxd3322535;
	Fri, 18 Dec 2026 10:10:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=wV8e5z/Kch4MIK8G
	VFHT9ZXEaG46A0bLbRYc3ds2pM8=; b=hyn/6M1p/EVN7jF5/BR27MZQeEJ6XQm9
	oRALxpQ7wmDcXdiwwqK/TrmzUXQwF2AHucE8lyFYa5PDZfqSt75SZL+Vf/qExPJt
	S0NfLPjnSgBAfPKx2X/D7d2NjMbYH0zVlSC3TcRrJ+SCttmjM+Q6k3OlXzE7SGmp
	u8w0kQ0BUjkdQbKj+Z05/knzbOeNOLZJjfVSlmtcX2Spv5BmZiuQhaxpTahIkzUE
	0X/cX7v9bt7hfR6IntLV7+7DhuyBuUlNQaxptKb1zJ4bgNHqfVLSIQqDvs7/ZXvH
	4FfHBfcwPyFDBNBOFC8gH1MiV0Ri5GpqEMpp5IBH/iZBHPUNycKxIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=wV8e5z/Kch4MIK8GVFHT9ZXEaG4
	6A0bLbRYc3ds2pM8=; b=ggDuXGPHJTuUGTIrc+0+ewU6gz+6IdS92bvZn+TXDdh
	KEY5AB2iZnmuh4fS4dm38OxzYe18PHN6ZNQXn6m4KYJH0c7+q2Ipkj5VqAy2ONFs
	HjDogI37St+COpAbwNa4xrXE8yPrjYaUljUBBx7rIzOc0H60MpcVjpIyvtD1ZN9U
	8VDxrsiB0rLlxwJ33BIvdLR1MmtzawDVZlBRZ2j8YWajrrVtWyxhbXBa8ZgZapKy
	w4++wIYCaEomGBGdNK+qa3LXW+zshyuCa7SZH0lcpwOnWNnP8XLPH1rjyj8vQjxg
	vjuNFp1AcX43wyvvA19Ew5akg9YLTgMcG8ofJOQNiVQ==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jm5pp2g3v-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 18 Dec 2026 10:10:43 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BIFAgKA032656
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 10:10:42 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 18 Dec
 2026 10:10:42 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Fri, 18 Dec 2026 10:10:42 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BIFASUa011050;
	Fri, 18 Dec 2026 10:10:30 -0500
From: Janani Sunil <janani.sunil@analog.com>
Subject: [PATCH v3 00/21] iio: adc: ad4170-4: Fixes and
 AD4171-8/AD4190-8/AD4195-8 support
Date: Fri, 18 Dec 2026 16:10:20 +0100
Message-ID: <20261218-ad419x-release-v3-0-8c0cc98464b5@analog.com>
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
X-B4-Tracking: v=1; b=H4sIANxMJWsC/3XMQQ6CMBCF4auQrq3ptB2krryHcVFggCZITWsaD
 OHuFlYa4/K95PsXFik4iuxcLCxQctH5KQ91KFgz2Kkn7tq8mRSyBCkUt60GM/NAI9lI3ChEXZe
 iM1KzjB6BOjfvwest78HFpw+vvZ9ge/+mEnDBocJTZWsUKPXFTnb0/bHxd7a1kvzwIH68zL5DE
 BpQGarpy6/r+gZBErYd7QAAAA==
X-Change-ID: 20261203-ad419x-release-93554b60f924
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof
 Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ana-Maria
 Cusco <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797606622; l=6675;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=Da0P2NFKe+baYII11S8uB8I9R2XYYm/Z+D/wYhXox/g=;
 b=NdY2zeL6TJztAvEFirrNsYSVeElWOhc/uJNZad0THrQnjW2ZzD2+9Gl+6jZ1eZl3zb5tLtAWD
 kodJAmnrUqUA6jGMKkOZSlo3egkjdYxbJqdz0YOzqVho8K2KZ5sTWLk
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX6nUS1bh16RYi
 K/cz+pkHYQuAUR8IE3tl0rr8H9R+/Q8mP41J28pVN7KmV1jYIhY/lKQBtIfG6t0c0vhEfp4gXaV
 5LfXx7uYzkgV3+0nbv9Doloj7OW6MPSccd9zzBwJNnso+M2O2oLp
X-Authority-Analysis: v=2.4 cv=BsYIUoX5 c=1 sm=1 tr=0 ts=6b254cf3 cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8 a=J4P_ULNsGwzh8v7ikFgA:9 a=QEXdDO2ut3YA:10
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: Tav3rNtS79HcIOqD5EqCMHoHY8xKVz-V
X-Proofpoint-ORIG-GUID: Tav3rNtS79HcIOqD5EqCMHoHY8xKVz-V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX2KPL9sKRltJz
 JxIJ/giukM/GgerfwGLSvTu3qWs9zjXLDIlTeAhtnWkiED6d6tNH/oTCJJipD4wOROyNwN9S2dO
 3Ozwkw06Q4+gOaJc+eQDvVh4cy/vOTqP6aQUpqvf5ZA1zICzdVHzT+LHT27h49kQE/ymAdHIk2X
 Xw6quyw1Y2cA9F0has327C81rPo0fEs92bpskuz2F+YJrjVDvxUjbjZUR5aO5RrM7emJT7XC85z
 3GfvYVaxojKt+/QIRyMeC2SKB+l1D64lOg4xTWL1mOwB0qq/BSEirupauO5fD9jEWY+n8QwM1tv
 QlcN0cUMkoY/F9YxPM5M2VtMVGL9vGNPCSnl6q3/+Bmvp6gWdw24fnhHN4Aho5KUkIpT/k9g2yj
 lnAFgcDPr5L93Wx4bkyfKWCRZ+QWAbXSNKl14aUa8BvpxZ2DghGeIupGdwFnYVNzu6uRUSWWtMU
 dEwSJyive5PjOUNqgPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 priorityscore=1501 phishscore=0
 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

This series fixes several issues in the existing AD4170-4 driver and
binding. The series also adds support for the eight differential input
AD4171-8, AD4190-8 and AD4195-8.

Datasheets:
https://www.analog.com/media/en/technical-documentation/data-sheets/ad4171-8.pdf
https://www.analog.com/media/en/technical-documentation/data-sheets/ad4190-8.pdf
https://www.analog.com/media/en/technical-documentation/data-sheets/ad4195-8.pdf

**Device Overview:**
The AD4171-8, AD4190-8 and AD4195-8 are 24-bit, low noise, multichannel
precision sigma-delta ADCs with an integrated PGA, sinc3/sinc5/sinc5+avg
digital filters, internal 16MHz oscillator, on-chip temperature sensor,
bias voltage generator, low-side power switches and four GPIOs.

Compared to the 4 differential input parts, they double the analog front
end with 16 analog inputs, AIN0 to AIN15, plus a dedicated AINCOM pin,
configurable as 8 differential or 16 single-ended/pseudo-differential
inputs.

**Patch Summary:**
Patches 1-15 are fixes and are placed first so they can be applied
independently of the new device support:
1. Restrict DAC, crystal, extra excitation current and GPIO AC
   excitation properties to AD4170-4 in the binding.
2. Restrict single-channel, common-mode-channel and excitation pin
   inputs to valid codes in the binding.
3. Allow running from the internal oscillator only in the binding.
4. Fix the voltage bias description in the binding.
5. Fix out-of-bounds accesses to pins_fn[].
6. Fix voltage bias programming and the split-supply offset.
7. Fix the output data rate on AD4190-4 and AD4195-4 (CLOCKDIV).
8. Fix filter_fs adjustment on filter type change.
9. Fix a lock order inversion between st->lock and IIO direct mode.
10. Fix the sinc5 FILTER_FS range on AD4190-4 and AD4195-4.
11. Fix an overflow in the sample rate fractional part.
12. Do not drive XTAL2 (CLK on AD419x) when using the internal clock.
13. Restrict current sources and GPIO AC excitation to the parts that
    have them.
14. Require equal chopped excitation currents.
15. Fix the channel count with 15 external channels.

Patches 16-21 add the new devices and include the nine-pin voltage
bias fix and preparatory changes.

16. Replace ad4170_iout_pin_tbl with range checks.
17. Add the AD4171-8, AD4190-8 and AD4195-8 binding, including the
    AD4190-8 fallback for AD4195-8.
18. Allow voltage bias on all nine analog inputs of the four-input parts.
19. List the existing ADCs in Kconfig.
20. Prepare the driver for per-device pin counts and AINCOM.
21. Add driver support for AD4171-8, AD4190-8 and AD4195-8.

Testing

Hardware testing reported in v2 used a Raspberry Pi 4 and an
EVAL-AD4171-8ARDZ board, with the driver and series backported to v6.12.y.
For v3, the driver object built with W=1 on x86-64 and 32-bit ARM. The
binding passed dt_binding_check, and all 21 patches passed strict
checkpatch.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
Changes in v3:
- Move the AI-use notes in patches 6 and 7 below the patch separator.
- Drop the proposed AD4190-4 fallback and deprecation for AD4195-4.
  Keep the AD4190-8 fallback for AD4195-8.
- Split the nine-pin voltage bias fix, the Kconfig help update and the
  per-device pin refactor from the driver patch for the new devices.
- Link to v2: https://patch.msgid.link/20261210-ad419x-release-v2-0-f51041539ebe@analog.com

Changes in v2:
- Clarify the clock names discussed on patch 1. AD4190-4 and AD4195-4
  accept "ext-clk". The "xtal" option is available on AD4170-4 and,
  with patch 17, AD4171-8.
- Keep the input validation fix separate for backports and retain its
  limits for four-input devices in patch 17.
- Explain the binding-valid REFOUT case and give a voltage-bias example
  for a floating voltage source. Order local declarations longest first
  in the affected functions.
- Calculate VBIAS from the signed supply midpoint for the IIO offset.
- Use IIO_DEV_ACQUIRE_DIRECT_MODE() and mutex guards in the lock order
  fix.
- Move the sinc5 FILTER_FS fix before the sample-rate overflow fix.
  Clarify the original sinc5 minimum and the 32-bit overflow, and format
  both div_u64() calls on single lines.
- Use explicit GPIO range checks and return invalid-pin errors within
  the branch. Use local device pointers in the affected helpers.
- Add AD4190 fallbacks for both AD4195 variants. Deprecate the standalone
  AD4195-4 compatible while preserving support for existing DTs.
- List the supported ADCs one per line in Kconfig.
- Link to v1: https://lore.kernel.org/r/20261203-ad419x-release-v1-0-18578ab50524@analog.com

---
Janani Sunil (21):
      dt-bindings: iio: adc: ad4170-4: Restrict AD4170-4 only properties
      dt-bindings: iio: adc: ad4170-4: Restrict channel inputs to valid codes
      dt-bindings: iio: adc: ad4170-4: Allow running from the internal oscillator only
      dt-bindings: iio: adc: ad4170-4: Fix the voltage bias description
      iio: adc: ad4170-4: Fix out-of-bounds accesses to pins_fn[]
      iio: adc: ad4170-4: Fix voltage bias programming and offset
      iio: adc: ad4170-4: Fix output data rate on AD4190-4 and AD4195-4
      iio: adc: ad4170-4: Fix filter_fs adjustment on filter type change
      iio: adc: ad4170-4: Fix lock order inversion with IIO direct mode
      iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS range on AD4190-4 and AD4195-4
      iio: adc: ad4170-4: Fix overflow in sample rate fractional part
      iio: adc: ad4170-4: Do not drive XTAL2 when using the internal clock
      iio: adc: ad4170-4: Restrict current sources and AC excitation to supported parts
      iio: adc: ad4170-4: Require equal chopped excitation currents
      iio: adc: ad4170-4: Fix channel count with 15 external channels
      iio: adc: ad4170-4: Drop ad4170_iout_pin_tbl
      dt-bindings: iio: adc: ad4170-4: Add AD4171-8, AD4190-8 and AD4195-8
      iio: adc: ad4170-4: Allow voltage bias on all nine analog inputs
      iio: adc: ad4170-4: List supported devices in Kconfig
      iio: adc: ad4170-4: Prepare for per-device analog input layouts
      iio: adc: ad4170-4: Add support for AD4171-8, AD4190-8 and AD4195-8

 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 204 +++++++++++--
 drivers/iio/adc/Kconfig                            |  10 +-
 drivers/iio/adc/ad4170-4.c                         | 318 +++++++++++++--------
 3 files changed, 383 insertions(+), 149 deletions(-)
---
base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
change-id: 20261203-ad419x-release-93554b60f924

Best regards,
--  
Janani Sunil <janani.sunil@analog.com>

