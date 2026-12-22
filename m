Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962404;
	b=DpFqdxVG8nWFmWknX1uAb2Xf/rpQR3uxd/Fmx1JzcTOCVcSGZ6Sk45rYNlfrQ2P+ZMaS
	 RgBR17xGZYM9G3OcdYSk3CoEtbGcHkSjNJjJxtsiQaZIWyeg9wMZkP9iXyYOmKUzyxTex
	 GmpCiMseA7xwhwGCfjkbKtvG7LoXha0ba0JKvVpZ+xxj0lR61qsKRl3EnuZmPu55X95Eo
	 JC+Wzi1CTuzvuh9tqJhX36VCQvUPV67NjpiEa2yNvztnD4oIHcW33Snp3m04BCMFJTVWp
	 0KYuKBJxsScV+EKPvVxMnQn/zQ0vtozHf4DsZ5qWC/nRal0NOeQqDUDPZP+lsxveFLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962404;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pp8MJRrWD5inT9Xbl4Fmpqe1BYvgdKcLTzQQqDXUaKg=;
	b=xVaTGKBs2B0/F6OdggCoLh9T3m6tN7mdWf3mH8vU9D/6ZSbXD9h3UaOyJzTF19tIQse8
	 7fpY+nFkw4Hsmc9ko5giSr/lTaPhlHVYMLIm5PSWuvL6z0djRmc4iq3plGXpviggtxyw2
	 fyu9B2umxja2d3iNd5Jh1aPHLEs5wAxbkOduehmtSqr+Nq+r8oiRZIbVW+k7Zs6YmqHQM
	 nqNbAOFUKmFH6hQamFlAYQ9tHaXLdHaKyMWoUWVWyPyXUcx8fgRRFJTOusYDfbhjKuvmu
	 K6e2pVzQmU1baVfe1++LECkt68m+r7PZ2MAYcUodnqoXrWA7QlOam0ENR4XAh441ngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BJcapoBa;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sHNakRGe;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0b-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 408FE606A31A;
	Tue, 22 Dec 2026 18:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 408FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=BJcapoBa;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=sHNakRGe
