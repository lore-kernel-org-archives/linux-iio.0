Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660940;
	b=KV+nZRfTdSfgyBLYAX9ZLPEB0pqJi9uBEqPET4E2QX7M9RZkUqNWMlU7ZdvKJAOrtC4S
	 /oZjemMYIXHvUshpWordLmpeefUSGp6ixdQ8a1JzoIsJzdipTNR/1WBK4RDFe0oFm1dHO
	 B6FI4sB6yqQUhV4wRSuo3zPrgQta9IlC3M3oFkrJWff83an7aEF+VK+IgC5PyXmq2v0w0
	 /o9YGZZuR0X6CVzG0Q4+DellNmMH6vN54ytDXQTugEn1ezzP2gZJZdBW9HwyZND7ub5fs
	 UZkuOQuiJcqSUhHV3L41uks+JRVYWHJM0DX8T8SDzUrHdfcZSP7lW1UWielL0HYkFXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660940;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=WAimKS18Fau2nF64I9ichiBl2pka32nffjuDNelKZiU=;
	b=Wv/iD7HiI8WEI8pZHIl32PIN12W4xPMX55m7wcK29pFl8orVxxIcj7f+yA9AdT3/Uqga
	 5WFp93SrVEZ1uQ0mLVTVoO3LxUopO0wPfYK1CHlTP5eVK810tNiTYgJUD7IwRikQmp6c9
	 Owv8ijyV+WWlciGvvzl/YUkaVdEqs9ufKTs5HjZwsgFwKmvShKJJZfIluWn05Cf0LQWPI
	 EG1FGcvsxt0wSMBG3tIYgaFTZU0lOkqxMbP/wnyc+DFsgeLq5A7e0G07lWa26WleY8jJz
	 izx7aK6q7Vc34s+JQRMHwDXpGc8u0ga+Qw0mShnOlN7Me8VJzdxgiJ9Ys4RH2jYFaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i1OwV6vl;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45953606A31D;
	Mon,  7 Dec 2026 16:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45953606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i1OwV6vl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796660939; x=1828196939;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=WAimKS18Fau2nF64I9ichiBl2pka32nffjuDNelKZiU=;
  b=i1OwV6vl9v2OqlKY/VvKOdAjAXxNMQCNzMEvnEwDi0+/aLP2GXyllNK/
   aZj1aEQb3uQdB8n3Tgsp3npWzB7spCirkz5nEtk+Fl4wK40X3vdRMEyw4
   EPC4zt4mr9S7aHcJXLo9vQYuU3vqOw/cbegvTj76wuayFQ6jmffGqDjJx
   MmOvpJS9huwyehOG8F4diHXEnpTfhuOaxz0RQsRwszIHgaqmHscRqDdc7
   8uP+IEO+9rTYV6s6RaYtzMSBY/k4Po6e5RWg36/uFxoTN/JAyigeImJ5M
   VXWWc4fIlWeI0zHz4+2BjF0eM9Y1KGQa0VETnf3EkSOlOQIwp0nhdPu3h
   g==;
X-CSE-ConnectionGUID: OR3xhSy5TEGVekrBOHWKEg==
X-CSE-MsgGUID: EUqJ+/LaRS2k+au99sncDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5583050"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5583050"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:28:58 -0800
X-CSE-ConnectionGUID: 6tYvCy4vS8urLaNPgpN0lQ==
X-CSE-MsgGUID: IEkY/h2kTjy0zSJU/mB0dA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15049206"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 08:28:56 -0800
Date: Mon, 7 Dec 2026 18:28:53 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux@analog.com,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH v2 11/11] iio: adc: ad7793: add firmware support
Message-ID: <axbexYpnbjs3hhGk@ashevche-desk.local>
References: <20261202-iio-adi-legacy-platdata-v2-0-0fd64abe73f4@analog.com>
 <20261202-iio-adi-legacy-platdata-v2-11-0fd64abe73f4@analog.com>
 <axKuGWDVqze8JLqq@ashevche-desk.local>
 <20261207142129.4a743524a987353c@analog.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207142129.4a743524a987353c@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 02:21:29PM +0000, Nuno Sá wrote:
> On Fri, 4 Dec 2026 14:12:09 +0200, Andy Shevchenko wrote:
> > On Wed, Dec 02, 2026 at 05:05:43PM +0000, Nuno Sá wrote:

