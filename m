Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720217;
	b=XAx87A5eU8JDf+zam0tf64KS709aJvr2q0aEqcRuYKvW5+h/w6ykhVipX9WEfaYvLk29
	 kXBREV39ETmFLAS98MCg0bDpdZvrQMHslteqXxkqxL84LwYaa2Y/lqlEmGIi5V/95G3gl
	 YZy6eF685Bk0R5ltSrVN/zu7y8Nnaa4AvyGBY/xvNL+hAaenxuFKr4joUMPiNKmAG0Dhj
	 +LCSToPPh4KP99JSAuexZFZiSFrs4QbkI+VJMHUte9iTOVgy/Zvn7YccXaxTZrGLgBGy6
	 T75lbe/r8rmqrh7owtc5U8ERi9YA7Ko89PE3bqySRyJJ9kqqYJYA+zmTKs2icg6no1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720217;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
	b=TDxNzxfOdREisxo/PJd0AQY0uzZ1/LsiMpC0PUCpLCUka6KcyHIviRLg2KJ3MBH5pvsw
	 JsZm9/I7meddyhJuADVdkp15GhRKBKLtxH4i9yISDLnSlnO7vrMbMXvaT9NbczcO3PwCb
	 HF6Uwlj9VnMtfrhGmBD8XkIYI/GawqTZlSL2zSfL1GdRqWnfbFzo2QSJrsyyXtMZFge59
	 g+5oCdk3muIWbRaS9BJ+atiUuJZL90Q9m0NoYwzqddPPbtIYrToKQM25afr381bF6ENp3
	 yNrp1/ZlPOfP3MUH6zHms7HjwgOH2DR6fyomOr6mvFlLn1GeyOusehMZ8giGx9jSxdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJ9KhHGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8SyGVJK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41966606A32D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 08:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41966606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJ9KhHGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I8SyGVJK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886wtP1745666
	for <linux-iio@vger.kernel.org>; Tue, 8 Dec 2026 08:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=; b=WJ9KhHGff2EGeLcl
	Pl11qQr3sqLnC6cXqLLZXRFu5uq5X4SgFyw3haIUQcwVtaMTws1C/H4+t1HyOJyo
	NSg9LrbaKaDg9cEJmKqP7zSTyVjxlDqgMTRCBgjjGJ8uf/L1IgV7M5XfqECu7Sqr
	bCtlYf1TRyiWI7kiMZPtjmOlsDhdIgW4Q3hVtley+FMjX6LLmlL6JkcjQIoLICcc
	wlzUq9w1/oWpvNhDErX8srM2uia72ekIJI94jJFYhhPzuHjb2DknNeFIfZlpJstl
	HOnVzEz7aMUYQAxmpppOek0sFOB5unoU4iYu5rI/pi4M91MqWxB9ZmgXttg2EkSu
	2K92mA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er63s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 08:56:55 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f045e399acso43581415ad.2
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 00:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720214; x=1797325014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
        b=I8SyGVJK1NqFM1b141V2i9+P0nf7MmHxmdEsNJyd6A3v1lIh6n+mNSPTXDLT0TTGQ2
         10TUJEz7IRN1aDgQloSGvri/wRNFlkHksgetKgs7JnmsPhDz/ReMetz9cTjLgHS1P3o7
         o4I4Q7RUZNnUC6GTj1wwjhjRfdO3cWoRUpIst6gwr0Nu6sTsKqoahdsePFu7UcOx0r6y
         OCdpkUZ5ZukCyqRUYUcjiJKmWILSrHd/lJ4XQSm+Z3qnJxFcj8J52cG0eN+2xQ92C9hC
         szvUNpxU9IRB0QmZcbWEZMesFDPvcn99l4gpG2wduR2HnMKwOVHQc3CNXz0/qzYofsWJ
         oHJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720214; x=1797325014;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MpnWMAv92PHQTVxwvDiyb2SMy3Oaa6dQy+pVEe7KIBU=;
        b=YFVm5OxQFmJAgB0iS6Q0wqqvARtksgq/bTF98tGggIVY9Lf+xlCuzVVhxoHDhMpaTF
         iiAj578plgeA50erXzrajJ/lWt1SKTZnnA20l5w/o9rwaRrErzcEwwtYcRGD+mT9CFaH
         zk4+3XOneYVxjyJODpMBwxg6dqYfHo/iptRb0M8Cq79uW0c2gujqjzvlIyvBUsVTDVJk
         Ap/tUGK/7iwL3f36DcIyt+lUGOZj8VrEKpoC6w/gJ6Ka7c45cJgzl4BcEIN4piDm+gRM
         SDGqLTeSx8jkqquv785sIEwWBSlKNHdm7wuyz6IIaUbUAuC14w4pOEa071pU1wh/UExa
         deeg==
X-Forwarded-Encrypted: i=1; AL+hErFcCoPpnq6oHw2O638bCptMiyaCl1WAGGediPogiLTa8S9BknWjnMuaVYkRd4U8CfK8DwRsy6bY7iQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGCQLZbkPV2BIy3fQZjDAuHon8yu1FnS+K7cn2T6mpIcrhM3xn
	UOCp4oI11Xa3LgBLi0Ygi2CU4eLaTqMVai7FFsrYIPepqU4UrIgdhG29CHCNALtKbjpKZzepJFs
	Tm889kDpsYuqHsO/fe3530vml+AaFD0nGKxQ+ZxxTiIwbHtOa7P/7gZtXrjZ84LY=