Received: from pps.filterd (m0375855.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH6OxL1486296;
	Tue, 22 Dec 2026 12:59:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=DKIM; bh=pp8MJRrWD5inT9Xb
	l4Fmpqe1BYvgdKcLTzQQqDXUaKg=; b=BJcapoBa8zDkiLKdOzALPKkJBvwVsNqs
	YAOtZ1X7MsMHXrGTb2DP4H3jO1H8xnGPArrjID7SKBcvg3BrOX9NLfY2hFdQ175z
	dd/Ueh+0on0fsbAijkm7wFskKLS2FcJIjVpnq/zu4kEBLj9mGRt7UeSU8TbDIUm0
	lFXFKusmxI9mi9CPdAj//8rDhoNH7Vhf6YPvUI882qWvBcutckEKB9pXk19t1bcU
	gFRdRl2/LoqvmWCEsqSO6jsryxxbbxYGoYdTDXWe24JjPIvOeqC9rfAsnUnY2Unw
	uiQ5mvZZx80QuHcsw6mLys+1aGgRjI2s72AsacBIU8fLHDc5p3LgTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=DKIM; bh=pp8MJRrWD5inT9Xbl4Fmpqe1BYv
	gdKcLTzQQqDXUaKg=; b=sHNakRGemtM+lpK1t+JAbsWyF4u5NIsKDQjKHFqAJ9f
	bkC8Km3C+Ki+kB/dG5nNvnP+CJ9FB1yrSqUAOCagArayBhANOZTQrHVTqDZZ1yVe
	sVITjW8NWvMGgU2jsk/5Q4kWi6LQcPPDE0tqJe+8SwsEnAuCsJQeAPztRjaYLL3B
	tSLZCzwoeHZ/5gSOgkaGVQqEB/GPzZKvX1XNR9J/gXzklzHjx9MwnE09waeXlpOI
	rnfpVE9GhFxO9Zichq0X1qewh68MDwFvOo4JGa04AUGYrtgHUoGSMfajiD5NsGah
	luaEBkG0MXANQScmORwZXi796Tnw5S8JKf19KNj5lAQ==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jp94jn0ra-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 22 Dec 2026 12:59:55 -0500 (EST)
Received: from ASHBMBX8.ad.analog.com (ASHBMBX8.ad.analog.com [10.64.17.5])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BMHxskQ060171
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 12:59:54 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 22 Dec
 2026 12:59:54 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 22 Dec 2026 12:59:54 -0500
Received: from work.maxim-ic.internal ([10.66.6.193])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BMHxeh9018656;
	Tue, 22 Dec 2026 12:59:42 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>
Subject: [PATCH v3 0/5] Add support for ADA4355
Date: Tue, 22 Dec 2026 14:59:31 -0300
Message-ID: <cover.1797961545.git.marcelo.schmitt@analog.com>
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
X-Proofpoint-GUID: FphPxidDMeVA_xIKsk903aAj8e3mxcW3
X-Proofpoint-ORIG-GUID: FphPxidDMeVA_xIKsk903aAj8e3mxcW3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX1visjJGKMVli
 xss641I7U3p1tTQQbuKGyeLUpc2cW6fJLgu/5hlAnm7/StoLVZ6oaLHjdNeCBuCMmuzrGhvYXmI
 SPgqZlnBjQtRb6ITwkTGBxDcy4QSCY+ud1WJ1SlFp8zTcHspOMDWn5YavvkRCbs/6+EMrDQ9lLc
 Lv8dokM9JdIAQbDCE+gFDkHDFCts1HAJZGo5cUvioOObwInKMzVPnuSYIBSQU+UnH/qDDYN3TPN
 /eLARnRjTrTNCUHJP9hssfQyI9mv1pYojjMwZQgolg9lCUPy54TuU+EJCOIqFCVW8ZRz341Xe4a
 C7Nt7W3qWMlKgnIuFKBv6FqH+4xBnB5pQd/W4yxDm/m7UDz/iU+Ac2io1E/nn30uNC1IBH6VWNu
 K42GMVkpnggs6x5jhy7ZmCH0L5Nqi3+uZtSF/XCWujtQdmv/6A9BQGc44X6627LKfmvAw4JtNAQ
 DS1k6kw1Df6whI7ayjg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NSBTYWx0ZWRfX4alVqdqfvZFu
 7ImiFH5kBZkXUolYdgrV7mlOAXwGfCoMLIKX4s6zJZl24G91LUGZ7FDyerNL8v4TpHt4iz0SK/E
 jiTYxm5kquxhJC/PcOrCSjYxD2beCtvWPCW973QtY91eeUGCAKWj
X-Authority-Analysis: v=2.4 cv=JICuIMKb c=1 sm=1 tr=0 ts=6b2aba9b cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=N--XFCr6TIEc_64PeIT2:22 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8
 a=V52Avig_tuHhEbALM_UA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220055

ADA4355 (and ADA4356) are programmable transimpedance, current to bits receivers.
ADA4356 main difference from ADA4355 is the set of configurable transimpedance
(Tz) options which result in different scaling to miliampere units.

Change log v2 -> v3:
[device tree]
- Provided explanation about ADA4355 and ADA4356 fallback incompatibility within commit message.
- Set description for adi,gsel-gpios items.
- Renamed adi,lfp-gpios to adi,fsel-gpios, after chip pin name.
- Fixed HDL project page link.
- Reordered properties to follow preferred style.
[IIO]
- adi-axi-adc: Referenced HDL project link in commit message.
- adi-axi-adc: Adjusted calibration source value check.
- adi-axi-adc: Introduced new backend entry at correct place according to match table name ordering.
- ada4355: Incremented ADA4355 commit message with a word about chip main function.
- ada4355: Now run calibration stop routine on calibration error path.
- ada4355: Error out if requested sampling frequency is <= 0.
- ada4355: Now using correct error value on vcc enable error path.
- ada4355: Enabled VEA and VED power supplies when provided.
- ada4355: Simplified ada4355_set_scale().
- ada4355: de-cluttered local variables in ada4355_find_optimal_point().
- ada4355: Used reg_sequence to write the SPI startup commands.
- ada4355: Now using FIELD_GET instead of plain bit shifting and masking.
- ada4355: Used regmap_bulk_write().
- ada4355: Other minor codestyle and readability improvements.

Previous submissions:
  v1: https://lore.kernel.org/linux-iio/cover.1795003864.git.marcelo.schmitt@analog.com/
  v2: https://lore.kernel.org/linux-iio/cover.1795816065.git.marcelo.schmitt@analog.com/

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
 MAINTAINERS                                   |   8 +
 drivers/iio/adc/Kconfig                       |  11 +
 drivers/iio/adc/Makefile                      |   1 +
 drivers/iio/adc/ada4355.c                     | 823 ++++++++++++++++++
 drivers/iio/adc/adi-axi-adc.c                 |  66 ++
 drivers/iio/industrialio-backend.c            |  28 +
 include/linux/iio/backend.h                   |  22 +
 9 files changed, 1066 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/adc/adi,ada4355.yaml
 create mode 100644 drivers/iio/adc/ada4355.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.47.3

