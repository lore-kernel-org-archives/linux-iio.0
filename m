Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709899;
	b=a27K4BwkfYnYIkJxv7sDQVraH0Zy1kjcIuqJ5ILMS3/yNVyP3fx54udzyWtY/SLtz8oQ
	 cCXQeW2hPZIUUj96TjnCIC+LJaWZGEy4bM4l9Wx42iK0jqgnqX12K/JgD4O7sfTnUM3pw
	 YlsyyTDA1XxENtAt8n5/f3nrWsmhIDLgOlwqh+UKGxulBfwUiy95Uv0lqDGo5JXuoBVaE
	 r5SmGan4MXgMOUBqj8CFeIk4H/wqRCMnegC67rSU3WNsp1FtX5G/WJ+rnNPagITTSzftG
	 HqlWkTWl7Mn0uoT4tl3oQQ1qjq3A1x/rPjvJXma6BdE3AiypFXqlnKaDsEz38G9mUOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
	b=lod0pOySljlFGZvWPy7W2m9EaHIeeJsrso6Quntp3HT5s4csMR6Ukbcq3KicJqrH4YQ3
	 3gECzLzAdaORaqp055mmZDSBGcGqajdjPIKjn5i/iP8nLiByXMmWrxybxbTGFh9AKuJV7
	 jGY2jgEg7CmHrmBMVTfjb+pz834zq7szOGzI9vUUK4c1t9uyalxJTP1qb929civKC6ndf
	 knKnKD3JEefSRP7P/3D1OWq2nYpGRp+235za4Bh7nnFPAkjoEAW8Kv4EXkh31Kc5+IEih
	 2UinmksG1Ec+ILoAN1bz+eEC4OJm5qFFgI833WJ3Uv5pDqu62ITejrErYcruRagYSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKTedzHx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmcw2akQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86ADC606A68B
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86ADC606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKTedzHx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmcw2akQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9V9wQ1833788
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=; b=NKTedzHx8Uafwhol
	gOGDzUUBRjs8ojkkHem1H53Hqy+RuPkFdXWATAMufN7PqrJDcWDuRRHYr/6s1UXD
	3YPPQT5GrVqimLCFnZt2EvKjcmAExktmiFxpsPLIsF00HYKuUyXjmPR9YApTf4xY
	tFKszC0a4OWmMps3KK8dEHUzDUBPQDLWrvNe41bUkzNRxNcWaUmULkLzBCuCaljW
	Vffdmny/UgSEAQ3Xmu0MKGPzlIyLZgOoOjjGtZHZtPR4GJy+EtGMZqj790x/QnZk
	leOUCOqrxxJdlrE8iW9eIw0be/rZnhqr5pe53uvwp0AgRm00zWTjWn21YpOC0MXS
	/Rn0bA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1tgat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 09:38:17 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so4798557a91.2
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 01:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709896; x=1799314696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
        b=fmcw2akQ9mswjIO3k6a1QT9fkLqDFdvMg+6/eVh6FnX3gGuolK7WAHKvLzZwSUtOtf
         rPXH07CZG/sHUFuLgTZ+SEIfZ2+qU84/SmnUnsyX9E3LnAU5BseCNFDNpQ0Wd93aI/G8
         ZWrui6KTMqExKmG4MXz5FsWafqksSEHRCKZE6YkHUs/6SPcCixwbDD7SFJF51X+nxkGx
         q8qwQ9Wd2QGnW8bATYIjougFws6xei1BdoBmWmnRhyLwKH5UsISIyrG0Khglfh0hAtJD
         twRPUzTSJMtgqn8MlN16+G7tOyFKm3I0SDytbkoPiukCH5CFmg5lSYxcNFTsUA61FtbI
         lViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709896; x=1799314696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
        b=luTbyWFIzFqS9VWmm0saUVjAAwOkXkbuUReHggFtqIcTwTPskfFgaRVsgIQpNbgvMT
         Bv1AeYekTmn0EyPmBH3aqIhMcFtCQoGODaJfVmVTgiGF2gDr192GNqaUoXY0OGOLzvvz
         xtT+RWdjhFE2yYxM1GVR1fnTB9ABr9dyAC8RKZjhfsH9i0f+bT8iPKSInFAb4STdEq2h
         fKm3HAh3b/pouq8oAriKZRu/kSHFuzUxrijHCShkc+QeFmgyZGTblzXvpM/5aA95LINr
         0ZXV38RnElbDfxysKK2G+tlsHiFTNKqYxmfnpUALG/xj98RwvtxyeDPruALmqms1Y+Ed
         K/hw==
X-Gm-Message-State: AB4q+uG6pHPZy03wUB9gbGdNDrwmUD4AkwA2F3yaLPRVahtR9Wswc6Mp
	90te/BlrhSgX0ulN9QU4uwpUo1rzElGpLhjPwSJ8Kt2NNMFC7R1CLojnGoFyt7T961AC8Omd4xv
	Cw4VylQ1LwEYaw6rchqnbAu9oTNMwzgFQXWgRz8SrsBhGTZ6ox/40Xx3BFmMbSEo=
