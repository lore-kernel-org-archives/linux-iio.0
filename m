Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.135.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385570;
	b=xkTco0W3lQxr8DlYqoruFtbrpp1wcUrHaTS+6v75NIR0OmQmLDDBHRCepcrTD09ubUpt
	 3EvE90qIf0st9ZkXedoAWd24aCwBhdoVcx9y5TbG0EJpjjV+61CqGfbwPy+6D2exUk6CU
	 iUr5wwGmAqtDzim2OTibRZ41cbyp7FoK0/5XPhiFwbn1jevtmXi1i9KbUPQnziHPL8ri3
	 xyi7oCOoNb6VkGGBSTo3l6jhvKi5i+1XNGVVa3S9Wsp6cJxDAoSxDUcfCpqYeSqrtw5ya
	 cflqXJMIIFLUjrclBlK1613K5tWLJT7K5ZaPcFWsDf0V5haX+T13SLOaaxwm5GLItfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385570;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-ADIRuleOP-NewSCL:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Kys2FU1V5dgmeMTD8PLbJz7AnVE9fV/iLN6q7D9398=;
	b=pNSEJ2oaHa1B+OqxjNhnaXBHKVxfbwIRl2EHUTBSOKkA49xaUVD15wO9boZpt3slHB6a
	 PFBF1xo905/e09BUAs1SkFjP8OQxuMwHDZ0vru1UM598+lff2s7twFscl2kPgOTTlo6jv
	 FBaeMT9/KKmQEU3x+qHi/4VsvgImqE8S+l/HnHiKovg1AFmIsSOt7l8kRK/usJFOQXCoG
	 mXmv+Xlf/xgzAbU8PJh0h4tyv2JJdy7DRgtYsUVWSh9HLw1z+j42XYyD9ZXF42vDPLBgR
	 yU6SCqCeresYGkTD3eftTSqzmLaTRU+5A0qGKpD5ZTFNPeh/751RNzKNXUgF+VPzLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=WI4NubSM;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=mNPPvxko;
	arc=none smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5298606A338;
	Wed, 16 Dec 2026 01:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5298606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=WI4NubSM;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=mNPPvxko
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1eu9R4172320;
	Tue, 15 Dec 2026 20:46:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=5Kys2FU1V5dgmeMTD8PLbJz7AnVE9fV/iLN6q7D9398=; b=WI4NubS
	Mm61Ak4gHGaMYyDoECQxUrjVGg2vZMfFNSkwwdDSu/ihdQTKP8fC4kWvWM/FN4tx
	4kmGtqkUL/WAgjgZRpEqTfapg7YtcrSBmEXtwGXsvWg75t7SNXOR2oZ7mkIxQgfv
	RRtd/7q1JiEziqwjYjDEEtCWWO82yzwfZ7iLedLci7GFXMxQVX+0hnnx09RR/gtu
	hK97tsaGJQFTcLz3w/G8aSoEGNKUR5EHDn2Kkl/Aq3rTpoCdqPxTLsgL0uMO1rCy
	2m7tjOB2CU2GA0mIzPQtoVf+vbvRxBgXHIF9ZBumE3Cr5P4s7ChT2UT8rdzVwSSa
	tUSjcm2LHx48gKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=5Kys2
	FU1V5dgmeMTD8PLbJz7AnVE9fV/iLN6q7D9398=; b=mNPPvxko9m+rgsHfMj8FN
	bRnalttFI/Alp7tmFKSwW+Fc0jKUsCX+im1SseWi+5w57CEP/PXz8rJ8TLCjxB+E
	YKHqSBPEFo9mJ66dFmZ+mHNzQ61kXPb+Bkgng6zYpVhfN5TqHlUcMoLDdHrTICZI
	VR4Uhqc5HgWw4nY+LCUXcxHxqZ4/B+Erb5mg05h7TSluNBUWOPuUn5zfgc4Bhw2R
	TeY+CXNLIpqBJ5Ij9rA9ED289gTljMhxs0koR24gloOvHqTsSboh8B8fHjbcpWP7
	IUUa01+wF9t7Xk7MnLH/wGDi+mcjoYxvyPokBX6QGobreZf8dVp7bvBhRCTh/ECj
	Q==
