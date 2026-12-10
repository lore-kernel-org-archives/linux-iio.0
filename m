Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887450;
	b=W5xc9VwaQtdf5BYs1EwtTuk7t9O54N8EDGlDw+XY/IaVHHbhSAn0RfIFIPDWn70BZBHf
	 /6eWIicpiVqplEIS9xpHXDNl+VFwM/oyCUxFSdRccxcrmljBIXn8/0Ydaezf/FVDIXD97
	 4TGumhuiLL9WjfdLWmPn7J1ZX+DlTa6rzG8yehas+pw6fcPLvQ1RRlWHHO0X/GxFfc2nr
	 PuZxeA/opVe81dCR2AKxTfBlQgRrYZ3qWdaBHHJO2jhVJ3kJHKB84olT1QQaypLSYuziK
	 sM/tyxVD1PEeRJJfMWIUL9VuVd2IN5RU+cojL1E03iqR2XsMYw1XcswdsgX7pm21uWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/mwesP4SiNhTdrhDOWbBfldICiUWSXI4T2/AgiNNY9Y=;
	b=47ftNv0kJU4RB1iKn2iVi82VoVGcdyKFlj9QXgmQitw7RRkHpaQt2qYQgDB0wb3SK/M9
	 IEao5dB5n/QsY5lZW9TSvUYns9VrfVrkrj+y9op1/1ba+SXdiuS62Cz+1zXVE55IdU74A
	 7gjNAlLKrklFNX0RbXRyvjKAtmAJ+CC6MpV0pQ/9ZDnD0bIjaJ40RWi4B6OBSG0t4Mgo+
	 AxJDWvIHUJonFATZt3GMyTpmTeCAoRuMREZmFLh82Q90XdmlUtB1M0pkAIkkHYUASr9Ja
	 0aa+z6K4+8vX/DH5sNbTtfllQ4B+B1AAn746q2RLWlgVZkWM9a0bUgfz0pQ6VlInAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lQ1X+JYZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iXTmkdDn;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C077606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C077606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lQ1X+JYZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iXTmkdDn
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA71fig3135497
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:24:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/mwesP4SiNhTdrhDOWbBfldICiUWSXI4T2/AgiNNY9Y=; b=lQ1X+JYZie9jw48R
	h5Za3B6w8l6DffVbEv3ScIxP6Zs2ly97Z31VgpC5aFIHc0jE0IQeW8jztlM5S4Zz
	uAGhfmYvEG0AfNKyoRDsNsOVe4L6uIm7o5pdl7iebbcPc73RPfjetn2VV9hPTEXr
	56g2hL+IXmRhjgLrAtj3z6VlcLcGgCTC2lREUzTFPKUG3n9fUgwMlvLYf6WlArJt
	Phf+dWNQxkXkHC48NaMYqBgzm78Eei7us2pQOXA335h/NhQfNOTQ5D9sA4j/bEJK
	YjJSboEUZxLLFhYESooMuRalXEsKnmI5asyUWbYvD8qFweJ+ZSJcX54m55n55LvR
	GQgvQQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb522ye7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:24:08 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso1321664b3a.2
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 23:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887448; x=1797492248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/mwesP4SiNhTdrhDOWbBfldICiUWSXI4T2/AgiNNY9Y=;
        b=iXTmkdDn0WbswoATn11B953uEb4GtfsGyMNh9vFBSbCKBP6s7TC8RJVP7L62KNiL9r
         hGWsw4+JLzzU5Y9FKlJUM8TS/HJ6UhnlT3RhsAm0U713tEUhtd37anoLHwXTXkjKJYOI
         jj4J8AwHWc7PtqD6shX6cdEe8W/1YutVj8TDs33uu/JH4U0oRTlwX95vcqeYzU5Mt1VR
         84G2WP+Fy93MCaGgFu2KBxIVy1pB3te98z+ku4iYZVFolnXjdUaiCXMj9LmD8FohVlp/
         3NfhmTW6efWHCF3XD9Bd0KKJl9hr17PLt1C2RdbhOgkEhTz3OZcF9N3ccR0F3OdfZ6uu
         eH6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887448; x=1797492248;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:to:subject:user-agent:mime-version:date:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/mwesP4SiNhTdrhDOWbBfldICiUWSXI4T2/AgiNNY9Y=;
        b=zXOSH7xQ9/3oIx5p9ZweJtw88GGEUt9B1Hlqq0DAkZiqMmGNGKoRu3WY7Js0UWc78+
         HSJXb/3/Q49FDSTJWHh5llFbFKNmNyh7aLdWwLO0G7nfSraplOpYhXlASAnUwzb1Tv6v
         AVAu8cMB2Xwc1XRSyNuUquVrcgTcSef/KupiMXPTzKGwswy+16LMAQMCOjLtgzjjhGy9
         KKD3JbiNOG38vFgNMWwGathtp3WavGoH2BJGY3/QgbPX87v4lP1QXxxkq0pgFkJIQL+s
         3CovVR3xWrJ9GTj+xZR32a1wxAvz0p/rLyrRUgmXt3V35BpRS58YPdvDbrVc7Pow0F00
         P8cQ==
