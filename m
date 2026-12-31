Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709906;
	b=ztQzBtEU/CRvPi10iCs/l0Mn2PGa86/gpIjahkmgQ15Q0895VFAYBxkaN9ItWCMsPIhl
	 hYeb0HdasO7rLIjUVf5le75BAj6LdiHg9AgowSn5jskgE2zW6wvySXhnamDMUl2+kdNry
	 2xpKQZm7nEsr2RAcJYZb33XROZIGuuz8b/Cu6PN4gyiM9/ahgiakTPyQehwRmu5E3sTJl
	 PtZtCxysYhZ/aB3B/p3awPa3ipDAZKeR+KEiO1ZdiZYYMoimMyBrWWC2hX3MgueTo5/Fp
	 Be9NLRub2XjUWZgpfjfihDnTV6j4lvaQdUR4JTT3NtZU3TCkrLfDwCZFJVgE9LMmWzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
	b=lDtZEfLBkOxzIw3QhqtodZsDP4tbRWs+LHMklpd4tew5agLzcLqjvN6Cu4jRXEeHDGs7
	 gNwEKwZYBQQTIvCQRVAuAyjSsyT0vGhrOmAr831TH7IhzRJilt0uWo0cf2idAnIZ7INSO
	 1qH+x5bro0s82QkOBvZK7m1vEwm7cO2QoChLiVBQ/sBsjDFJgC8Pe8S3WJUSQgw4tX80e
	 lF3fJAXw8GQCOzJbquNA8pfM117abxloY4ybY4TfzICjYo+JethF4KcnngSI3MIEScZ18
	 QfAv2C1oKfWM199/lZZqXGlTruAnMQvygdCMmoBLFazOqLm+guMB+Qfi6/Bw7nU4WLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0Wqb5lf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3211606A684
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3211606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WKmqEt4d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E0Wqb5lf
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9Vagb1358083
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=; b=WKmqEt4dHol4X8GK
	8fwtQKEIwLe5M+m510BEX9MaC2+Lwn4iee2xQocbyE0PFYbRS7MguHPCmko2IgZ5
	rjJo9KBOpoF3XJkqfV52Jlpq1JVlcvOb3+mrKlmHB4L/CTl+liLFwkw6r3Vwv0Uq
	MLfDMBACG2LhEtP7WZp/RhpFJGF4NwKIxcLC7XHnXvpFBRVPqGOenucCSGYNmuuY
	yXiFhMEgBtCTT5iigvyAeIkJL/+osFU5CGlwfUNYqduJm43IygqohJM2WiGem7NR
	f+sk1ynifL1lNOZX38257TEmjmQuPL9BjY5gmTtlYcJAw+9JNWv8hP+oBJH254NU
	tzYy8A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvwv5kh63-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so10687351a91.3
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 01:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709904; x=1799314704; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=E0Wqb5lfgagbjdX29UAoCXC7CKHP5FpEweUk3Frcr3OAvoFPqMzXj5rcO+4wI5rUt3
         osAIp3uoh5a+MrktuMpdo/rOX73RMNaQ6k7VSphhvR+odILiCgN4QWUlwHb+95YnQlZC
         ReJRXoKPMei7CgYNfEtN1rZ04/FmLLmo3f9/tR8UZigLuKTn+Om0tGVK8vu1Im0ITzWb
         89Xt3yKxdr4ia3ZcApIll46UyqUyHPO13HfAI2E8dam99AaWup2CJrft1OhO6UNbi2jK
         81IPWQVIZuMWnwEffT0/df3L9dIk0kjez3fMSmNKssSyC2Q8wjCyo/dm5F11CwyitK58
         YNXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709904; x=1799314704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lxLx8ef6SEcpYbQ2H5JxOct58BQ7ibkuqDg5BgWq1LU=;
        b=yXfTzTpkVpoxsH0rO302AYAH2UWWKPJ8Hskcqf2d4muuWBAC4RY2jzE2hBSd9hnZmb
         YQGRsIWP41IaXI/k19zi/eG58d2ZSKi+n3JywheDXYMejo7rZi77+1WlSXw8iV0wvrGj
         AefLH7aER+FJJ7v8iyZykrWTLJv6NjVWBi8m7aYONPCDdAvg2/JSRuu8GmZAFd+xV9Oc
         Sw7lF32H06SFrfh8wJNmiYprgvzr8Q2o/G0y3fUt/0/Ef6xwJiFX/VT98V5HTj51sOsg
         kLzN3V8JOud0wkjwWXK4X//2fYyqaxWC/H4B0Hx/u/U+aCuQGlheqBNgVi1gQp8TmsOf
         IFEg==
