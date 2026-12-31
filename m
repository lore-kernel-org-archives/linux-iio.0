Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709940;
	b=QeSRXDJ0rh6M7CVRcgdxrHNUABmV+/MHLKJ7iOk+p5fAZvue/fuAz1s24OIPvMeYhY7m
	 4AFhBPjpUlxDIWaooDTZGEBHBudqnxwBaiufXb/L6iIWLEiwldoT9OvNnJplfDVJUcG9r
	 gTGsGxERRnTW1ABmkZl0QCwQ9rQSJhaNAob+KFwGXjUl1AzbwF12x4wubhCxzF6050BVi
	 vShW3dYnLMVUcG33nd01eYCF38sh4yDncZG0l4S2Hhs1aioPHBxMvnznEyskn7kTE2n5H
	 372OnkX0K8rxPr13EltAX7CKhsmk1wFR+gyTzDTReWma24GW7pS8rd3rIYem7T5/m8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709940;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
	b=lLSabyawQCPmTNZsQVIZWaQg9ZZxVuMv4X8nTh8JRoDC0T5/GoOwCA2dLgR5dTFVoj10
	 UCFOeeCNa4vKOD8FzSk48yNTGqtVOtMBMgX6dE0MnLFhqCa6c8M3uu9JDslyCBd/JS6Sx
	 XF0Wvq8sH2NXOQCQ6t+zfm/+li3jILkCo1klrl54Rax8aNHqb0+YXmjAxKERvzrkkRz66
	 0dZ9sz19dbXcIdrglrU8MkIR95XTjdCp4Kv1i0yNJolIPdUV61+Ca2tMH/6Gm3oIgOgwZ
	 c7nqoaK70JAg2GY/yF5XknvBqIouHJPgNPW3Q70TgA5d4iv4EMbrWJn8avmh4Y6OGmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA01606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6r9FL60;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Km9SxJHv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VIVH2731864
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=; b=f6r9FL60c7sZezua
	6ZwH1IzFlAYjuDdXF3qNazOAPLiKGP0rt5OHiZsCsjTDRfkmx1RnImn5Rh5f93Et
	j+KRdtAsr2xmvHiNokSTMK5R7mJip+WZ1nTST4BrriwNfrjfDQxrlCCq0Nem1hdq
	S6nxyVv9lW2dgDEWoy3dXXlofp2Hd/PekWyuyFgEiyYiaIuhxJ9BV3W+QVoi8DOr
	5qt7SkQX6WMymIzn/IddUErNpTF3X7Pg57E3gbfc5x0gYRTr+dCY5q60mvdnq5dO
	EwWzlzBK3ppHh5LUWFdCrNFM4I8Ys8ia9p2G8JcXq0HzQwyDBkxK/KyDdJSBiX6j
	Elwh7w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6tfp7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so5735459a91.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 01:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709939; x=1799314739; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=Km9SxJHvZ5BHlKyZRaOrRXR6Db7ONISERZ2BW9PpnVlHmKI3y2zXRyzcYyda0gypYo
         RWmcKOSY+hEdj1y0DWvG4PMgKjbTxuuHpTSJHYla+NAWk0F2Sb58IciL/7mtZnvO4Y9g
         7UQMayThFgnum6dKtg6P+fh986iOWKMvZ32+GRIOUoxjKjfsa1c6vSzuTCBpfYgjI7MG
         EU3MHUYPlRFWZCzDnXBHJ4w3eET69J57bmMYJyf/Sy+EHHJLJU/vY2j2zSDdt+8cyTaI
         QtnZKdV4KmlCMU8/71PhynVI1jz+e6mKTWB4PiV3QkOl0pVR/SRmtc+jg3S//EZDBTw4
         c3Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709939; x=1799314739;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9sSIUs2BrApA4oFrlg/3XH5ExWRYAnamFwKRUp8AWH0=;
        b=JjblEr5DrOc23EbRy/YoO4nHBa79I1/EMnx0qcDi6utlPrhC68vJPUjdvQ4Ibdt2Ij
         LcnqPZW8F6LIur60A3I8if3lk1Mp6wIeMrC7oqb5wkTVkwqe5A7QBD9f+ilzTL5Z9wDE
         YLXP2/oDG4TC7FgeqLexs+OWBJGNoZEW0aFuLT2wFVMeuV+TMVNK75ZWzVJDxrcLWEv+
         r9Xx4JDgjAJXuGIgtzLP4YZ09Do/DlyWBNLNls06UIkQp4A/suml3SplrkTWhiZBf7r3
         QK3ZQ7pKr3sQ9+XsVuVNPumzliHlyuHjZ87Wg5WjdfeqhmeECpFzokzYVlNKE9RxVC+9
         F6xA==
X-Gm-Message-State: AB4q+uE61rRASq8H3/VYgyAO38gDsGMHm0Evg68zRaN9crxKVhRiCYTG
	ftOXKPJqm9mNA7Ufz9BWIJctigdACtPcA1kFwFeuHb+ynpEK4R7mSmK2kyHADASXJ8SgYTleQXd
	b6MQnOqNMynZZc62WEch8yhrcKW3u+m481tWF/jJOB0nz+gHjeO1zCKmysQ8OWJQ=
