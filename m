Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917987;
	b=wmRG2/MYHjjKxDP5hCfS8IbxUkiHILbhVqmjlcgo3m+wxq13yoykNm+iM5SII8IafWgH
	 U35ln3zz0/DJK3ST3qVVX+XsYnhmKYzo91zb75B7NTnceGmfUqe2vpNURrytSPmqrs4UV
	 PoBNJMQATMsC6vQo2mF7SQeTy1N292BlWdyoHAwpuRQRrPGMmnYUVXMdCDl4QTpm9M1JQ
	 Tk59vH4afu+CgqDhByW+u4A5zVG+/H8IvWDuzQ3H9lEZ1Qp33Jdz6MAMFzYkPQHpqlvRj
	 1VfTo49LpKtHp3Rxkea8KBPYp50WdtA1wx7ynaNWrDyMweWAHog4ceuya6CzwODNuWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917987;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wXs3bJV6Nlss19YNtOQrNRYOPr6/OsnA7lXRnPcluy8=;
	b=Q6GB9Hu+bnwARdUknj1/LzFgydnceIPpeVVhvPhPa6AYNR4W1q+o9t5X1Nx3izmE9HKs
	 EbIl75sdq2hWtx8F8Jm6+166r6L4Nco/PzLqjyu8yieRA5ODnzKRUrIi/tzIVxfCBfFPl
	 QZLAfMPfC2h/30dmJ+dHUnjpoqX7aJHWlUSDbfk0P3RnhMjS7z0ZfjU2ORS5zUAsd60ZK
	 CHhyIlbymZjJ3RBU31kEVUCaINkLyjxc4K7yERc0Nw8QLHPb6JYRfUyzy5n8nxYACXkHH
	 o+ulr36XhgJwmj9Sv7vUrd1hf5plbbuZ8IogfqgQlPevy3tg89i10qwENAW7YQkdUYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=D4oOusr5;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=lklnW4b+;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1C1606A31D;
	Thu, 10 Dec 2026 15:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1C1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=D4oOusr5;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=lklnW4b+
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAFjaq23536767;
	Thu, 10 Dec 2026 10:53:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=wXs3bJV6Nlss19YN
	tOQrNRYOPr6/OsnA7lXRnPcluy8=; b=D4oOusr5X9iymtpCm0kgphZwmE88vVKG
	DDXo7RikrgcP6rsLGPpEe2Dgs+vrQVsnE9qFP5h7+/7tl2+nKKmebT87JfePKOcR
	E+TnsS30NVEdgLYYuEAn1sw33HaSB4FK4sppnQf90/dw4xxyp3jUHnCzB16FR+4L
	O1/1ZPL/PbhrCKKMAACSGhFc2WYzLTt/Bfs4LkgyW2+plKNZwLYA/2+veXhGCSDO
	B4Xc1UZ3Ylil2wFipLrOTsXqjGbfnz2RBGRQp5ftTqm1aTlNwFw1MKtWIMT9toAG
	H+ksQ28mkDpblWcLxpGGrGrkL7oJcbXpsxJ17SoffVr00C7gHxuApw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=wXs3bJV6Nlss19YNtOQrNRYOPr6
	/OsnA7lXRnPcluy8=; b=lklnW4b+XKJqySgkt+sv0M3TCK3ByDWrFr95w3RU17V
	Wn91gON8/7t8CiQq1xWkKCQ2NfiXWIs1lOt5kKXj5A7Ncx9qgChh7ovXjSS2Owf8
	WKRTdqdDu1D1qGV308kuq41gX0mTnzb0v3IDYZHjeMCJirGP8TSv9076CseSkHAc
	q76jAteWgD/y1F0JYXHxIg0FYAAY9dLz2K+1JXVHodXOZF5q+ELzF1UzDIH2vTvt
	i1fRozbTVZWqIJwgKWvWWWFA+iiYq9teyNTMmzfV+Qrm6s8pBhW1l4lcwGGgLoaG
	XDvRXzyW2T749hOFU7QndKMsnjF3aV+tgQAjsZ6ZSAA==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jfy0m00wv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:53:01 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFr0fT044152
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:53:00 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 10 Dec
 2026 10:53:00 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:53:00 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFql6c013980;
	Thu, 10 Dec 2026 10:52:49 -0500
