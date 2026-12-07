Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650332;
	b=KpjDH5CR8XtFe+l6MuX4sv3mNEcL2ffMa+UvMkUrCLFeJJh2nRVbtV57BO3nypuygMBJ
	 kw6eiY5Jk6rrQbPvACEJupI4gwhbPXt91wj4xS1y3jsuwj4GEK2M/AxZsbz5IrxObzitW
	 qHRUvY8NL+CMV0Jp9AJFvLRBMowTX6wmMRpw2HprCW7POTCG7XbHX9Lk/g+PF9T3v3RMu
	 XZAm59Eh8HcgnEMPwJYpqqxFAckyUXoGIiwiHDGLrEfBnw4OkBekdiDp13eLzcvLPp4rT
	 fX4fnqwAU4TtSf9hhbZFniOavLucBKF6Azy20x1won//2K50Qi6z2xYk4sNk1P7mvmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
	b=BoMsQ0Aa01zjtZbwAbUTqdCQn18W9jR26af+rjgEEumQN7pt3zdmsZyUhYbAR+1OWoue
	 wG5miySBCTQ4bFlxl2DDEtG4Gu2884ZHikCs8sezm8MIBJlvIPom2dhhDsorRO8N/nMpw
	 cvDXsNApMu9qLUfwgb5P5H+RiQibgqAjH02Di815Z/+ZVkr6CDdTk893gbuvqGbDXMwgt
	 lL1BKHAJ9lNXLL+neSdAr0NzZ77bITFfZ0lA1ec+Kij2cOhd7WvFwDm/q3ATxCp+BrRX2
	 E8ROptunAhmuzHf6uW3YjaqGMBzyz/BW2m5hoCB4bRXffw0Z8INfudQbO7jepKxwb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNRMkV20;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEBF606A321
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 13:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DEBF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yNRMkV20
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3aff917a861so30058591fa.2
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 05:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650330; x=1797255130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
        b=yNRMkV205orzH2Lr9xJQdb0bcnHWzURzXG0hu3CPqMvcUIOVLFPnPHza6q4kNykCN5
         /q5MvLc3Z1BAXiFaObwRmYxb2Coh6ylx/1Hw0Bd0YVQnCJ0t5eiy6jvgmrdyS6Kx0914
         v2+EoDOYahQvJA9VBtxofkJ1V6oE4ucBeKWBDx8nvA4+pB1pwDu07Og1NHzt72IdtvLI
         +vMPMZb47Vk3F2YIiw1fffb4S1hw/DyuD+WqqH3Mwaelce6sZxp6S0z0fg72Mmtkv+39
         qBfobMU0R0AGzifPXLyqAMkZGWdTaOGGH4wbSvoCSba/zd8R1qEBU9gUCm4Qh+/SV62D
         55wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650330; x=1797255130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhYPT+TS8E0Kn51gzaNEvv13nwuJW7uyXR/dCu5mn0g=;
        b=tEHseibUQdsCAbH6DweCY1X7qdl47sotbjNezufkT0LjgrEb0xYo2ctZMePv82W80o
         NWFtleLHpDZ1UcGMj1BL86KVcJUopMOndUDP8Yo669QzKtweH65hvHf+x9KYuJ/D7BTd
         vstzwZ3CYIAWoEHCzo+al9X2OlZjt/1o2An2S3xdmWMJ01xpNjoSJSmXiBq85tPZ1hA7
         6jJMNWI5RQtnxgCfa3PoogO2s0T6gMoAMXKJe6ZBSUjtgfnzushWtDZl+RRrYu6n2Amb
         8eiakL8ojOPhbVTUcPf2FyC9zSCZeQMfl0+aMH9hHFZZBJePEVDf02AGV1bjC6z8EqFC
         uaWg==
X-Forwarded-Encrypted: i=1; AL+hErGHErpmGR3kfmTgcFdqNFmsUth/mFCyDQw/McaXGy9hSop7sqiFBYPv1OUV7UWtpOb6J69YB5L87s4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoW0vQp2ZcEii9sXCMeic9b9Jhs6rMt5uWj1GVg9XeCbehNdBY
	OQG6urKYV/Ve9M3QIRB9FxzXvsoRRa6Eo6m9IJe5psRwx6LE5eg/9DJ+twmcP3qq
