Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265804;
	b=cUfwgJ2eQz/fcXSiotQB6WfasNF+XyNObHJhFLJWNem2HRn/BSp2i94sVH3cWGYOC/oe
	 01Cz0rh1g9V9tOS5fPeiSqzIVI4r2Ulb+HusPsmPgqQiMr67sch6iY8TyiKy3iPG3Yc1c
	 pBRRYUBHqzM8t3YOgk1zloCQti+DCkkCrNRwI5KbbVRQ+PHbmBliHfYPj1ZLN5dqTDfTY
	 mP5GXUeWpbZntvB+3RidurO40O/guUwWpDgH1Mnj1dOUSSAwe/83AaHvwZUm9hczrhbT9
	 So4U2VQ9s2dNp0o2uv5KcWAHyL2diaYNgiSidUllm2y8b6O7FNvBmcRhUqYwyWymdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IQz6Eyho0ZYcmtJjrNsVlCh42lrosu6r1DRocS4PvYE=;
	b=FDkvebkKVssT7SBtumai7x9w7fp/tKX046O6YEcbMtQg3J+MimTIL0KJUyKCDKN2bpfW
	 06O6TIiS1bqcps80jsC4vQWVkOhkcujF2aFQNWnvrMXu+9MsEo1HWBVY3djOoqLOoUHYh
	 K3eq+7O11WAcnrilmvnSVgxA/Rf4WNUPGp44rsJlaaS7vesVDnS/zLwxhSI+FyVITLvFw
	 mfcg2Dlm3q5eOQvu4steyBMLd+GxwgIm9sFUd6QhEXnf+XVXZW46E9BRTdnnIhTkVcuLT
	 ZrQLMIV6EVfD8kbBX8pyOlPATFVn9Ntzxtt7DW80FEg0BT/awce3c3EfD2F5cUMcOCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWn+ozjb;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85272606A688
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85272606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FWn+ozjb
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4d198f1a591so4168667b6e.2
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:30:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797265802; x=1797870602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IQz6Eyho0ZYcmtJjrNsVlCh42lrosu6r1DRocS4PvYE=;
        b=FWn+ozjbnYnnezXJT3RGPl4dqbu4EiuE1uxUuKA8iMocLEe/QEibdc5Y8ezjtwFp5h
         PN2Gv3sZO+9XNfMfSsDHZiNenAfbC5Knde19cLFInJ/EUD61KmQ+W+M1snTwCy7by/oq
         NNh8vKiySCThKFPtJlPeu9QSUKnOMGcEv1p8bs3lQWL0dVMRDByeZHmtz19ySQMDch9H
         XjzDtgdsWZsxVs4cfPW162jvJoo7B17RTN4ikXHkVZ0bteZ6c25DEczsGV/HJRpIVWmY
         +bz81sJ9Hz7PD7i5S+NGMuw/Y2Z5W/qumKBptzalSwGXoFR2CD6GHavBivjpfTERsfSA
         QQfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265802; x=1797870602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IQz6Eyho0ZYcmtJjrNsVlCh42lrosu6r1DRocS4PvYE=;
        b=NFKi89XwX+60yHn/8Slr9rJj4DJY3EjgJkX9tWAo4+wqpJa+I1KcLnrwigXLFkiPAR
         PacN/xjujA5Kk74UPmlvrqVHGzdv8l/JfeKApumaB8y8jDRqvj0tShhq9YPGEkwT7416
         e0gqbwWZn6pC7mytwZBGkrN99tI7Qq/zyevVh62p6SSxE5wyVb75N7l34+IFgjIPH6nL
         3CJ9zhuxAtmQlMOQ0SWypMDharjJz47nY4XgCxloBj/fmb5aCgRnao0AxcPfB3/WkMOW
         f/WTbVx1mTpKklY7o9PPW0GGT7Oau2YEVeO5D5CXok1pvGBNhNAiK0eBQRromievcJeN
         ccfQ==
X-Forwarded-Encrypted: i=1; AL+hErEKJOl6clFkPZF2hu5xkH2FxUXtsqSPCem3Ujjn4Sm4d9hI8jEmbBoeIPgKTmKBLpw0/2QyuudxuKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AtGj7H7jtgEqtxLCZerYilCXhe4jJ6t5tXAT9sipBZRLi7HeX
	XBoTXL6WncxnXUm8KRH2JAlNlUeLo3adymFXDqZBtyRKpeOSIcxvLsZcZKhG9NaqIUY=