X-Gm-Message-State: AB4q+uFX04sFSQ1hLu1hddTWrsZqNBwsYZ2mbXhRW+GvW0vBtyC9XgXy
	b1oAtTwXYq7mAiAn7cWFhWWaLKXtrIfkiOZK8O9t3dmEzhakwGZYPF4jWvuQgdkvrTiuLuhXY6l
	365OamoaB5sJmahfKx0s2gvMc4iCa7DcTMH296WyzwfAko31HRVz5dwrreSA4lv0=
X-Gm-Gg: AZFdTZcql6UbCHTtveeIjTBZGN+BCyFXgkPOmnbr6b3PtO9uMClq/Mr6IA/bqcdJ9JL
	GK4X+BwXp+WDuVvNOnhajYKFaIJ3a0+0xUMAyClQA8TQPQ1KKLa+226j1OOYYe/qrpt+c19qS8s
	JS1/TV8VjPFwDSlQgAkPWW4eF+3PaxFndnPL5pSrOdlEglR8/H3vpzvBgIhTqT/MWASLSadJEud
	Sy6pDC25aH1ghh8pFqc599jpg2y5R4g2Y7iT3er6879M3+iNUaqm6Aj+kF5lxN34cQ8IUrBvLVE
	QqToYb/Az+HF0z3wp2tHG4GM4DD+une1VgiWcyzHpmoL80yh5yg2Wkkc+CsYfVp6Ny+m1m75wL3
	gM4boC6UXWfZ0yUvhZJYd/xu0KEu69FSYzTsr3A5elTPXS2v9+M/NXzhS6vGK2VjKcJIRQCEYYo
	wegzc=
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997858a91.31.1798709903522;
        Thu, 31 Dec 2026 01:38:23 -0800 (PST)
X-Received: by 2002:a17:90b:224d:b0:3bb:af04:3f57 with SMTP id 98e67ed59e1d1-3bbbb49b6f2mr22997829a91.31.1798709902961;
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:22 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:33 +0530
Subject: [PATCH v3 03/10] iio: adc: qcom-vadc-common: refactor code to
 limit code duplication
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
Message-Id: <20261231-pmic5_gen4_adc-v3-3-e0a9dd66e52a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=4878;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=RO3dQLmXzBNzs03Zb40f4dvmPVM24RLMoYQHVw5Upng=;
 b=jmkpvmXRw+U9/ohvuxNRfrAxIqU/J5Dg1XFe1zgFin0lG9Dy1AVd5vW/hXKbUoE37PQlnanxN
 NIwsKaS0lf2BJ/k6YoucmI6ahFDME5poz99De4CIyCUvrRbQ9brI4l0
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: f4sEnt-LVI2RErPcYnjiP2_vKVfxxxrj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX09lJR6uMueQK
 Vb5vCcggDNJZTp1aGTLM1FlAB4u5vVy7TC6oitV8acC+4bAderLklJsuM90BNyltaWbYGBJ5nCl
 UgQtGZOfk2+vmmQ/xzFWkIdb7X/odyc=
X-Proofpoint-ORIG-GUID: f4sEnt-LVI2RErPcYnjiP2_vKVfxxxrj
X-Authority-Analysis: v=2.4 cv=Gq/XaU1C c=1 sm=1 tr=0 ts=6b362290 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=rNv69jze3mXwmMNHrWcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX3QDVvDGzxJq0
 qK67pMRMDQiurEPOpGN7yMHv6D76ig3hK9Rg+8ySelu5s4g6N/+ikViJWWuWvEubxdiyJ1viBkM
 i5WXXkdKGPVm5zMb79Z5ZOEqMweLOnI3GBio57SQEqH/Uohf4ZRWGKf74zUm4R5ykN2jhpsn7k4
 u4+zbh1eEY3Ir8YXImxEFyzgC9hw7epn+oBDQIdvhAE9i7iRu0cF+wER/43TPwhaIXoG15ESoug
 O91iAffIEzuPTviNC5zvgHSPEu3GkT6M9r6jHxrGHvkrd8729fyiR1BR2U9ZJm/pg+SfacNHNR2
 YL9bgF9/08DPGCrKAhwPd5vDA1Bp0Vzdy4bMGFZC9e8PsE71k8z8b4L6S8+s4P4SAz5JFWzJOHG
 OtGfcFlotPkKWgRUz36IL/i/ETMcAawcyn1xAGeT2ZnqVj55UqeKxJr8yhzpYRJ2o+BJa9thdh3
 sSIRnrnjEiUGPN/Hreg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0
 suspectscore=0 malwarescore=0 spamscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Add new helper function adc_code_to_resistance() as well as new
