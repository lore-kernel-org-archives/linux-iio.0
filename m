Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709919;
	b=Mu7vgIQhUjxHXqcgyjTdYYydS+SE1xBlDZ/edyCs1L7WtZ7psm47bAiS+wkYD/1btPfE
	 c/kMVrLHAd6mHCtaXdaISk/Vl28YVIsahbc8SP0IBJ6ual0MYYji7lndkMsbGvMBtYNZ+
	 uAKRpHGD1IThNhBsfq2eY+zDb+i3GXx/bC1gvUQnX62NMoSv92g+uEB2CX2gIEvM34Odd
	 XfLkGCA/lhTy5Ews5OwkBmVHQLfDczHuRTc0YWOtNYytLFwV8thl2//I5w7S5TEERGksM
	 1w9VcUJtsuhkqsFcJ6yYJbNbQxmSxjulSO6Htt+GF3Cdo6B5P8X2slCuUeC6/p+Imvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QsD3Ois91DRK6qKt2zuTSAMbtmVw3t4WnNRPuhGjn4A=;
	b=ayiI2zA2Qde79GPCx3JOHeqNqXIlvd04VQzo7aRP7Pkh+M7hInma3tYfO4BEMlNJhPpv
	 eUPXFd/61rMI0eAJf2rpy0mx6NRsGKrTaIqp0lnO9FadVNdtMWG2NBUqvZnlo4aty5R4r
	 XfcTDWHb9VJKjIqFQiX1t3bbl1aLG9vcHAu0ZUuGBz1Lc9XWEJqDMT0ey+bJ1UvjLYqAY
	 x7foTdeq2p+7/xr1MPJ2Ge5eaevJgKBRRWdJ/e3p3aGmyIAJAF3kA9LeTtRzmOQeRdyW4
	 oWiq+T35e2fK+brktvnxEllCu+47x51xJtSrrYqWvYGJLC5squuteRu38wTuaSSRVfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9qNAIwV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtNXw3LS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32A28606A688
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32A28606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9qNAIwV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WtNXw3LS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9WExb1764104
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QsD3Ois91DRK6qKt2zuTSAMbtmVw3t4WnNRPuhGjn4A=; b=C9qNAIwV9YgRY9yK
	4jpFbZuplNl4HJSrNhYmi39Lb7u9++gMh3BJO2BkzPqQYhU1yexGx+E8YUkCYdZ9
	CvZ4v/8gv30KMBf2ISzKjjBnTg3TjRaMk3vR6yDFGTc81SRsONu0shsTIAGFpE+S
	Hi4r+gPIVglRJHUs+ep2Ykk46uK+jOzmawvEgaJVkj0aFGY5zCOixfz02C3Uomsa
	cNg8f5nI3UyhFgIpy7rnHbJtEPLgsZf5TVts/uEhmQl2qO6Aif5A+66ymLAUNn3W
	qvTik6nm9Q3cqTd/PRG6z0RMOmhNAY1u/jTQZpNK0wBdOcWZFdJFsZ1tg7eZFXtt
	yn1KjA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfh454-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:38 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso3375115a91.2
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 01:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709918; x=1799314718; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QsD3Ois91DRK6qKt2zuTSAMbtmVw3t4WnNRPuhGjn4A=;
        b=WtNXw3LSVTWXKmGE0P+UznyXFRmZ4zQc6JbWfAwCEGxOqRL+K/EVTabZ5tQ76QqJrM
         0vmemL4Br7PQjpWKDmkCh0+JH8FeJ97t6SMaaBPgDpJEC4HAW1AhcbavTy+6XGcpqA66
         3qiCQLFRuYAHGzEIB5G/Gj1WwxXk93J6Kl/Fj/xQnQytnAC7unIZ1HElhiUb/X29vcfs
         RpHE494xHvCohTyRqjnIw3LbILzKP9OqazbTtmsJ2IsxDTrXn7SiKg4Ga9G6lBGGSi6Q
         +uThfzRsOKlS604E6gAeiatlireIqAAJywWr4RpHund3Ti8QfR+1w476ey7V9b3rrXyZ
         /31Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709918; x=1799314718;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QsD3Ois91DRK6qKt2zuTSAMbtmVw3t4WnNRPuhGjn4A=;
        b=zEmZVnc3kP7i86Fk3YEvMa2+Vh+zVbELsnmf6Y6XEo74Sfij8+AiPcxbTIg9xnKsAo
         aGWXHZ+cJG4u1r8VVkMMgvMxM+Fnb6MKA9HCUwkmCAP22A9WoGC8l2GTlmv1u2SAWWRz
         DiuP6iUS4wsUGHhcYrcUoSM3EdQEvIwd5FO8daxUZmZ/8ilooSDvG4Hee/0tHdbfRdai
         gWDEz5ulAYMXj+6qxo4hrkifY03mK4mLhIYfSU8nT4JI51N/0DgoZc2N7JLydzCq6M+o
         AKikOq0raeWdhiby5xC0aZOWtN+GDnx6qOur6cL0Yc9FAYfhqjTNFynIWwsHhO2xLFg0
         1VNQ==
