Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573417;
	b=jL5cby5rX+nuL7G5bwaTCwGqLAaNL1FiGMNWnFgnv710Q2TnwyeI+wqcHikblMibSQVO
	 e82wDbLbHvoP7Yplz7UPllranD6uVMmBQqbvkrrur8Ni+G7vOAkMM9r7i1zi9JzIw5Id0
	 n4TYLq7XrrieKOq6Dn3GeDoeTs5PJO+Dfm+cYwjE9pPhpbhZxI6Xz+5iJ8BWipc0fc6AX
	 nINBR4GKnPKFBFZSOKA3OCCEx0OsRTh/Sn4p2iRlguInTiK+2s2hrqyWND4wdVISW+EGW
	 jLH9KBxm8AbgdmaP66KUFxUBiYoajEsqOvvrqnBKT+fupL8pwWzylnFtep3kVo9EnvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573417;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-ADIRuleOP-NewSCL:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=54mZlRmq4fff/x7993UKzrjSGW2+E6w2dmQ+3MBt2tU=;
	b=b4q8YX/vl2z/aYIgZBmLmyYscWsldbtZ6YBXD2LJgcA/iQWwH1SIntDZIOrpxLKKgbZT
	 WvmqBbVfNNcTsoaHExcBKwW35UXhqm+/LaZ+haTNKmMMB0ZQc2++uyEVY9FAu+lBtxkU6
	 GrmPAWMdFlYJvCFHBxf2M+2/rkjDqo9td5D+94KpH8Gl2EklxQf5W9zcihQpSVm1i+1/g
	 utG0y4eyBhu4Lf+IbJcL6ohPLMdd5kUI+9NHrmDW1h6B+ZHKNhg2mQQjlQlOsacckT/EK
	 /HHNb1XqdQdL70/lpSNjoNdo7dE7o4/x6yKg4qMPVB46HAYOPTzIJm+r/a+e1dgyBgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uhvGcq3i;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=MXBO9gXJ;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1A8606A335;
	Tue, 29 Dec 2026 19:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC1A8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=uhvGcq3i;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=MXBO9gXJ
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTJc0mZ3482149;
	Tue, 29 Dec 2026 14:43:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=54mZlRmq4fff/x79
	93UKzrjSGW2+E6w2dmQ+3MBt2tU=; b=uhvGcq3iUlrPlA23gKVy2APNTyyqFJhS
	BNzRjPjRQsHQmotA6plk1dqZSJr6Rzo1jeeMXgTspsFIk7DOo+Nnt7WcQxnl9Xx2
	6EVUfAPePM735fWGgZXCvSMEs+Xgf65kIhxGd60N4wTJFqveDhgvsWZGERkwx7dr
	YIky06juwzWpFNZQzOh2ldSKk94N7/Ud/BMKAixws3sce0Koc51TKGBQol7u2M2a
	MOeBC4XQULGCI/Jgenzaj/8pMimp3oIjefULUecsA7xV6aiSJlzD5E/1uDX3jbFX
	8NzsQyHHaYpyEl+r6wYunJwWyo8MdeE30amLbt8sK77ES+LVggBK+w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=54mZlRmq4fff/x7993UKzrjSGW2
	+E6w2dmQ+3MBt2tU=; b=MXBO9gXJ8/QnGkIx26/nHe/1srONTxL3kiE07lHmEbV
	GCtK1Y03K3oa5y3XM1ojqUAPFdzjJfSmgkkmWalVr4lQMcJZzdDHPRjr3JqKhBoQ
	bWjbMVDGP1UYsnkzcE9Y+gus2nPQ8LOJYbxAs4ydLvo6ZoIefHW1VBm8XTxndBqS
	7AvjlMnUfEIhMobtKx+IzRBpIB7rfQZ9XOO0Zn33pEUn9w8NXD0sgMUTwOVCbA/7
	hbTL6wZmlEtno0s0WGZaeUegjDrVtQWIUp6bmk6U4vvSaA2i3IoJTGwaA5xkZt5A
	07ePPP8dhKJ6GoqJRZoE9nbLTiJw1QtXZ08VZXu0DXQ==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jv52t3dwb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 14:43:22 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BTJhLEm047860
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 14:43:21 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 14:43:21 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 29 Dec 2026 14:43:21 -0500
Received: from work.maxim-ic.internal ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BTJh74G001852;
	Tue, 29 Dec 2026 14:43:10 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: [PATCH v4 0/5] Add support for ADA4355
