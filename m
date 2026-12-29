Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573459;
	b=qKsS22rOrhdFiImU8PbsEC+/jwVinC6znDU/g9IxVJbyuS8B/QK2tS6YxFjIYNXVLytx
	 zcJg8IBC3knxP8fYg3UPmSszeJf3DVni25S8nLduIXrpZvB58lXcxef/zmZ1WgyXokv8r
	 ArGwjhYXLIiINBRTUJWAUKI57/pWT4rDu33K0oSPmJuFzewyolnyJ1wyeRqhPqPsQJq3+
	 TcSp1N3CFnKcWpTxMiOI6q1rW6rshpxbuJBN8U7213G6qS4pzNHnA7bbcQ5p4zjzOOPW/
	 gvDkcM7I4ssAIqEBdNUrEc6lcPF3Uuc6fjmDkSR/ryYIu5Wz7YcNxCZH62X0usAZB/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-ADIRuleOP-NewSCL:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cc9RTa0mVkgjC5iGouGILJMEoInQePJSVucjMDd/vXU=;
	b=hUrJ+xfMtCOEqqq5KM2A96JaDbZ7nYudVUZ85Rte6MF2bRqOEd6iYoL2MSZ0r3e/h1+A
	 nvwaRbb1MysDqE3w3TUfJ2igv06/dEkYedrgoYcMYF921TggwMscpdljIAooZdIYM6yo8
	 HxedLsUEwxetMks14n2KbEFSAJE0CGy/dwJ4wkPxWHpYpN2YdQe+Fr0FfH6+wb7q/8gq2
	 NKemKqqV6mXBUqLO/X27oFecDQ5kr+Lz0z6jM/qDSnjbk9eKYb0WnC+DpuAqqYICCkGLa
	 XX+Zdnv7lxq7Y3aRzm2V4TzUa/o/iLT+lakz9ZBKqM4vL9Tjp/urFtmKnqJRN8zTd/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ouBkuxCa;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=w5zvVJVT;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD14606A31F;
	Tue, 29 Dec 2026 19:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=ouBkuxCa;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=w5zvVJVT
