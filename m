Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827987;
	b=qgUTuO0fXxCuhpEMLjcqUeXuStm9hnYtAMx8wFkEWrdSpt+VL41nPdUCZje0sUs8INQt
	 RZQGOv01wxv/c9Bg60UAA7SvAjOLoD2wYMoo5LKiruh8wvtz8AepxhQt7fWYxWttAAhE0
	 IK30U2uo/HONEsQeZ721VgvpeZyE9dwRzYymcWAwNqYigsmY34ahMLTDRu63mbHAoZaWA
	 0x968Ln8vp27dVFa64WQvcx3f/x152gynDhjD7cUzQUByWjoHyWkIMPJwpOaHcCQqoBm2
	 jV5LseZqrwQHL6HZYa/hEFZEY94KpQfn6zd/3v1LfWUQxO2uIkpQkAK/k/5HothnlDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
	b=KwMWuOZ8SRf+1FeLwRU2IkQQWqdsFJpjRQHGLbQr7obkmGWu06rmcBa1cNJN4tY4wlnG
	 HqK+D/fMXJXe2Ynq0aq+AqJKBxtuuhP4m5sFFWvbwAaS/Vr19yKx7pEohXcAfshM6L84S
	 KQ55Tscj0qyEHGXdKdcdWJ+EWSnSsamoIClgJzujlNpGSd9A/cI1gvrtxGAy5gv7sG3Z6
	 TcT9Ak1Mob8N4iGnbARstsvTDOAu0RibTGLRSlyJmvbmrCyFOhzd7pA38KZ1KydO+eDw/
	 9E7LIk5AB907alMblldq5AGbK8I04n+HV9O6pzCKxVcvG1+RFRhNc3CUsO5G2mOmTIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 810DE60A3808
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 14:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 810DE60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPzQs7G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7XrysON
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATBQF010225
	for <linux-iio@vger.kernel.org>; Wed, 9 Dec 2026 14:53:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=; b=OYPzQs7GmHhzG1qU
	feBZlBFH8HQu5eaWiCHw8C/pUSmp0mnB2F1fEYi0f5ILnG4JNhluKiFdd3TM998e
	0urLFahKAyPNi0xyE8YjeRggSRnPlhFL/acLPjEn6kdBTHG631GTY4GWd26SUeAQ
	Pucn4EKUTjEuRg6ATufmhFMitMeU2Sji55fFe8lyIeuCP4MvNEflv1hX1IwDNkjC
	UQ68KjqI1lQdaMLvDq3tEQFh/BYX69knpvk2BRY36pTjIoRIujmZCEqqf7HQKbOM
	JsyxEkx0iUaCjbcI9QOb9CAUrbXd81ZGD7aty+cPLnwU2va6mlTSe1Dstqm5FIrN
	Ba7X/g==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591928h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 14:53:06 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e1ae1e150so15614241.3
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 06:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827985; x=1797432785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=g7XrysONCd9DFAHli9H/bNofbCsXJs+fJSeu4Spbc+5IFkxLyOm0F3+naVoJRz13ee
         v+ixe+GZToLfQKNQFR4/vXmuQQejF+IdC0b0gcgZNrkJ2tBA61KrkoQxu27dDc2Ez4zr
         2BUaJv0sruPoOS+mB3eInLEUiuChTFFVD3ftJzuXjAVIrAeJlObFQ86qiKnpHh6peP1G
         HEuIRkTD0fM8ZFVdjLUg6iWBYMfYVP3zOePw+udmFXdLcwz/t4xPLiQiPtN73ihDDr7E
         9+B/p+wGvmDHb30YS6mlDcm+gIrhKY8GramhWI603P2bfVi5iuXE6JpTqR93x3o6APBp
         XEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827985; x=1797432785;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikvIKE8IJRVNmr+gNIYB1c1rptkEb7T0heOtRqRseZQ=;
        b=ITDvBz9UvokSkkkybDIfFO1i8mCVULiLzOtvlKdJwJWViHCMnAGqIso0+n1+HeDJ6v
         vbSqjJDYkfWdvn5FZYpJib2kEeG8pFsZ2+01gTj/2VNa7eDGIZyobHFVQ41aN6vW6bG9
         lBetuPJLmcNxPAG+oKpzkWLOqXtGnJR9YAA919O8fcXN4ry2XHc/9LyynLXJ/PFNFvQV
         SfhpkxCTaQAWiAl1j0YsWRC34VLMQgaC2S7eQbRPTtrV1WQ9d0/V1XhSLpd5iyQEXscS
         Kq92datueKFFAZ2DGd57MliZAbXWIWyguahGZTzTvYQz2o1KgVXK68DGauyMWjQBD/vR
         lb8g==
