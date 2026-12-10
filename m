Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887090;
	b=VIvaxqAYo9+EfizEtGcCShbN9aYAn4sLUtwM3p/Le5Ck/9elEXP3PqdC/Fk9F1oSrezx
	 HO+hpUyzEbzza/TXHW7AasJb7hqM7pqNwlCcwkqkzbQ5RjeEqyt+Mv8FkWbsPuui9qwEq
	 lRmtUpDMzTlz5T1xiNfCfgrr3SIiLs4bSgMuOB3ZJ5cpd6s+G1YCxSBV+5N51kmYfCvRW
	 T2CCikXNuqBV9YOL5z3Pn6+fSmIfC2vzQOvNxJN7cLJRzt+L2WuwBvCbHW+FYCn4YmmPC
	 VFNtijhB45F0uuGFnAYCGVQHE6aeSU7gZSr9stycl8iuWWg9j4uNbpRWqZeFPVaRzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=StT/KPA/CiDmZpHAGr872stV0y0/xJaHLnMoa0icFWA=;
	b=IM7W/yX5i094t/EvItMVdyoCSf+aYjvafFYIl5aUmzvG4oSPud0tAiPlLpQrjtsGqOoz
	 xiEtmujIccs3OB4xXT490zz5X1mkGqyjqMig+VWd3spwwW5MswIPMnu0HYKIy3xDQjlPV
	 4eUqVrJPegDZUAevhB6BfYa65fXbE3QncSmoghpn7CP/bR9bkHmJRShTpLNmPLztdxoBo
	 o1E6QbwVdzP0mNgg2YDnw/UL2Dd8jd15/84i3MgV9ZqjTSlAxEpdrTsI3AePXmSH1i50t
	 jkqdgfb+nSaOgSXII1J+RNgb3Ct/Q7p0PbaLz7pEsFCe0veJAwVZKpEHADb2haVCEdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ckab2/PQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KhtX5+ND;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DE9606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29DE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ckab2/PQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KhtX5+ND
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5kgUB218971
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	StT/KPA/CiDmZpHAGr872stV0y0/xJaHLnMoa0icFWA=; b=Ckab2/PQfCtrWUTt
	I+FrmSmlor4bsizOwI3gdxcOKk3PvbSlOsWV9n7J29JewRWHqMBTwIZ+MDu/T7dZ
	q6vb9fZwyJq+hwaPjWLhEFuAD27UDksaT3dLBDn1QxbEwnfVYbvO62RxVeeduDMV
	l5OfImcX2F6eDUUoppADIvfRBFu/AED+I7YbTIwiqd62M+bxycNDYkTxKhGGPwpo
	iMJLhTY5kwqxYGLBBwtLprJ+KKifrJJdt/aQpp1CgNbAATolI+C8Y/pU7HyqOsDe
	iSboBVhlG5ABbNSrC8y+sshgsvNhnHwgni4Ylz8SPIsJNtCDGUvjrtcMtp2jb8aH
	FbLZWw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqkj51-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:18:09 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so1347774a12.3
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 23:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887088; x=1797491888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=StT/KPA/CiDmZpHAGr872stV0y0/xJaHLnMoa0icFWA=;
        b=KhtX5+NDqvarLFTKNZ7+ETg/gzJ1AFLg+2X1jKClX0xfFtFN177my1XzLqu+uxsqka
         GAxeYAQ4c8eUJCxVEywa5J5pJtu9ojkU3xjA7tgjvlocgc/gMMxdSJSLJBs3Gu3jKvqz
         IkvcM1oPGDaMKtazgIp81812wpUE1I2zrcamuW9Wh8vLl2UUuD1emLRIUXZmpdOXvg6Q
         lcHRMkZKx/4zO6wDYrAv/lVELhrVKCezhhJbgECloE1Ui5pDsMvqTLhQlvcHvKf6nLaf
         7GLJcGcGYBRgzGmT+PfNHhyBbxwBFF6y0sfChZfel2U+gdMnFEyDSnmE3brg1uv2W2Q5
         JJBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887089; x=1797491889;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=StT/KPA/CiDmZpHAGr872stV0y0/xJaHLnMoa0icFWA=;
        b=Qq7H3ikM3ikiI2iavLkMx9uj9qDoHjk7IU7IKE6eUtNyQXfsQOAp/fCRYdROqzEp9J
         ngQqSjVj0oo74KtGzFKi5XooFZsE2MIAK4qijFM7fFaoSwQnVsN1Y53+PNzkdoKsobuW
         j14s+5w7iu/yXgh4o39YVGkkxJM6JsF5GpuNKY7bi/3W7gg5MFHuedU0s5F2WafD/zaX
         E5rU/zBDE7FND9/0f5nveHHziDLZCJAChSJ+W+lLeNBia1UVJZ3LAh3rXvjgKzdBxkE/
         xjhukREbNqQ1xktPoq50AiaEB1NxNTyQpTt/KrZbScIr7WGCd2TFbqZtHWbk033kN+yk
         VW5g==
