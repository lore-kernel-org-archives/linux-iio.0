Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119702;
	b=wzS2ysSACposuL8e8h8gjTx4kIiL7oHPLNZ7EykVxhZG48oBiIz5qb8xaG2JNqxCqJ3t
	 jPTPxJAsrfwlbuuYe2jRkcOg3NGHtLlQ8GcBF42fOjlMyEGCIT4vxkxpzuFJl8kg58Ruk
	 BT8wIrYFWJYotJ+7h3iZ4UuxInCADMbw63uPhnV+ZjqnZssRuUXrREQffvkLvJCVMghMY
	 Sn+WwOUUvyIvAn7J+NpvD7pXuAw2YOJ+JjvCYMkLRMYF4FqnzpEgFwOnYaofXOGepN7Et
	 dMnixa4srBInNinTkrJlXvIpsQ405LjyFN5UsBVum4npd8JT9lgHvb8VfqUMsmbZpWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
	b=zVDagN5Xz1vT/gIfjYJf5Yqa35Y2wxPaGYIrjrJAiE3TgFET7cGpNsOZbZEZfKpftF2k
	 KC+tGmvFe2hdda2MvL+4ALD0PUTz7PtbC7H65saN97RGtRnLSnBdaFFAly2K3mZpd3HtU
	 2kiEcv60vw/hfvyEOBOeVzujG77E2EzWEIeDcWFBgb6025Xzf8E10xrRjpg8RODc5SfQq
	 +9Z1iWEUANd9MPidEJAFhBBCM20T6Cq5jLw2XYK9KP2qEwtrmalESg4eaWO2DvwM/XMOy
	 ZfGZfDE6I2HfwDfCMYtpa5wRkZVxRJosP5RbdofOEh/f1srq+seE5cGm0rdmsMp5oVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86F8606A325
	for <linux-iio@vger.kernel.org>; Tue,  1 Dec 2026 10:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86F8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVzVCguv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZfIyG2yV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LhXK3573900
	for <linux-iio@vger.kernel.org>; Tue, 1 Dec 2026 10:08:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=; b=BVzVCguvFCURx19O
	yKDysWg4mF+/Ta54/doQHLNjbGcAm+qKLXAADFVYKisKciEalOfGfBPn5UMJr8Xp
	+02LC3xl9jDrQxwqVxdyOVEq+tyfWEjqTmcFuXNJh2GgvqhSjBpvCseMxLssWR9a
	X+GgkXwdFG9J+W9DtuOhJtZfJ1tbpcP0f0p/mE5k2bZMZiXcraF5oSlvXrw/fOph
	47lm6SPDAfbo47DALsF4KF7tjrufWZlNEslym8J1l3RZ8sdPNuFjuGVuLDiVa4iB
	OCQFThf0uOCApAnTyUvXmjYJW+ngWrG682WzcAER3cMtaK/14K2JR7/sB1Br0yx+
	G3NJCQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0gej-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 10:08:20 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc0e22fe64so522333137.0
        for <linux-iio@vger.kernel.org>; Tue, 01 Dec 2026 02:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796119700; x=1796724500; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=ZfIyG2yVPDl4UkJuSqhhV3j/wsMSC4x/xnyxGIGCY6LjvKq+n1/+xifj5h+2jqBGwB
         Gt+xKivGd1Bgr3bcn3BWk3Hv3H+X/mAKnLS6EIRnjzTbvBVJk5nJJ46J+26FvMsqzvIK
         d/elwDNH5vgQgj9uciTx9NTVbrTz3apehmBJyvdYnDHnTJ/8Xs05ZHBUkUYDAO8q6N1V
         40b1t/rEvEV8gTgTShZJUC37M8UJGtM8G+CWG4RqmNwLHs4qOCtmqSLYPRiJlTDz/ndK
         n7Cix16czYFdwJEbNfCWBMbYsVQ9kt2X3jzOwsbU5ehVyRHdlZZTp/FmSuw2NywpPG9I
         Fbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119700; x=1796724500;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmMdQlOD1ZO51+S51pjA7cK2ewK/kaIUwuT0drTuK/8=;
        b=uznF5V5/QHEVwANom6ictZOPVRfa30NNdPjvadl0ZUWMO4zTC113CfXzmfDSqyeEdi
         UOvnKip1CT66CfWKvdQk+cuA0Oq3K+FvRwtSJbjqzpO2XQA8tRyigfWla/DDi+PH5ude
         sS8ZOiPEq7xmL2wjvXyCJwHYEdjDY1BnlHQuFEcsOkbi51u8s8Nx67S9GGIFJQXvnbJu
         RL7zVxSryfO3cuTOQ0Ry2NCzIbY96PQ7G6aTTP1uWPFM39Eb3/ypXxNiy/Mi7sT6mN4P
         t3VBwehUAQSwUpHzb0uJCnsRacPWV0+QB/9Xoygr6xxZD88/4HsUG8jSrNrgiqtFeumO
         N8sg==