full_scale_code_raw parameter to adc5_data struct to limit code
duplication when converting adc_code values to resistance/temperature.

Also add a default_decimation parameter to adc5_data, so that each
adc5_data instance carries its own default decimation ratio index.
This avoids having to pick between generation-specific default
decimation values in the caller.

These are needed for the upcoming Gen4 ADC support.

Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/iio/adc/qcom-spmi-adc5-gen3.c    |  2 ++
 drivers/iio/adc/qcom-spmi-adc5.c         |  6 ++++++
 drivers/iio/adc/qcom-vadc-common.c       | 19 ++++++++++++++-----
 include/linux/iio/adc/qcom-vadc-common.h |  2 ++
 4 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
index 308d431e6217..7c3ec914f0d1 100644
--- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
+++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
@@ -528,6 +528,8 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
 
 static const struct adc5_data adc5_gen3_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_gen3_chans_pmic,
 	.info = &adc5_gen3_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
index d57ba8526e0c..6608e09028b2 100644
--- a/drivers/iio/adc/qcom-spmi-adc5.c
+++ b/drivers/iio/adc/qcom-spmi-adc5.c
@@ -763,6 +763,8 @@ static int adc5_get_fw_channel_data(struct adc5_chip *adc,
 static const struct adc5_data adc5_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
 	.full_scale_code_cur = 0x2710,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_pmic,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -777,6 +779,8 @@ static const struct adc5_data adc5_data_pmic = {
 
 static const struct adc5_data adc7_data_pmic = {
 	.full_scale_code_volt = 0x70e4,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc7_chans_pmic,
 	.info = &adc7_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
@@ -790,6 +794,8 @@ static const struct adc5_data adc7_data_pmic = {
 static const struct adc5_data adc5_data_pmic_rev2 = {
 	.full_scale_code_volt = 0x4000,
 	.full_scale_code_cur = 0x1800,
+	.full_scale_code_raw = 0x4000,
+	.default_decimation = ADC5_DECIMATION_DEFAULT,
 	.adc_chans = adc5_chans_rev2,
 	.info = &adc5_info,
 	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
index b03cf584b165..14843b41d64c 100644
--- a/drivers/iio/adc/qcom-vadc-common.c
+++ b/drivers/iio/adc/qcom-vadc-common.c
@@ -530,20 +530,29 @@ static int qcom_vadc_scale_code_voltage_factor(u16 adc_code,
 	return (int) voltage;
 }
 
+static s64 adc_code_to_resistance(u16 adc_code, int pull_up, u16 full_scale_code)
+{
+	/* Resistance = (ADC code * R_PULLUP) / (full_scale_code - ADC code) */
+	s64 resistance = div64_s64((s64)adc_code * pull_up, full_scale_code - adc_code);
+
+	if (resistance > INT_MAX)
+		resistance = INT_MAX;
+
+	return resistance;
+}
+
 static int qcom_vadc7_scale_hw_calib_therm(
 				const struct u32_fract *prescale,
 				const struct adc5_data *data,
 				u16 adc_code, int *result_mdec)
 {
-	s64 resistance = adc_code;
+	s64 resistance;
 	int ret, result;
 
-	if (adc_code >= RATIO_MAX_ADC7)
+	if (adc_code >= data->full_scale_code_raw)
 		return -EINVAL;
 
-	/* (ADC code * R_PULLUP (100Kohm)) / (full_scale_code - ADC code)*/
-	resistance *= R_PU_100K;
-	resistance = div64_s64(resistance, RATIO_MAX_ADC7 - adc_code);
+	resistance = adc_code_to_resistance(adc_code, R_PU_100K, data->full_scale_code_raw);
 
 	ret = qcom_vadc_map_voltage_temp(adcmap7_100k,
 				 ARRAY_SIZE(adcmap7_100k),
diff --git a/include/linux/iio/adc/qcom-vadc-common.h b/include/linux/iio/adc/qcom-vadc-common.h
index 3bf4c49726a7..81e2f77ad6d8 100644
--- a/include/linux/iio/adc/qcom-vadc-common.h
+++ b/include/linux/iio/adc/qcom-vadc-common.h
@@ -127,6 +127,8 @@ enum vadc_scale_fn_type {
 struct adc5_data {
 	const u32	full_scale_code_volt;
 	const u32	full_scale_code_cur;
+	const u32	full_scale_code_raw;
+	const unsigned int default_decimation;
 	const struct adc5_channels *adc_chans;
 	const struct iio_info *info;
 	unsigned int	*decimation;

-- 
2.43.0

