Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824000;
	b=bqq+amvkxJxnPrubKEOyBXOuq3G8GOJIokTDLs/eKXI/qkhe3hZT0lt2iugMf8epipnP
	 IgBy99KusqnisiT6jVZK2GEqsHciZBsSLKAai0qU8+x8Mx5Ll3Dak/wg2YjBrZ2PKX9Ke
	 MY9KNt/tFTEnDUEkQcozwYW33WBPfmbmnUCwe7xzH6m9jdFZW8ypDobSuaTuRdLTy54Ci
	 /Fxb5/oAimjn4ESm4KIj7XXbq2IO9D15TbCjfUzgUtxIKiUDoa8oq7qjh7x1gaeJfGHuP
	 TniYQpwkuHGXxEnBn/Bv2NmHLzMkf+7usdigJdZ3+OjxqG9n8ltBlbWkIli1j7T5JhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824000;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:CC:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ADIRuleOP-NewSCL:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IY0xviXMuO+XhyG0wDHdxmsJrxym2rVmPgCZiUPMqEk=;
	b=w4ov2SI9Q9yHPXiZJzPY40ILhTnE5wCXMy89BtTXaBLDMXQLSTpTLVfntTKb3jrVXoE4
	 rYwayXA5cMRnb0Bk0xpZLBWfYLoJ6SDZahiiFaEQMiWk26Qif6yB3WKmrUXmX+aivuluJ
	 3yeOUghz8KCjZj2vULaWaCGhPuMMCZrIZ4gHpmzHuiiNg1cqYxPG7+GSoy6Yuaiazymz6
	 QvZpZ5TbAYHxNaV7kzAF7xjlVBaGgk8Re9f8JrCqII6qpHACCMCWj7Z232I+azU23dPzH
	 CdzYbX8DrzhhJjVoviJ0anywyabg85cZS7+uOeRZWaFUosIWbSaS3yS8nWSUzZe2oQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HkmEJR2e;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ydaRmhK3;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DDB606A31D;
	Wed,  9 Dec 2026 13:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DDB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=HkmEJR2e;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=ydaRmhK3
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATxKb2112172;
	Wed, 9 Dec 2026 08:46:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=IY0xviXMuO+XhyG0
	wDHdxmsJrxym2rVmPgCZiUPMqEk=; b=HkmEJR2eZt0gj2P5rkivE05W7umZwIY7
	TDkyY4TIi/b8YMAQ3oJClDL4BMuLT4ibX6TiCJ8X5jxRjhLDmu66hAxDXRucuHar
	iE0NjhBeFkNxZtqeZABO2IjciGF50/uKVrsgXxMXEhFQtu/FjtLdCSZ0iz9sA8C9
	7QGBCWtAc0QdWz445yRwgoc3Q9zHBKJghLY0cfzPeZRVOlwyTdvikqgDxg6Nzn/Z
	+RWeCO2CxMsDOuQtezmss1F7Hp3ymrAgtn9gDBqJa6T7lbpfP3DMyHGmjR1FPEZa
	AMu4MPpytVO5vyLxt0UsZRSHCvd8ONro0xKRMUsTR+CjO7ZCfEZZig==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=IY0xviXMuO+XhyG0wDHdxmsJrxy
	m2rVmPgCZiUPMqEk=; b=ydaRmhK3b62djF4T+nuLjqXvqcpGxRiR46Z87/smuBq
	nVxRBCWMDnzqj3xrhVPkpsb+GoPMCBuOI/ywC6IuE6HgUjricSaUzUGPT3ZMPoki
	U4JJdc49TRucXCQ5SmZq5+jX/KBfQvCPTglDdRU5MWPwvUO3XQaRMkouzSfKMHrK
	muvr5vghvohOyMljIXaav2zX0ekX3o1RFqZjOxcLrJuORummdTQ7Xafh69EHEU4j
	6wuU2jobvkaEwuZdjUCoAb1OBNfmLamM73lY0QeeO7jF8QW5qyS6yIBrGDeA6kOr
	hyRcIzYVLP+v06Bo8x7O1+zNr3YrJSk8iwXobWk2F7Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jeqn6cypw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 08:46:24 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6B9DkNNF035969
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 08:46:23 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 08:46:23 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 08:46:23 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6B9Dk8eg028138;
	Wed, 9 Dec 2026 08:46:10 -0500
From: Janani Sunil <janani.sunil@analog.com>
Subject: [PATCH 0/3] iio: adc: ad7768: Add modulator frequency control
Date: Wed, 9 Dec 2026 14:45:48 +0100
Message-ID: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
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
X-B4-Tracking: v=1; b=H4sIAIxbGWsC/x3MMQqAMAxA0atIZgNtkFa9ijgUEzWDVlpQQby7x
 fEN/z+QJalk6KsHkpyaNe4Ftq5gWsO+CCoXAxlylkyDgb13LR7xkoRbZEEmT447nq0RKN2RZNb
 7fw7j+37TbjZvYwAAAA==
