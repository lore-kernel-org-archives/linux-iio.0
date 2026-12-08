Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716364;
	b=wlRvAADVJhAcH89LgUcph1/rcz0pDjnpMT6Yb0mXposiEdTATMmL9ODu2hRRn3lgYid+
	 +4U8Zh6YaKMDBYbhPbYwSGt5b+PZQevoEpHLgEZaa9c7/Z9LurNy3JlA7PtmM7Q7c3mFo
	 TMQxRCyMpH7DeC8BtBY9RpVJCyOd1EClgag6g09MoVF7sREo4KOa6BFZlRJ8X0lSFz3Wj
	 RZkL7RdoyChZyrMcpEq1CxBuv8af/H5LtFUghY6sOzd34aqoEmbgDK8ocb8eTT7ptILn3
	 A4lSuCByxITiFTrE3QB3NS6sk7i6K5ZeQzv9KPUg34FzKH/IZ5rBrw+db+JI6muKKWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LBzfgimweTTldmVWW82OBSyuV74hSEk4x0fE2AL6teU=;
	b=SMd7OTVLCldMzMYGClCk1L1UTc8HhHo5sZ1oJGPkCH/gfPxJ8lmXO+gSGRgOSQosTwDE
	 DMTOwP0HHWL3hHHWPM4qppBAvWDoZYNdNZ0mBhOqe7Wurxd3zs88vVZWGh5/6OFLEMyBJ
	 +PFfvkkJ1GCMEwaBNeLSAUU5fpHRBX/YlakLoMkR7aE1G3YkHF3EkuB9ODqAN3H++f/OZ
	 I+XGlcCC2y0Sx6B2A94qwe8rl/qwugSsCU6mqzGn7Uc/d+xSOsh/kdKqltVG2v9WU3N/D
	 tTAx4QqfMaoTwi0LONNPHxoRvqUOWqRAXGeQDey41qbFOPsyWwepyuHrfDK/IF+xZoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUtDPJsa;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACB8606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 07:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUtDPJsa
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5be4fea434bso549976e87.1
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 23:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716362; x=1797321162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBzfgimweTTldmVWW82OBSyuV74hSEk4x0fE2AL6teU=;
        b=NUtDPJsaERgcIZjbRKqwfTDrj/Y+pDndT8kRFdLF/vM89i1vW3NGxfr5ejKkPQ6t8/
         0A7IwBTkKbt9/CluGK69hUdIYKwL90DhU/ILtdGrds/MuV8+phj+koddEbvO28bmC9kZ
         yldPJ4+a1HGtvGa10NBk1HJiayK4bL/kUUnNlHe5Rz7L3FxH+2FZtPbl1liFbo5O/5CU
         fjm3MHpHim2xTfOt+p7D9QXYRqz9Fvi9Q2Iuhk6fvXpvCrhga1po6wdP+SQq3qyt5bfd
         Rr4Z3JVtlCjrOwA94cRVP+q9XU+ZVu1heWi819CPa9btsIobYW+CEp7mdlAnRbf4qKr7
         ElUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716362; x=1797321162;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBzfgimweTTldmVWW82OBSyuV74hSEk4x0fE2AL6teU=;
        b=BD0P2mTTmukJliUzeM5THLRrDi1B4biXhLePf+qtQFd02i2DGaS/nejnWeIsry/wsZ
         LhkvW67CE8m39Z0CaWUUnrI4WPPMrre6+IqT39m9/jJredF5nSMJKeNOLdZ3iCZXPF/i
         uhimLaGND5gxLycHbaffQjbaPeSa9qQo31KaUyD+4NNqHXVffsaCkYEwIsymeaZ3m01A
         d7DGXf6HJo4MPRJN4cO/sc98RqwipvNj1cdZCAkovzO//t9cPau3CWybZSf4e+ZlR2D4
         b508NOBiOjDGpebc3C3VX2CYpdzj3U6AGxovbeJElQutNGtyis6NiuPf68efZ1iJ3vDr
         jYIw==
X-Forwarded-Encrypted: i=1; AL+hErGdqcfR/dLtgGlvMDIBF8e1ydj4JtGUhCNWkz4OiKXVMsTNRr0hO+ov6Sg/uXATWndrYA7Wm7JgnpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1admnp217Yr0q8q66aNUJeZ8BiN90BNLioDVfJo7AFFfkoi5o
	c4rzf02EF5tT7loTnE2sOobMc8sUNvs0td8y8UcurXJ4qNFp4heMoKJb
