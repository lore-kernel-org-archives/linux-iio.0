Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961509;
	b=yG6vHfl9xdZA55KsNf7+cR155yC7ARmYulhvACOpJUmNQOCMTUzaMjt8aLwzGKvSUs/R
	 833IaQQLe+0sp9dAh3Q0jAG11pIM/kZvpf7s8BarerBlt4hAXz3nbb4rN16Ag9cpxsjmq
	 0ea9SN9HDkiVwGxlHTdwlxmFgiW6TbQetxIhDFlyrLG/qazm/9tsz0MfI6fpJT448x/WI
	 OzF+s3184cVF6AwYBn4YX9UBdc5a0BssVye74gX8MdF6MdfDFMg+Yurty06S8DqNZKzGB
	 Cggh6MIRVTTqvpld5XTWMfjA1VdtZNbQl9Ooxk2quNSCFQPz4fA041kNKbdOllE1chw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
	b=mVtaM/x9A4frMljWUAZPM35KS+S9QnCMhTsyRT2VYODm83+Q3dlXfYY2WlJIGyvlZhVD
	 /1QIXEr7u9B00SwCJPd3ltVMPcZD0/4t4vhJ66HOpE4kEBeXq9KhFX0Pw0JzlxR/xSKZD
	 +VzRvqm2hlWl/vmIKI1S3K/uYht+Zk0ic/k3O/t/zeWhV9OMJiXkpcnhGR9FOcjfMph7y
	 6NsAjTrIGAolHAORjKLX/OSqaqgsRYsyEpY3x8nQ3fUWZw6sUgqU9CPiKkZ8/KKscQ7va
	 kvB8CKhpmdA9HRAmmBvckJJTDYVZZiSKXNCDuVLFncz2Mt4sEfede2Tljqjmhbs+Iqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ipuJaTnf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZKOPz4c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18313606A32A
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 14:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18313606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ipuJaTnf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZKOPz4c
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALca81675368
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 14:11:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=; b=ipuJaTnficII7u1i
	bE8S6SvKQxwlnHprH0SG/ogIblvl905n3X4OV5SvguBv1pVGu5mfhUWDGS5YqePZ
	CeV7Vvd2wGOWvsl8MEVllLIXpkcPyIR7GllZzQ0f4Rnx41FSshl+vmkhGiq4zPRa
	ChYzCWUGttK19tayMvUQcuRNOL+ssG523jm+HgvB+NiytHuUwKZQSpKiPTLUp2Mv
	XIW371ZXqH0Di0YRFNAy/uudV3kwN8X7GLADkQZQkoIk815ydU5mdD3M7c0S19QX
	hmJsDfJYQ5t1h/Ny1WlNwsDG5KKALRiMVjRs36k84QQdp36kyn7nuLuYItde95jd
	KSPUnw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7manudt6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 14:11:46 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33713e5e6daso14881407eec.0
        for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 06:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961506; x=1796566306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
        b=HZKOPz4cP2Z8jY0KAhsvzm93P6rj1VOJ33O2b8rhfOTa9QZXP7xyPhBFxfi9P1y8sA
         rYgQ27ywKW07p3lmdCCuCkfVai3NKFVlQ9LITDOyg3FyV+afDJt6QT/h1Kfgi3DWuM4s
         UofkTYf1PAa3nwHuDKQ6MkGO8a9IkztlgUW3a3m/BzYl4PUnSr9cHO6uWs9x7Ue/4jCq
         yD8DfGu6mFHfvR6p36qgn56h/5k86HuyaVAwb07wZ5eZUs9f4+c/2vftzn1jv5OfwxYu
         eBQ7bOnrIvo4EV2JS60+Y6tweyOJHLBY6PPcKby/1X/V8St8uzZhmf/YtT9pI9e2qAPw
         zW3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961506; x=1796566306;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OhHe5COgIyAY7nowvSI9FVkd35CjMVHfjoIOCuY/MGI=;
        b=BSqyb7b4092CRohk6l7SSpoi4t1HWJ//uCVS/UMUQxogsiQeJ58tIeogTG/9+1HdQY
         0JiJaNG37hLJ5+lYNRxQDWmjaLFCSkfTb/rS53j9JChpT9w+6K3Pe4A/mvvhyuIN0xli
         oDOIUTaRcDKQLPUcx3s2jTXqHjZMqbamyK9NCpr3pK9/iIefWC413KKvZBNKcAkWK8Op
         DNfjNHX90wq57XqCTMMf+TnxMf16JyAsbMfhe1sDOQd1xa4V5n8a6+2cKXSGj+il45/h
         Nfq2zs2hMeTGL6JuecW2FNqiVtyP8yu96pQsFYBDQq3IZGjJDlkIxqj8XUmnRPrqIG5M
         wi6A==
