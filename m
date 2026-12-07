Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645279;
	b=IBC77FBQ7wwLaw+qmr6ouz6lGKqOYO5hg4GSE4wdc4jP/wl3jC+6fyGo0tmPOopp4TsO
	 1JSBVmupW7gWfKkLXycXXC1sFikZ4R4P4bDsc66Ong1YopBpd4H29HawoyCFGAoOgT5iv
	 Iux1V7Tj9dO9RrH8Znb31Wwor4zuLZ2uE9N7NLUz0HjfuK8Y5mWJKBT9VHxi2QjX0A28d
	 k6HqmBeQwTP59KCrkf2YxZGZZs+SFoYPGUfz6G7+ENjB4oD/HmtqQjyREbUr7g3oudpO5
	 LNIOyl3kVnJLk8UtAIJoAVTQ/5Hpa5aD0UTVM6RKD2TAFQrxNpgQimtgxPf5j7CigDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645279;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=W1lJNebpIZ4uTcsDKUQdlvPjH85pglyVZM/WULggmxQ=;
	b=jmpZ5fTyAQMs2FB3rJAO7H93P9/ap+h28TAhhwGATL6jC4bcbCD7XDxwmPfpdDQT8dS+
	 efm9TrQzARmgK/uGPePBv5AzqyJJ31IK/ZewRgS1pl8FDpgQ4FmqgQ7DP03rUxISoplOk
	 jj23K92kl+xri9TGmwdhl3CtGOLTzcmwTZx4A371HZy7psyGeimNTWdCea/N3UIwHS2l3
	 4C2c4VBQAxLu0QuhoJsspHsWO7W6ecZ9/2DtjI1gnr+2oCQx9Z3K5p94kRw7iiXsi336Y
	 zbSmZ9qSud3Xkvh3BAQ4loBLNsieblla6b5OsS9bIdkpdra4/OqfFc0XLQBerevMnag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iQDALkgL;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B4F606A31F;
	Mon,  7 Dec 2026 12:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iQDALkgL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796645278; x=1828181278;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=W1lJNebpIZ4uTcsDKUQdlvPjH85pglyVZM/WULggmxQ=;
  b=iQDALkgLtdyFJVBGZiC349l/X79vJGb3H+FE7Zbs1jyRv+Ml7MzP6vID
   RRmRpNtatJNjnpENK5VQQURUtM+4wPD2llI6DWrG/RDwcVN/teyQ/m22s
   fVkOBZMsYiy4OO9nIRNf1p1bLdYFiiEITZYag7Wi7TS9kumYHqxtKKG90
   okuFGZKhcusHFm7ezpbxMGs7BOgZyN8gTZnItieLXs2tIjj81AqazUrQ8
   qyCZs6bIq3vwRBFHb0rfhy5+Xpt9xmz2r13De7ZWwpWhAESgaBI6dF9os
   Es81AOWTQVJGz2CEPDnQF+qLV4Y+QLRXmgbvJ9E8s0nRgEEsPaIzf2ofH
   Q==;
X-CSE-ConnectionGUID: 6FHHlHZlQNCoqvCDYNQT8Q==
X-CSE-MsgGUID: jz4qL1zlT/uKW6VmLW8bXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5464808"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5464808"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:07:57 -0800
X-CSE-ConnectionGUID: Mpo3OvRDQ82TUhxIc/b0UA==
X-CSE-MsgGUID: g+aIF7quSHyHkfqLBJrz2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14549896"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:07:53 -0800
Date: Mon, 7 Dec 2026 14:07:51 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Matti Vaittinen <mazziesaccount@gmail.com>
Cc: Matti Vaittinen <matti.vaittinen@fi.rohmeurope.com>,
	Matti Vaittinen <matti.vaittinen@linux.dev>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kim Seer Paller <kimseer.paller@analog.com>,
	Ariana Lazar <ariana.lazar@microchip.com>,
	Rodrigo Alencar <rodrigo.alencar@analog.com>,
	Joshua Crofts <joshua.crofts1@gmail.com>,
	Janani Sunil <janani.sunil@analog.com>,
	Alexis Czezar Torreno <alexisczezar.torreno@analog.com>,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] iio: dac: bd79703: Support ROHM BD7971x DACs
Message-ID: <axahl_Ad1Ren2Ytz@ashevche-desk.local>
References: <cover.1796635514.git.mazziesaccount@gmail.com>
 <02a34b309cc7a7276d5abe3793e329e030f31f32.1796635514.git.mazziesaccount@gmail.com>
 <axaU_7h35oD_UNG_@ashevche-desk.local>
 <297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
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
In-Reply-To: <297b742b-3a91-4733-ad27-9e1321195bca@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 01:48:08PM +0200, Matti Vaittinen wrote:
> On 07/12/2026 13:14, Andy Shevchenko wrote:
> > On Mon, Dec 07, 2026 at 11:34:10AM +0200, Matti Vaittinen wrote:

...

> > >   config BD79703
> > > -	tristate "ROHM Semiconductor BD79703 DAC driver"
> > > +	tristate "ROHM Semiconductor BD797xx DAC driver"
> > 
> > This...
> > 
> > > - * BD79703 ROHM Digital to Analog converter
> > > + * Driver for the ROHM BD79703 and similar Digital to Analog converters.
> > 
> > ...this...
> > 
> > > -MODULE_DESCRIPTION("ROHM BD79703 DAC driver");
> > > +MODULE_DESCRIPTION("Driver for ROHM BD79703 DAC et al.");
> > 
> > ...and this have three (!) different texts. Please, unify to have
> > the same or very similar one.
> 
> I suppose I can do this, although my personal opinion is that this is again
> a _very_ silly requirement. I am wondering what artificial problem this
> solves...

It solves these:
- whenever we change one text, we may see that there is another that most
likely needs an update
- grep on the tristate makes it easier to find the driver without parsing
Makefile
- the same information in the `modinfo` makes user easily to see if the
module at the config is the same that is mentioned in the module description.

I do not (obbiously) consider this "_very_ silly" requirement.
I would refrain from using 'silly' too often, I think you implied
'insignificant' which I even *might* agree with (to some extent).

> Furthermore and in general, the requirements for a first line of a header
> comment is completely different from the requirements for a single line of
> help-text, that is also baked into a binary. Also, requirements for the
> first line of a config text is different from the above mentioned
> requirements. Finally, even if the text serve same type of purpose, the
> purpose is still different for each of them. Hence, it is just natural they
> _can_ be different, and it would be better if we didn't invent yet another
> "general rule of thumb", just for the sake of inventing it. That'll actually
> degrade the outcome.

-- 
With Best Regards,
Andy Shevchenko


