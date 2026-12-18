Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626242;
	b=QMLd8r/RRVmjTC01DDJGOEoirwf1K09DmkkRKoNiFd/8A0Kn8DOjWHCLkGYHWQ3yi38T
	 lGKeYLmOVlWvurLB86M7sk8kYAtoqkf6kmwq8QZbeHFbDsiTdAsyptS/+ZzrI0+mYh/o2
	 SHNk3HrN4whN3C/uSAMPjBMb8dMHOm536c8e6STQOhYdvlX11sCDP+7VlwAKlbJp6l4ZY
	 xHIMx95axz6MvQ/33i9in37O/zlHeE53l5t6mNWcDD5DZXiB9V6kp3r6V7bXawCBYxBFA
	 yqK1j6SSuM/T80VRGA+z4sLprlau9pW7l3Ua6BDS60ilUi9hjSLLk0+OSKcchuegOGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626242;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:
	 X-Source:X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=Zsd1QmhoNdkcO02himlrMKTX6I0iVNMIBRPDwkwOH4c=;
	b=YplTGQYyD//4wSgoZVNOo+5WF68ThN601gXKL5vYSafMpUbRIVXMbOk+2v6p5vCtLtId
	 nzs1tSOZJcDbYXfVWrjCwKcHxjqEc+NTQlp8GS2NiCtXdnbDeWS9u57PVv76cS70DYEqN
	 +U1FkGLhkFHUfeJw36bavyju7g2EF4rv1fgeSQZfWxhtFr0MSoCAPsMuiIqqezT/UnUgW
	 IT3a/1Xah/2ds8PkEDkoq3bRr1CSUFV+7Y8htl52ePfrrPnugzvh+rA5M1p3ZWYHn1ua9
	 +eikg7nPT182VBkPl/IS2FGoLUdy4kL79wlxptnhikzholT+xlvutmdD0eOT3e6Z/aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0bDtRfEM;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939C0606A333
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 20:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 939C0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0bDtRfEM
Received: from eig-obgw-6004b.ext.cloudfilter.net ([10.0.30.210])
	by cmsmtp with ESMTPS
	id eZvQxAToM4vCDeehcxjBhB; Fri, 18 Dec 2026 20:37:20 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eehbxBPpvPGlCeehcx3Z65; Fri, 18 Dec 2026 20:37:20 +0000
X-Authority-Analysis: v=2.4 cv=Re2QC0tv c=1 sm=1 tr=0 ts=6b259980
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8
 a=IJFN6i_dTbGR7nkIyxAA:9 a=QEXdDO2ut3YA:10 a=nlm17XC03S6CtCLSeiRr:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=Zsd1QmhoNdkcO02himlrMKTX6I0iVNMIBRPDwkwOH4c=; b=0bDtRfEMu+2O
	S5/rEfz7n4BA7QyPhouPfN3kJ163AuI7ZnQPNAy+XamBdKCZLquIeAfRnjsWBnb060PB7yci6hnRB
	FVopNY6dv/h5tjK8zAvacl+DiANCSeXOegFXQwBcraxwPcCOsg/XsehDfIpwGvoT6cbRg1eBuuv6o
	01khhjn0jWsZXDPFPsHwItdgq15dIdzQyve6gGoiDvynuBwCn6t9yXN2XnWoWeu3bwT5+YNNSXIna
	GUP4R3K0jyK8ahd3AKnRjB2QjiVbuzvXCR1vvmrjuIhYvq3NG0tgyQUULrvDwciFDICDHkwUPti+X
	rCNQ1VtvBEqOs4hxyBpU7g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:53496)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeehb-00000002Nex-2W3C;
	Sat, 19 Dec 2026 02:07:19 +0530
Message-ID: <aaf5eafc-3ff8-44fe-a161-94891c4388e7@roeck-us.net>
Date: Fri, 18 Dec 2026 12:37:18 -0800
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
Subject: Re: [PATCH 0/2] hwmon: consumer interface
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers <michielvanbeers@gmail.com>,
 Pablo Mazzini <pmazzini@gmail.com>, hrdl <git@hrdl.eu>, antoine@ayakael.net,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>,
 Jonathan Cameron <jic23@kernel.org>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
 <987186c4-3781-46c3-aa83-8b382183f90c@roeck-us.net>
 <20261218201525.2c627f7e@kemnade.info>