X-Forwarded-Encrypted: i=1; AL+hErExjCNHrsSeUs4EYnGJVG7ZR6CIDfu1e+gwWHvz4l2WB2G406aMDigEdPeBtF2Z4wI/yhUdLZvqKGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVu3VXhGWiM5yvhiD2MYHljPv7N18gMYJS/opC255PJaUou32b
	MjLfDqyOuJTF+ccD9wz38A+wBkTTOKI2vOihpv9csfKtif2lH8Mk1yJeSw4VmN55UgU6P/75wJ8
	DhI4YL/n4p1ev0btoCwwU24U7Zc6Z1YwxLUL/wYpqwJHF2gTDqD0UgMgmbW0bxAU=
X-Gm-Gg: AZFdTZfowM4S3ZoofRd+CfFQCCszSQ3cQZeFTc//NCffnStX0rbOYnQdCUsshy6ikju
	J0OTLDHvZ7Yuo9ccXFMFsbbPBNMDf0xgrKjh8KOF1axUE4y1VwLeDjV8ASvPheVlpHOA5On2hYK
	v+8dpnhOJx9yK9sQ7r6BK6/6lfc0rGxg8v9VM+Spa0fWEXiOhUFZKEAiJdvhLCiOF7riK44iaZr
	zLiviWd8rnlfjpIm5mKQd8aC9lJ/SsKfHFaIxfMbgvXn8aGeDIiZdLm9LUKY0nswlOXU+SCewvC
	0+u/QTgNVSgWU+JCc6EkrDvNzsC2eChiPaG/tWcBdTNdu6H9BI4leiVfRzTrq8LL8Kla2hDJ//r
	omzWLY1nc2GuI9GgMvkqzfES+h/6WLo5Xr2sKuY0h1nsh6/BwQtSJMGTGd5MSm34L3GtbutCPhu
	GWD52Dxj9zPO8JQu2EujUBmnnvDs4iZMybYH0=
X-Received: by 2002:a05:6a00:94ed:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8e4fb7b6d55mr5512849b3a.2.1796887448064;
        Wed, 09 Dec 2026 23:24:08 -0800 (PST)
X-Received: by 2002:a05:6a00:94ed:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8e4fb7b6d55mr5512822b3a.2.1796887447577;
        Wed, 09 Dec 2026 23:24:07 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc7661b8sm3223950b3a.45.2026.12.09.23.24.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:24:07 -0800 (PST)
Message-ID: <b4eca623-5679-400c-9613-845c0d27748b@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 08:24:03 +0100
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
Subject: Re: [PATCH v2 2/2] counter: MAINTAINERS: Drop redundant iio list from
 drivers
To: Jonathan Cameron <jic23@kernel.org>,
        David Lechner
 <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>,
        William Breathitt Gray <wbg@kernel.org>, linux-iio@vger.kernel.org
References: <20261210072215.23745-3-krzysztof.kozlowski@oss.qualcomm.com>
 <20261210072215.23745-4-krzysztof.kozlowski@oss.qualcomm.com>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210072215.23745-4-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Orks3CsV7IMIOZeyS6MoSRhgx2GaQ5f-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX/E36TiAIxYl2
 t0wBoqnwXSmMcoAI0isPQ/cWCxjNlwDa7JYpx+1R8fSTS9ZjHq21zKaFc01chhXKRhG7rl1j9j3
 pIWUeN4O8+g3VjtEb04Y98NDHxmt3N1z+VElSMscgaV64MpISRZ5nRIGDcRRjtb6aaTU0re9gaX
 Z5AVorkWDEFOf3cOAYO3sQMO9uLzAZwYpjTKL57XhyGBJ0vUnYHcy4tvB7Rrj+Ry5eDahX+yeeT
 LKiOviLY6Ym9gAdpqdlXWhEix13pFOGBd9RPz5T4sKKBbR1J4iDSjTR3gzEdzU9tQHJ1Vena1xt
 eMTkx2+GhFZQh5zTNJpy8g03SQaOy1XNFzX9NA7iY4hInRFMPhpt/8h1w5SENhdvU+8zZ//Od5T
 eh1U5dLqs3WWDIzZoBDm1Njx+ekcTxYkSCLuoiaRgBHhR6Z1DLT4pJOnyronus4OYuDBd8fwdV+
 sIClkXP46+JXZmA7Mmg==
X-Proofpoint-ORIG-GUID: Orks3CsV7IMIOZeyS6MoSRhgx2GaQ5f-
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a5399 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=hSM9Tr3hNKDDby3MQXkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOSBTYWx0ZWRfX4poI9IonoKsI
 cVSu/2n0hHjsGj6u1tAZ2INap+jWDyq34V5UdATwvVnQ2Y5lYGfnQxfe3rduDsuoMXn6tfYrYTF
 +92Y8Lsq920llEQ93E3yp49RrvYpbp4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100029

On 10/12/2026 08:22, Krzysztof Kozlowski wrote:
>  M:	William Breathitt Gray <wbg@kernel.org>
> -L:	linux-iio@vger.kernel.org
>  S:	Maintained
>  F:	drivers/counter/104-quad-8.c
>  
> @@ -6983,6 +6982,7 @@ L:	linux-iio@vger.kernel.org
>  S:	Maintained
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/wbg/counter.git
>  F:	Documentation/ABI/testing/sysfs-bus-counter
> +F:	Documentation/devicetree/bindings/counter/ti-eqep.yaml

Oh, this was copy-paste and should be a directory only instead.

Best regards,
Krzysztof