X-Forwarded-Encrypted: i=1; AL+hErEKnySzy7WUm22XaBr9E4qhaKBAeeF5dVun421GwSZa7H2FBruhrfd+ikqocmGbPBjBoOqHBE6laR4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aHS72tlSBw1ZkmU5H3YvkV4A6Oba/0E0C48EHnol2PnY/xP/z
	YTbghIZqNLKn8RON1LS6yt28jV9KeHKP0GBWDpFHqiWq7YSVWo/GhA+HETga9fW2TVrrZg9PrHO
	StxctcTOwHlp1QYCD6ppHG/r/b4m8sok9j/wIiFriow1HsqeIv8YV54KUM5EL42M=
X-Gm-Gg: AZFdTZehw4i11i/1CzDfSIXTNrzbY/7WiUuj7659oLt8SkCd1GD4Z6s23j6QTEtXRBD
	8GxbsdLGpgqo797zrtaq0TVGo1xYCALhZW4H9i7EossP6Q8XU40hsiZFjqjrrsNcthR6Uou9UTs
	04N4Moqb5nADXVNggkEOw6EIaiMzJKb6CCLXPkiB8MsWyqxnYqO1A7s6eNkKnLpDrfnZUVg/aPB
	619k4dEFa2R+gVTpWq3N+i4I4LaZmI/NXfH4bWhKj73fzAtPAbmuoN5ARqE96I1mrivmHLn5V32
	YThLjPKdBzOwrSj6kgQgF/MZi3f+Ax4Co46ZAluVS34xyuNaNCaYihHt0IyFwRdDEZI7H/yTy0e
	XlLRW4cHOjxzAcITINBhMvqC1NI+F9QX1ORlTzo8SLEdayrNNoLcS2Zbr3s36pKKQBet0lDwnID
	NMacDsDLw2
X-Received: by 2002:a05:7022:1708:b0:1b2:3742:828e with SMTP id a92af1059eb24-1b5567b21c1mr27335919c88.3.1795961505842;
        Sun, 29 Nov 2026 06:11:45 -0800 (PST)
X-Received: by 2002:a05:7022:1708:b0:1b2:3742:828e with SMTP id a92af1059eb24-1b5567b21c1mr27335893c88.3.1795961505286;
        Sun, 29 Nov 2026 06:11:45 -0800 (PST)
Received: from [192.168.1.102] ([157.48.135.242])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm86111070c88.5.2026.11.29.06.11.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:11:44 -0800 (PST)
Message-ID: <e55c49d8-3de9-459c-a774-3aefbcbdd4ee@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:41:35 +0530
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
Subject: Re: [PATCH v2 1/7] dt-bindings: iio: adc: Add "qcom,adc5-gen4"
 property for ADC channels
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
        =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>
References: <20261120-pmic5_gen4_adc-v2-0-94d0e1fd6847@oss.qualcomm.com>
 <20261120-pmic5_gen4_adc-v2-1-94d0e1fd6847@oss.qualcomm.com>
 <20261121202713.15008e5c@jic23-hlaptop>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <20261121202713.15008e5c@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Foi7AG_mdG-QtJgrIp-CTXo8dO2YyU01
