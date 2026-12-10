Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918029;
	b=xWSCZK4CYzNMj9p2np/vMIgvvCZKQcL190zTIa99Wnjph8FrsX/IUdDULYa/pcJj68C9
	 0JgsBWgLNtVG8EWpByCr4mxQ8PyGnxqFyC0qZp/4QuaWgKye20kP2sa1iA9w7OnaVu1gn
	 8/7iOM5rMHBxc+Qx0+nlwIZttRCnsY7M8h78u6Ml/JeGmNg6W886mgmkv0RjyHnY/TVdh
	 O/+8RjulXBUO5tF78cwv/RhP3fe2DeHtkcsVVJJv9jXuZQh9MyQzUGocvyUwihwNGSt2i
	 Ic95aXbYIQLEX5gqHvr3Q5g+H5srKo5joHMgLN2kgqB3pZmvwbr5NF0BNoAJg4im1Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918029;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:
	 References:In-Reply-To:To:CC:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-ADIRuleOP-NewSCL:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gtE1jZIMaFoxotBRaSpc+WSmeEDzls7N1fTj65u3QNs=;
	b=NGhteWspJIYErQdiG062Be+N21EMi0qLK9ynwQf/c/9J0kuLZJbxPu0stAgQmdI8Mxyc
	 WS8BLcT1m1252PdUy2PDEcTOcDjnTvofsXA5x21e34xVjsTIxYzo/n5FGXFA15ywpmK6v
	 7PCxir0PzEtTfvIi+lFcqzRtyZjp5Afm30LRw5YY3EU1YO21zjpbX+09yGHhf1KM1BRHy
	 vJsB88Vhl25G1HPRWcLW/DCmjaTyvyIS+qxsyJJ+LRXy7dQBBECdysRjgzZNQedqU2T5M
	 KmCTokTFYuUpi/cJZH2Kfg7nbMPt/bwkg5Mu72XqXg5NX5Ci2Rd4VKNoxFuiNrhbL1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fpIkPR0k;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=W0Z+SE1P;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDCD606A336;
	Thu, 10 Dec 2026 15:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDCD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fpIkPR0k;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=W0Z+SE1P