X-Gm-Gg: AZFdTZe9pfk9xkrPMZQ+qOSRcFLRQINbpytpw/p4O/LSI4gBsCkbpuieGrJ7QVEs/kp
	pwF+1p+ldSOm7zhk5FxLZmAVI5DYNB5fweJvmgpCxXXFvCUKnX3RR2B8YrlGzAbpEU4Xns66LO9
	w9giu3GEpecLUo+dnso+TsKZl+yqLrKE0cJd2L93S7qsFEYBeerucO/9tktplARub/JpE1J1Gys
	8GxWmsgfl4xXKe/odoeuv6qMm2T0f0D4Lmy/Bk6rMli/MmJVgwBj5DcaPxzuR7Mj/RyUM2Gjnxs
	SEeLv5Gw1ks3+yMtde6i0a2ZZyLoveR0PwYiYpJ3Owa2MMSUrfZ52xQNmraXqgzIB0DCJxlpavI
	7dShb/4oIUwtyzVkZHJBLUF8i2HhDkJ2j/gfMIYWCnhKOT1CBPuBq1Fy1MCKCSzWY9nNZYC0Bqx
	PxJHt13AIKnyl42n3W+k3cu0C7y+UTmCNHWDZrHuNDIYSKdvV+Ds86pSwjNGmhsbBQv0+Yxm/XS
	FxyWcWt9AMHOjxZZmVyjR+ITEfMAlVqq33uMCoVAvIj+9XZGPh8TPYocfsBo92CVnOuRwqU7gWa
	Ze3QGnNamX9b4NITaj3QxZIbDP/pbCl/zNl59rMIPtUbP3/wkKHo7tB8T3Ahi+aZ0EVX7Q5UD6G
	4BOGvvnT8
X-Received: by 2002:a05:6512:1189:b0:5c3:9c93:6281 with SMTP id 2adb3069b0e04-5c3a901670cmr423557e87.41.1796716361522;
        Mon, 07 Dec 2026 23:52:41 -0800 (PST)
Received: from ?IPV6:2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703? ([2a10:a5c0:800d:dd00:8fdf:935a:2c85:d703])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a4cb10d9sm854312e87.33.2026.12.07.23.52.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 23:52:41 -0800 (PST)
Message-ID: <0be23e40-2141-41dc-99f2-53919edfc1b0@gmail.com>
Date: Tue, 8 Dec 2026 09:52:39 +0200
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
To: Jonathan Cameron <jic23@kernel.org>,
 Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Robert IJtsma <robertijtsma@gmail.com>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261206-iio-tcs3430-v5-0-2b7a3318913a@gmail.com>
 <20261206-iio-tcs3430-v5-2-2b7a3318913a@gmail.com>
 <axafvRaD8vIEnxzP@ashevche-desk.local>
 <CAPcTEm_dZjWEw_Eroc4sZBNR-869EEyi5TvQe_65otrZv2pX=g@mail.gmail.com>
 <3f531a2a-2a8d-401c-9bc2-a277bdac6da2@gmail.com>
 <axbbpqhi7GNlwPtV@ashevche-desk.local>
 <20261208003049.64c21036@jic23-hlaptop>
Content-Language: en-US, en-AU, en-GB, en-BW
From: Matti Vaittinen <mazziesaccount@gmail.com>
In-Reply-To: <20261208003049.64c21036@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 02:30, Jonathan Cameron wrote:
> On Mon, 7 Dec 2026 18:15:34 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> 
>> On Mon, Dec 07, 2026 at 03:32:08PM +0200, Matti Vaittinen wrote:
>>> On 07/12/2026 15:18, Robert IJtsma wrote:
>>>> On Mon, Dec 07, 2026 at 01:59:57PM +0200, Andy Shevchenko wrote:
>>
>> ...
>>
>>>>>> +	ret = iio_gts_find_new_gain_by_gain_time_min(gts, prev_gain,
>>>>>> +						     prev_time, val2,
>>>>>> +						     &new_gain, &gain_in_range);
>>>>>> +	if (ret)
>>>>>> +		return ret;
>>>>>> +	if (!gain_in_range)
>>>>>> +		dev_dbg(dev, "optimal gain out of range for integration time %d\n", val2);
>>>>>
>>>>> Why is it not a problem? new_gain is still supplied below...
>>>>
>>>> When the ideal gain needed to keep the scale constant at a longer
>>>> integration time falls below 1x, iio_gts_find_new_gain_by_gain_time_min()
>>>> sets gain_in_range = false and clamps new_gain to the minimum supported
>>>> hardware gain (1x) so the integration-time change still succeeds without
>>>> saturating. I'll add a brief comment and clarify the dev_dbg() message in
>>>> v6 (and move 'i' into the for-loop header in probe).
>>>
>>> I think you're using this API for the exact purpose it was written for. I
>>> see this exactly same usage pattern in all drivers using it. I don't think
>>> there is anything exceptional here. Hence, I am not sure it warrants a
>>> comment. (Not against one though, assuming people see it worthy. It's just a
>>> bit 'meh' to me, if we end up replicating the same comment in all drivers
>>> using this API. Especially so, because it seems to me this is the sole
>>> purpose it exists.)
>>
>> Means that API is not ideal. Or this debug message is confusing and should not
>> be put in the first place.
>>
>> Taking your comment, Matti, I tend to suggest dropping the debug message
>> altogether. If we ever need that, the GTS APIs should do that for all users
>> (if it's considered helpful).
>>
> Dropping the message works for me.  Longer term could indeed move it into
> the call so everyone gets the 'unsolveable maths problem' message.

I am probably not the one debugging this if users see problems. ;) 
Hence, I am not going to insist on keeping the debug message. My opinion 
is that, dropping a debug message when driver does something which is 
not quite what user asked for, "to ease driver code reading", might be a 
poor tradeoff.