X-Gm-Gg: AZFdTZdZwTYKHnli+nSvrRa3x6MB1oOeHW+oEJAq7O2ZLSAYdi9EmgLfaN0mBlUa3xC
	rcgg1yApPHXAA/Oy04L3gLHCQOJH9YdWKu6BKI9dhPEFmrg7HT8TdWt/oMC2DWePEXLP4zlTrZ8
	DkcNk6eBvSwrmb7tDH3NezZH08moSZbrzHa61YGdR9iNdqSeGTlecuz91HxHw5O8fSdX9ZSznbD
	K0DTAOkmTu4tSSVboEYpFxcFfktNrQEBL+8UTrM+ongKvtwljT7Kv4f80cHDXmIxNHjdUkmSUco
	cOa/RpuhWVI3833G1BeVSfUBLhKo3dGpbajZ33KSl+dTQdfPMzuZVJ8HKQADTrTE/XvRAbvisl7
	DmSdhnldmopdgHDVODCqD+YDr5IPoUGFaZCUpBRLJkOwxDnn45g3sNYY0m1JdW/+r1riXxRIqs7
	jnvVblk6USgOvJYuPvEjNunBOMU+Cu/4wyTDyqTvJBZu6JXGJt1vjrti2r3EP8C3+VR4gsOrpNL
	5SJDGuRC50CP1YkKMMe/Fo6fA6OWdZOtdR1BQy/lMGyZtLtnwp69J8cqmfRhRmGxOhgGgw3bfAf
	3uVm3LP9MiVe3dDn7fIzXf6Df8Qd2apm/HBm6BsZdqhrAYmxWdP+hhW7EIg3mjbtGFDZiJD6tIa
	TGm6SV21d
X-Received: by 2002:a05:651c:4207:b0:3ac:df51:9c2a with SMTP id 38308e7fff4ca-3b0045177cfmr18485301fa.25.1796650329927;
        Mon, 07 Dec 2026 05:32:09 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b02561aab5sm9734601fa.19.2026.12.07.05.32.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 05:32:09 -0800 (PST)
Message-ID: <3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
Date: Mon, 7 Dec 2026 15:32:08 +0200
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
Subject: Re: [PATCH v5 2/2] iio: light: add ams OSRAM TCS3430 XYZ and ambient
 light sensor driver
To: Robert IJtsma <robertijtsma@gmail.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>,
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
 <axafvRaD8vIEnxzP@ashevche-desk.local>
 <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 07/12/2026 15:18, Robert IJtsma wrote:
> On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:
>>> +struct tcs3430_scale_spec {
>>> +	int max_scale_int;
>>> +	int max_scale_nano;
>>> +};
>>
>> Useless. Just use 2D int array directly.
> 
> Will do in v6.
> 
>>> +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
>>> +						     prev_time, val2,
>>> +						     &new_gain, &gain_in_range);
>>> +	if (ret)
>>> +		return ret;
>>> +	if (!gain_in_range)
>>> +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
>>
>> Why is it not a problem? new_gain is still supplied below...
> 
> When the ideal gain needed to keep the scale constant at a longer
> integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
> sets gain_in_range = false and clamps new_gain to the minimum supported
> hardware gain (1x) so the integration-time change still succeeds without
> saturating. I'll add a brief comment and clarify the dev_dbg() message in
> v6 (and move 'i' into the for-loop header in probe).

I think you're using this API for the exact purpose it was written for. 
I see this exactly same usage pattern in all drivers using it. I don't 
think there is anything exceptional here. Hence, I am not sure it 
warrants a comment. (Not against one though, assuming people see it 
worthy. It's just a bit 'meh' to me, if we end up replicating the same 
comment in all drivers using this API. Especially so, because it seems 
to me this is the sole purpose it exists.)

Yours,
	-- Matti

-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