X-Gm-Message-State: AB4q+uESp+tr2d0FGBSpJkZXrDcnHAaLMqim1L+fr4bMugmT5u4hKTyE
	zEz4uxBtUBp/DFXTRbXL59jsKEaNc9dF649lgNcQ8uto9yDjk7joPh75ADpcnheNGqiAZ4DRkKX
	f/0mbuGs0aff9W2fmiDIengWMMZArJdAVfVIJ+yIZn1RTFhGUx1uLHDvk6rBJy8jXngXVQck=
X-Gm-Gg: AZFdTZewKiVBljtJwzeEctTsvHc38mk29RJFqI77sCAhfzlpOlACmLQsVOz24MusRva
	gwrVuEN/wZRovdUHQAJjPds4lGfL7F8s+dJxZ+Pi7JKHXNocFOhnkvXmwaRCUJqQOQox4McwBVP
	ikQPSxuV7ktznJ/NBTBw6ZpXt8ll/Oa5atWpVsLiKLl7tcBxImtr2wkSG6jltkxhO1wHU4ra42T
	y3S3lGQqG0LxyIClq6dZIYKk54sBfsYEHVtXT5LkiPePjRaYsFaaSOkebY/eA/+95gxCGBgGSdz
	LYg5LOoCgA73Wrw4dyKzErhhIVzDg7cLDJTudnm0YlwlKtxFfxTr9GJ00uSpJVVz1lRhmHemZiK
	HkWDKYFln3r1Bl9ZtkzLA43WzbkLeOV0na7KrWG2Nk4pvcZ9+u5ux5UKSjSoZ7k8cKVylTHVjhT
	xZOmg=
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id 98e67ed59e1d1-3bc15811df6mr17410882a91.65.1798709917814;
        Thu, 31 Dec 2026 01:38:37 -0800 (PST)
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id 98e67ed59e1d1-3bc15811df6mr17410863a91.65.1798709917262;
        Thu, 31 Dec 2026 01:38:37 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:36 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:35 +0530
Subject: [PATCH v3 05/10] iio: adc: qcom-spmi-adc5-gen3: Move
 adc5_gen3_data_pmic definition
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
Message-Id: <20261231-pmic5_gen4_adc-v3-5-e0a9dd66e52a@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=2332;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=2rRxE+Ix3TMmsTF+pMOfyaOHWNI6gMkhqdM0pVz2aj0=;
 b=30yb+AtPY1nIIiFncYN4iiSox9EUw74CuTkKDVFoomkSeooYjfz99lgUnyVexKTNgHYVOKDaH
 WM17a5lfRtxArhtZPISp4Oi/i2mXt+HRQYh181KxlvtVKZKDUwS/qJV
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: -i7lDbAD5Yz78_f-lvRj8NWi3-G6UujE
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b36229e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=SXFfcjPJijEtQyQq2woA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXxqlvE6afjSWA
 37XK7mw3cgHM91ivbn4c8pO6+3x5cARJK5m/dNTK3CYR+wGCev8fpvjJfyPUwAZvgaVCL3GVFtg
 8DA6whjJ+qQARYyTxod8wGd+nP03hEE=
