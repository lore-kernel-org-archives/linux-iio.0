Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058284;
	b=AoyIXFfhCmfOrEWBYnYebLAKJ92XJpbtClOEWKQjY+YFdbJ9VmRzFeGDoKLmsHuo3tpK
	 eFLjMIIj4sKo1MLFJgJfWdGouxgl/8cMbOBni56hbFdbUm3g6fsb5n4PPtXCsJofBFEQ+
	 zZUo2KAwR06Wuu0sVEN9yOof3cCrKh0O66a4TImsKWgyEjzwyMaRQpVWAHyw+V1lvG2Kk
	 RTMhXZPyjkg36NHDXCeFS69ABlAHMEuU3XrRbS0ET3c46H57n6TZpVQBbSGYI/YCcn1sW
	 cZPKfIUZonxM69HfSGbSPIxhlGUTkZRH4bUVxycqqFCr4CrCxnWPZPWqPqZUWOuaH5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I8rUrF9gEwP6gmxpTjJFTxsTZcZ6uE+aXe52kra5xNs=;
	b=MKsHtRCVfhuiKUiliskEvK8GH8Z0DCqTCIjZOz2jpbiynWMWfJnLP61dcmWAVBN2XS2q
	 ZEdeQZXerwZqW5/DChwWnFoafDDsT/MNrPFJC1uqNiBzf/iuLP2hQxVaNWfoZwCcF1WZf
	 f/PqMPMbXUxNxiPyuYCfsizFhXJVvqgEebqlTZdrJIUMcyLaIxD5Tk/VOZQvsnjSsWnqX
	 9hsboMqXW5zReWdPQnlMbVYFM3B0v0Dt4DcoriYIiebAc2xygaqguSgbuYZIbpCI6sdt1
	 ccd2wJu5A8hRflG0EhR/IDeiuLZm1VKN4Z7OK/DtsvjWt5E3ANwaNH3fhFQrm1mjCvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Icbuq2Si;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FA2606A327
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 17:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FA2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Icbuq2Si
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3237410c88.1
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 09:04:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058283; x=1796663083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=I8rUrF9gEwP6gmxpTjJFTxsTZcZ6uE+aXe52kra5xNs=;
        b=Icbuq2Si07kORSZfVXY3sjXWijQhNWC476IgNC97CayAOz6WVoB5CXfEhnylnXvfs1
         /YKneJWfqQNu1pOPjkaUjDzwnuVbS5VO3uicYtFv7wnkVITLMUUK58yqqk2Qm1B3AW4H
         0AS0WeU/Knpa4JaWQXViACpxl0mr/KVJk9pVcl9n12U1npnZcKZEkhAZI3QY9YSdrbCh
         shioBVJILlKnM3w1rEr9vF9/j7t9NWnUlZgL1Pxxo5/QDMOwvwkq99/Uw8irTHQrFoS3
         5+h2yIoJkXiKDzda88qjRFn7P0FcTAZNnRRVr0J4iKvYHZgI7TbhfNxAoiKCli+7LQBI
         eAMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058283; x=1796663083;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I8rUrF9gEwP6gmxpTjJFTxsTZcZ6uE+aXe52kra5xNs=;
        b=Bl2zIGnwq+0EL7f65Dr67q144sbLFTitfwmfJ6VDAInYClzmo/CcHLj8WKGa0N6rgJ
         ybd6ooj6JjFgMncCsrv/3rTyiZ50aP9+bH/24OCJbt1pFY7M1ZriGlDLCiYodWF7hw5u
         pPWF12Cd2m8LvFSHQxSw+x+JMJmQeIFR1NGQUve9+f+lMDD+DkJlcD7qNm2IcnCcysvl
         3UTGZE6iMqTlcz0Mx0p+RFJS2URJdZuxQsyyeImDE2rFeo7BDMJ9IZt/vPCjlw7cwgXX
         s9KB7O5WVK+53WBxbqgaV2MINyuSiELemZZHw6iAk4MytTeSXsjfUI8oYKM8RJaY8NiW
         y6/g==
X-Forwarded-Encrypted: i=1; AL+hErFEdagyX/kCAGm1QxWT6rWBK+gGR7ZQESysXCjMz6P8Q0ZbRtiRpP4ICJcWt21EzzWyIgnztCskM2s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8p81s6lA//GltgDyPPTFu/JxUvTaIfF05gJjPI4wXYxr9sU86j
	8Xwmx7OMVklOFm9tdeVQXpE7LiSTHJ6sDppVzeHUD/5lD8hzhT0Zcw4w