X-Forwarded-Encrypted: i=1; AL+hErFWnCW138vgC4q+l9MmAO/TjKTxcSvuW84iMaG/DahnNGis6Kz77pl2pO3vwP8SpHDhKPWGK2Rd5xY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWBP7XVSgs+Tt4Rppj4wVbneky+GhPT/5gw4kl84F6jQOkfJc/
	RPefSZY70lYrQ6/GIleNA9QKMXGsDC0/p4NAf2ao7JCa1shuGl1S/kB3f7+fIeMLW5CN42SWLsO
	5mkG7Ca2g++OHxPxjeO4hw3c1AlU7uXfANgLCiokGhNNzK7sF5Z7/fEfMpjeU9Xs=
X-Gm-Gg: AZFdTZebKEuLTOMnUw8g0ECvZ4qedX1goXkZtPKNu6Wj2J43Ss64b1Gw/5gPE3aM7KJ
	BLf1tNv6u01vt5UflugumjqHRUKcqqP1WR9pP75Bpsx98rejrMfkPRPvKmjAWXA0tGuMLijeof+
	ndjAsbpdWVkAFBDZbpmfx2lv8z+VomVBBan2OXcD+giGeTe8Lca/zrSwS9SzfT0h/v1dBCyyexK
	bGu5IPy+6Cw0BLYJbsALBmeEw79rI9T1q8H3xkOgXoGQqa/wm3IS7i2K+iQVzfj4fxz9eNCCwdx
	HnkSeL5494iKjAry6kgyJ/kRHxCTDtuqs7tErSHewyDAO7TQHkaYFQjuyzvL+tWF4YlHqVKuLo4
	LcluoNfm/QqxkMBAwm11P8MAJ+xLpZwXm2cfwhvwQ59Aserr+07EFTV+wq38XRMEzYBL9bdrcQJ
	oWGJnzr3y0y39K4BD5eTK3vvo74F7NPLVDspA=
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr57726885ad.45.1796887088577;
        Wed, 09 Dec 2026 23:18:08 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr57726605ad.45.1796887088159;
        Wed, 09 Dec 2026 23:18:08 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5c64sm33184825ad.29.2026.12.09.23.18.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:18:07 -0800 (PST)
Message-ID: <44a90601-6e2c-4767-9463-d8aa7c0ce4f0@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 08:18:03 +0100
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
Subject: Re: [PATCH] iio: MAINTAINERS: Drop redundant iio list from drivers
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
        William Breathitt Gray <wbg@kernel.org>
References: <20261207024606.472344-2-krzysztof.kozlowski@oss.qualcomm.com>
 <20261208005712.666df8f1@jic23-hlaptop>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261208005712.666df8f1@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1a5231 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=893-Av8fJp-PZb2890UA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: uK4UR7Dedw_9hBbLqMnZN3pXlWEzUvru
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX9as94Ov/vP7e
 N/tETmrR3vZPdd+R2bz1UL3DPtoWP44xeZApymP4WHewTlsBrihm5Qk2K7NCDxaIipjoKoX4o9E
 T/dk5rUd3uwu0lI9vJJSss8st12gzbs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX5atG52XvPiST
 YaMjq6s6qNUl0UmO5SxZ2LKOziPF9IIsAlwit8Gd1Ug8zs2a4M/37kw5KwkElum5y7LkL8NbXCO
 oNitpS0zpyBU15dg1I09kgwlrz3hBZlvpYlfaBZNDGqxYOLNcta+J4UrvpDApyJXa/J5l5u4qtZ
 Qthmbdrq0G77HaBgpbHn5RZE68zn7Fb89ANW/Sv3fX9Q12/9LoOHvVMgJbiZ4EjV/EFGNp+H982
 Ecd2QJrLJlHakbtGB6waC4qczx0KLfSyByhBIMWzdTFZ3ZhEsz/Qn08C52JXsYeXLpdx4vqB99w
 YPqwr+ihZSqeL+nw3VaDuF5F6rarTw+si+81s3XC3e1A2YGF02rDrmyhgvOb3GKfRjZx3MSUs4o
 hdEdhJVSuhrIeFqeFYDCuxqk8fKmLkq4PFzKw7fcq02aToOcllgltv5E3tqGzC9ycCnBgK3pkYo
 qUP+6/Qkt5C3bMYALdg==
X-Proofpoint-ORIG-GUID: uK4UR7Dedw_9hBbLqMnZN3pXlWEzUvru
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100028

On 08/12/2026 01:57, Jonathan Cameron wrote:
>  F:     Documentation/ABI/testing/debugfs-iio-backend
>  F:     drivers/iio/industrialio-backend.c
> @@ -12948,6 +12942,7 @@ Q:      https://patchwork.kernel.org/project/linux-iio/list/
>  T:     git git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git
>  F:     Documentation/ABI/testing/configfs-iio*
>  F:     Documentation/ABI/testing/sysfs-bus-iio*
> +F:     Documentation/ABI/testing/debugfs-iio*
>  F:     Documentation/devicetree/bindings/iio/
>  F:     Documentation/driver-api/iio/
>  F:     Documentation/iio/

Ack all above

> 
> With a bit of care should be possible to do the same for William's counter
> drivers and drop most of the remaining references to that list.


> 
> +CC William.

I'll do that in separate patch.

Best regards,
Krzysztof