X-Gm-Gg: AZFdTZdlSpwGh0LPIt81fRKycPnmsfIi/8MVPVhLqGApmlCqjFtIlV4hLHEW4TLHyoP
	tzjOtrh9gjO1KuQrzAnrLHE+dffpZtgnEDP3I6qg2ZLzsocBenodbNFpDx4pisV1KUKKNZbZ2bc
	V3qW968OVuIQGnz6vgUqxp294BsvgE10A7ydGUFhBiq8nDYQVdTPJb/dCKXzy7mPmrtGyzL0xGg
	xD1U1eaWjDpc7qinPYzo83aF/ZGjLwQQ8tKbYVF7zC+WdLQnXmyRT/19jCb7EzsBZNcaYjvjcNC
	ScvSZ6SdsCa23ZR1mbrdS++iJZW5U02oyD2zVIIW4BOs7v5WP136zPakjR5kLYDVR7UB8j/tyCA
	OL2Jmp8YdfLho7ta37irX4jp8Lz9SeGBtfqeMZcnQ9NbhwhuIC3b/08BgNuffLy7hRw6jxoERPA
	BpXTI=
X-Received: by 2002:a17:90b:1c08:b0:3bb:72e7:efaf with SMTP id 98e67ed59e1d1-3bbbbbcb9camr22686763a91.66.1798709896453;
        Thu, 31 Dec 2026 01:38:16 -0800 (PST)
X-Received: by 2002:a17:90b:1c08:b0:3bb:72e7:efaf with SMTP id 98e67ed59e1d1-3bbbbbcb9camr22686729a91.66.1798709895962;
        Thu, 31 Dec 2026 01:38:15 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:15 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:32 +0530
Subject: [PATCH v3 02/10] iio: adc: qcom-adc5-gen3: Explicitly assign enum
 values used in hardware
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
Message-Id: <20261231-pmic5_gen4_adc-v3-2-e0a9dd66e52a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1103;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=OeUK1LlAVHR+3dWtPipLhOdiDli8ETGZqQ9NaC67ymE=;
 b=jSkiMBhAuuIRKZUyqpj1dk8+xuqvzKzuxPafO0bj06Ibsk4I37+iK4jMNFT27aG6PvhNdKYMp
 WSgmp0N9WwKByE1dTXyc0jFpw4Bl+LKccZV9KmHYcJGWFuynYjqeAyR
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-GUID: 5B6V2Oma3prjrz_1PJbdSaOTZSSrRDj4
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b362289 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=se6siFrRNr6BEeX4t94A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX40Wm/HMQaNZ5
 wiBb0ST3TXu3v4WAloj7ha8Gjk2Ht4b8VOF286xc1DBNxgF/DVVruwueIU9cyqmNAsWfYnTaFev
 P1dC3yiCx4GtiQfnF9CLDCeO9mD6Tz1e65S33Tr1v4mRWxuM3mq5zbqg02jiGO/fcZWEbwvsLg6
 QwXPPHQ49yfdxhlac5lmfKVi05FKOH0qhE/KHAmmzkXuWAdUYy1A+Ml2whKUzEFEvsF86+XPPw8
 BDpdhnN/TfHsc9aUI3GlaCZjWhmXnr4ydyk1VldFUf3a5GwnT2e+fiW/KALsQd26kTR+gAej0Bl
 O9CKJCAwqpGPUqnXLWsXXVzfCe28jne2EZiCAOLlx+pma0WokWB/UxWG4phl2dhcJJYcqb+k4pD
 FG6xO2aXakxfLCQlArSphiaN+yEaXZVAWUCZLw+PgtGbPcxcn5BF8dxWYcgCtoQLnmEqaEHR9rS
 4iH6scH0jp8cOJCd8bA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXx1lVKePyxycT
 KltyAqerAPTTOJPwO1FvXUgWSMWD3dZxoFEW2EQJGiDmLs+FDNsGc47Z4qgd8p9AnZGBME6b7LT
 eMdw3UaBFJ4EX80WG+S3yihZT/iCyao=
X-Proofpoint-ORIG-GUID: 5B6V2Oma3prjrz_1PJbdSaOTZSSrRDj4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Give explicit assignments for enum values meant to be written into hardware
registers to avoid errors due to later additions in the middle of the
enums.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 include/linux/iio/adc/qcom-adc5-gen3-common.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
index b3e2c2f50e8f..ec7238e93396 100644
--- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
+++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
@@ -104,16 +104,16 @@
 
 enum adc5_cal_method {
 	ADC5_NO_CAL = 0,
-	ADC5_RATIOMETRIC_CAL,
-	ADC5_ABSOLUTE_CAL,
+	ADC5_RATIOMETRIC_CAL = 1,
+	ADC5_ABSOLUTE_CAL = 2,
 };
 
 enum adc5_time_select {
 	MEAS_INT_DISABLE = 0,
-	MEAS_INT_IMMEDIATE,
-	MEAS_INT_50MS,
-	MEAS_INT_100MS,
-	MEAS_INT_1S,
+	MEAS_INT_IMMEDIATE = 1,
+	MEAS_INT_50MS = 2,
+	MEAS_INT_100MS = 3,
+	MEAS_INT_1S = 4,
 	MEAS_INT_NONE,
 };
 

-- 
2.43.0