X-Gm-Gg: AZFdTZcHhVlomTv11PDJfPb3ZWFaqJDsXuhxf6IqJHv89W/TKbHHpbVeu5sdO1O3YEf
	IoBuCx6gUBFHQb9LcGaJiuNOKawK7h4thREBkRmanI86VN3modBWWpRRLc2uGp63Avrqjpj//cH
	q8tcU6tICZO9vuWEfokhrfnOyxigzA/JszArNvwdLYxZr12TM/kmAIduv13aLOQa/ZUeATqFTAi
	YN8wjNaYNMbQ7m0l8OOdLAKBMbloVUhlT4u1N0KnYA3yAA4RtpRhkGAEZkW1X5l4Nbp/jQG6x2e
	70IOssJA5gw6rOZIFKT6fsmmFQV7UKaMSqRVgB3VwsPJIBpD32ksR/HtoLR3jx+hUvkrKVo/HWz
	sFVm+ghYzWnslgYTaQ/l+4c4S8gcIv6sRpYhC0NelwbiXRIODZWhGrcNlb7R0RGi4ht0HKRAZR0
	b97Vn8gELvAGKG97uYClxeAkcJUAs54z+gf5UMbVZhlt75YmJraguVYarQNPtmKCuXU1qkA2HWi
	o3NhdVrh2eTa9n+L/9ShA4yURU5i0hWdWUodYJ/uyrHPEtuQwQMWeIRKsBkP1JyPr1YOMJqzhQT
	iHvg6KWV9N8VQ7pjQIKzl6wYQCgXotCmlCyAJrlDynULPz7A3LY=
X-Received: by 2002:a05:701a:c96a:b0:14a:8cff:fbb8 with SMTP id a92af1059eb24-1b5568c8dffmr27309608c88.28.1796058282989;
        Mon, 30 Nov 2026 09:04:42 -0800 (PST)
Received: from ehlo.thunderbird.net ([2401:4900:8fc5:92f8:cc3:d33e:6853:a9a7])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm76601490c88.3.2026.11.30.09.04.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:04:42 -0800 (PST)
Date: Mon, 30 Nov 2026 22:34:24 +0530
From: Sanjay Chitroda <sanjayembeddedse@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
CC: Jiri Kosina <jikos@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 David Lechner <dlechner@baylibre.com>,
 =?ISO-8859-1?Q?Nuno_S=E1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-input@vger.kernel.org,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_v2_3/7=5D_iio=3A_magnetometer=3A_hid-sens?=
 =?US-ASCII?Q?or-magn-3d=3A_drop_redundant_probe_error_messages?=
User-Agent: Thunderbird for Android
In-Reply-To: <awlkzVRCTNaA4-gJ@ashevche-desk.local>
References: <20261127-19-oct-hid-iio-unified-print-framework-v2-0-3f476fe1a940@gmail.com> <20261127-19-oct-hid-iio-unified-print-framework-v2-3-3f476fe1a940@gmail.com> <awlkzVRCTNaA4-gJ@ashevche-desk.local>
Message-ID: <6D3C4DCD-559F-4552-ABAB-C37BCB84F6AD@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On 27 November 2026 4:39:01=E2=80=AFpm IST, Andy Shevchenko <andriy=2Eshev=
chenko@intel=2Ecom> wrote:
>On Fri, Nov 27, 2026 at 04:03:58PM +0530, Sanjay Chitroda via B4 Relay wr=
ote:
>>=20
>> The probe path emits error messages for conditions where the failure is
>> either already conveyed by the returned error code or can be identified
>> from the existing debug messages in the magn_3d_parse_report()=2E
>>=20
>> Remove the redundant error messages to reduce log noise and simplify th=
e
>> error handling code=2E
>
>=2E=2E=2E
>
>> -	if (attr_count <=3D 0) {
>> -		dev_err(&pdev->dev,
>> -			"failed to find any supported usage attributes in report\n");
>> +	if (attr_count <=3D 0)
>>  		return  -EINVAL;
>> -	}
>
>What is the meaning of attr_count < 0 value? Does it hold the error code =
already?
>

attr_count is not the error code=2E it's incremented for each supported ma=
gnetic channel usage found in the HID report=2E

>=2E=2E=2E
>
>> static int magn_3d_parse_report(struct platform_device *pdev,
>
>> -	if (*chan_count <=3D 0) {
>> -		dev_err(&pdev->dev,
>> -			"failed to find any magnetic channels setup\n");
>> +	if (*chan_count <=3D 0)
>>  		return -EINVAL;
>> -	}
>
>Same question here=2E

*chan_count is the number of IIO channels successfully configured from the=
 discovered HID attributes=2E

>
