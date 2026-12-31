Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709891;
	b=c9XvpgDcRrV5LsNJM46ntSI5Q1PhpdNCSn/nAmaOp47u8wHgmqYxJfkAvED4YxXlJH08
	 zkwYnzfvJAC4FMxcHY06HLdvnd7rB7AokyP3qZ16jahGIJeIdSfqAFcVsiALVxHMYYU76
	 72RxR/EjcjF/s2HnsWOw+bnOzckiOLo1k/fQnE94utzSptPTn0rtjBG1AnEudFdb6H1H/
	 Lyk+vs/dK8MJvf6JWBA7zR6q72LTd13pt6rjnE69D519EdhK0Wr/zyd1g/H6z6xPMH+b8
	 M1xvG5K4Z4RWhvhQufNZk++C9HV8VYyV+yCmVBrJvi3Zn4MyZ0Q8RRG0PYD9U2sJZ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8rKzf/sNFFOoKw4yZFuFDP5PJALgfnSLoZKflDNx7fA=;
	b=mCTHaqiLZsCqDXV+SC5dq98Sk/vRaKz5/EG2LmBaVgtHMPbeVUMq7+kcE1oaHHHaUEka
	 noRuaB/X8nGMVFzD08pGRCIfm9Sy3I9rIpX7waFZvwIrIH/wuSU8kQbyawxmn66cV1Z1U
	 UIO3UNrPxUCxKAyywYxtV6Wscl2dLmoOBBZ9NorEeAVfWS4fVq+8Rp2vDaRevAJtKaZt5
	 VYYfCRuO7h0VsEIXL3r/EJf+Ax/gHDbgAvzEQCMn4W169rz0XCvIXyYxPIyWlmUuU/eRo
	 J15I+kvwMM3pufENmo6458ezruMklRB6Fe2pXbNI9pzj7Nn75DX7gUkd+oJyoI/FfmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5KpUb3u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hogUNA04;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C964D606A684
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C964D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5KpUb3u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hogUNA04
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VZ8j1763303
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8rKzf/sNFFOoKw4yZFuFDP5PJALgfnSLoZKflDNx7fA=; b=e5KpUb3u/VG3A33n
	u99PEE7cxL01BmLmpr11beWa3eGYyqlcc/NaqNo1iQWCt664yUi8N8C42msNEwSP
	RgjRGNkMeoaFQeVwNwKzgMw6kS+oRMB8kPDa/uUtCq7JSSvPU5AC+atrdIPDyK5v
	9TOEApNQyThH7qaXurR6Ly8oSm7aJZrMjmVNeSFT+dHcr+LdmxOFvvt86R8XOhGn
	SZO/Rzz8Doin9RoHbKx5QhS1RermwYb2gZoAqT6vVqh6JYU2VcE3/snaeJOZ+u11
	Xu7JK8vNtygr7riK45WXEgDW0aTbffqSvV5mcTPAiXGNdcadgdGBdT3/1rK63SPl
	oYaXTg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh438-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:09 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso3374925a91.2
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 01:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709889; x=1799314689; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8rKzf/sNFFOoKw4yZFuFDP5PJALgfnSLoZKflDNx7fA=;
        b=hogUNA04h4ay3fMAScCZqoYwLkgHSvYLGo5Z2X3ROOz5tIKQ87iZKHDQkU+lQRyG8C
         yJjMfDj4VBLBtHlT0xAQYyJckocUZXR9VwxZaEXoJFQN48lyx2URTkPSPgdNdm+a7SMU
         3IznpSXV9rpcIgmTP65NuByvwkKTFHiU2TqfLqzzA4l4fJUuBXRPpysUV9LK2aE4FFlH
         +sMKIaH+x29aGQLv5tRYlLd2ijHgMSnZjUqDGR6KHT0LOEmD/1zuDseRJNv+1rxrX3iH
         m8mKPFhmD0OBe+sg8xdPKiKV6ul3S4dE4Akx5HV9F0eZGSEiVv/W3ug/oBCkoY94Uack
         NtHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709889; x=1799314689;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8rKzf/sNFFOoKw4yZFuFDP5PJALgfnSLoZKflDNx7fA=;
        b=A1fViRTYWpbVRrrqAgh/5bo56dWRHbOX2uRZ/z3SV/ncnuswNp3OcVZ+Pkqbn+pKk6
         2d8GDxuhjXycdXi4GDwVTMwV47MDrFucoJrSTmkKMui1wTXjJ0dGgkKnrVGtNtRBiaAB
         K3TjZrYhpYJ+it8Z4KS8DgC9LsZIy1yFqyEOtihFOYqyc5kBbWIn6yLblCT2sWYE9yZ5
         ENzzrzAPkXyQvmbhov5Mg6QmuRXGpZW1LJwAVnkBNop/x+jyw+60emv3nYv6p/V6YtFl
         M/c/Fl0vMaDzM06te3dH+s6QF7Z0E/Dh7gHeVQVKi9zwtwLVxQn56ceqzCE5aZ2hB+OV
         AwhQ==
X-Gm-Message-State: AB4q+uHUXHH4HGXOg8LqNHazLN9vTQrB0V97v/DNSLjIphwcLY3ThmWn
	6rtJziOAiLhKj69AQWXCt+UPd8Yq4iTlMo5Tp/dGH+/3Gm3tp5gKMcy6PqdXGOnxQIGN+niAwRM
	911xHbucN5hMl+meqTU3NZOcnaOcnqeaE1g2Yw/3raiZsl81iZPMcB1ZBnym7r84=
