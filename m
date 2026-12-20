Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777428;
	b=kmXiQp21huTNrCZXfqJ3v0tPvuDRKJowACti+u8cRVkYRZJ5P42YbqrYX/ulRDtYPBNQ
	 4HvdDrDz9n7263W47uo+ZC0nL9E++mTL4LI/kgyzUoHpMNLx35ZH6RLTTkWvBoeHvU8TN
	 qimoYDg/JJX6ptWV3k5WWp/oB8QAugbSMLUfJ2MOAhPXfIwK5UZ1DC6eMTaE8MoD416iC
	 /kedfpfte2bE3NM9W2OTHptAVAL6I/jyvXJbT05LiQXdHi1Gjuxbyzt0ginYWCZFNRh1c
	 eGnCfXMrbS6RPBLvorFX8X4Vv9p4ZLZAH2K8dIs6RKpX5tC3drWRuTGBGAC/ng5n/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777428;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xNN3t/yNul98V2pObRXmZPXWOr6MG0+YaZCd/lmdkcI=;
	b=sE6UIZF7iu/5NY5f2eo/9PyObRRo6mL0MkmTHTYluI2MTo1VB295N/iLAawOoXcsVYci
	 Nhse/e5Xne9BplT/ReRFNZ4TyhiUIrVgZqzfItZGS1uKXCcXQgnz1VXo8Wb5kHj7Udu/4
	 hFd3bUbloCQGdojcuEmzTxi+zb1ZI0iT49Sr/kimY86j7dZD9wSr65Am0jZqB5h37WsRV
	 yEa8dpviNRWBaPBbLL2nIn8Imsu+XbZIcDY3cv29gjm2rzKVDUgnpZ6D9ssoilM4iT1ql
	 N7HWXr4ryMuf+hYxC0HmUqcRE+WXP8c6NzOiQSwpf9j5VQKAv6/BJz3P76DYEFTEC9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMlzLmkv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110F3606A31A;
	Sun, 20 Dec 2026 14:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMlzLmkv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8ED71F000D9;
	Sun, 20 Dec 2026 14:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777427;
	bh=xNN3t/yNul98V2pObRXmZPXWOr6MG0+YaZCd/lmdkcI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FMlzLmkvp17neq+EjEdiOqIWkYx2bfq/emX+87KOEAz5g4kCTv+O7l7DzqtVaObyk
	 hSu5S1IJkH9PZRlo+JYoE+th71UMUHgrt4jUEZtQKXbU5w9fwE2JqGaH5VYAMH6N76
	 82lcdNNA5wRwOGVaIAkCi15bW3hB+dEgiqGFHI22QOF4MbgEb2ywbSV8olbUwpGsvk
	 OX0bvB2TRaEpZqke17cHor5Kc0gpUzz8ZMKrjwF/ZUkl72IP1gcM/7rK9XLnlFrPwF
	 viInArzn5FerWf75gWKls6tpPXD6NIlb4wJtioEI4FXsDGfRLzmNBjJIIqAQA9uEG5
	 Q8kr2OoTex95w==
Date: Sun, 20 Dec 2026 14:36:58 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Andreas Kemnade <andreas@kemnade.info>, Michiel van Beers
 <michielvanbeers@gmail.com>, Pablo Mazzini <pmazzini@gmail.com>, hrdl
 <git@hrdl.eu>, antoine@ayakael.net, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, "linux-iio@vger.kernel.org"
 <linux-iio@vger.kernel.org>
Subject: Re: [PATCH 0/2] hwmon: consumer interface
Message-ID: <20261220143658.03a3f084@jic23-hlaptop>
In-Reply-To: <aaf5eafc-3ff8-44fe-a161-94891c4388e7@roeck-us.net>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
	<987186c4-3781-46c3-aa83-8b382183f90c@roeck-us.net>
	<20261218201525.2c627f7e@kemnade.info>
	<aaf5eafc-3ff8-44fe-a161-94891c4388e7@roeck-us.net>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 12:37:18 -0800