X-Forwarded-Encrypted: i=1; AL+hErF4DVbiNzGxWoXUqP3OS/yQMqHI6ceX433do+biNBZ6AMz653qRJYBXqy6QFzly4wuDyMvvfcFMgx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uERiUDyqyXJsNYfDJtyICLjv+az3WORAwfQcdjopaa65cYYdbqL
	o1oH3OHmlrpkoHYPuFvrGaQLUGpA4Sx3R5C0EMcaoQsOHdltP1WjTMeFSRPCc2+4CyfXUSkrIdO
	kN//HxS/ruEm9yWqxOM88F13BF/DTnlmX/RJAmiiDBEhFcaYqTdm+eECNAMqPwg8=
X-Gm-Gg: AZFdTZc6XrwR0fRfUoYjbKoEleUzFJRdxfR3QDRefyc6Jofkw/obUd6LASWsV3yuXK3
	9II7nikc3bDG9xkTIxjZXM5fr9xN3dWNlP7l651l+UmqYycZ0OqMTn/wGKoOORsQJZdrRac1DzT
	pMmQJ4DNy41KcMrqETpS/n6+T7PVeAcDax0HyRtemWdQq5NNIufO5EMmV9OZXZGLYD3r7oJlDVd
	YwauvqXGi6zNZzhJDdl5vv3a8eXu4yXosukfwWgHtl7jtIkOJp9qdNA6UXtjVio6h0vstm5/wCW
	y4QCvN5Ht7ayfb5zuAFq8DetjM2q1dv2GqImDZ6Kvj2MqDvKlw8fzlKssYFrVf12tAL4yRKTMN4
	fETm2Pcprl9EVGns9G/rVl8zpjDzBojK1zTOXEDzXh9dmzhk5uJEtfViHnkyfWT6ktZGUlw==
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663160e0c.3.1796827985467;
        Wed, 09 Dec 2026 06:53:05 -0800 (PST)
X-Received: by 2002:a05:6122:3b16:b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5f056693277mr663113e0c.3.1796827984998;
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798102csm87064766b.3.2026.12.09.06.53.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:53:04 -0800 (PST)
Message-ID: <1adc096d-9735-4929-a3b2-90929e8f9bc1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:53:00 +0100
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
Subject: Re: [PATCH v4 5/5] arm64: dts: qcom: sm7225-fairphone-fp4: Add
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
References: <20261117-bat-temp-adc-v4-0-14d5d309ebfa@fairphone.com>
 <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261117-bat-temp-adc-v4-5-14d5d309ebfa@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: nHF9Y2BcZIAm35KlVvfRSxEpYSRdHO8L
X-Proofpoint-ORIG-GUID: nHF9Y2BcZIAm35KlVvfRSxEpYSRdHO8L
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b196b52 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=SXzkmgPmAAAA:8 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=n0UiGyqFXKWOzHnssRgA:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=EWLf6cg6Bh5aS0AxDgDu:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX0VPXfhAw1MN5
 dlmEBe5UMg0uNeGZVNNIpc4TbIQHHIBaP/BDnMZ1CaOx77kP5uVRhVHj7TdRMlovgKhygNuO2cL
 fKbVxcIQvkdQSe6MS5jOR1aTPeBu4vM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX4eJGYzgmrCWn
 4c0/e2eBKNsbk9WVnKcxZLpuyQ7A7m6nxD5yYo+K8MTHtROtJcLZzFgbjFFDZtsBvVZU+J4tFm/
 bsuwrcNRKxlqiOVkGlM2VuWxfnl4dtiKfqxHlZm9XMCByEyivcO9ZKpHEFn4rsrNECR+dtNhqjS
 qTktXS6OnWi36CSsT3vlSXO5T0EE1yK3RmWx0KIQAvaDXJJe1b8qJXDbIt4ufaoPBJix7Fa/9I0
 ydA2M+ksLJBUIGDbYV1SQRELMMcMhxiun0l6N7lA6cBCTotKiCfntV81gGXTg1WHScnE3LqLNvo
 O5LOLLYIpf516l04PDK8BTyZ1Zwir0WIOy4Bx/7t0Eii+Q6d5kfyRfw5bH8/JKIyoQVVQsqx80K
 gYTSBkSXUM7hqncDW0QBPQWb83sSl+iD6z8SJOpij2Ml12TUjlpzXjkT3F/La+tWtRf0kxIOsbN
 REsveZ5IftXzrTNXSJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

On 11/17/26 9:23 AM, Luca Weiss wrote:
> Add a generic-adc-thermal node to convert the voltage (in millivolt)
> read by the battery temperature ADC into degree Celsius (in
> millicelsius) using the provided lookup table.
> 
> This will later be used as input for the fuel gauge node (QGauge on the
> PM7250B).
> 
> The lookup table is generated using a Python script:
> https://codeberg.org/lucaweiss/batt-ntc-calc
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
