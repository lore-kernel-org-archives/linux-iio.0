Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267089;
	b=LgzUwcmV1ky5t4ss7NoGmX1SYQsV7gD2TWSuWGjb6gtVaR+gmL/4HvNft5JzJdXrjdBF
	 8Pml09sRDEJWyuNEjXQVBI76sk9RH5x4iew5EuHZyh15f2kztf6/OG0AoXdJPtY/d4Ee5
	 dw6gxEaZ2AILks7FcKmuUsOpZ+tO1J+atvik35Ibfah2Hl5SdLa9k6r9l9ZoP985IwyGp
	 wX+XzfutUgR78s2s8joMQ+2eX6+y+0swCIR5A5Yl8+UxxxEAs8BKrFlPmDFAeW0LQF/uL
	 LqRJYjxyVpCTfvFhCq4FrGvotDk+JvWgDEnPxXZz+A0O7anfKiOpGUVNwStImwzNegg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=t4WWXs9X6+lm0n2m+3QJ1iWpgWpoUKlU/rzWwbTKAf4=;
	b=t/RsQWDv8CfVkJR8g+qlTfLJ+EdPwba9c/LHm2RI1E+H0BMhRqBzWRQM/sXyNj//uwFH
	 K+IxoQ0xmjmMLMTAY9NKV8QOQuBHlThQfuj+lPpV4QiDkN+HOFBhFQwWbGzRtZhnlIPQM
	 xuPzBeGbxVES7Gicp7gsavnOwZQGNC7PYKBK5mzKYM3//8nSd/bB3JHAKBCaKtJNpDcm/
	 fYiP2F/VCElN8lGLS181e0t0E/qekSj3vDfW9W1uA3yJy/72hZdLN8wbl/cLa7AcaW67K
	 JBiBqXltSvqJQV6xPEq71YC0pUXtLHXQeaqSIjTOA/7xIQKoAMlA6q3RhPsLlse7lUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z3yngZuU;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E298606A33A
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 16:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E298606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Z3yngZuU
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-4d7034a99a9so2133581b6e.3
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 08:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797267087; x=1797871887; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4WWXs9X6+lm0n2m+3QJ1iWpgWpoUKlU/rzWwbTKAf4=;
        b=Z3yngZuUJyLDqqHYp7JgtDfwuo5A65jZW2lemyT+d9TjcEOZylvMNSrioaevFOCj4l
         /MBDNXdTfm03tW1SYa1AfJqGn+fB/lAwvewprFU2HSyS2u8MVPuIhmfpk5uO5dNuF25I
         p5+G4bA4yt6zhC9epMzeCIgm+nfnGGdqOemxqWlhlU5n3Du1wHcg3mSMDN+uef5qCdZz
         or7RBLo0yM2YGEI/sMOOgUYNqj6ysmmhKOg2ee4SCp4vLc2UK+Y/jFoCE23LUz2M768L
         iew2j/FPpkrW3mbqBxVCUMcoFqFrnizQ/z4wXT/zR2XavhyhDYBshOaJ/yQEsuigDL+W
         Dozg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267087; x=1797871887;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4WWXs9X6+lm0n2m+3QJ1iWpgWpoUKlU/rzWwbTKAf4=;
        b=yRF1ufpta3p1qWppQVqU7/D49B0tlaxZGsOKCp6wBmnKBc49/cDyPEc2jnGqqcCuy8
         Ftb0XCZZRulH/2LIccJ9P3fRdNbP79079Qj83T//SHOUcVquG7MPNwBwk2RgNIL6qYGS
         ZwDUPJqQ9k4krx+Jp5Wo6cdEnWLO3+Vh/7y1hfKh1Y3BT5zV3FvpYNnd7WPz9lKPP3ap
         rZGLwn66aUU/qBnqMOAxJocCdVzF2ZsPo5dyfq0I362O6qGu/QS/GK32KsscAKjUeeZC
         IA38qQi1VWODVvX31JBdEZny2KQp2BzlvrebtgGCAG27ztc+LVPi9z8Y19Y76zrC/0EG
         YB/A==
X-Forwarded-Encrypted: i=1; AL+hErF1+7Bcb5qGoEk2xqXPvP0ljnyKxJdZk+sxxl5cgILNRwe8HCCTvRpANqATE7CS3dwGxHb9AQf/yb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z91AFm9U6435oM4RZk+x/DbqfKE+8+v4O2oWAZCSNN0XuBwVamh
	40De3kvWolUcpjW5B6dh16kY8okSPMlbiFec0u5oCCEqeXjTMMVJ9AnEA3nHtDf3K08hk/7xDty
	CZRBC