X-Gm-Gg: AZFdTZfcPHX9zZQnDeSf/qqqwz+HEFfNHNLxqFHeUiMQtavPVhb7z7wJSKWd2uWbEog
	GYjn8RYgfnlWiuuCNHCR0yRz7AHEs4G8lNgIW+rf+3sxMAA5N6IYqVqU++ApDnI0VfDVIQ9fbZP
	avefZCFrJ3gpfK9uezLHPSxJdqh6mNvSDrRNCUyi+8KzD6wOBh/lTgdJ74mdwKT+xAMBqtpUdp4
	6goU3AGX3MZmDa88g6eShg9QO95klo9+TKUJI24txAFPTWZgHqSKUX9XxU2SpZCEzbQgZHMt6oy
	lFAKgL4CTp8fAo3nyxy2rN42Fy3qxL5wh/PW3lxbj7rgB0QJT0EuK8SWBs9VSVCs66zQebA+zNv
	0gAfwB+51AXnjFEGNhmdIzsKzTNCzA9RzfIwOf+UekM0FYfUJNsvpOdEaIo8OFNCtGjSToldt3G
	YMKs8=
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684485a91.8.1798709939083;
        Thu, 31 Dec 2026 01:38:59 -0800 (PST)
X-Received: by 2002:a17:90a:608f:b0:3bc:4d10:fbdf with SMTP id 98e67ed59e1d1-3bc4d10fce2mr8684460a91.8.1798709938465;
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:58 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:38 +0530
Subject: [PATCH v3 08/10] iio: adc: qcom-spmi-adc5-gen3: Remove Gen3
 virtual channel macros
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
Message-Id: <20261231-pmic5_gen4_adc-v3-8-e0a9dd66e52a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1334;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=Jl2m+axQ4qeIr5QhuC3w+W2HyNEwsn/BIkkk/jEDfvk=;
 b=tpAOogm2Uf9hwfjBncqeuthMUI2YtWc9ZkKZ7vqR9CoQNQISmiPkTDvrINZZNHHZuRwSE4UqH
 3/sdlMS5tyGDL8/yfZFg6IsI0S+8ZxACovRcLX3cWqnmen1Sx4NyCgN
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: Ynf_g4zi-V-CBlfzhZZHMP4M-3X_omGQ
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3622b3 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=YNQv7Wq190UJ8kr6mkwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX4F+FkJJgII0q
 kx+5cLhW7bCEXvp6mqC3DULig2KLVWKnAW2L+6x8ciAlNHLxTmTgbGiZ/qXkU9TvqHmoqdMVW+K
 BTKUORxY04teGsETBPjFgqBOmpl8rgU=
X-Proofpoint-GUID: Ynf_g4zi-V-CBlfzhZZHMP4M-3X_omGQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX+mwvXpvF4rzg
 xagRmIPLfrWOLatUVJlCNy1psGo76x1STGs1x+v6Quv9jF+4a0fhDmyAILp+03DvRHBD1ShURs5
 Emjm8w041wq3gQneBPcVsAJ88DxUGrtkEHZ5r4YS+6jT2hu+Z4fMBhZ1bTc8Fpy+HqlEePArRt3
 JZDBbmucmALmINaCSRa1YPJ84LazsXucouSD1xHnsHIkcwiuqx+SJZZ69wzUqKvwjOoInWdqcg5
 3RHqK80qsBqIAXZYtWQx6CuxcXXYLftqDyzqYgrfB5Kfhirmvj7bOU/VsI05LtmDmAnqdzTGIuT
 +SKehUVb/Er1k0dk7UETRLrkKdkBrL7DUos2/5SJiVfAAPlBf38WMWZgfJJmhGCAuGpQm06KTMa
 MWNK/fogtUGGRoJdwBDHO4S8XDcoHgjGMX0VGykdjyz9XInL3u3ofzXAG3MOShn0o6dnsABS/79
 o4O/hIhAzMho3m5OxLg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Now that the Gen3 virtual channel macros have been replaced with Gen4
macros in both main IIO ADC driver and auxiliary ADC_TM driver, remove
the Gen3 macros as they are no longer used.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 include/linux/iio/adc/qcom-adc5-gen3-common.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
index d3f37d41e03b..ecfc6784a45a 100644
--- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
+++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
@@ -40,7 +40,6 @@
 #define ADC5_GEN3_CONV_ERR_CLR_REQ		BIT(0)
 
 #define ADC5_GEN3_SID				0x4f
-#define ADC5_GEN3_SID_MASK			GENMASK(3, 0)
 #define ADC5_GEN4_SID_MASK			GENMASK(4, 0)
 #define ADC5_GEN4_BUS_INDEX_MASK		GENMASK(6, 5)
 
@@ -78,10 +77,6 @@
 #define ADC5_GEN3_CONV_REQ			0xe5
 #define ADC5_GEN3_CONV_REQ_REQ			BIT(0)
 
-#define ADC5_GEN3_VIRTUAL_SID_MASK		GENMASK(15, 8)
-#define ADC5_GEN3_CHANNEL_MASK			GENMASK(7, 0)
-#define ADC5_GEN3_V_CHAN(x)		\
-	(FIELD_PREP(ADC5_GEN3_VIRTUAL_SID_MASK, (x).sid) | (x).channel)
 #define ADC5_GEN4_V_CHAN_BUS_INDEX_MASK		GENMASK(14, 13)
 #define ADC5_GEN4_V_CHAN_SID_MASK		GENMASK(12, 8)
 #define ADC5_GEN4_V_CHAN_CHANNEL_MASK		GENMASK(7, 0)

-- 
2.43.0