X-Change-ID: 20261204-ad7768-power-mode-d2726d9df10e
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Michael Hennerich
	<Michael.Hennerich@analog.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David
 Lechner <dlechner@baylibre.com>,
        Andy Shevchenko <andy@kernel.org>, Jonathan
 Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap
	<rdunlap@infradead.org>
CC: <linux@analog.com>, <linux-iio@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
        Janani Sunil
	<jananisunil.dev@gmail.com>,
        Janani Sunil <janani.sunil@analog.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823962; l=1981;
 i=janani.sunil@analog.com; s=20261204; h=from:subject:message-id;
 bh=mZ+ebf70ZfebpzSdSgq7dV0xMWb3Hb6h5ZsneeeWA8A=;
 b=9rTgRoE6IA4hqPDpfqOM2e130mgMPKfGLi45TJNFpynO0hUF+y9VBpiz67tpkeZTEnHvpjGxU
 AmL89vWERJUCiqMbvFOnmz7q1jP9+RElOLKWfEBgToOJZOi8x8yWjp9
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=3xjKf3X67DXqV0IvObqiCJeB3fgDQyNgb85YYg50Zec=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfX1SLqa7rR/IK3
 S8qRtCJEdll0LzGRHqow/2qlFf5pdzhubK/Xorkpis5OOdemt/5PUMu/mHDWhwu82/R6P5wRwhD
 dCBUWPv9pWIw6/gTxHZ+OQPyFfzNn3/mgCG+qhARwnHUc9eQD19Sz8+VD/iVaPMJJQATubqtJT9
 IbBR8GAXnAGwkPhW+9uvFRMHxNXT5R6sldpLSVqFg3jT0oHByjim/QGRUZ6yU6oyFEIiEBMYd/D
 14qj+5dBBbNQHeb0GZ1hW4hvVwrKB+dnAtu7le8ayoyqGxAGzcFsUDHaItdpjPyYLwNu2EGfWpt
 P3DQk/91jtC27SbhKkTQybH05cDS5OeFJbSlLxKk7dtzCumOowqWETKASRgc58AASrlVqO3lIdC
 l78GQBPJK6u7WJ4Wx9kfMN+AvUgiVjuQTGWsgXUmrZ87STv9M9k196KZPFXPTl6DB4zbOF3vy81
 Nku2JVBZ5jH/w9lNyIQ==
X-Proofpoint-ORIG-GUID: f8voC5zlLS80mQfuIakPZVXbvg1QhhB5
X-Authority-Analysis: v=2.4 cv=aoQnmiZV c=1 sm=1 tr=0 ts=6b195bb0 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=VwQbUJbxAAAA:8
 a=gAnH3GRIAAAA:8 a=2nZaNcDnqKQSjxiMF-EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MSBTYWx0ZWRfXw46m4urGPrd+
 BlH5lkkGvvepDg9oAwiARcJmUFRthxPiATFo4jK8TJXFqrekMz7S9+9O/psmZOcyBaHgTl9Y3xp
 Pw6CLLa5q+VlPGqGs1BA4NIK0uAY1immYxiM/b6XD4wfnYar8+WL
X-Proofpoint-GUID: f8voC5zlLS80mQfuIakPZVXbvg1QhhB5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0
 malwarescore=0 bulkscore=0 clxscore=1011 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090051

This series follows up on a suggestion from the original AD7768 driver
review [1]. It exposes the modulator frequency as a userspace control
for the AD7768 and AD7768-4 and derives the power mode from the ranges
recommended in the datasheet.

The current driver selects the lowest-noise configuration that supports
the requested channel sampling rates. Some rates are achievable at
lower power. For example, with a 32.768 MHz master clock, both fast
mode at 8.192 MHz with x256 decimation and low power mode at 1.024 MHz
with x32 decimation give 32 kSPS per channel.

This series adds modulator_frequency and modulator_frequency_available.
With the buffer disabled, userspace selects the device-wide modulator
frequency in Hz. When buffered capture starts, the driver programs the
corresponding MCLK divider and power mode.

Changing the modulator frequency preserves each channel's decimation
and updates its sampling rate. The per-channel sampling_frequency_available
list now covers the selected divider. To request a rate outside that
list, userspace must first select a suitable modulator frequency.

[1] https://lore.kernel.org/linux-iio/20260722025853.6ca3961d@jic23-huawei/

Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
Janani Sunil (3):
      iio: adc: ad7768: Derive power mode from modulator frequency
      iio: adc: ad7768: Allow selecting the modulator frequency
      Documentation: ABI: Document AD7768 modulator frequency

 Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 |  22 ++
 Documentation/iio/ad7768.rst                       |  59 ++--
 MAINTAINERS                                        |   1 +
 drivers/iio/adc/ad7768.c                           | 347 ++++++++++++++-------
 4 files changed, 304 insertions(+), 125 deletions(-)
---
base-commit: 04434a1d0f311d76b1f15fa987918b471a0b8c6a
change-id: 20261204-ad7768-power-mode-d2726d9df10e

Best regards,
--  
Janani Sunil <janani.sunil@analog.com>

