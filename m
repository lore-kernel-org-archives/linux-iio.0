Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655665;
	b=MEgzPXowRFxVEiIMX5+SYla53vUcIWmKyIZVryRqflBpR6uo7o8eZGNpWAC4hohj1br4
	 ZZRbgqSBgM32S+CsWFWj7YXMEqzdkmgmVQepxrf+jy4Emb6tLKXJYF3o0QiTti0GYZSJN
	 g5H9OpHlZhVlggDYTHIWt+QQEx2iQ31KoD94g8sWg8RV6EDh9RR1vrZWv1baEAGdbcxeh
	 rSWktBZWjE00jq8rVbsW8Cn/wYuaQqlIJN4xdmp+bhe/RToNpc3MbUQXmUP1MDo0/2TGW
	 eBmjl0QRhGR1aPLxds3nckAKSLRiEZhXM15PsXZnkwb99rpZJMfNVpumzIEM7mnYgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655665;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=0POXar2929YoAdIxGczBNf9qLpFnL0rmqluIuzWPl0M=;
	b=W1zp62IAvbs1OXyC//RWipJuHGhp3CmQV+S9HaHO5FzLISwhj7QKUiBMS6DHNngJJKlW
	 jkeOuuqh7ESh/QjjdIjhy5yh3VHQfaUE4tvwsrUWPGHaIUSwKutARS7+q2KJRVqTD9UB9
	 IMit0bUaxoE/2UWQvcNJp3+uVVwzbDADeAIadNa9fQPeKSkqDLjjz0ENw29wknG5cO3Fg
	 hmrHBi1C+MpFIWV42MyxJfGnJszFyaEk4HFaZfzKsJ3m5oNhmDqYJoa7/SemYLuQP3wRr
	 LS2ShvqwDcuGZH6vV+dF/hJ0OLRlF9I4ZsRAM6TjjhF7iHgnkBBvT2L57Q23qO0Xc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RuNvqaZQ;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A161606A697
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 15:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A161606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RuNvqaZQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796655665; x=1828191665;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0POXar2929YoAdIxGczBNf9qLpFnL0rmqluIuzWPl0M=;
  b=RuNvqaZQYc0rCZlK2ccyafLj0AfjEvR2GOlgkAYmTZI8uHNOfKnj83ww
   WoOTnFAMjpVtt8JmpvqPpqUXPKiipHUp1d0nc8ivSRzsQOtI6i/cW50Yo
   vvaJ6ffCSk7NFwB20s7Bb2P5r2VlqEzHaO2oj68msUw5Mt5/iPhyem8m1
   1y6M2ROfZkVMnlneOQmxP+nhbiJ0iA9S0kJ38d4bPhtPw3c7tVEH1NKME
   2j2ZTJnLtyFTFiNGPv7Npr4iVIEvK1u+nyjbH9d/5CGGJaiLZoBMnlq8c
   W6BWmGJVuF2sgtkE1H6nky+Qkfs/8mjq1GCyRrH2KEN4qxtjrLKm0opjL
   g==;
X-CSE-ConnectionGUID: eqNr0oBmQpSMZ/dGOGBHUA==
X-CSE-MsgGUID: dgJsTOW5RjuAki4aURVKug==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5423288"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5423288"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:01:04 -0800
X-CSE-ConnectionGUID: rgdV62BnTfOxke5Ocj5EtQ==
X-CSE-MsgGUID: oKczI/KSRPa2KiSVEaykRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14515607"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:01:03 -0800
Date: Mon, 7 Dec 2026 17:01:00 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Vineet Thakran <vineet789thakran@gmail.com>, linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: Re: [PATCH] iio: light: tsl4531: Use local struct device pointer in
 probe
Message-ID: <axbKLCe2cPYGpJH5@ashevche-desk.local>
References: <20261206113424.94257-1-vineet789thakran@gmail.com>
 <20261206214123.428d7d0b@jic23-hlaptop>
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
In-Reply-To: <20261206214123.428d7d0b@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 06, 2026 at 09:41:23PM +0000, Jonathan Cameron wrote:
> On Sun,  6 Dec 2026 11:34:24 +0000
> Vineet Thakran <vineet789thakran@gmail.com> wrote:

...

> >  	ret = tsl4531_check_id(client);
> >  	if (ret) {
> > -		dev_err(&client->dev, "no TSL4531 sensor\n");
> > +		dev_err(dev, "no TSL4531 sensor\n");
> Whilst here make this
> 	if (ret)
> 		return dev_err_probe(dev, ret, "no TSL4531 sensor\n");
> 
> It isn't worth the churn of leaving this for another patch.

I haven't checked, but if it's the only message I agree with you,
otherwise separate patch is better.

> >  		return ret;
> >  	}

-- 
With Best Regards,
Andy Shevchenko


