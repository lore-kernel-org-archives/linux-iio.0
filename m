Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311234;
	b=rLajAHbYIp2pBA6Jet2AFNTf62PuMvUPo/4IE12gLodx9Ij/EIjnpXAh7Zt8Db4SJpDA
	 rXfrdjGZAj7Ikk2+E7uwbQEF0oOP0mGHGEV9k0hxAHJo7qC3zA66QXxOFnrxI7iZiDDTF
	 97jF+Ggo1EdDj7pBBQ1jrDJiJdGqaUQu69y7DidDfyHG1wb2oWFXy95hwqa1puN3ki22d
	 WZbp7Ksa5gFiC3ONdEpSITISpaQ5g0cdFNv+xr5c5Cn7/mBKPara3EZNXMV1bflsnkS8X
	 yEQjOf68Bvj7U/ecH0a8JEzxIJrcSsOK9L83Cs45xhw5ud882gawxxeqyRrw/9KH/Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311234;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+xwsW4sCLkpkbkEYxObY51KphP7bWSVntTap0mAH3sQ=;
	b=JC/N1lMSQ78kB6ZyDIYw0HF+ToC8bBJ2T1Y4vBU2sEdmS2B+fwGgp3TpgboPsBh8/ITv
	 bCCZXqBzf8RU/BDGw8RHvh+YsFKZtSwy722YFsscy/0fILq8c3DGGkcigMFJEN4YB8v6X
	 0Tb4XXt3A29rSmdbhADlY+qQqLpJn071+NfVVaig4kZ0HeooZi1VjqmIyGg/tN4xF5Ffk
	 WSFKUuPVk3QcB6Qt14UlHSw3AnjgdupKy5LLRYPokfWn/knVlEjo0vdTjAiXpCQUX9nr5
	 F+LJfxstF5aYVGDvHDj3xKDV5rsJwuldsYiu4UdR6piM6mVbe0TFomd9DZwWuLlIFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=DEBYeTpq;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=TctcIFDG;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4462F606A322;
	Thu,  3 Dec 2026 15:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4462F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=DEBYeTpq;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=TctcIFDG
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Etkbf137560;
	Thu, 3 Dec 2026 10:20:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=+xwsW4sCLkpkbkEY
	xObY51KphP7bWSVntTap0mAH3sQ=; b=DEBYeTpqbOACoS+I+7XsVr38w5H2hazt
	8upaG7xClU4+R9iLUPEKD6lztQAQn8YFsaCmSdrqDtIOSolWn57bk7SHUhxW1+0Q
	rfDWRsJ7lLAcOnV0EONyIOgkUEST6Z0NUNQ6NSTWjkKUs6y1VglCwSLPtm98wHt6
	9l2gXem/N19eSadjPf2/jijJLavlgGr5G1qJysqULa1OgAvvB21Su0eFLUJt4TDC
	glQGmJ5PLUPNXrFDO4ndo9IG4E0RJVwUqy7ZHzUoR/RCzw8ObtZ2Aq6ak8UC6tT7
	nT2mq57hZfHaJ2frFsffjL6X7A4eqcurIEb+ZHYT0Sx0cZjoVaC2Eg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=+xwsW4sCLkpkbkEYxObY51KphP7
	bWSVntTap0mAH3sQ=; b=TctcIFDGShhx0XsZPzeyJPLs2fTZGJpJetrF+w47c/5
	q/jHh+BxyAsI6kWtlnzY03OgLFugyA4Z6Tq2qbXV2C3OTnPIXS1ARgkUH+DXp+mS
	mwbdy6r/CTw03vLZ9CxmwyNOLZr6/53MwUqAVfgHgQM+7jytX6CibBcWiD3EqACu
	ayo51jM+BQKmszwRIv2LaAVUMpfUe0brGHXUSAPNtASEvFpE8ucpxplbOwYsUXCU
	1G+VL4zjp0Vm2NhYSQ47HgtKROB0Ck5XtOasxKlZd58F+bjm6opYJ3ldWKwiKeEU
	Mi3uURTxSslEqIikZTk2UOzKK0YFQGM2Ht2sHIcEMLg==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jadyk0rus-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:20:07 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B3FK6lf057943
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 3 Dec 2026 10:20:06 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX8.ad.analog.com (10.64.17.5) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:06 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 3 Dec 2026 10:20:06 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 3 Dec 2026 10:20:06 -0500
Received: from HYB-e1y2fvUQ3cx.ad.analog.com (HYB-e1y2fvUQ3cx.ad.analog.com [10.44.3.64])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B3FJrOj030373;
	Thu, 3 Dec 2026 10:19:55 -0500
From: Janani Sunil <janani.sunil@analog.com>
Subject: [PATCH 00/18] iio: adc: ad4170-4: Fixes and
 AD4171-8/AD4190-8/AD4195-8 support
Date: Thu, 3 Dec 2026 16:19:40 +0100
Message-ID: <20261203-ad419x-release-v1-0-18578ab50524@analog.com>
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
X-B4-Tracking: v=1; b=H4sIAIyIEWsC/x3MQQqAIBBA0avErBtQU8GuEi0sxxqICgciiO6et
 HyL/x8QKkwCffNAoYuFj71Ctw3Ma9wXQk7VYJTx2qgOY7I63FhooyiEoXPOTl7lYCzU6CyU+f6
 Hw/i+H9yayWpgAAAA
X-Change-ID: 20261203-ad419x-release-93554b60f924
To: Marcelo Schmitt <marcelo.schmitt@analog.com>,
        =?utf-8?q?Nuno_S=C3=A1?=
	<nuno.sa@analog.com>,
        Michael Hennerich <Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Ana-Maria Cusco" <ana-maria.cusco@analog.com>
