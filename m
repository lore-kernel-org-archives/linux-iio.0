Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228715;
	b=TuqN/xR4tbOxpeQkoB6YcJceTvfFOfb6POtvHd8qzr3v2wq5TrcRWkf7tYDJWik7d3Dj
	 kPdd8uZ+szOcCdwHY4v1EmEh86+ZvbxOtWdAuV7uYOb2+cw+gT45Q94YJXfFV/8nmTdUc
	 s3a+riP0oXXyZOUDyrZNyCtjuCJZ8JV5TNISELSyv+gHokdgdaDmhDqDWThN8YtZtGEP0
	 Wk/6LHEyOlRtCF8W6n01eO97QtkFc58l0kDojVWcr1rSXfIYTu04ws9BxsOfLeg19uMv/
	 YgypvaFQLLxSNj5xpu1rqnE83rFcApWQ/xX8wV09HPUtjtF0D9B8cnr5MtTVB6xSkTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
	b=upTw5y9odeVDyun0ZIvijR8jIiwR6XfW6Ic5sOLp3aju0vp0PmSnHFcCyp+cw81X24Gs
	 EScVlKV5VR0n7IBrkAvAdaRgWLJqdje+bkpL6tl5u9t3UULCQlx4gf7503DUz5PfsDpFu
	 6G1kvRg7Cs8iyHKHKPBoI5IWJMkCSR1t9R2/+EBYr1FC5z7QGCzIfT6XoPmq1QSnmYKgu
	 GP78jxM6xXwrlFbkaw3Qd1UhuI8bfSlrUMGvKDIF+wlGbDSdJvcqf0zDijghu8w8XbD/2
	 5bYjnmuHksuXgLmmEUtjxbvF3nNS3Cz1HpZ/lZUbcfX4uA+4X4prPNcydiRS9wqXarw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKOJDTJ8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fh5IYCoB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C2D606A323
	for <linux-iio@vger.kernel.org>; Wed,  2 Dec 2026 16:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C2D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AKOJDTJ8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fh5IYCoB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQEu9948838
	for <linux-iio@vger.kernel.org>; Wed, 2 Dec 2026 16:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=; b=AKOJDTJ8/Tvy3R+L
	q3zdm4alq/wZ/j6zvFUF/NH5XfmsCEimZT8ik7+ueSRpqSLnub0QcJGJNsvOTC5l
	wAtouX1GdjUS/T4c2F7ug6+6UCsQyOPwpeyj8Wbg5QEemb3nHjEyOF2145lwoymt
	/Hl+KelckYY4gWN5/XHyjwWy9WUpDarLmIxye9Q8LUnWbaz5v26a7FSijqovvtw2
	0uZ3flOVL+byjlv8/EO22cc1jlf8ApKH7Lijo6A4Pv7rQVIT9pkJtg0oGatB9mtZ
	vKjz7umUmeoURme+xLEX/yKeBtxH5U9UisOtntSlQvhvU5Pkv2zzJmViUBsm1w6z
	VNPm6g==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjsb5f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Wed, 02 Dec 2026 16:25:13 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5c97957d83bso497862e0c.0
        for <linux-iio@vger.kernel.org>; Wed, 02 Dec 2026 08:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228713; x=1796833513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
        b=fh5IYCoBJlXrVHg1dCn6vXeLb62G7WaqO16+fzcA++8kJXjBWDPJL9GElN6ZVwxfP9
         U13F9fBXijrcbxAlFJTJKmgJawh+1Q1/0CcqssGJw7Jq4nKingDVXQLsQ8SUS1lYudYD
         zsnD9FLk4VCPFBrs4HDgQPBrvzH1lYiYIvcA1ylEKKgM/xXqWbZZVSFZ2s4c3Wj8Lecv
         fYWWy44agcYrm/1oYfilB/pXWGulzXUAhbpL1DkjbFc2+9ac1CtPeXtMT9NCyDhwq5CL
         3vm1pQOlayACeg1Wwqiq/weL54igliq7mbGdQNm8bUog+/Yl3iL8isAx3G28qo9PL4Kb
         +HDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228713; x=1796833513;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=44grHay5fGowh3ORHr1MxNIp/4Vyh/ig0Uw80+gPc40=;
        b=mO4qlv8qEcTh1OxQB+e7nzyw6MRuRnLMDZEyAsKy4nFbn4Qlu0tDvA05dNWs7inUrw
         OKuZgm3GeFga9AF87If9a7M72/WdZHez1ivQKz6sXURzXktAWcrQ9bgIALMsVEAgevci
         8OhEVnOjpHXOiHm6OsSPO5SeQvZWiZK3K/CtWd50c+vBNS5sIDRRLhFtVeaEawJkoKyy
         Ne21eaRAeer1CL+1UjfKbQfvPTdMrnnDZ9Wr2Xc+hsfroL/daYcPdK+l20x8quRcJjvQ
         IjbLB4yfE5+Cq5uu+itvnqfZCMFz+QGuMHM6BAGi4joZ94nM6hSmHOhwEV087QwxF3NF
         q4kA==