X-Proofpoint-ORIG-GUID: -i7lDbAD5Yz78_f-lvRj8NWi3-G6UujE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX6AEQsmtWKsvZ
 WZfYAPkreJNWzn8dmtTRGcwOS8R2fFdlvn3e69pjM4ap4S96BmSR18EyuMjZ/IUenqxpRZ/GAzq
 Volr0ScOkD7dtc+Ag/Bs1D54sMPat/B30t90o+jiOhhB558uQjpGLXhZZREHypBz23dUtrE6rxu
 FRCbPoP43gS8P3s7fV+bJyhAylWkVSufVJkR2sGw+A+QA16FROmNi+LfEX0OYM6f125ZpAsEEbT
 xkTu1BhuBY5fsRCA6CQKLfqq8SwLofNjJKrIWgFQTm7zTeeDnkBK4pdxsFe+ve4FHkFBTuUriB/
 7kR11UlWP3RIHBvjj4wH0Qp3wY3LQdaNlG2YWbvPyxUN7ShXWWqxdhaajffd5qUw78oH6OJEZ6J
 vdlAz+yVQWATzYRmJu/FIjJ7mBazwwkTWNVGliWw3hHKs2lwahHgDY21F6pU2miQ0itg1QKVAd4
 t46FiONEdlUT4PvIXKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

Move adc5_gen3_data_pmic earlier in the file, to just before
adc5_gen3_get_fw_channel_data(). This is a prerequisite for the upcoming
Gen4 ADC support, which needs to pick between a Gen3 and a Gen4 adc5_data
instance inside adc5_gen3_get_fw_channel_data().

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 7c3ec914f0d1..ce21d8215b26 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -433,6 +433,21 @@ static const struct adc5_channels adc5_gen3_chans_pmic[ADC5_MAX_CHANNEL] = {
 					SCALE_HW_CALIB_THERM_100K_PU_PM7)
 };
 
+static const struct adc5_data adc5_gen3_data_pmic = {
+	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
+	.adc_chans = adc5_gen3_chans_pmic,
+	.info = &adc5_gen3_info,
+	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
+			   { 85, 340, 1360 },
+	.hw_settle_1 = (unsigned int [VADC_HW_SETTLE_SAMPLES_MAX])
+			   { 15, 100, 200, 300,
+			     400, 500, 600, 700,
+			     1000, 2000, 4000, 8000,
+			     16000, 32000, 64000, 128000 },
+};
+
 static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 					 struct adc5_channel_prop *prop,
 					 struct fwnode_handle *fwnode)
@@ -526,21 +541,6 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 	return 0;
 }
 
-static const struct adc5_data adc5_gen3_data_pmic = {
-	.full_scale_code_volt = 0x70e4,
-	.full_scale_code_raw = 0x4000,
-	.default_decimation = ADC5_DECIMATION_DEFAULT,
-	.adc_chans = adc5_gen3_chans_pmic,
-	.info = &adc5_gen3_info,
-	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
-			   { 85, 340, 1360 },
-	.hw_settle_1 = (unsigned int [VADC_HW_SETTLE_SAMPLES_MAX])
-			   { 15, 100, 200, 300,
-			     400, 500, 600, 700,
-			     1000, 2000, 4000, 8000,
-			     16000, 32000, 64000, 128000 },
-};
-
 static const struct of_device_id adc5_match_table[] = {
 	{
 		.compatible = "qcom,spmi-adc5-gen3",

-- 
2.43.0

