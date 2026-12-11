Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998658;
	b=veoyPo4Ekm5kuEebQAanJ2u3OqCiLAifCiVp1uq67jIscCGbnbo4jBdpGr6TkPc5gnha
	 3xqv+oJT815W8wS4eb+s/VGpsg398wG8BprVHR6a1QPmjRhzcpQibCRaqxboSAIHxnZVt
	 SN7sb1l6wxOJrirKKXo2GB92jKPyYdnGfN94M75oqJc4yiSaQRFlmjmzyt5A6XiJY3ENJ
	 aFAk8Q6YDGXMaT14Gf7B2FDnG2l35j1w4o7l7SP3H9vo1u6umY5SDBHpgoK4w8dm6N8Ja
	 XE+nN0cg9R+rK66HccXfSMQVcNPF5TZDu03/jfN5Nx4Amos0W5+/1kHSqNfh54JXOCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BZO57lfAst9+ErhGFnnwarSDduKOsNxnaPRpYCzi+uI=;
	b=DJ2X88voXkTvtFw5jvRSbr+r9KHowCtz+f4WRFKu3Ud/xf5XrcZMk72wCWcqFwoDOKHX
	 QhGFbVfeSS6QoXuY8Hr8Qjxdm103dNf6CPyraraelvqJ+XmwkVarTPHqaLGkOweNgn3zY
	 pMfqOHFyAjPS1Ceh7R0dWPxVvvFWHywuFhzzh9nfgmb+G0RFKWFVeFheLRe8rN8uXtErB
	 t6lcUwg9MvIGBEjlZ9n+Fx5sE2k2IL4rlQ8pwm+X8scAcNSvjCKEps1VPJyQBahvHm0n+
	 Ba8H6Rzx1g0rOWEBWT8oFMnT/mC3hfYtotIWymIRwFjyNaHSf6u3z685w5g1K78g/3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eohBDLkJ;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BDF606A31D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 14:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eohBDLkJ
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-563a0462094so449434b6e.1
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796998656; x=1797603456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BZO57lfAst9+ErhGFnnwarSDduKOsNxnaPRpYCzi+uI=;
        b=eohBDLkJ36oqfVFLzWq9uxTK8yqmgAvzMv5sO+5vSh4lx0YK3TUQwHGW1UAAVTwHSe
         mZ1OafP2R0RWqroM3DBxng5xrd4NxTapsn/wCUAfvDg0f1BmQhU+RfH1A4FC8GZZSGO0
         4okzLdvitfJYt3RRH33x+jvv+uaoE36VHKcj/EaeZD+1sHlGo0WBmjMDuA+wN7YT3IoX
         jEPg1CSIKQdxdDMIk7SxeLe7VKAVKPvvGZn4rt1cMOIf4yTFq3M4wyJNmoMFl5wDXa/R
         7D70+otCL/7JZWQhbAQXb9n1d30PZsXbRXN8ZenbDwfPAblN3kS3/KNSz+HElp+gGD2b
         znWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998656; x=1797603456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZO57lfAst9+ErhGFnnwarSDduKOsNxnaPRpYCzi+uI=;
        b=PaG+PGQ+b0anyDRn6gKK/7uHCfojExkU4mwcWizkHgP4Kg96EibxhAb+uAFLbKQ0Kn
         80O5Rkfr93Y1SgBkoqkhxZjHgaIUK+Pp8WQmKMUwnTaiLLHjigE/9BKQDIQCyfWsaGX0
         Cpp3hzcrNDkYien2z3gdUN0WxdFXDaMexc2ClXKG0twODDd9mnvYM9yCzpywPV1dag9b
         mQT+r73FQqAFMoR3iinVQNpYqL0T6p7F/ViXwTNDWIOIP1Ja2oLMynnkOH8SfRe6nUes
         1oo1IwYi5EpwLzMBOMKzX5Cm8HeoQYScXGimEYaSbu6MM5WsLzsTUx8r6WbRMmufuo+O
         ms8A==
X-Gm-Message-State: APuU4Z/sC/TQxMZvqSdzpKzH9wht4dtVXjR/Q9w7EABgFL3dEBUlaNny
	RnVkACJARU+7l/JjE9xcm8/txDol/8SsJjJLUq/evdVcZt9nLjdQmoiJ86USd5p/QZs=
