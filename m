Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709954;
	b=L+H3DKWScPEH495e02zasKMjMMQXu0SYJ5sa5hGro/s6GXQPnRsmwGZ1EWSW+3sArxzc
	 iRPxc329p/mP1DLEhjCvtq6vxw5dKgrMbNTIybUnUsiI6Yg17KshETRdZ+0OjRWzqAW6Q
	 tOl0BWscidL+j/6xjhSj7W22EizFTO+36eLAlmTFc2OUFpmPlDA/Ea3Pg2CSJfbLhRxjn
	 VmM4dw9/sQKXwS+RMjrqRDczlrGgCCxqTXunhoxQQXC9KPu2lalzjjrqXrllDSJHLjMUz
	 wECnL4iFYOAtE1m16l4xE8jEjhCorYlCgSweI0UsdHWlrA3lW6wl5paZBi8SbuCt48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9RhTjLKZ8cvJ1IqPVstZimAJ5ETjDkJaGlFPpkMQ/hw=;
	b=fAOm0Wx2VO5hFhZAWaEi1jDZsW65+Kh+OoJiJEo/PEm7kQ+sbPGGJh4++xplu4Oq7iB4
	 hAjyIE+bSsTR9D043TdrRJQYTfVxeH3wrx7lFKGokUSnGaUOFAvcBCAQXpvK2mugCchQO
	 QUpvLZCbwlcCoQofk9x2rT91FtAFmICMJFfU8QhE/MQEF2iKQUwuwED94JcFUAgoufmqb
	 XN/Z9nOrPqndCRI/m2ODT4nMQo7ooIXmRTrVuDx2vWIsALmRmweSP+rjBsVf2wGq60ff9
	 9HPIrTU4hvIFcvvuDtWo1qpIPlAwkHtrnjZk+l5Qq4FYiTrk84OXEk0YRM+pBAlgcug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuqXdWBr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHHOkSJg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E8E606A683
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E8E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuqXdWBr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHHOkSJg
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9V0ST2731599
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:39:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9RhTjLKZ8cvJ1IqPVstZimAJ5ETjDkJaGlFPpkMQ/hw=; b=kuqXdWBrOgh5DPnH
	MhuHhYwZxI1ZhHB1Jze8L7uWKLgRT6UKFNkq2uFt0ZNVllNJ/+UsB0uAv10C4byh
	QvYw7BJKN3p88OUwWnHx/yuOoMa9FXYdxzSZqgE4VYyBv77ET7QWfh4krHQYii4m
	FbrRMkJLQQFUFJjP4lClagAvlelQdWFSw5BjB1Ef7TLRRDrJQX29NJAhDWh+5M4L
	2YXu2d72Lnhv6I8OqrbAJH5smzVK6zpQTtPQoewFAPEiPf1CY5nhYEPydTUyJHBe
	S/gr/kdMpEM8uouQe+qgxCxoSJ8VdvDvOzdJL+WpQeJwODEf56el8GITRN/o1mKj
	itnpeg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6tfq5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:39:13 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so4799241a91.2
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 01:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709953; x=1799314753; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9RhTjLKZ8cvJ1IqPVstZimAJ5ETjDkJaGlFPpkMQ/hw=;
        b=NHHOkSJgR37zN/O1bbVPmy/vRnRbhtHI5gHb0FNvzAcjDvHNHj6i3Vlx5dJHw0y+Ao
         5JLTm7vA3ECPYtap/KAZQH1oKn+9/TvKyexC/7NfmjMKSBL+dxrgOOMwEj3z3iTzJ+8t
         O4fkGd7zkyzXfRgmwJ9lUhK/r/d+ZOhupPRfmF/jX9DOXeh/UnXFp+qrv3s2nkvxqSja
         cxSX9X0V8Sswf6il62H2uzHy3CHUL9Uu/NKGYrp6vm8Eos8b3r57v/CxPsVqRId6H6XK
         gcbIFYK3oQxfO5BxZ+ZxC92VXirwO9cHeoIMSC6qAs6/YhR4p2XAJYxJP6gOnbQo3uhp
         iOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709953; x=1799314753;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9RhTjLKZ8cvJ1IqPVstZimAJ5ETjDkJaGlFPpkMQ/hw=;
        b=Ucsmi+fknr6V6r5G8Is+xh4l2UOdzMH24iQYZdl+XEiAnXf28Tdb6dRBh6KKTmblTe
         j9LYXWnTB26loNPLHTCCxk9z2lGbjLbIr8r10NPHkua7LadDHqBrVndv+hZo1znYI97u
         POKm45gyZAlIzui2xcxSffqGdgq+sUEr4jY/lb6ymLbsWGnTGrN6BBaN6i/uc2JLO3Vt
         6eMEBtKg1ESGS0ikhzkBVQKFrL8krjmCvD3SMMNUKN73utQZuT7EoK+ZX4T0G3TZRIkP
         GtBGtAECuQZmFnKrNqCX2XIh+R2HQW3AImQHHCFjX+DEDLcdGazyL28lXz0n8plTLGWx
         bAQg==
X-Gm-Message-State: AB4q+uFEjakFfTGwqVULnAZD6KlMdbM2ZvKKnzyoAZHzMX23S20G/dDg
	hle/wtr8nR8b5Fii9EcfoN165KF9hHzQVnXb9x+bM9xchdQ5VmrsaeiAIzLVfbim7ekAkaPUw5O
	1MHpdUNV3Q6ar04669PchM3Fd/X5NTQourhijncYOskgbUvij7oVbWZi6h5SGaGk=