From: Janani Sunil <janani.sunil@analog.com>
Subject: [PATCH v2 00/18] iio: adc: ad4170-4: Fixes and
 AD4171-8/AD4190-8/AD4195-8 support
Date: Thu, 10 Dec 2026 16:52:12 +0100
Message-ID: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-B4-Tracking: v=1; b=H4sIAKzKGmsC/3XMQQ6DIBCF4auYWXcaQLDSVe/RuEAdlcSCgYbYG
 O5e6r7L/yXvOyBSsBThXh0QKNlovSshLhUMi3EzoR1Lg2Ci4YLVaEbJ9Y6BVjKRUNdKyb5hkxY
 SymkLNNn9BJ9d6cXGtw+f00/8t/6lEkeGvFW31vSKKSEfxpnVz9fBv6DLOX8BDtekia0AAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=5647;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=VGGDCgsSzYdPwLcVHlCCQqop393xfXMlhhGxfP1zF3Q=;
 b=sta6K6MZ7xOZ8FS25g2H6yaQHXyaDka2/VWgmVtCKJ5trU709UyT2nvMRkCoGhayg4TGiMEsd
 bdEoq9SvflyCTWgWyWrvTqVwRhR78fba7P/aTzwFu5L5wOWcnA2TiFH
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfX2lzBXD+i16Ft
 0sr0RyduSW7tqLx5NXoaVLLC1qxyn6Ozt3J+GTUkVL+QkkuOBLNWNkrILH+tgDj0fLP1TDcJ7bP
 n1PmbvTG1Oq0k2CT9y+SMY7D/a38tHBY9fXbi4bVKWjyinEKrKXT
X-Proofpoint-GUID: P80bwOd7Dp5Jqvj9MQLcMgxg-DMdL_V_
X-Proofpoint-ORIG-GUID: P80bwOd7Dp5Jqvj9MQLcMgxg-DMdL_V_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXyJOr4wNR1BMd
 d+1ooitIsyoZt8HWnNJNwf2Z1BF7dMCuahqA2gZ5bWXYVU9QNuWCQ/mfWDNHQWSTWNdgGncLSfK
 1fUGAOm27PXuYyq7tLb8g+MbPmozB19/+SJ7zti+J9W1F143WhySryzfsZFjgOxHMUsYGX5Nt6D
 NKwVUCq3ds0t4JENgHUhabxKe49zD001NeyX2Dq7qbH4UrXd150hCSEftUedXuccpUS3PCq/9SI
 XqqXnjlvzLtTWIVtSZJ/V+vTCQ10pppkYGSMHWHoKGp6xBoqQSWMFYGn9SZquYZ6lckmO+uA7jp
 5R/3PaEY3X8tlMh99c0wDi4cFYHBAfeqhoirhZcBn0FIvS/AnaK9oIlXk+aR9wK5U4UYH+Dwy3Q
 lhhIY8bwhscJzrCXt+WgxuOiALjbmGXHxpwC67VBt/XIUndNhIqhw4u+VXndsT/JwDbRVHTWDKI
 Oku/x4CuhT9eJTjmWrQ==
X-Authority-Analysis: v=2.4 cv=UZjE26SN c=1 sm=1 tr=0 ts=6b1acade cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=uXIjobp8t2wMuQ0fPvqm:22 a=gAnH3GRIAAAA:8
 a=VwQbUJbxAAAA:8 a=ly2ACJLroMJCjQ-4phsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 adultscore=0 phishscore=0
 malwarescore=0 priorityscore=1501 spamscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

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
Janani Sunil (18):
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
      iio: adc: ad4170-4: Add support for AD4171-8, AD4190-8 and AD4195-8

 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml  | 208 ++++++++++++--
 drivers/iio/adc/Kconfig                            |  10 +-
 drivers/iio/adc/ad4170-4.c                         | 318 +++++++++++++--------
 3 files changed, 387 insertions(+), 149 deletions(-)
---
base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
change-id: 20261203-ad419x-release-93554b60f924

Best regards,
--  
Janani Sunil <janani.sunil@analog.com>