X-Gm-Gg: AZFdTZcOayW0Ty3Mey/U17mAHG4Oa+bCGDmhe44BtKRVNz64k6wCTVyab4XX7nXCzqF
	x+OipD+C08FE4j9uz1elWrsFaaJHuoNr6XZSDzREPbcr4pOylGnAgAw98f6YPN2NnPbadsxdUaa
	n2aFoJmq/4rXvt8h2/NbXDZ4E01J0DcKp/fZKwnZoMuKXOzxtRwXfQyFgM9hiIo5Wzoo6mRdMsC
	CJFiFb2K6Ace4LMg8X5o4Zde9+Zjzy+2zWTZBV0pYkB9QHU/oJ3FKK4Kmn2EMSjZFXc1oHNg+bG
	2R571UIMnq8JPY5xGfLVGuaz5VwkR/nZafLWOQ1oGNkxwv4AAgp7GnADRdewGkQSwCxIfVoPqrr
	8vYaIC9zYxDCWCyyJPQ1/QQfi0JPaXOhRXgqHJq00A0tw7cpu+5WvO4JeUF2KkNdxfHvvE/6kh0
	+A
X-Received: by 2002:a17:902:fd8b:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f1ba1a8805mr117674625ad.43.1796720213731;
        Tue, 08 Dec 2026 00:56:53 -0800 (PST)
X-Received: by 2002:a17:902:fd8b:b0:2f1:906c:23af with SMTP id d9443c01a7336-2f1ba1a8805mr117674435ad.43.1796720213276;
        Tue, 08 Dec 2026 00:56:53 -0800 (PST)
Received: from [10.218.7.34] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm64007695ad.34.2026.12.08.00.56.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:56:52 -0800 (PST)
Message-ID: <246415da-3c83-40c5-ab7d-90f74c1bb47c@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:26:48 +0530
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
Subject: Re: [PATCH v3 1/3] iio: adc: qcom-spmi-adc5-gen3: Free TM auxiliary
 device wrapper in release callback
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        David Lechner <dlechner@baylibre.com>,
        Jonathan Cameron <jic23@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-iio@vger.kernel.org
References: <cover.1796242847.git.lee@kernel.org>
 <f3d2f3071221d2f6f2c36019b8bf5a516af1b2a2.1796242847.git.lee@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <f3d2f3071221d2f6f2c36019b8bf5a516af1b2a2.1796242847.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8ou0MgoFYQsseZ9v8L6rI6TcTAgxbYGP
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c657 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=jDxGEC37IVxvce6SKtsA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwN98zN4iMO9h
 I/40qZHhJ0/+xgKc/C/ZOlM3oO2v/iEPVL4dmopxpvT5mM94Kr1KgeBJ/VVaO7kzWCJ/eYYUins
 ikGO2e/mHSDvieKf6XnqTe8kO4H9FXY=
X-Proofpoint-ORIG-GUID: 8ou0MgoFYQsseZ9v8L6rI6TcTAgxbYGP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX02sTL+/nwvQZ
 xex28oEJOAmAy2OSf5f2GfXZ+Aqy2AAg6o1YmdA/ZwVmq2DbMvnqaXka8K3nQzzz+VeRAjxUj6Y
 2luqSwfWVhnTM51C2s5llDO8cR6LPH7KDoxgxDZ4KTcnSScJzEq0I/RVhoKeRvWcCoD+nKBNQk+
 JIPuIlVWHqC9JIVMA38EwBx4T4IA7XIGIY46/CpGP7RrUE8HoFEKA1TehU+Mf5GB6xSfT5qn/ez
 azPYmqjTX2sS6VjvGwPVaodLxLGUJ/+vPBPB/9uzVgr3EOH9YSr4++YLN60c8Tvx0mhTDdxzuuJ
 sgcnISpFul9kmBEC6j52+xVXVm9qPC1mDHN2uf/Z8O8FKNTUyI3phx+vB6g7aZI0NVgjzB/XsN7
 WUI6ZTx6zXE7CwSvXR7zXuXgC+eLfFT/tUq5xfnLjbdXDeoEYzp+uQKg87+9gnmbaW/VtGRXZQu
 X0VDCoBX6YoL+ztLWvg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 12/3/2026 1:51 AM, Lee Jones wrote:
> struct tm5_aux_dev_wrapper embeds a reference-counted struct
> auxiliary_device, whose memory must be released from its dev.release
> callback once the final device reference is dropped.
> 
> Allocating the wrapper and its tm_props array with parent-managed
> devm_*() helpers and providing an empty adc5_gen3_aux_device_release()
> causes parent devres teardown to free both allocations immediately when
> the parent unbinds, even if external references to the embedded struct
> device are still held.  It also leaks the OF node reference taken by
> device_set_of_node_from_dev().
> 
> Allocate the wrapper and tm_props array without devm, release them
> together with the OF node reference in adc5_gen3_aux_device_release(),
> and register auxiliary_device_destroy() via devm_add_action_or_reset()
> once the auxiliary device has been added.
> 


Thanks, the change looks good to me.

Reviewed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

> Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
> Closes: https://sashiko.dev/#/bug/linux-b738d116-f32b-4edf-aa73-77827b79a407
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
> v2 => v3:
>  - Rebase onto fixes-togreg (resolving devm_kzalloc_obj() conversion)
> 
> v1 => v2:
>  - Include linux/container_of.h (Andy)
>  - Move auxiliary_device_init() earlier and drop devm_release_action()
>    unwinding in favour of a single auxiliary_device_destroy() devm
>    action (Jonathan, Andy)
>  - Move tm_props allocation out of devm and free it alongside the
