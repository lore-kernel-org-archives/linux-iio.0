Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293499;
	b=NnHwKVjNW3bJvagAYcS6/l9R4cm/7+4/Bujr4WVxW/lmu4NkHAAFOIZyh0cBxqzcTjP/
	 o7KH7QyPuhzSqdjMrVrdptBIGH4FAWSQ9kcVwQf6JKLs+9hMN00CvY1kkZJ2cKU7iZmQU
	 /ORNn7CwcO7NQWYr+fTSkZKpskxjAJTbTcyt9QpZ5RA8ITu7Zk8SUa2nozzPUBANAdtOz
	 BNo9Dfbgq6hZD6LS2ZCV9phz+4fQpRrI9jIKTFwtjmrHD99Z9Hg0rrNIbkm357JPnl3gG
	 /M9RhmyWzjyWBXtOpgJ71P+jAUcptXY2FZrcbDXdpBsj9fIjc82VIMbQiji/yAZT7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
	b=NSSwhTkio0Qpvf1p3NKfZ69owD9wbWCrOWRMCLSsx9Q2N6SEiy+JRqYIJF87OH5Rr39+
	 mYJmXYbOshdY4pnUk3LLS9fot5/QfehtRqjFBq9FSprAW4m31GA17JSjCR9/pcOftteMz
	 xfesm3xAwuJvweCOSdA/ba9+RsHivLPPLhBwHNlCV5rD2V8a5dz/iD+snXAlyUEexhhbL
	 r72Iinar+hRSkaVkH3+lo/+kv/OzHm8I1bwF7nthxiNU9dpsBlkgFyAbthkRkgnvdzROL
	 NKP+jra1bjosdd1M4rfAN/YLoPYy4qhntxULJmUyFMI1zPvVEJ64cxHoyGBqQ5gNtpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G/RaqUyH";
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEF8606A31F
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 00:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEF8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G/RaqUyH
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-923e8a3a857so872286d6.3
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797293497; x=1797898297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
        b=G/RaqUyHecQVp26QPOFRQOrOmflSzC6hx2qYnzyMAF+m3I32dDOuo4I1t18rccCD4A
         KGL4a3GwYGZ264sfc/2Z/DWobiz43VPmTpM/k0lXF4P8T0NkcAgWkua3N99GKnE732B8
         fZ1yJesp68hV2OEWd7VJ+ojv8bT5HG3nbPIKdob3u9jrAsrJKS9qOSyjSWWxPNnaZWDD
         RAlvwIXYbpKVKKaLXYQ23rd02tnhUTKtBvZVXJW0Ipp7qaQyYGvrzvxgX+QyBZ1EIEe6
         D8PXYWXU3MyIUmA7v2z3GikzzhZzI8TFkk9bgaH6rRb5viB74UOvEzluIwCRPCfA3rEm
         ruYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797293497; x=1797898297;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/GEzdiPIBTQ2ak6IjFzy2dVNzF49QK8jviha39y4vI=;
        b=vy5Irr77Nbkr7SbvM8uVZTbxYA4Au0XC8SuDo5NTVWvFFYbsQN2AxnsDtfUvUwVEyt
         DaoI+tHGdpTPcp9yvpSj/8OH98tt5vTnIz3SRXwBXcR2gHTqw6ZTnJYhfe1W0/c2Q5kF
         ITWboSen+UySIUyozz/qZs3zs56x2qcJYXlGDwyPNbdrzT1j4+AOrcnU6ghGQe7c1mla
         B7Cc3MOhb8YJwIxq3WZUd1BFF18FgnWIimZ1pAKtX3wqu6kHbjQLhEcd2ki5XyNx+3Ob
         LsEaEsfh/ht6nMHb09he63H8CTH4R4xI+cLEvPnyXvJEExLF2GKAgHkMEIOD3VIA4HOk
         Ng2g==
X-Forwarded-Encrypted: i=1; AL+hErGTYdrBOvjji9/0E0YeMgXx6a7iNTK6/wFOAJFtD48rkEunQasfmm7T82b0vs1dNQUt+dUoxcpPImA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDhdfj8I4/KX8kTQK1AQLDVMtf4K4/A50A47Bc6dvslh1yZJOV
	qzUp8cjqfANzBpklnrtgkKsbf17rr9D0t8mZJifGrlQWt19V8HwZRMU4