Received: from pps.filterd (m0516787.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADKX5q720393;
	Thu, 10 Dec 2026 10:53:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=gtE1jZIMaFoxotBRaSpc+WSmeEDzls7N1fTj65u3QNs=; b=fpIkPR0
	k7+r+YqtBH1jwAScq+kaWsI3jbM2w3pWtmOeXCUpccgWuxyK1Tbdd0uZqTEY9zE3
	MJWYlTuyih/G3CuxpFJk3RKE6/3Ybo4ew+utf+h8OmzAhjAjL7s997T2NNcuKMC3
	QTHgkQerC/s3mbxmuhz8Wj3JksAw1dqjI7PR7LA1ND2ijzPn51znjoDdVdB22qCk
	udgU/lfdtXNz5+I906+irb6P1NYR+BAVGRpxglwUoZGV6WUm6MDF9uLHzzub326D
	HO/PhqI07H1ETRkcUdIDh40TnolVa/5mQUu+o3kO/bx1qMS2h4fIj5Ow870BCZqW
	UyuRYPeS0+f53QQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=gtE1j
	ZIMaFoxotBRaSpc+WSmeEDzls7N1fTj65u3QNs=; b=W0Z+SE1PNI6A6JedGWm6m
	Du2JWU3r5sfpeOfobghAnP1z/h0KUXbrabX9RZL9ac339YItd7SAQL4QM+sLnOmL
	1J+M1j0Lw5ltmQrSIlpZ1PPfh9s3eA4wi6kRhWoQ/PIpe5n/gqs0lHCksJ1/Apqg
	hhM18Bxz7seVRO7w0SExWC2lWKi9yEnwXH/bkI8S012sxqQoUKZ9ERk6R5857/St
	tyxSozd8gjG6Q7YmiMnMEMylEBAWv6ninhAQV9143XmDbDHcVvNHbdEv59qu7Pbb
	KujhkwuKbDYQ/BuJ1lrt9NV0PfaM8ks/o7BuHMjuN8uMS6cIGGr1+SwsMwUG4kg2
	A==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jew8hjdw7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:53:45 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BAFrhJL044173
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:53:43 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:53:43 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:53:43 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:53:43 -0500
Received: from HYB-e1y2fvUQ3cx ([10.66.6.191])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BAFrUk0014002;
	Thu, 10 Dec 2026 10:53:32 -0500
From: Janani Sunil <janani.sunil@analog.com>
Date: Thu, 10 Dec 2026 16:52:15 +0100
Subject: [PATCH v2 03/18] dt-bindings: iio: adc: ad4170-4: Allow running
 from the internal oscillator only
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
Message-ID: <20261210-ad419x-release-v2-3-f51041539ebe@analog.com>
References: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
In-Reply-To: <20261210-ad419x-release-v2-0-f51041539ebe@analog.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796917961; l=1717;
 i=janani.sunil@analog.com; s=20261203; h=from:subject:message-id;
 bh=3t/fQ5tHWtNayCjAajeON8Z6erkmpdEzlXKNWgZNumU=;
 b=DUow40sYgQm1/H9LZ117+cIuMXPshz3gruLjCYqy9O584+HAtii5QvObucyF7uXE71DlS6TmC
 xLPv1hQJkvFBCVo9rIbdCWPVrVfWeiuaA7YPFrJN5fZMTkpAznqvfx2
X-Developer-Key: i=janani.sunil@analog.com; a=ed25519;
 pk=h+uqDH4ldx3bt0zw9RZa0Mu1beWoTg6aZNNxzE7vim4=
X-ADIRuleOP-NewSCL: Rule Triggered
X-Proofpoint-GUID: eG92wu0UohdYJPZCH8zNdvCgKkwR5bGV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXzijzs2pR6WWt
 aNt7u/PcgnUQTdqv4Vbk/5/nBRW2j4+uC1U0GF+iwRXOMVeTIYifJaDgBajddC/cnLSOU/Z5TZ+
 UjE2Fu+MP5Fr1WchGvb8S3o/0DbHmTpkgw5vxMy+ewQcB/SldlXm2NgyPrLuH8LWss77bi29TLc
 wQjr+mYuGvz3l1hO0qvLKmnnXgwVetonywerB77aPwMeTSMm7Xhistwu5sTj/bgAwrV9xIrPTt9
 OKit7BtUUKOR9vBbz3gprXHA2UEPTMmq07fFJtcHHXjvEUlbP0SWZukIxMPWMXjqoBWD/pSwpQU
 3IKn4vIck0zX9vmxCXiPAWN6XVy9VTSeWWakmq7DVNRwWbrRSVAnGYZbi7I9+zwsMpNAirByngA
 wQRI84kDlRGt5mOjr8a3aEV+3JR6h6G3eRBO7mlKE0G8Dvfb3QNkuorMTTI2xWIO8lEXjly6tas
 Gol2CMHxTBZidIW9FAQ==
X-Authority-Analysis: v=2.4 cv=e8GT2qp/ c=1 sm=1 tr=0 ts=6b1acb09 cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=OmVn7CZJonkx5R5zMQLL:22 a=XYAwZIGsAAAA:8
 a=gAnH3GRIAAAA:8 a=tP_uV4iHDK584_8jcbgA:9 a=QEXdDO2ut3YA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MiBTYWx0ZWRfXxLAIHMoHtTnY
 okGMGmUoLbdr4/AqwjnWwuAEsHwwZTT49RJyoXyey83VV18sdv0S2GCFemiq6r5UmMjnsz+RaZM
 NA3PwnZzWYgISrvxevfe5iRQ688lClDkxVZHlxQcL1TpswPqmJH3
X-Proofpoint-ORIG-GUID: eG92wu0UohdYJPZCH8zNdvCgKkwR5bGV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 suspectscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100062

The binding requires exactly one of clocks and #clock-cells, so a node
that neither takes an external clock nor provides the internal clock
output is rejected, although the driver supports running from the
internal oscillator without exposing it.

Keep the two properties mutually exclusive, since the external clock
input and the internal clock output share the same pin, but allow both
to be absent.

Fixes: 1b3cee41235b ("dt-bindings: iio: adc: Add AD4170-4")
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Janani Sunil <janani.sunil@analog.com>
---
 .../devicetree/bindings/iio/adc/adi,ad4170-4.yaml        | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
index 90ca4e39c216..cf4064b4def9 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4170-4.yaml
@@ -231,14 +231,14 @@ allOf:
       required:
         - interrupt-names
 
-  # If an external clock is set, the internal clock cannot go out and vice versa
-  - oneOf:
-      - required: [clocks]
-        properties:
-          '#clock-cells': false
-      - required: ['#clock-cells']
-        properties:
-          clocks: false
+  # An external clock input and the internal clock output share the same
+  # pin, so they cannot be used at the same time. Neither is needed when
+  # running from the internal oscillator.
+  - if:
+      required: [clocks]
+    then:
+      properties:
+        '#clock-cells': false
 
 required:
   - compatible

-- 
2.43.0