X-Gm-Gg: AZFdTZc2VuHtvYO8Dc47GnoNYCdP7DF7D05BLFFGPhEnPj3hKK/7thCjUWXsgatA44A
	Dp7Hb6MD1zjt4GRrbUYofkE9Zpg6UfpiI5TiPm9dZuNc9rHA3XiLNUsuzxnMVJSh0o4/kOObphF
	bOHiHO1UsLf4R0Mkr0IIH6L5zPk0fjcTgs7y576v7dqAHkf+x0EZONK8a0U7WZDgT53K0rG5b6g
	Wk2cL+b1JEHRPizF8G+7gOHEkpQ1vFZRZKbqiZzPVWBOPqWloP9h84uZktUSkHwhNtCqEvtZqva
	uhmgG6u00qpgN1JYkWSWUopTXUKKmh/6NF2FBuvTqulj43qlN4dQ8YcWnTidCtqSl/JpEFVOJgf
	/gaJcGYrH621ysx9GWD6prUu+ydM2qzE0d0WUl8AJUozhb8sUToqG/DdWo3BrpFRo2xFHpADtAX
	fnsuZp3vRKb1N5p75t2g8qcsoDXsLZFrs9pvNtHE6sfLbwEEGk/qa8NNjWdlNVQ9zUyN2bW6nA1
	3S6tSU5Zw6rTjXzVdevUGAiSs1OQburTN8Q5+swXUcpRit5usgB2sDNuKPnCE3EEUR4d/4jkhcb
	fNHoi1d3WzyV66E3k1dR/N2ODHzvK8R4xUaW0pp+pdexccC03clwdHI/tBJrSZRnQX6bJcs0frd
	QPr083f6V7x5EVlEx7tIsVlLt
X-Received: by 2002:a05:6808:2f18:b0:53b:87e5:8c9b with SMTP id 5614622812f47-57fc6318fd4mr2923625b6e.61.1796998656627;
        Fri, 11 Dec 2026 06:17:36 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:508b:5afc:8cc2:e618? ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce08d321sm992857b6e.3.2026.12.11.06.17.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:17:35 -0800 (PST)
Message-ID: <694c31c1-acae-4651-bd80-989503e51c8c@baylibre.com>
Date: Fri, 11 Dec 2026 08:17:33 -0600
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
Subject: Re: [PATCH] iio: adc: ti-ads1018: enable vdd supply
To: Joshua Crofts <crofts@kernel.org>, Kurt Borja <kuurtb@gmail.com>,
 Jonathan Cameron <jic23@kernel.org>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>,
 Patrick Edwards <pedwards@ti.com>
References: <20261210-ti-ads1018-vdd-supply-v1-1-6c982ca730c6@baylibre.com>
 <dd284474-5239-458c-a2bc-e7e3ec81beb4@kernel.org>
 <69f2518e-a436-4040-a3f9-70c3c5e69f4b@kernel.org>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <69f2518e-a436-4040-a3f9-70c3c5e69f4b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 3:37 AM, Joshua Crofts wrote:
> On 11-Dec-26 10:33, Joshua Crofts wrote:
>> On 10-Dec-26 23:50, David Lechner (TI) wrote:
>>> Get and enable the vdd supply in probe, and wait for the power-up reset.
>>>
>>> The devicetree binding requires vdd-supply, but the driver never enabled
>>> it, so the chip only worked if the regulator happened to be on already.
>>> The datasheet says to wait about 50 us after VDD is stable before
>>> communicating with the chip.
>>>
>>> Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
>>> ---
>>>  drivers/iio/adc/ti-ads1018.c | 9 +++++++++
>>>  1 file changed, 9 insertions(+)
>>>
>>> diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
>>> index 8f2d03eee77b6..14fb8f35d9445 100644
>>> --- a/drivers/iio/adc/ti-ads1018.c
>>> +++ b/drivers/iio/adc/ti-ads1018.c
>>> @@ -8,11 +8,13 @@
>>>  #include <linux/array_size.h>
>>>  #include <linux/bitfield.h>
>>>  #include <linux/bitmap.h>
>>> +#include <linux/delay.h>
>>>  #include <linux/dev_printk.h>
>>>  #include <linux/gpio/consumer.h>
>>>  #include <linux/interrupt.h>
>>>  #include <linux/math.h>
>>>  #include <linux/module.h>
>>> +#include <linux/regulator/consumer.h>
>>>  #include <linux/spi/spi.h>
>>>  #include <linux/types.h>
>>>  #include <linux/units.h>
>>> @@ -634,6 +636,13 @@ static int ads1018_spi_probe(struct spi_device *spi)
>>>  	if (!info)
>>>  		return -ENODATA;
>>>  
>>> +	ret = devm_regulator_get_enable(dev, "vdd");
>>> +	if (ret)
>>> +		return dev_err_probe(dev, ret, "Failed to enable vdd regulator\n");
>>> +
>>> +	/* Power-up reset time */
>>
>> Small nit, but you could add 10.1 to the comment to reference where this is written
>> in the datasheet.
> 
> Also forgot to say that this probably needs a fixes tag.
> 

I left off the Fixes tag since for now it is only a problem for theoretical
boards. I could go either way on this though.