X-Gm-Gg: AZFdTZe1zWtCC/hEdZhhP4MMcZokoCf4vcx/oIjPY+tAEjhwTC8pbM9M2uhUsnQ49DN
	9rn8y6DPsEEs72YI1FJ4UadmGgZz0DuZKJYE+Ak2LKQCBtz7C04t5jv4lBOWQ+e2IAeFC/SuUYa
	uXSwMmpMooYQdVlNmjev+qN5qrXUibGngTW6mEgxEM0xm/v4hcT2Jk/M55iQWtxTdJagcBpMyGH
	IZCFQoZEpTCWcMLx2jx41YN9oRR/unL3X8jRnFMyrLr48/ZzLqDXb8qCfBK+vDcGdHvZ3HBGoI1
	zKvNQoTVNmsJ3Utrpfstr7YkvZmRq6JCc2A2/RblOeKNZ9/e1gGGNQbXS5skizZT44kX+T2zAEu
	LqgC1y56X/Gs9r6akyWCxqRcE76lISTePMgOGtkowqqlmfy2SJtJYpalJWzTbw2MJqzvy1HDHoJ
	mPqmQwk6881MttpTVBcgTt/czo+TyxITTfJwNWFHrmOPm+NIoIJnh/AxROPZ7uC3Y+nICObk0UF
	NeJ1UbNqX/nQhJ2+ra/uGPedX4PTiQ2KKX7bh1JR14uHQUdbBVtF04Uj/2H80ez1D8Y9O7wFWVf
	vZPbU/Rmq7bw/8dv+tpf8dHE0KWCszrd5bxax1qT09DRt2CJBesSKwfoAAIgYJ1CpaolXq72LUR
	W/wyfC9TFzMy+pH0v1rFZCAqlEA==
X-Received: by 2002:a05:6808:c192:b0:57e:644f:7dc0 with SMTP id 5614622812f47-57fedd8d7e7mr7124758b6e.53.1797267087103;
        Mon, 14 Dec 2026 08:51:27 -0800 (PST)
Received: from ?IPV6:2600:8803:e7e4:500:300e:26ab:7b88:ccd9? ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca6a5sm6224531fac.8.2026.12.14.08.51.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:51:26 -0800 (PST)
Message-ID: <fbca8df7-f8dc-4460-a17d-74a190af8af8@baylibre.com>
Date: Mon, 14 Dec 2026 10:51:25 -0600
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
Subject: Re: [PATCH] iio: adc: ti-ads1018: fix data-ready trigger setup
To: Jonathan Cameron <jic23@kernel.org>
Cc: Kurt Borja <kuurtb@gmail.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>,
 Patrick Edwards <pedwards@ti.com>
References: <20261210-ti-ads1018-drdy-setup-v1-1-02c64639ca73@baylibre.com>
 <20261213035343.19a7f3a4@jic23-hlaptop>
Content-Language: en-US
From: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261213035343.19a7f3a4@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 9:53 PM, Jonathan Cameron wrote:
> On Thu, 10 Dec 2026 16:59:18 -0600
> "David Lechner (TI)" <dlechner@baylibre.com> wrote:
> 
>> Fix the data-ready trigger for devicetrees that give only one of
>> interrupts and drdy-gpios.
>>
>> The interrupt handler reads drdy-gpios to tell a real data-ready signal
>> from edges caused by SPI data on the shared DOUT/DRDY line. With only
>> interrupts, gpiod_get_value() returns 0, so the handler ignored every
>> interrupt and the trigger was registered but never fired. Only set up
>> the trigger when drdy-gpios is present.
>>
>> With only drdy-gpios, the IRQ comes from gpiod_to_irq() and nothing set
>> its trigger type. Request it on the edge where drdy-gpios becomes active
>> (falling edge for the usual active-low DOUT/DRDY). And if the GPIO has
>> no IRQ, skip the trigger instead of failing probe, since direct reads
>> still work.
> 
> I'm lost. What is aim of this?  Prevent corner case that fails but
> appears to work, or enable a case that was accidentally broken?
> 
> First sentence should tell us what 'fix' means here.

The driver assumed that either both interrupts and drdy-gpios are given or
neither and didn't handle only one or the other.

The old behavior that I forgot to describe here was that if only interrupts
was given, the trigger would be registered, but it would never fire. If only
drdy-gpios was given, then an IRQ would be registered with no edge set. So
both cases would silently not work.

The DT bindings don't have any dependency requiring both to be provided, so
this makes everything work as well as possible for those cases. If only
interrupts is given now, the driver just warns and continues on as if we
don't have an interrupt. If just drdy-gpios is given, it will either warn
if the gpio has no interrupt just like the interrupts case or it will now
correctly set the edge on the interrupt and work correctly.