X-Proofpoint-GUID: Foi7AG_mdG-QtJgrIp-CTXo8dO2YyU01
X-Authority-Analysis: v=2.4 cv=Qc/zLcbv c=1 sm=1 tr=0 ts=6b0c32a2 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=nc1psVOndk8T/X+6wm4l9g==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=SQlus4bTuwTGnp4YfWIA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX2kLuE6S1EjdV
 wxezbAF1Bnwhk//uWrsFzZl0+AKCfBaiOF1dVJBOGZ1boRvCYz6LsIjCCbYH/1x2wbOb+EvLFZA
 MrWnp14eSyopswghWawAgK1S6cXlosMRMaTAcUUXTmyoOT7W6w2Nh87rGtBSJn2GNWD17L28MF9
 95fKkV5edG1navz4ueNj8vRzKUd1/ynhiyS23WTCQIR3uf1/iMRV2fNDoODz3mAz0tz4Ft10e7y
 fwZzI7ndw7OWXi7acfXa7RrP7phNUcdG+Dgn0VrV1Rj2sAPMCPH7Q4RM1Xv/VakcaviRG1OPG24
 r+ZDFPuJ3KNbG7Jc4ZpUDUgxwn1Faf4inpgJpXeZ2GqYSvTt37LbYXw9x7GQDXr/p0bdsIFAVwW
 XkMkiC/Mxfma0FyD/VgDCGyJId5MOygteubCeju4bjc61urvkSXHVDvwliWOLLaR58x1wxL3V/p
 nax5cje3Dmg5QVeotWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfXwxnIv66TrY34
 axRk8G8DM4/a09gKBz9fDde2ejvV/H9YooS0zg3bqVLIqnqFAcHs8ipBdOx6p4COYKgJswj9K8j
 HbZ6Yj0Vbii0Wk5mEusKbEBQA70lgAc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611290056

Hi Jonathan,

On 11/22/2026 1:57 AM, Jonathan Cameron wrote:
> On Fri, 20 Nov 2026 14:49:41 +0530
> Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:
> 
>> PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made for
>> improved performance, mostly at the hardware level. The main differences
>> are increased ratiometric conversion resolution (from 14 bits to 16 bits)
>> and increased bit field width for PMIC SID (to allow communication with an
>> increased number of PMICs, supported on latest SoCs).
>>
>> In the Gen3 ADC topology, the ADC peripheral on the master PMIC
>> communicates with ADCs on other PMICs. It is possible that some of these
>> other PMICs have ADCs of a different generation and may need to be handled
>> differently (for example, on SM8750, PMK8550 is the master PMIC with Gen3
>> ADC peripheral and it communicates with PMIH0108, which has Gen4 ADC).
>> Add the "qcom,adc5-gen4" ADC channel property to indicate that a channel
>> is of type Gen4 ADC.
>>
>> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> Hi Jishnu,
> 
> 
> Minor thing.  Other than one long line, this binding currently keeps to 80
> chars. Hence the new stuff here looks a little out of place.
> 

Yes, I'll fix the line lengths to 80 chars in the next version.

> One small additional comment below.
>> ---
>>  .../devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml          | 8 ++++++++
>>  1 file changed, 8 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> index 149f4af8f4b8..065b82c41e86 100644
>> --- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> +++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
>> @@ -83,6 +83,14 @@ patternProperties:
>>            This property indicates ADC_TM monitoring is done on this channel.
>>          type: boolean
>>  
>> +      qcom,adc5-gen4:
>> +        description:
>> +          Indicates channel is of type ADC5 Gen4. This may be needed in cases where the
> 
> The 'may' seems confusing as implies there is an alternative.
> 
> "This is needed in cases where the..." or
> "This is needed when the..."
> 
>> +          master PMIC has an ADC peripheral of type Gen3, but some of the other PMICs it
> Is it too loose to refer to a "GEN3 ADC peripheral" ?
> I'm just thinking the text would read better that way.

I'll make both these changes in the next version, and similar changes for
the other documentation patch too as you said there.

Thanks,
Jishnu

> 
>> +          communicates with have ADC peripherals of type Gen4, so channels of those PMICs
>> +          need to be marked as Gen4 to ensure their conversions are handled correctly.
>> +        type: boolean
>> +
>>  required:
>>    - compatible
>>    - reg
>>
> 