...

> > > +#include <linux/clk.h>
> > >  #include <linux/interrupt.h>
> > >  #include <linux/device.h>
> > >  #include <linux/kernel.h>
> > > +#include <linux/property.h>
> > >  #include <linux/slab.h>
> > > +#include <linux/string.h>
> > >  #include <linux/sysfs.h>
> > >  #include <linux/spi/spi.h>
> > >  #include <linux/regulator/consumer.h>
> >
> > >  #include <linux/sched.h>
> > >  #include <linux/delay.h>
> > >  #include <linux/module.h>
> > > +#include <linux/units.h>
> >
> > No. With so many additions, please cleanup the mess first with two additional
> > patches:
> > - sort each group alphabetically
> > - rework in accordance with IWYU
> 
> Well, I explicitly mentioned in the cover that I do not want for this to
> become a complete refactor and keep adding patches to the series. I'll
> do the above but I really don't intend to do more unrelated work on this
> one.

If you added a single header, I would keep my mouth shut, but there +4 inclusions!
That's why it makes the difference.

> > >  #include <linux/iio/iio.h>
> > >  #include <linux/iio/sysfs.h>

...

> > > +	if (device_property_present(dev, "adi,excitation-pins")) {
> > > +		ret = device_property_read_string_array(dev, "adi,excitation-pins",
> > > +							names, ARRAY_SIZE(names));
> > > +		if (ret != ARRAY_SIZE(names))
> >
> > > +			return dev_err_probe(dev, ret < 0 ? ret : -EINVAL,
> > > +					     "Invalid adi,excitation-pins\n");
> >
> > Unroll this mess.
> >
> > 		ret = device_property_read_string_array(dev, "adi,excitation-pins",
> > 							names, ARRAY_SIZE(names));
> > 		if (ret < 0)
> > 			return ret;
> 
> So I assume you mean:
> 
> ret = device_property_read_string_array(...);
> if (ret < 0)
> 	return ret;
> if (ret != ARRAY_SIZE(names))
> 	return dev_err_probe(...)
> 
> FWIW, I do find the above fairly readable (yes, I also don't love
> ternary that much) that I went for the less LOC. I can agree with the not
> so nice "catch all" error condition though.

The problem still in your case is that the error message is the same for
semantically different -EINVAL:s. You also need to rephrase error message for
ret != ARRAY_SIZE(). I think the unrolled version will be much better at
the end.

...

> > > +		/* IOUT pin number for IEXC1 and IEXC2 */
> > > +		for (unsigned int i = 0; i < ARRAY_SIZE(names); i++) {
> > > +			ret = match_string(iout_pins, ARRAY_SIZE(iout_pins),
> > > +					   names[i]);
> > > +			if (ret < 0)
> > > +				return dev_err_probe(dev, ret,
> > > +						     "Invalid adi,excitation-pins\n");
> > > +
> > > +			pins[i] = ret + 1;
> > > +		}
> >
> > Hmm... Can device_property_match_property_string() be helpful here?
> > Or maybe device_property_match_string() in a loop?
> 
> Not really. We can have the same string in the both entries of the
> property.

Ouch. This might need a comment.

...

> > > +	cfg->refsel = AD7793_REFSEL_INTERNAL;
> > > +	for (unsigned int i = 0; i < ARRAY_SIZE(refin_names); i++) {
> > > +		ret = devm_regulator_get_enable_read_voltage(dev, refin_names[i]);
> > > +		if (ret < 0 && ret != -ENODEV)
> > > +			return dev_err_probe(dev, ret, "Failed to get %s voltage\n",
> > > +					     refin_names[i]);
> > > +		if (ret == -ENODEV)
> > > +			continue;
> >
> > Deduplicate ENODEV check, we do this with if-else-if chain.
> 
> If you mean:
> 
> if (ret == -ENODEV)
> 	continue;
> else if (ret < 0)
> 	return dev_err_probe();
> 
> I really feel it's just style preference. You don't want the duplicated
> ENODEV while I prefer to check for errors first. So I'll prefer not to
> change the above unless Jonathan steps in and asks for it :)

It's really harder to read when the same error code is checked twice or more
(Why? — this is the Q reader may ask).

-- 
With Best Regards,
Andy Shevchenko


