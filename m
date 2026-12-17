Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479486;
	b=x/D8b7xkoAFWY2IjoUuEuJjXi0TAYckeqq2SeWkiIa+A/QXxQ40+dKa6g6+mSm/jr+yB
	 c5h9cIqM+RzzMPOOuPqpWqoBGLFtvDrkX8qiLXe3ihaaP8luSScsizB8kr2YfPJ+vb3Cd
	 fKpmaI0/SOjBxmPNTuyYxPu4SPdoxwjsL0+gIAepj5X5hoySDakRQU2ICEEoCLKNbVRxM
	 EtBqvxWUwC9NYiOxGb5S1Vf9+HIvWqsZCXCQEA9hpy6NxAb+0hb9vswaxfV+xPMPA0PRX
	 qmnJ6Bsl0pqWmnsV9KaK6KxpOtHpyNttORFLlhLFiC/DRDWl+/hSvFqT/khOC4pv//w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479486;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qN3UrloJQzKS5o3cNJqHqhhdYTkmwZq91lgbjJy/qAE=;
	b=FLgf0IpE094SyUPplZu/xfkb3/UTbGXgpBxkg5DiyufD6SOQLF9ag3xbnrNNSHRLOYOJ
	 QvEeSBCNGDGArYGiEkqvcImcLfQTdWgjtt3fMpY1Q778DNekW8Bi1yLoS9+VFHbVDYKmh
	 D5D62giqvuV5zX7hGEwHeK+Re/9/aBs/5m4sxQcGOGNSR8SjmmbrCt88Rc08nWMRRlY0i
	 KlKGXS5CvzSoM8bf+zzVKSy96Cc/G7e8dTFrx0fSiCX3v9e/rEu5tz9cbag9nbQOOqsP8
	 0zAZNNYgyQJHUmbMRE7l+RHi9E7gENj7eCAVmdfp+FCoZ6nn9vnLDiYuEAS2LqnFE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sh8ibKyz;
	arc=none smtp.remote-ip=91.218.175.59
Received: from mta0.migadu.com (out-59.mta0.migadu.com [91.218.175.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC38606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 03:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CC38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Sh8ibKyz
X-Envelope-To: linux-iio@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EfYXlbz1BSH1m0qndYt2gVEcNSBleAlzI6uN4+vdGXA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797479483; v=1; x=1798084283;
 b=Sh8ibKyzK8Zb2r5pc5p2ZeXScoGL2bSbd2a124Nb0gh5KYi3AA/KA0HN7OylAqjrmQfv0A3O
 zeT4JoWzTZNFU8pDvtje1NTkS1O8n1N9426kWzsyhAiPdFQ3nWXY+A01RzcP1RGppHFj3VZpNAH
 TBjwgPoFpiaU+HUKb37D/bpo=
X-Envelope-To: linux-iio@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 204687a9d9cb4ec5;
	Thu, 17 Dec 2026 03:51:22 +0000
X-Mizu-Trace-ID: 204687a9d9cb4ec5
X-Migadu-Flow: FLOW_OUT
Date: Thu, 17 Dec 2026 03:51:17 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v3 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261217035117.GC2022537@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1796958811.git.akhilesh.patil@linux.dev>
 <64775cd3c3b72d532c7029a840ecfbc652a6c162.1796958812.git.akhilesh.patil@linux.dev>
 <axwoSf5fnPYJHDlm@ashevche-desk.local>
 <axwphVelkMnQDDK5@ashevche-desk.local>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axwphVelkMnQDDK5@ashevche-desk.local>

On Fri, Dec 11, 2026 at 06:49:09PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 11, 2026 at 06:43:53PM +0200, Andy Shevchenko wrote:
> > On Fri, Dec 11, 2026 at 04:13:19AM +0000, Akhilesh Patil wrote:
> 
> ...
> 
> > > +static int acd10_get_instrument_num(struct iio_dev *indio_dev)
> > > +{
> > > +	struct acd10_state *drv_state = iio_priv(indio_dev);
> > > +	struct device *dev = &indio_dev->dev;
> > > +	int ret;
> > > +
> > > +	guard(mutex)(&drv_state->lock);
> > > +
> > > +	ret = acd10_serdev_transfer(drv_state, ACD10_CMD_READ_INS_NUM);
> > > +	if (ret)
> > > +		return ret;
> > 
> > > +	memcpy(drv_state->inst_num, &drv_state->buf[ACD10_FRAME_DATA_START_IDX], 10);
> > > +	drv_state->inst_num[10] = '\0';
> > > +
> > > +	dev_dbg(dev, "Instrument number: %s\n", drv_state->inst_num);
> > 
> > As Jonathan already pointed out, use %.10s.
> > 
> > > +	return 0;
> > > +}
> 
> Ah, now I see what you have done with that. Why not use the same buf size as 10
> and use actually sizeof() instead of all these 10:s here and there?
> 
> So, it will be "%.*s", (int)sizeof(...), inst_num. You don't need to consider
> it as a NUL-terminated string at all.

Got it. Sure, I will use this formatting and change array size to 10.

Regards,
Akhilesh

> 
> -- 
> With Best Regards,
> Andy Shevchenko
> 
> 
