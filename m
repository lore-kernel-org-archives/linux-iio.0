Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621329;
	b=cWMaZxp2ZUaIs1d9d2ROZ1pGGAzdtHRafMfVozCoGmvGE1cqU//lAnEa2aSvDuq4xktX
	 OL7C4Fzsw650Jz9+3zUqpPAtt9rhdCgVBHL3fnp9U+7K27KxtivRyjZjpcFPfF+i6EjhE
	 n1vIV1QGpWlqQorVqKVBWHWGW3QbBBz97pESxTt5O7Kj36IaHOVidsFtW5drb1yn0ZkQN
	 ZFtduEd0aCV47W1Dh/RCkMHCMoiRKEbT8wGv+UQZPp6RjMjRJV+G4viTdqVOtlLZ9rdNP
	 xUkWi3ytDPbdtGgrQgObWohFBTYiWQLxqlMhcKqR8wMtybpb4TZSlTa5ESu+NTnRwqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621329;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=drLVRi/GsPTWpGd2PbHZ91fImtrvJEYZ6uEtKb2zzVI=;
	b=0EbqvzaM/00fE98uk+3Ad6iWoa5gfeiCYfXLlQgE2EhVnh8IiLySR1qy4ri68U6e5+Wx
	 3ibawzKMEaBFlYvDncOBPDyjxsZn+0yYw2X5r590swBNvZXCw8hAp1TcHm1xs5ASpQl/Z
	 pBd+hSsLQdnhyszeHpaIE9V6NX7XwGOqePfGvlwVvolZBR0h69dS8M7hIjm+P+JDw0GZr
	 EBR7w79W1JPZ4wXME0uLHty52AZrusn0II8B9xxwGciX0Pcwxmq8ahPxt8PkD3WAPrnA7
	 e95pPgd+o7EmJQtRcw/TfyxArNBnNl0EJpo2mhWus2fZacN+wRMmnmuR+hOhP9nyNTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=qN1YZdQJ;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD93606A331;
	Fri, 18 Dec 2026 19:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FD93606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=qN1YZdQJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=drLVRi/GsPTWpGd2PbHZ91fImtrvJEYZ6uEtKb2zzVI=; t=1797621328; x=1798830928; 
	b=qN1YZdQJSVfm7j6u8p8bIuKKxR1jBiJY4N/RRMBRjhSJpTphf4EJw0uP9VBNxuDmiYuCZr1BEXy
	Bq48JaFohEawqkb/acv0DOdMcPQEQFgFAsCHJZC7yvKVFOQku3lXKSlYIOPeAEKIYp8k1MfeuQzYR
	PWe8XTAj3IxDzKZhYiAwIN3rFC/gDlnPpfeV9Be0uKPW05EoKtX2r/w2TkP+NfcO5sh42wLviX00E
	AVjvR08+jHVH1zHxDKJXsNPQ1B5TSV0I6n6LWrveFkCfmJuiod3s01nlcDSujF/EVRQKv9eRkIUzv
	dqfxH1ZYoIvovaIoQfLTHVNUtfb7W5LpsY3Q==;
Date: Fri, 18 Dec 2026 20:15:25 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Michiel van Beers <michielvanbeers@gmail.com>, Pablo Mazzini
 <pmazzini@gmail.com>, hrdl <git@hrdl.eu>, antoine@ayakael.net,
 linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
 "linux-iio@vger.kernel.org" <linux-iio@vger.kernel.org>, Jonathan Cameron
 <jic23@kernel.org>
Subject: Re: [PATCH 0/2] hwmon: consumer interface
Message-ID: <20261218201525.2c627f7e@kemnade.info>
In-Reply-To: <987186c4-3781-46c3-aa83-8b382183f90c@roeck-us.net>
References: <20261218-hwmon-readout-v1-0-8d4cdeb2c2d1@kemnade.info>
	<987186c4-3781-46c3-aa83-8b382183f90c@roeck-us.net>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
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
Hmm, it should work. But what should the decision ta add
HWMON_C_REGISTER_IIO based on?
Of course, yes TPS65185 / SY7636A / FP9931 should declare it.
But in the Repaper case it is an ordinary LM75 clone.

Or should that bridge just be created because of the presence of the
#io-channel-cells property or if such a wireup is found.

Somehow I would expect to be able to throw in a devicetree against a system,
and if the drivers are there, I expect to have it working and do not want
to patch drivers to accept my wireup and not adding flags at random places.

I am also wondering if we can somehow see it as two systems having a
common base and have an API to just access the common base (polling
of values).

Regards,
Andreas