Content-Language: en-US
From: Guenter Roeck <linux@roeck-us.net>
Autocrypt: addr=linux@roeck-us.net; keydata=
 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
 np3900V20aS7eD9K8GTU0TGC1pyz6IVJwIE=
In-Reply-To: <20261218201525.2c627f7e@kemnade.info>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeehb-00000002Nex-2W3C
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net [108.223.40.66]:53496
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPf4OvrLLW5XFG4c1RVbUOPP8+FeWqtQjx5Ld1M7w0EV5jCYUpvv5Nud+vyOJFiXIW4yLAjF3zQPWn95KLuOfw+7M+M1DZogFmVJZeZy8gMzn+txld1T
 zxQ3wbkrXspfDi5qW6k/3vB1an8638IzXPUTZ7ulJuxfuWi7W2XoLL6jQNAdFFvQYqhzwFb5/e6B2vD0hbwf4iX44gU63LKVtAZ3POdeFb6gqR8MZn4t3apy

On 12/18/26 11:15, Andreas Kemnade wrote:
> On Fri, 18 Dec 2026 08:49:50 -0800
> Guenter Roeck <linux@roeck-us.net> wrote:
> 
>> Hi Andreas,
>>
>> On 12/18/26 07:04, Andreas Kemnade wrote:
>>> A bunch of patches pops up these days regarding EPD PMICs. These chips
>>> usually also provide temperature information to tune the refresh of
>>> EPDs.
>>> Provide an interface to hwmon now, so everyone can build upon that.
>>> That prevents people from creating iio duplicates or thermal zone wraps
>>> like described in Documentation/devicetree/bindings/display/repaper.txt
>>> To be useful this needs of course #hwmon-sensor-cells added at several
>>> places.
>>
>> I keep thinking about this. I suspect it won't solve the problem that some
>> people just prefer IIO. Those people will come up with other reasons to
>> implement IIO drivers. I tried myself with a random driver, just asking an
>> AI agent to give me reasons for implementing an IIO driver instead or in
>> addition to a hwmon driver, and it gave me lots of compelling sounding
>> arguments.
>>
>> I wonder it a better approach might be to finally implement a hwmon->iio bridge,
>> similar to HWMON_C_REGISTER_TZ (i.e., add HWMON_C_REGISTER_IIO and, if provided,
>> register the driver with the IIO subsystem). I never found the time to do that,
>> but now it should be quite straightforward to implement (or, rather, ask some
>> AI agent to do the work). Drivers with HWMON_C_REGISTER_IIO set could then simply
>> access the data provided by the driver through the existing IIO in-kernel API.
>>
>> Would that work for your use case ?
>>
> Hmm, it should work. But what should the decision ta add
> HWMON_C_REGISTER_IIO based on?

My prototype code just bases it on HWMON_C_REGISTER_IIO and a new
configuration flag, but I am absolutely open to suggestions.
Making it dependent on the existence of a devicetree node makes sense
to me.

> Of course, yes TPS65185 / SY7636A / FP9931 should declare it.
> But in the Repaper case it is an ordinary LM75 clone.
> 
> Or should that bridge just be created because of the presence of the
> #io-channel-cells property or if such a wireup is found.
> 

That might be an option (or whatever else would be a mandatory iio
property).

> Somehow I would expect to be able to throw in a devicetree against a system,
> and if the drivers are there, I expect to have it working and do not want
> to patch drivers to accept my wireup and not adding flags at random places.

Yes, sure, that is the idea. Maybe we can even drop HWMON_C_REGISTER_IIO
and fully use some means to identify iio support via devicetree. I actually
like the idea a lot (though I'd want to keep the configuration option).
Jonathan, any thoughts ?

> 
> I am also wondering if we can somehow see it as two systems having a
> common base and have an API to just access the common base (polling
> of values).
> 

That would add a lot of cross-dependencies (as with mfd). Personally I'd
prefer to avoid that.

Thanks,
Guenter