CC: Conor Dooley <conor.dooley@microchip.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>, Janani Sunil <jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>,
        Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796311193; l=4365;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=GBzu+vLQY4mdOW7f/kxbwrs0vR279bY++2QIrGE3TMY=;
 b=XUfjsVJmUtpyGLRjssLdhF5CgxwMGwMW4xOnUC4SKCU+r2lLf0dXJseUz1rMga98hXRhgLXZs
 Ppz50Q4/dGMAlCUOeQf2cs8HYnNFN6TF/l9oA5+c8yTwA+HLxoylbDp
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfXzc9omPIjv9lF
 vKfJnQcoOKXRGtVSYbyqaW6mCJQBTIZCHLzt6YjByE5/TJzBD7SHAj6aPpQEyXZ+dUrXyfAo+qV
 qwot0wvGT80CINaUMHA2n1fsI1PUITuWO1lf6wM5/vtiqBQnFFdd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MSBTYWx0ZWRfX1RVu4b36TgAd
 geeWw/2yZycOSnW7Ry36fFYC/gVK9qXW32HiZW6A/GiTlZHqltVYhEDE3q5VPZSiG3GE3cFleiT
 2GeOdhDWCCiJVqSxjhvWvBfqAWM/SmNafnkZNHFFnnLTYopqAaPuqwFvf8YB2qHwQyu5NUc1dYO
 GTs3K46zm7/vCXP35ibdoLymKFHdsDuPz4JX5zd8lHnQU83YPkxp7ZjAGUx4BxoD0cdGmg1sEth
 GYorLH/ewD8vo41jVRr2+/bMnftFphFAffk0rNpKMz9z9V4sBwEGLOGFy0zOgC2gE6grnBVjM06
 7kJJlOfrc+qRxcE3nGZJWGgp0BR5SE0Vp4Z3UGhtuKWQyLoYnmC7TGcCBFfLA5o0pzkqlLXimYT
 Ss0j/Hds6LAISFT64tYpK5regMXmGBtYLXQvCz/grkl0kz7jOlbZRVN3Ei7M0jBKZZ7zIf0vklH
 80eOnEEJ5LfyUkyy6Xw==
X-Proofpoint-GUID: 3-FIfW_qA1EMKs4Dxvi8EEp6oBmU8fg_
X-Proofpoint-ORIG-GUID: 3-FIfW_qA1EMKs4Dxvi8EEp6oBmU8fg_
X-Authority-Analysis: v=2.4 cv=P9WvFSAu c=1 sm=1 tr=0 ts=6b1188a7 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=gAnH3GRIAAAA:8
 a=GaNjYB2KuojdIUml9esA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1011 adultscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030061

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
6. Fix voltage bias programming.
7. Fix an overflow in the sample rate fractional part.
8. Fix the output data rate on AD4190-4 and AD4195-4 (CLOCKDIV).
9. Fix filter_fs adjustment on filter type change.
10. Fix a lock order inversion between st->lock and IIO direct mode.
11. Fix the sinc5 FILTER_FS range on AD4190-4 and AD4195-4.
12. Do not drive XTAL2 (CLK on AD419x) when using the internal clock.
13. Restrict current sources and GPIO AC excitation to the parts that
    have them.
14. Require equal chopped excitation currents.
15. Fix the channel count with 15 external channels.

Patches 16-18 add the new devices:
16. Replace ad4170_iout_pin_tbl with range checks (no functional change).
17. Add the AD4171-8, AD4190-8 and AD4195-8 binding.
18. Add driver support for AD4171-8, AD4190-8 and AD4195-8.

**Testing:**
The driver was hardware tested on a Raspberry Pi 4 using the
EVAL-AD4171-8ARDZ evaluation board, on a v6.12.y kernel with the AD4170-4
driver and this series backported.

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
Janani Sunil (18):
      dt-bindings: iio: adc: ad4170-4: Restrict AD4170-4 only properties
      dt-bindings: iio: adc: ad4170-4: Restrict channel inputs to valid codes
      dt-bindings: iio: adc: ad4170-4: Allow running from the internal oscillator only
      dt-bindings: iio: adc: ad4170-4: Fix the voltage bias description
      iio: adc: ad4170-4: Fix out-of-bounds accesses to pins_fn[]
      iio: adc: ad4170-4: Fix voltage bias programming
      iio: adc: ad4170-4: Fix overflow in sample rate fractional part
      iio: adc: ad4170-4: Fix output data rate on AD4190-4 and AD4195-4
      iio: adc: ad4170-4: Fix filter_fs adjustment on filter type change
      iio: adc: ad4170-4: Fix lock order inversion with IIO direct mode
      iio: adc: ad4170-4: Fix sinc5 filter FILTER_FS range on AD4190-4 and AD4195-4
      iio: adc: ad4170-4: Do not drive XTAL2 when using the internal clock
      iio: adc: ad4170-4: Restrict current sources and AC excitation to supported parts
      iio: adc: ad4170-4: Require equal chopped excitation currents
      iio: adc: ad4170-4: Fix channel count with 15 external channels
      iio: adc: ad4170-4: Drop ad4170_iout_pin_tbl
      dt-bindings: iio: adc: ad4170-4: Add AD4171-8, AD4190-8 and AD4195-8
      iio: adc: ad4170-4: Add support for AD4171-8, AD4190-8 and AD4195-8

 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 193 +++++++++++++--
 drivers/iio/adc/Kconfig                            |   5 +-
 drivers/iio/adc/ad4170-4.c                         | 265 +++++++++++++--------
 3 files changed, 349 insertions(+), 114 deletions(-)
---
base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
change-id: 20261203-ad419x-release-93554b60f924

Best regards,
-- 
Janani Sunil <janani.sunil@analog.com>