X-Gm-Gg: AZFdTZcuTSHmhfsxTrRhiz3DbwpuiFwhlsTMftiScwSbEdvUWVxDQCRzBU85QC0ymOo
	U8bLHVgOvXnVFw7XpvIb2HqUb52M9HZFWiGr+TAaDJgEfciigvgr72fV9+NEb2fxmfwwnyj4Rub
	5gI0fYSxqsIVc35tEdHaYXG6E5Fr5x5GUtDEvs3t/V6BjoHS7/+5G1LQMEvPjFWSWs+iykAFsHb
	SCVOCi07P6mcPCnP54qNpa6Jo8Cs9Xs53vKcXr5D2VGuSIXVgFfPyCtwo/eTbhiE8Idun7s2swP
	WwUBvOPVWAk6CDjspx8GmwlrUXp/jbfhrCOIkIPyx3W9TSIBJX4NRkcqynnPWVtJ3sKUcVtsK5/
	1/oGwYXlTfZyY+VwvkRMp40SjtmBN5NLNB4ru944X7GroKQCqlxTSHVE0KLssDsJujYnfDdAFdE
	hFiRC/NG0owkxgHyvNeQdj2ck7we9IsY826x22WxKstvGGafe3sbSV+EmVJQbEBws/n/+A525qZ
	XU91n+rvACav7Chude9GFAXIjMbdq2hDIlyu3GADuw4mEhub4NmO1ToBc6kWFe9jbdgR1T4qjsH
	7J/94+PQcp8cPmPGadvnc5y9EYnJpDnr8karQkyx8mR4W4LvLgz8PPw2buTe5V/raL7S7l2tSHE
	meBarhkW89M6M2izz+KSBbN1xOC7wh9i+EOsLMfNrzZHSQ6i8wzKqvNEf+pj7IhIZF5SGPdxGtV
	5a4x+DxdxznuXDTJ9QRDM=
X-Received: by 2002:a05:6214:5981:b0:921:2ac0:980f with SMTP id 6a1803df08f44-923fc1ab1bdmr153967316d6.55.1797293497245;
        Mon, 14 Dec 2026 16:11:37 -0800 (PST)
Received: from [10.110.1.132] (pool-108-26-173-186.bstnma.fios.verizon.net. [108.26.173.186])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235fbfd9sm3928086d6.27.2026.12.14.16.11.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:11:36 -0800 (PST)
Message-ID: <f3924779-0693-4396-bed4-af6a0f85a2aa@gmail.com>
Date: Mon, 14 Dec 2026 19:11:35 -0500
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
Subject: Re: [PATCH 2/2] iio: accel: add a driver for the Bosch BMA530 and
 BMA580
To: Siratul Islam <siratul.islam@linux.dev>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner
 <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213-b4-bma530-v1-0-4fc743693cef@gmail.com>
 <20261213-b4-bma530-v1-2-4fc743693cef@gmail.com>
 <179723614277.1816.13837966147431726003.b4-review@b4>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <179723614277.1816.13837966147431726003.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Sirat,

Thank you for your detailed review comments. I will prepare a v2
addressing your comments.

On 12/14/26 3:15 AM, Siratul Islam wrote:
[...]
> Add datahseet links here preferably with "Datasheet: " tag.

Thanks, here and throughout I will add Datasheet:
and annotate the magic sleep numbers as necessary. I took a look at
recent drivers and was not sure of the rules of how much to annotate
the sources of the numbers or behaviors. Happy to address any feedback
in v2.

[...]
>> +static const struct regmap_config bma530_regmap_config = {
>> +	.reg_bits = 8,
>> +	.val_bits = 8,
>> +	.max_register = BMA530_REG_CMD,
> No caching?

The driver is direct-read right now so it would save a few config
reads but not the sampling I/O. For this reason I did not implement
caching in v2 for simplicity, but happy to add.

[...]
>> +	case BMA530_CHIP_ID_XT2575:
>> +	case BMA530_CHIP_ID:
>> +		indio_dev->name = "bma530";
>> +		break;
>> +	case BMA580_CHIP_ID:
>> +		indio_dev->name = "bma580";
>> +		break;
>> +	default:
>> +		return dev_err_probe(dev, -ENODEV,
>> +				     "unexpected chip ID 0x%02x\n", val);
> Don't fail here. Since the register mapping is the same, we don't need
> to confirm which one it is. Just continue with a dev_info().
> Or you cant just use client->name.

Thank you, now using client->name, and changed to dev_info().
This allows for the XT2575 specific 0xc0 to be removed from the
driver as well since it is tolerated. I don't know why that tablet
has 0xc0 for the sensor. Elaborated on why it's a BMA530 in the 
cover letter.

[...]

Best,
Haipeng