Received: from pps.filterd (m0167088.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTJav6N3485814;
	Tue, 29 Dec 2026 14:44:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=cc9RTa0mVkgjC5iGouGILJMEoInQePJSVucjMDd/vXU=; b=ouBkuxC
	aGKHRzY5qezkHR+HM4Jl9Llg58h/s+Ug2LC8RxctTOBhEOJknGUyfpOTQgB5LyST
	Xw5e3J05BjEf0l0CZxqwJApj6JWCecAH0OTt/01ihah6eVeUuZPmukD87J4FlyAh
	p8+UC4OkOq6Xcs1y5g6UDaq8ZQbIq7M+1bWAQcnr1xaA1PQl8J+8j3OBqXI0YHbk
	/p+/Z2NF5DdfaP8UCUv86jse/Jqjb4Hiblv9wlXuA18C37aNRYK32X+IPErAHmcV
	buju5nxzQjsaqGEVJEJ4/JRtuZPj2Bg670Z5ty8mKm+jZYqsOXx5LUwJ54NOPgCq
	hE6H4YEIn0V8KHw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=cc9RT
	a0mVkgjC5iGouGILJMEoInQePJSVucjMDd/vXU=; b=w5zvVJVTVKoqYicTnMHPF
	PrX3nqyfU+PPJ5EnPOQtlWlz6Aop61VXTVtOHv0NeY7jM/Tf0szyXxn1H45DNyLi
	jw38EShSQMqzYWTcFvJh1ubMj1HbQgu6e0dbZPHgYZWmzoibVoH0PMog0bG2PbXW
	mV+aOMPiosaE6WN01EjrppHvnyVN+1GoeYEoKGGT+vQybvQFyd/kpPjv7RIyT9tG
	SRrg94pAsXOsFdHxBeSF/fbHJkuWg1pSiDxMZ8CvKp6oxGh5m2x5hdbNwu18fh6g
	qKDdVlT7OxikAWvCZNcPuN9BZC3nnS5koEpk2/+/Noc/bzm8BoNLms/rGPLmfpU4
	w==
Received: from nwd2mta4.analog.com ([137.71.173.58])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jv8dntmg2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 29 Dec 2026 14:44:13 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta4.analog.com (8.14.7/8.14.7) with ESMTP id 6BTJiCvq010460
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 14:44:12 -0500
Received: from ASHBMBX9.ad.analog.com (10.64.17.10) by ASHBMBX9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 29 Dec
 2026 14:44:11 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx9.ad.analog.com
 (10.64.17.10) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 29 Dec 2026 14:44:11 -0500
Received: from work.maxim-ic.internal ([10.66.6.192])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BTJhuCd001872;
	Tue, 29 Dec 2026 14:43:58 -0500
From: Marcelo Schmitt <marcelo.schmitt@analog.com>
To: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
        <devicetree@vger.kernel.org>, <linux@analog.com>
CC: <jic23@kernel.org>, <Michael.Hennerich@analog.com>, <nuno.sa@analog.com>,
        <eblanc@baylibre.com>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>,
        <olivier.moysan@foss.st.com>, <marcelo.schmitt1@gmail.com>,
        Conor Dooley
	<conor.dooley@microchip.com>
Subject: [PATCH v4 2/5] dt-bindings: iio: adc: Add AXI ADA4355 IP CORE
Date: Tue, 29 Dec 2026 16:43:47 -0300
Message-ID: <cc233030bd5f3215cd979814b39052df3aecc671.1798572990.git.marcelo.schmitt@analog.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798572990.git.marcelo.schmitt@analog.com>
References: <cover.1798572990.git.marcelo.schmitt@analog.com>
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
X-Authority-Analysis: v=2.4 cv=CO6/zhrD c=1 sm=1 tr=0 ts=6b340d8d cx=c_pps
 a=3WNzaoukacrqR9RwcOSAdA==:117 a=3WNzaoukacrqR9RwcOSAdA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22
 a=uXIjobp8t2wMuQ0fPvqm:22 a=wI1k2SEZAAAA:8 a=XYAwZIGsAAAA:8 a=gAnH3GRIAAAA:8
 a=lleHVQB50WNLa_BNRw8A:9 a=qcg49hLlgF0N60+LroqrWnV/Vu4=:19
 a=6HWbV-4b7c7AdzY24d_u:22 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX1A4OhJPbf2Gk
 56YV84/ryFxuQguyzimGYVLZZ53GnAhBUTTgpgVK7gLigDntz3iWVBMv/+P8Mv31eVZ1iAEaK4n
 9sr/ym7h8BIp2FJ5gUp4OnNlPIY7LaOHQAtguZT9uViCi9oOkn51
X-Proofpoint-GUID: g0u3TP04nx5MUbi-RkDZUgBIzHeedmS7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3OCBTYWx0ZWRfX//8GuNWaUFDo
 +HHU+lKBHKgbXF0a3gJNU0uJy3SS2f1S6DKUisJeMMP91sPJ/4PE8g5azIclbPVKG0GWRGIDQlb
 lUFFBR8Sj0IcpUwg16mBtH5wMYqal6/g4UEDOA9KQT9kk90LbEPP2srGIcOtZ6JqQcU/AWxfhN7
 C4Vdb7U/vbV0EE/gRgKUivYFvzKKRgsA0ZRNp2+6bhjhIKQ6L1PK7fFP9lkLy9FzNe957E9AYp4
 N755HJbERQXHf2DDV96JG/bTXGG91S3ktULdf2KMfEBc+oCqDtspk70L4u1RD0YSV/+ir+OiPxF
 mXGNphu5KS4FDZ4r/GrTmuFDAZ2Sma6rd+YV8jj/lKupsGiwhLZrdKM+H3TvTYuWuQH69/CCmAN
 X41WAL5QccwJAg3qoa/T1543Zetb/oQSIZhsYNBoQf0d5kgPhUnMuoB6yj3PzkfdbZpumafeq4f
 AAtExd4q/zAYqldpNOw==
X-Proofpoint-ORIG-GUID: g0u3TP04nx5MUbi-RkDZUgBIzHeedmS7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_05,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 impostorscore=0
 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290078

The AXI ADA4355 IP core [1] provides the HDL interface to the ADA4355 and
similar designs. It differs from the generic AXI ADC core by including an
extra register to report data synchronization errors.

Document a compatible string for the AXI ADA4355 IP core.

Link: https://analogdevicesinc.github.io/hdl/library/axi_ada4355/index.html [1]
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Marcelo Schmitt <marcelo.schmitt@analog.com>
---
No changes in v4.

 Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml b/Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml
index e91e421a3d6b..fe0f526b0ee2 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,axi-adc.yaml
@@ -38,6 +38,7 @@ properties:
       - adi,axi-ad408x
       - adi,axi-ad7606x
       - adi,axi-ad485x
+      - adi,axi-ada4355
 
   reg:
     maxItems: 1
-- 
2.47.3