X-Gm-Message-State: APuU4Z/2MQUih4VsEMu9kxAK6O/8oS/htPxraopzF/XrICag7hWDsm42
	tqp/JZ8Rf99aHOoWUH1y4A61nRr459DX7URMixB+QXiEoTo24xoMEEGXfqMcD6PMXg2r5AM7Xa3
	ytHWblsdivzZk5nGcenpBn1nXD40TbRn9dFqRTEZrV19ElnyIn561CbBWcttXGQo=
X-Gm-Gg: AZFdTZfOYUtdADtP/nBwuVKNbtpk0B95YL/INP1y8gMqvP6Mx8ybunOWNAOZv8g94f+
	JUlIgJlXAgqKd8KqYo2TmkI2uJPfiKl41W+Mx6j1tVJWiAMnwWzW/BTVetoAtyHh/sQMd+PDeLq
	CL/xJK2wZ+CHd2sc9DWtRnlZTqv3HRX6U6Tb6zM8NmdMyI0beYAtf3gETnP2rKWc4zSYr58cDfy
	hzg+KWwL63DmjUTXvSiMk6docCLmqcF3Et9qKMFAYcFISAgsFSn0ImKLXANYhDB5paBQCNAO+AH
	F7sNJdJ1MNviY2lbzWRk+cyI74oaEvTKTIa+z/10xh1A+sqVGKKqQR3XwE0+MKApXAYan8Xmz9V
	79NXynLdbngiWqJPR+4zV0mMwLPt0lKaofv55WcvK6dwx6odf9SwLS7dCBGmtxNHjnRJ6uQ==
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr40544094e0c.2.1796228712566;
        Wed, 02 Dec 2026 08:25:12 -0800 (PST)
X-Received: by 2002:a05:6122:553:b0:5e9:2e3c:2f5 with SMTP id 71dfb90a1353d-5ee8ae12633mr40544041e0c.2.1796228712110;
        Wed, 02 Dec 2026 08:25:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1358014866b.35.2026.12.02.08.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:25:11 -0800 (PST)
Message-ID: <1b0e5b60-7490-4118-88f4-acb1f7b65732@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:25:09 +0100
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: msm8916-samsung-j5: Add
 proximity sensor
To: Christoph Rudorff <chris@rudorff.com>, Linus Walleij <linusw@kernel.org>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261106-iio-light-gp2ap002-v5-0-070631a7252c@rudorff.com>
 <20261106-iio-light-gp2ap002-v5-3-070631a7252c@rudorff.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106-iio-light-gp2ap002-v5-3-070631a7252c@rudorff.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: v9u7Kfm0PEXx-pd0dFUT50atx8CrRbk_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfXw1IqZTU2xHz/
 fe63qJBGVgpTqAPCOvUIWp7/cELjTr2HcTeuoBLpw+7FB9ZhYAfruG+gM9+D3vVemKCTSqODeF7
 RpkhVsKWXmtHK8j++iZXEXa0ADf20as=
X-Proofpoint-GUID: v9u7Kfm0PEXx-pd0dFUT50atx8CrRbk_
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b104669 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=qfT2Yf8mAAAA:8 a=EUspDBNiAAAA:8 a=2qrD7GC35twE_FXrOnEA:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=nKa2voRIl820JbUdVH2x:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX/h27Ioh85Trm
 dR7XORELYZy5vYJgnTQzqHUa6lq99H+/lQMh4W3ShjRooMSJwJcTnwCbFi2iJj+EzlBYRlsVuGL
 5lPwsQPf6ismv7RyJCiy4Tv3Vd9NdVZpOpmyAIbe5zLnMYB+GE/w8Vjaostvw4K47VO3XKdiVpD
 Vu0xy83xgEbjTYSsb+NHFQ9FiUAfqC83kt0iRRWBUyVPwHShEBl96WWKXUYCAx098mb8lf4eecq
 DCGX61SkH2tAmpavjzhNr+/RPuEY8z4v7V5TaVwG4FBVGpndG+qncJKMXB2FB40KAVbfjEgvhad
 pHG7HqVKWjMvhrBKJnPTgsCvfATmhrPMaStHARXP/8NOoYh34ROh9RTXcFkV8SJhyFLdfXd9oF4
 bOROrBJzpzT1xu5XrA6GZU1H5ToM4429mBwvS/EbHR2282SCBFFeBujIOTSWMenYZEhPUNgBNP0
 y39QYGN7sQtj2cqmaaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020065

On 11/6/26 10:33 AM, Christoph Rudorff wrote:
> J5 got a gp2ap002 sensor, add it and it's supplies to the device tree
> 
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> Signed-off-by: Christoph Rudorff <chris@rudorff.com>
> ---
> v4: moved declarations from j5-common to j5
> ---

Still doesn't quite answer if this sensor is used on more than
J5 specifically (and not on all the common variants) but someone
with those devices can always move this to common afterwards

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