Guenter Roeck <linux@roeck-us.net> wrote:

> On 12/18/26 11:15, Andreas Kemnade wrote:
> > On Fri, 18 Dec 2026 08:49:50 -0800
> > Guenter Roeck <linux@roeck-us.net> wrote:
> >   
> >> Hi Andreas,
> >>
> >> On 12/18/26 07:04, Andreas Kemnade wrote:  
> >>> A bunch of patches pops up these days regarding EPD PMICs. These chips
> >>> usually also provide temperature information to tune the refresh of
> >>> EPDs.
> >>> Provide an interface to hwmon now, so everyone can build upon that.
> >>> That prevents people from creating iio duplicates or thermal zone wraps
> >>> like described in Documentation/devicetree/bindings/display/repaper.txt
> >>> To be useful this needs of course #hwmon-sensor-cells added at several
> >>> places.  
> >>
> >> I keep thinking about this. I suspect it won't solve the problem that some
> >> people just prefer IIO. Those people will come up with other reasons to
> >> implement IIO drivers. I tried myself with a random driver, just asking an
> >> AI agent to give me reasons for implementing an IIO driver instead or in
> >> addition to a hwmon driver, and it gave me lots of compelling sounding
> >> arguments.
> >>
> >> I wonder it a better approach might be to finally implement a hwmon->iio bridge,
> >> similar to HWMON_C_REGISTER_TZ (i.e., add HWMON_C_REGISTER_IIO and, if provided,
> >> register the driver with the IIO subsystem). I never found the time to do that,
> >> but now it should be quite straightforward to implement (or, rather, ask some
> >> AI agent to do the work). Drivers with HWMON_C_REGISTER_IIO set could then simply
> >> access the data provided by the driver through the existing IIO in-kernel API.
> >>
> >> Would that work for your use case ?
> >>  
> > Hmm, it should work. But what should the decision ta add
> > HWMON_C_REGISTER_IIO based on?  
> 
> My prototype code just bases it on HWMON_C_REGISTER_IIO and a new
> configuration flag, but I am absolutely open to suggestions.
> Making it dependent on the existence of a devicetree node makes sense
> to me.
> 
> > Of course, yes TPS65185 / SY7636A / FP9931 should declare it.
> > But in the Repaper case it is an ordinary LM75 clone.
> > 
> > Or should that bridge just be created because of the presence of the
> > #io-channel-cells property or if such a wireup is found.
> >   
> 
> That might be an option (or whatever else would be a mandatory iio
> property).

Given aim here is to provide the consumer interfaces, that certainly
works as it must be present for those.  If we get 'other reasons' then
we can figure out how to instantiate it for those when they arrive.

> 
> > Somehow I would expect to be able to throw in a devicetree against a system,
> > and if the drivers are there, I expect to have it working and do not want
> > to patch drivers to accept my wireup and not adding flags at random places.  
> 
> Yes, sure, that is the idea. Maybe we can even drop HWMON_C_REGISTER_IIO
> and fully use some means to identify iio support via devicetree. I actually
> like the idea a lot (though I'd want to keep the configuration option).
> Jonathan, any thoughts ?

Having it 'mostly' from device tree is fine.  I can see like the consumer
map creation we occasionally get in drivers (rather than from dt) there may
be static cases where we know we need it and can opt in.  That's mostly
MFD drivers with interdependent elements.

> 
> > 
> > I am also wondering if we can somehow see it as two systems having a
> > common base and have an API to just access the common base (polling
> > of values).
> >   
> 
> That would add a lot of cross-dependencies (as with mfd). Personally I'd
> prefer to avoid that.

Agreed.  If we ever get to the point of IIO allowing devices with no direct
userspace interfaces it would sort of serve that purpose, but we aren't
there and haven't gotten there in last 10 plus years since I started
trying to go in that direction.  That doesn't solve current hwmon drivers
for which we want minimal modifications.

Jonathan


> 
> Thanks,
> Guenter
> 
> 