Date: Tue, 29 Dec 2026 16:42:59 -0300
Message-ID: <cover.1798572990.git.marcelo.schmitt@analog.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-ORIG-GUID: P6n0Ymt6s9ncsFI6ZNGr29N7s0nWQQ5k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX1J5H/DFbNLTZ
 ZpyH2P7Hzmj9GERZr4/QAwAiaNf5sGApxzYUJrYD7qqO8jBj5cTS/8cquJRyaultUwQ+d4szEPt
 PajDyn0BbdOmRv+tWv+Umv2OhdwNWc/OJhHIJc+FyO0vnfcOcJemUmHSnqLGzcySC4O35gOLYR7
 ki2DHkw++m3fRvmjVSVaJ0bLsb2Gfsvyy2KgT1TYD5z0CHdBJyoO23/VxRR8jxRr16kS7lWoNsw
 bfK9v7x2L/sizEv1WoyIQKmD3SbuEe+GRXUVCKUC0szqZdrz1arhnl1APSY1DTenxUyzmQv5DVE
 SA6lJ3KJNlLKAp2u9kNPij6Vrt0c4ZWUAtCh1mUaM6/KSRulHNIO341nBzCAnfHwUxvor3xkDw9
 4vPTbOjnNxQ+S4ex6GaJd+W8x9snOmZS8HhDtwZO7gvS62X1Pi5atmck17AEfWtn1prs0lL8kYQ
 OhBstniUoLPbowQVJ6w==
X-Authority-Analysis: v=2.4 cv=DaiCOftW c=1 sm=1 tr=0 ts=6b340d5b cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=OmVn7CZJonkx5R5zMQLL:22 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8
 a=dW5LfX1VIPHQG_tkTpMA:9
X-Proofpoint-GUID: P6n0Ymt6s9ncsFI6ZNGr29N7s0nWQQ5k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX/6nJLJtEuAgx
 +Q3btj5WeQLv7CXzwp/8CLj3jMcZJ4/PSit1f8A/PGxXkLBG6/WYEhu189kB/ujdveMZP1w3HUO
 QcWclrH4P7GcPWSUkDADKD+ZbY/W1QQ+jeuLJgADBnD55ZPy7l2e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 phishscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290078

ADA4355 (and ADA4356) are programmable transimpedance, current to bits receivers.
ADA4356 main difference from ADA4355 is the set of configurable transimpedance
(Tz) options which result in different scaling to miliampere units.

Change log v3 -> v4:
[device tree]
- Picked up Conor's tag.
[IIO]
- Dropped explicit iio mailing list from ADA4355 MAINTAINERS file entry.
- Use correct gpio string for the GPIO connected to FSEL pin.
- Open-coded endian converted MSBybtes and LSBytes that go into device registers.
- Now using regmap reg_sequence instead of bulk_write.
  It's not much more compact compared to v3 or v2. Though, it might help regmap
  know these writes can be run in batch-like mode.
- Dropped spurious includes (debugfs.h, device.h).
- Indented register defines for better readability.
- Revised ADA4355 calibration procedures for error path improvement.
- Allowed recalibration at same clock rate.
  If clock update fails for any reason (clock change fail, device write
  fail, or calibration fail), rolling back to the previous clock rate
  might not put the device back to a proper configuration. So, return the
  error code and let the user retry clock/sample rate update.
- ada4355_state struct fields adjusted to become pahole compliant.
- Codestyle minor adjustments (mostly line length).

Previous submissions:
  v1: https://lore.kernel.org/linux-iio/cover.1795003864.git.marcelo.schmitt@analog.com/
  v2: https://lore.kernel.org/linux-iio/cover.1795816065.git.marcelo.schmitt@analog.com/
  v3: https://lore.kernel.org/linux-iio/cover.1797961545.git.marcelo.schmitt@analog.com/

With best regards,
Marcelo

Marcelo Schmitt (5):
  iio: backend: Add calibration source interface
  dt-bindings: iio: adc: Add AXI ADA4355 IP CORE
  iio: adc: adi-axi-adc: Support AXI ADA4355 IP core
  dt-bindings: iio: adc: Add ADA4355
  iio: adc: Add support for ADA4355 and similar ADCs

 .../bindings/iio/adc/adi,ada4355.yaml         | 106 +++
 .../bindings/iio/adc/adi,axi-adc.yaml         |   1 +
 MAINTAINERS                                   |   7 +
 drivers/iio/adc/Kconfig                       |  11 +
 drivers/iio/adc/Makefile                      |   1 +
 drivers/iio/adc/ada4355.c                     | 814 ++++++++++++++++++
 drivers/iio/adc/adi-axi-adc.c                 |  66 ++
 drivers/iio/industrialio-backend.c            |  28 +
 include/linux/iio/backend.h                   |  22 +
 9 files changed, 1056 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
 create mode 100644 drivers/iio/adc/ada4355.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.47.3