Received: from nwd2mta3.analog.com ([137.71.173.56])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4jkav5snv3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 20:46:06 -0500 (EST)
Received: from ASHBMBX9.ad.analog.com (ASHBMBX9.ad.analog.com [10.64.17.10])
	by nwd2mta3.analog.com (8.14.7/8.14.7) with ESMTP id 6BG1k5SO000836
	(version=TLSv1/SSLv3 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 20:46:05 -0500
Received: from ASHBCASHYB5.ad.analog.com (10.64.17.133) by
 ASHBMBX9.ad.analog.com (10.64.17.10) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 20:46:05 -0500
Received: from ASHBMBX8.ad.analog.com (10.64.17.5) by
 ASHBCASHYB5.ad.analog.com (10.64.17.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 20:46:05 -0500
Received: from zeus.spd.analog.com (10.66.68.11) by ashbmbx8.ad.analog.com
 (10.64.17.5) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Tue, 15 Dec 2026 20:46:05 -0500
Received: from JSANTO12-L01.ad.analog.com ([10.66.6.190])
	by zeus.spd.analog.com (8.15.1/8.15.1) with ESMTP id 6BG1jsKk016660;
	Tue, 15 Dec 2026 20:45:56 -0500
From: Jonathan Santos <jonathan.santos@analog.com>
To: <linux-iio@vger.kernel.org>, <linux@analog.com>,
        <devicetree@vger.kernel.org>
CC: Jonathan Santos <Jonathan.Santos@analog.com>, <marcelo.schmitt@analog.com>,
        <nuno.sa@analog.com>, <Michael.Hennerich@analog.com>,
        <jic23@kernel.org>, <dlechner@baylibre.com>, <andy@kernel.org>,
        <robh@kernel.org>, <krzk+dt@kernel.org>, <conor+dt@kernel.org>
Subject: [PATCH 1/2] dt-bindings: iio: adc: ad4000: Add ADAQ7980/88
Date: Tue, 15 Dec 2026 22:45:47 -0300
Message-ID: <d486d08820b32588058fd006c5460c1a1a6f639b.1797213543.git.Jonathan.Santos@analog.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <cover.1797213543.git.Jonathan.Santos@analog.com>
References: <cover.1797213543.git.Jonathan.Santos@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-ADIRuleOP-NewSCL: Rule Triggered
X-Authority-Analysis: v=2.4 cv=T9oZ3PKQ c=1 sm=1 tr=0 ts=6b21ed5e cx=c_pps
 a=PpDZqlmH/M8setHirZLBMw==:117 a=PpDZqlmH/M8setHirZLBMw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22 a=gAnH3GRIAAAA:8
 a=w7tsyAzgxYwgYQVzp9cA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 1wNSNASg4KKCvfnabnOBs9kBtvf41a5G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX5Zp+E9uzcvSE
 axav+7v0qkZUe1OJo469X2Xhd1DeEV/4mg+Vjv19msj5D1SHYmzkErulKHAlRYeKN+FvEWnTbxq
 pQl1s/C0ZAny0BJRYrzU6f6ZUFImNEkkiT7j9iXxFx/kAt9X9qjbCDbd/+aD0szibT1ocT6ewBa
 5c0xgr8+9ZifbQETpyVyfnuDVYKwOBV08xUUpga36nfzdb6XXC8M/d3x4VvLx/FAs6D2N9wMjbq
 Sw+eczFvsd1N8sI0JU+Wgpsgi6yYF5peRC6E0rJqQxAkcYTcASL5G8W2MMusgwSFAhMoAaBE33E
 VesRWTA+F55ugYKI4XktMgstRh8xaBvbSMu3/rVfuozuBybyM3QookkAC/Pf+UmdCg4VotxN3u/
 kpxp5DnbOQ50o0DAscAPudauHAkOvUunak61B3wHR0VL5ST2mzAVWMh9HPWaIxixC0pLTvKAPnz
 rVe8wsG1tjbG5TkJaeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX2QOA/oghpXVP
 ybAS4nBGVpmHltIkFOnRsZ/iyrG4jY5bqtqL4UhBXt9LBLlF3scODOvM9MDA/WXEiqtvLxHwMaz
 BcD8Qz5T5pAq6Ntr42JGinnuAlPzeqm7MkcaNPAX2QKY0jZjOU7T
X-Proofpoint-GUID: 1wNSNASg4KKCvfnabnOBs9kBtvf41a5G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 suspectscore=0 adultscore=0 clxscore=1015
 spamscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160006

From: Jonathan Santos <Jonathan.Santos@analog.com>

Add the ADAQ7980 and ADAQ7988 to the AD4000 series binding. These are
16-bit SAR ADC µModule data acquisition systems that use the same
PulSAR ADC as the AD7980 and AD7988, and they are compatible with AD7983.

Signed-off-by: Jonathan Santos <Jonathan.Santos@analog.com>
---
 Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml b/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
index 96e01a97dd95..6e11c6e121e0 100644
--- a/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/adi,ad4000.yaml
@@ -33,6 +33,7 @@ description: |
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad7983.pdf
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad7984.pdf
     https://www.analog.com/media/en/technical-documentation/data-sheets/ad7988-1_7988-5.pdf
+    https://www.analog.com/media/en/technical-documentation/data-sheets/adaq7980-7988.pdf
 
 $ref: /schemas/spi/spi-peripheral-props.yaml#
 
@@ -83,6 +84,8 @@ properties:
               - adi,ad7980
               - adi,ad7988-1
               - adi,ad7988-5
+              - adi,adaq7980
+              - adi,adaq7988
           - const: adi,ad7983
       - items:
           - enum:
-- 
2.34.1