X-Forwarded-Encrypted: i=1; AL+hErGLGrzcfrIFmUIqhYWnWP1ax/g0SSpsnUlfteSiMLuLWyBpgzRThdWtxU/QmC86vThygw2UI+r4VUY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gBkU/vBtcxn34kyjsA07qbQGm7JYN7IHO8bHuwi0Y4PUdC6ga
	vFk/gExwb/0Kmo2a8luSibcluAyD1XpvNBdL2Ex53jJrR11g7wam03DhCjcWyfFaKGK6+M2Hcrc
	lLWM4FiXrsFZn6uy+4xajZ5tKh4ILKpGgJNvApLzLl+SxyC7UyMVd7v382J8JwGM=
X-Gm-Gg: AZFdTZeeWgKlHnkdrXEyqKCiSeVgC7J2IsH9iu7zDvfSjrRsmvFWGGn+aqGEQ6+14xw
	IN+pJV+s38bKQ3jQ2NHAK8vv1icJV3WMaXwzlncAnB7EExDUfdrgbpa+9Xb/8hWT6oOjPkbW6Z6
	M3r8B+E6nrI9etOy7br6h+GvOmpwV41c7usspO8+MmtMGtWEMGgWTsttg3ma27cEaz/EwtaRGDR
	1sQHREpzJCf/AForK/EUnth62T83jVfApbvJ3nj72nM00EFfddpjjJz9r4+p0VMVqy5N8QeTqVv
	uNEcOrQG2UhyGwItYk/Y5za8DmmvCAxmJwkJfJfwJY5ANu+YpJpMjFAxWSWYrau2RVKJ+72l2Fw
	6w7wuWy1RenU2/HHr/TDnUhUGTlETbYQedtJJCnlFGnLPrtYIYZm1GehOGj24N9LVJBgFwA==
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049072e0c.1.1796119699899;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
X-Received: by 2002:a05:6122:6b86:20b0:5ea:b7b5:454 with SMTP id 71dfb90a1353d-5ee8adec997mr28049063e0c.1.1796119699484;
        Tue, 01 Dec 2026 02:08:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1218929066b.61.2026.12.01.02.08.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:08:18 -0800 (PST)
Message-ID: <9cec8dc0-72eb-42c8-8d03-6231b44f2883@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:08:15 +0100
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
 battery temperature node
To: Luca Weiss <luca.weiss@fairphone.com>,
        Jonathan Cameron
 <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Laxman Dewangan <ldewangan@nvidia.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Hans de Goede <hansg@kernel.org>, Jens Reidel <adrian@mainlining.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Val Packett <val@packett.cool>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261113-bat-temp-adc-v3-0-743979a8fd90@fairphone.com>
 <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261113-bat-temp-adc-v3-5-743979a8fd90@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 4tTQ3fIvsZmM5LTE_U9dHW8euhgCVuS8
X-Proofpoint-GUID: 4tTQ3fIvsZmM5LTE_U9dHW8euhgCVuS8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX8qkRWHY65IkJ
 k4qf45LRncNgFvLsfu0VsqXioOmEgphvnbPUfUNMxBPYt+s7RhTP2DzgeEOWAXKNI6kk12iUEmI
 4toZDQ/PJjl3ERFhlFk4GYMBqweudOWLg76v5FpkV/7nKGlHYdQc4Ayr7fi6Aua5RbxpsY/IVkq
 dgzPup2R2F9grUR2xibi9rpjLLDPu/KaT8cKZjGHLKx/61NuRsfzuAnn91pKj2AteIWNa80xwCX
 mEu9WJgDlq6PvJgXlD2YjDQWw05rLQ9pyulb9/Ub2CPqIqIH+RnUrYwQOBNOApR9Lrdm2zqXjtR
 XazaLDQ6110PAnDGzxHMTE6XkCN7NUAxKWgSXG9sfCJtPPdrx7tkGbEXjahufD08XZYnnlk18Dh
 V3YWn6u0VHDENCWaVmVft8jYxx8NAL+mIohw5SCJwnyMvRMRSumsdiAYUSnpMwqJsYP3VAEA6J/
 OwLTeJd4NXBtnoWIb3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MCBTYWx0ZWRfX7wjzT8UIvR25
 6KjwRYE0Jm4nh6baW5dU/epYmrmYkaY9ioTDQRD7VmUtblidf5MBH8CdS/JqWzSjqC6HPOvg0D0
 fO2Wg33d3okjHS59nRRqM8FEw2kPKlI=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e9c95 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=lHOzC1Qmorwl0DmwTLYA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010040

On 11/13/26 4:56 PM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage read by the
> battery temperature ADC into degree Celsius using the provided lookup
> table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