X-Gm-Gg: AZFdTZdEjdcUAoAu/i0RVSKTPbNL//FERyJ6B2wvtZ8Ap1VQbm3Cc40/mVVXP1fxiVT
	6xMlcT+pJ6qhTknhf6EgGygksLBqoBGzpa8I+Tr0tDIiUkYV8FHWighLReiXOIdRzN+Y2Nm5XZ5
	O/RrTfBZ1VcZwIPqhWL9EEqv9gP6AuU6/vx5PsrZzBfb/apEmldfexRTEyhT36b0bqVcv+2tVrS
	/dK30vDSWFBjBH6YOdOxTWAhzy0LMlbM06ZkBjXZZg4pJ4Z2dCz042mfQ8RPThx6dwIWukFIj/k
	F9weU6A7OYQ/SOhNgQ+tyzpZUxM8uUKp37BtEiMubJAPTE4YFIxQ9ZDkfxgtP0IQCS6YgLKhGhO
	c/yTypCd43/S5yBTQzb7EE3GO0hnaE/xuHWY47dgfvxAgtOlv3rjJTK+JsQDRbyQD6+2UrLJCDR
	Um3fI=
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id 98e67ed59e1d1-3bbc2b30314mr24025337a91.3.1798709952988;
        Thu, 31 Dec 2026 01:39:12 -0800 (PST)
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id 98e67ed59e1d1-3bbc2b30314mr24025319a91.3.1798709952529;
        Thu, 31 Dec 2026 01:39:12 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:39:12 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:40 +0530
Subject: [PATCH v3 10/10] iio: adc: qcom-spmi-adc5-gen3: Add support for
 Gen4 ADC master PMICs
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
Message-Id: <20261231-pmic5_gen4_adc-v3-10-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1638;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=1w9yTAyLucdXxYhPPxgrg5/5FxEAq1YuVrA2BON1DFE=;
 b=Oa0YOE2dESGRWSb3RXi4lfwTQblQBne2A50oGmsGpbXfreEX1SZe4ylbsda0HBMwCB0jxE6DE
 IMUExgOFHRiDCDH7OZ9sxGupTWAy+wQUuXiUWgPPn7on7hjMlCxmPe7
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: o--atJesOXMyKDrRzpqZzFpN3aiqK01b
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3622c1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Ug6b_3haKecD3s3ke0IA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX+o6woDNqbo7F
 cYf+kxUPOMCKtlpIVhdA47Dt1+Hcs2aSj32nU03G5YUPeOUlgIiHXgLiLVbsIekMHnv/avN8XF+
 1/QPBqrEPljryqO5vDsS6DHOLkpVVa0=
X-Proofpoint-GUID: o--atJesOXMyKDrRzpqZzFpN3aiqK01b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXygbliw7YaYjo
 Nok4/yGvhT3mCEVO/ani6OXmJMNFGY7YN+LW3m1OS/9sVRSlpljpMsfP3IraAg4FUMKRa1WDhKh
 4dWDil+JfYnMK9UfCVdfUgPWfWysHO5WyE6ciWVBqHbeDBb3MKzh1lP4JanIP62TVjFQFdjmG6b
 tX7JyvwsjW0jstxNp7rkEXpbXQMf1SG3G73JE4vGZa9UYoykCq2YEbKZlbSerzkfqetTmEmpwTo
 jYHQUn1rDvtMeEvuWGSOnL3wAgSVEVXz/wlCU1tcu22dgSizqwMzgYNHNJnCP+OcV5tgB7cQvuD
 GVrcFbvOaLjbF+9lnNyU3eq/QhUQRCTx4EANX5Htrs6NOmD6g7gOrDUASPKfpZhsFVbtq7dYPrg
 DRXSG8/FS3fSKagDzjm2qFj4sjihILBi2LQPBCxi29tDKbCOFrVqZUkzT+c0+GoqyYipkJbDpvT
 uc3Go1cjbWN2gviifbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

At present, support is present for Gen4 ADC channels under a master PMIC
with Gen3 ADC, through the ADC channel property "qcom,adc5-gen4". Add a
compatible string "qcom,spmi-adc5-gen4" to support a master PMIC with Gen4
ADC.

For Gen4 master PMIC, add a new DT property "qcom,adc5-gen3" to distinguish
Gen3 channels under a Gen4 master, similar to the channel property
"qcom,adc5-gen4". A channel without either of these properties is
considered to be of the same type indicated by the top-level compatible
string.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 24937648776a..a2dcb7cdf77e 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -527,8 +527,10 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 
 	if (fwnode_property_read_bool(fwnode, "qcom,adc5-gen4"))
 		data = &adc5_gen4_data_pmic;
-	else
+	else if (fwnode_property_read_bool(fwnode, "qcom,adc5-gen3"))
 		data = &adc5_gen3_data_pmic;
+	else
+		data = adc->data;
 	prop->common_props.data = data;
 
 	if (!data->adc_chans[chan].info_mask)
@@ -597,6 +599,10 @@ static const struct of_device_id adc5_match_table[] = {
 		.compatible = "qcom,spmi-adc5-gen3",
 		.data = &adc5_gen3_data_pmic,
 	},
+	{
+		.compatible = "qcom,spmi-adc5-gen4",
+		.data = &adc5_gen4_data_pmic,
+	},
 	{ }
 };
 MODULE_DEVICE_TABLE(of, adc5_match_table);

-- 
2.43.0

