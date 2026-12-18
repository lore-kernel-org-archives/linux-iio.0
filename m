Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616126;
	b=H8f0DV6LpRz9TIoM4RZvq2Um5DnhZbVj5ZZ/JDovwoPZ4DARcwQ2lDgTHe+vrN0qiL3i
	 os31hK4H8fgMv+hiCZ1gFPnSj9mpUJT67bWmOjswpv8nO9IM+Mxup85rwMe/5LOLpQZf+
	 fLjvBdVTEVDrIS6IOGe0q40X3L3raFUHUY4nlrUr8BZv9+wlySxd40MDEe9cD6217icQ9
	 PjCITu38EBd8rgghNZY3WPMPbaEJYVIShE1ExoFDD8sxt83FJX8koSu9m3VnvhaAwxqi+
	 0oNYNiGdigtkttEa4mkXs1o8dA689BSTkAM6tU6WHh0SEIueFB8aTFhmDWdX/8VWpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616126;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pgAUqzaspgVWc4tZblxl0W3wkx9yEFxRqR3L8RsHXhY=;
	b=Q/oJjhDL1CgaImYPSw4tZ1yB+PVCh+COjG+MWD0KI8QRO+JOG8opTZ7OWPk8jkyrPUgT
	 ddFi1Ko7ZDX7HR8aSfBwvo9Eh3EHs8CxK3DWOQQtp0b81FCa737zYUXWn1dj+ISFYEUa+
	 n7lIsdwO9L+sDiiJU/6KxAVviAA3lMjamr5cHkNh03vd8jh6i00iRKf/o/roqI3UGTEAp
	 uTegRgnOB8bFf1aOcNqMboLeccE1gqUkn97B52vA4Tn5j4C0uzma9lJEmt6gPt5FMdtW7
	 9FubgYdsFcVDUiRNr8QyYIitPO9oqkfyCSIXbPQ9yAqND1o+5WSZM/tEJwWO89Hydcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUKGwcGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A148A606A32D;
	Fri, 18 Dec 2026 17:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUKGwcGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C851F000D9;
	Fri, 18 Dec 2026 17:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616126;
	bh=pgAUqzaspgVWc4tZblxl0W3wkx9yEFxRqR3L8RsHXhY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RUKGwcGZN4yGODTL/jcdOOt3YHTRiz73thCmdX4+BdXjPxabW9R+j09L8c2z3mGfz
	 nq1bUHZilKykqOpPuexdwJtUdr6ZrQZ4xtuVO/eKoNnryB6Cs20tUg4xh4YzEud6V3
	 crm6BC+v5vkHt0V59tsaLiiq/C32/es5il1VlEiW9uGeBIQyDxQ20vm3fQXNH4389K
	 YZ0urWxfdcgrlcQD6jshzX8OnWKssZlWdNWnjQ9TaODKtfV9apLChr1+kM6GtXn3dL
	 QqwRLc8DF7NWQtBVnEGxcVwToe9YiSWYXuhqY/vnRjZwRZ+pECv7AadRtVtNY54yde
	 qy7PzbWs3NBWQ==
Date: Fri, 18 Dec 2026 17:48:37 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Andreas Kemnade <andreas@kemnade.info>, Michiel van Beers
 <michielvanbeers@gmail.com>, Pablo Mazzini <pmazzini@gmail.com>, hrdl
 <git@hrdl.eu>, antoine@ayakael.net, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, "linux-iio@vger.kernel.org"
 <linux-iio@vger.kernel.org>
Subject: Re: [PATCH 0/2] hwmon: consumer interface
Message-ID: <20261218174837.6881d91d@jic23-hlaptop>
In-Reply-To: <987186c4-3781-46c3-aa83-8b382183f90c@roeck-us.net>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
	<987186c4-3781-46c3-aa83-8b382183f90c@roeck-us.net>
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

On Fri, 18 Dec 2026 08:49:50 -0800
Guenter Roeck <linux@roeck-us.net> wrote:

> Hi Andreas,
> 
> On 12/18/26 07:04, Andreas Kemnade wrote:
> > A bunch of patches pops up these days regarding EPD PMICs. These chips
> > usually also provide temperature information to tune the refresh of
> > EPDs.
> > Provide an interface to hwmon now, so everyone can build upon that.
> > That prevents people from creating iio duplicates or thermal zone wraps
> > like described in Documentation/devicetree/bindings/display/repaper.txt
> > To be useful this needs of course #hwmon-sensor-cells added at several
> > places.  
> 
> I keep thinking about this. I suspect it won't solve the problem that some
> people just prefer IIO. Those people will come up with other reasons to
> implement IIO drivers. I tried myself with a random driver, just asking an
> AI agent to give me reasons for implementing an IIO driver instead or in
> addition to a hwmon driver, and it gave me lots of compelling sounding
> arguments.
> 
> I wonder it a better approach might be to finally implement a hwmon->iio bridge,
> similar to HWMON_C_REGISTER_TZ (i.e., add HWMON_C_REGISTER_IIO and, if provided,
> register the driver with the IIO subsystem). I never found the time to do that,
> but now it should be quite straightforward to implement (or, rather, ask some
> AI agent to do the work). Drivers with HWMON_C_REGISTER_IIO set could then simply
> access the data provided by the driver through the existing IIO in-kernel API.
> 
> Would that work for your use case ?
> 
> Copying the IIO subsystem mailing list and maintainer for thoughts/input.

First a side note,
One things that was always an aim for IIO was to allow for drivers that
only provided the in kernel interfaces. We never got there and it was never
entirely obviously what information would indicate that a given driver
should not provide the userspace interfaces. The bridge Guenter is suggesting
perhaps provides us with a use case where that would be desirable?

Even if not, I fully agree that bridge from hwmon to IIO should be easy
enough to pull together and if is opt in on a driver basis we avoid the
controversial nature of the dt-binding used to bring up the iio->hwmon bridge.
Ancient history but the issue with the dt binding is that it describes a
usecase rather than anything about the actual wiring.  The desire was always
to find a way to decided to register the bridge from what was wired to an
ADC, but we never figured out how to do that.

So seems like a sensible approach to explore at least.

I'm assuming that we only care about the polled interfaces so that
avoids a bunch of complexity.  Mostly it's going to be papering
of the differences in channel descriptions.

Jonathan

> 
> Thanks,
> Guenter
> 
> 