X-Gm-Gg: AZFdTZcde895qAF1OoI2R97uCc88a/DgyzKarw4M2zu/MbEHBjrofUoOEgNBrJgaDPc
	Ogbrf9B6UrbF+LfhhnwYBDQf6I+ehSIaTWW5UCJ8VjcwDzQ9saVCv02QwGrhgTPbCF6qT1zTnW1
	ZSo25m2PA+al7HI6JlHUgokQhNRw/1+q9c7LtNcwqlc8Eqc9Ex2WNn83ZC04xzoX+fr/UEHNKLD
	149FJg0W6/ItIOnWV/JZHiGNe1MeuiPqYQYLgIn/JpM7kbgkGPfrc9HN6wpx9bFkHqwJYsR75Es
	/CKzEwhXpNOkKBPxg2oR2tCwbtB5dTnfZwxJoCfgAeDrLNzKt0XqfuVUCCl+xGSPYAnn17aOw1I
	jFJf/fS3CAihm3/PZT16zgrNxf/5cWYKC8aI2S8H917rCv3ljrHUD/32+bjKPXfF5Zxn3LN7ns1
	ANCGc=
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id 98e67ed59e1d1-3bbbb8dabd3mr23841886a91.48.1798709889131;
        Thu, 31 Dec 2026 01:38:09 -0800 (PST)
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id 98e67ed59e1d1-3bbbb8dabd3mr23841848a91.48.1798709888593;
        Thu, 31 Dec 2026 01:38:08 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:08 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:31 +0530
Subject: [PATCH v3 01/10] dt-bindings: iio: adc: Add "qcom,adc5-gen4"
 property for ADC channels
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
Message-Id: <20261231-pmic5_gen4_adc-v3-1-e0a9dd66e52a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1970;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=nWcoP+qtuw2y4CmdS0tx7PjYdiObDAK+Vv7CEUVf6Iw=;
 b=wTrgTdakKxLXI6PlgL52x0m9WNH2Gf3wec0GL/VAo0m0os3VJockAH617gAnzuMl4GKi+XVJb
 /nu5ElyGgY8ApF1cbyUm/xXt5Bln016RHXreqVW+Vesbl9wtVeFP3Xw
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: q_iKtRE7mKgvSpuqmWYZHG5bbozzPy5U
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b362281 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=AKg146UrkyRmMzRSXpsA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX2QPWgc98k44w
 ABct+XY9MSGlsM5vc8n20nLP0xn74bwBqmL0uqNz2MR8O5NhH1tUZ8vjOiGo2X+v4K6AK8R02a3
 zjQQNkiNYLi3Y4SxJ5Y5O3E6WLlSAdM=
X-Proofpoint-ORIG-GUID: q_iKtRE7mKgvSpuqmWYZHG5bbozzPy5U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX7GwUParhEaxs
 GKLN/P1ZjsJlP0eivqyUUXKRoIcFsI/AXjLDQJo+kfJkVxjU8g1+DDxAB6Ni3YTy17kPv5ZOXRi
 WSLZnT7ejEi8JP3L8VGqUDHyQxLOHSAP+qWNs6O78bL6m2UxjSSehM3DnrtRTC8bqUhB8DomrOD
 crKp6W4EuQqAt/FuE6gIHFgR6W8PdTN6o0unmX1iIugwD3J33SbAxrA28+eiM2q6W0U+GCMdMEL
 b8Aq636JT04ZVPcjeEfUJUOKbym3Rah2I/MOA6J8OE2GO0GOKeo9IEBx0P0pFFzSaP1srTNCwUg
 OXekwCA8uxxt89KrTGtFSPdqpJaGXuIHrnXmHTkVOTjETjwoyJp/WOfMVK0f326j1mCWVIXI1Pz
 d6aX1I1JCvW4HUdKVzFMupiR1mFtZ0LWhEoDghpTu+zvtnQ2J+LgtiIpCSSJxDRjjWbV7fozOoT
 ZFRmIeWRT6os80KpGHw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made for
improved performance, mostly at the hardware level. The main differences
are increased ratiometric conversion resolution (from 14 bits to 16 bits)
and increased bit field width for PMIC SID (to allow communication with an
increased number of PMICs, supported on latest SoCs).

In the Gen3 ADC topology, the ADC peripheral on the master PMIC
communicates with ADCs on other PMICs. It is possible that some of these
other PMICs have ADCs of a different generation and may need to be handled
differently (for example, on SM8750, PMK8550 is the master PMIC with Gen3
ADC peripheral and it communicates with PMIH0108, which has Gen4 ADC).
Add the "qcom,adc5-gen4" ADC channel property to indicate that a channel
is of type Gen4 ADC.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
index 149f4af8f4b8..baa1e5d76e1f 100644
--- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
@@ -83,6 +83,15 @@ patternProperties:
           This property indicates ADC_TM monitoring is done on this channel.
         type: boolean
 
+      qcom,adc5-gen4:
+        description:
+          Indicates channel is of type ADC5 Gen4. This is needed in cases where
+          the master PMIC has a Gen3 ADC peripheral, but some of the other PMICs
+          it communicates with have Gen4 ADC peripherals, so channels of those
+          PMICs need to be marked as Gen4 to ensure their conversions are
+          handled correctly.
+        type: boolean
+
 required:
   - compatible
   - reg

-- 
2.43.0