X-Gm-Gg: AZFdTZfqB2pz4d7/UB53fjqtIcB6ZbMjoMB7LHOT9ugAUHl02U26IBAOGkQBYffi99r
	xXij+BcHCd6v3IhEAvosckxpfj9lhh1PfNrOJcJWpMMdIiqKVDD5U6AqftA3iTsLCFmFaFYAQVV
	mdgKI++r0zJanyZbeSBtuc/LqZ887x47WhpLisSTbmEL17ADT8wkrN2Y8OmSiufVyePKENNTNqT
	FO9LKW+Tp6Z2Na2+JhuKR2HR3NacfePSls2kG1cIQx4rA86DW5Dv33Jx2NTXBiqG1uWPesnlBIg
	XVtWCf+TfsWfIlaUiwBCHrdTjKC4sCdc14TAvJIT6X9/c1t17eMO1wrJL5s+vWUCat8lRgjEJO9
	RyWfUEiJeXd6cuHAphZI2/YrtsVpaG4adYrXNeV6ULd8zFjOL3neaPlRYNChSCLQ+r/LSrZ/wSH
	h+Vvqrq4XQ/eaW6Q2O0ExOH7N4Clw8JMWstpVUmiyMlFfJEjESxEgYuYyR+nq0WanAI3SJ1Qtj8
	Fhtok7K64BQHlPQevHGf67E4vx8JwH/DmGLmFsZ0JMLzh0kw1QppfUvCgGCZD75L/4Ktp/WC08n
	27w5ugZpwRCb+HxYa0dAj+IylRQs4hI1Y/Pjb7Vph8U3kqZlBB+PYn1LcY02akT5Z/R2ZQ2/sqz
	9tYhIBBdX8Z7ocM8NCJR2XwtM
X-Received: by 2002:a05:6808:c16a:b0:4d6:92b3:c1b7 with SMTP id 5614622812f47-57fe9b818b5mr8737837b6e.58.1797265802362;
        Mon, 14 Dec 2026 08:30:02 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9? ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff50423ce4sm5502529fac.0.2026.12.14.08.30.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:30:01 -0800 (PST)
Message-ID: <edc8f4f4-84f0-470c-8b7b-25657abd599a@baylibre.com>
Date: Mon, 14 Dec 2026 10:30:00 -0600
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
Subject: Re: [PATCH 1/2] dt-bindings: iio: adc: ti,ads1018: add
 ti,dout-pull-up-disable
To: Jonathan Cameron <jic23@kernel.org>
Cc: Kurt Borja <kuurtb@gmail.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, Chris Hall <c-hall@ti.com>,
 Patrick Edwards <pedwards@ti.com>
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
 <20261210-ti-ads1018-dout-pull-up-v1-1-a9857d195917@baylibre.com>
 <20261213041550.29a8c38a@jic23-hlaptop>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261213041550.29a8c38a@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 10:15 PM, Jonathan Cameron wrote:
> On Thu, 10 Dec 2026 17:12:33 -0600
> "David Lechner (TI)" <dlechner@baylibre.com> wrote:
> 
>> Add a property to disable the internal pull-up resistor on DOUT/DRDY.
>>
>> The chip has a weak (400 kOhm) pull-up on DOUT/DRDY that is enabled by
>> default and only active while CS is high. Some boards may need the pin
>> to be high-impedance instead. For example, when another device on the
>> shared MISO line drives it low, current flows through the pull-up. Or
>> the board may already have its own pull resistor or bus hold on MISO.
>>
>> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
> Can we use any of the pinctl standard properties for this?
> 
> bias-high-impedance seems to exist for instance.

Since I wasn't implementing a pin controller, I discounted this idea. But it
does look like we do that quite a bit already. I would use bias-disable in
this case.

> 
>> ---
>>  Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
>> index 81ee024be2e3f..4c86b5560a4c0 100644
>> --- a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
>> +++ b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
>> @@ -45,6 +45,12 @@ properties:
>>        interrupts triggered by an SPI transfer.
>>      maxItems: 1
>>  
>> +  ti,dout-pull-up-disable:
>> +    type: boolean
>> +    description:
>> +      Disable the weak internal pull-up resistor on DOUT/DRDY, so that the pin
>> +      is high-impedance while CS is high. By default, the pull-up is enabled.
>> +
>>    '#io-channel-cells':
>>      const: 1
>>  
>>
> 