I was about to write that I think this was quite straightforward case, 
where the integration time and gain are same for all channels. If that 
was the case, then it should be pretty easy for user to see why the 
scale changed.

I did a tad more reading and noticed that the scale is not shared, and 
each of the channels has own gts-entry. I feel like I am trying to run 
after a train which left the station already an hour ago... Yep, I know 
I am late with this but - does the hardware have a per-channel gain 
setting, or does the gain and integration time both affect all the 
channels? (I think yes). Furthermore, I think that the reason for 
per/channels gts-entries is the different "max_scale". I mean, both 
possible gains and possible integration times are same for all channels, 
but same gain and time pair will cause different scale on each channel.

Thus, if time-change is compensated by a gain-change for one channel, it 
gets compensated for all channels(?) I hope I got this right. And this 
is why it is enough to do this compensation-hassle for one channel.

I feel this is sub-optimal. The GTS should support this type of 
device(s) better. As far as I understand, we really have just one set of 
gains and times, and one gts-entry should suffice - we should just have 
a way to have multiple max_scales associated with the times and gains.

Oh well, definitely not a change to be requested at this phase of review 
cycle. (But perhaps you feel like you'd be up to some more unpaid work 
after this series is done?) :) 1I'd still ask for a comment here, why it 
is sufficient to check just one channel's gts for scale compensation.

But back to the print. I don't think removing the print is helpful. 
Still, as I said, I don't think I will be the one debugging this, so I 
have no reason to insist keeping it.

What comes to moving the print in gts - I don't feel too strongly about 
it, but there are 2 issues:

1. In my opinion, it should be the driver author who decides if the 
scale-change is worth notifying. Maybe we will have use-cases where this 
is perfectly expected and valid? Currently the gts layer leaves all the 
debugging decisions to be done in the driver. It's a clear split of 
responsibilities. If we start adding prints to gts, we'll end up seeing 
doubled prints (by caller and library) as well as debugs/warnings/errors 
from library when the operation is actually normal for the driver.

2. I believe the prints should include the device information, which is 
not in the gts. This may not be as pressing issue as we currently only 
export the devm_iio_init_iio_gts(). I still don't like requiring the 
device information just for the prints.

TLDR;
- I'd like to have a comment saying why it is Ok to compensate 
time-change for light channel only.
- I don't object the print removal. (Although, I don't advice doing it. 
Also, print is what 100% of drivers using this API do now, so why 
breaking the habit here and making this driver the odd one?)
- I don't like the idea of adding the prints in gts.

> Robert feel free on this occasion to turn around a v6 responding to this
> after perhaps 24 hours so Matti has time to come back.  It might just sneak
> in this cycle but cut off will be somewhere in the middle of this week and
> I don't guarantee to get back to any specific series before then!
I have one more question about the driver now that I was reading it. Why 
is the integration time and gain cached in driver data? I would assume 
reading them from a register (driver uses regmap cache, right?) would 
make this simpler. I suppose there is a reason, could this be mentioned 
in a comment:

+struct tcs3430_data {
+	struct regmap *regmap;
+	struct iio_gts gts[TCS3430_NUM_CHANS];
+	/* Protects device configuration across multi-register updates */
+	struct mutex lock;

/* Gain and time selectors are cached because .... */

+	u8 gain_sel;
+	u8 atime;
+};

Thanks for the nice driver!

Yours,
-- Matti


-- 
Matti Vaittinen
Linux kernel developer at ROHM Semiconductor
Oulu Finland

~~ When things go utterly wrong vim users can always type :help! ~~
