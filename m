Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320631;
	b=oMBGhnD3cy1poeNHIog+virrboQfzS2HQcZkXy0g3P/v1bZ0zofTl8SVhTjqYUjakNuc
	 E6C8W1wYEpePKaczVVyQy+DlG6VSh8bgvG5bpfRfcK0Ohep62lCgkWtj8AGSlTM3JOKfD
	 DgYPzaOm1HDzim74cR68HJEvSdP5Bv24ekpmEUgCfdKBPF6h90gaosgB3cJRyDLvsJlnC
	 yEw1SPaBXWZrI55Gw7ey+keF9FobWCBgR6Psw0fMjBqpZAvxdkqtYPzvxPTHufZZYhY+2
	 YKR6A/1eSXpdWBbx2Lq25U9s/tIzVYodsJlyWYKMnT4TlmJb7qh54KyDLDkBCay/T+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320631;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=FnDUXzWGXaEYqgjSB8YjJVKa9MzhnYRh8vgsnbjwkFg=;
	b=FpM/bQ7DvktFNWNrx+bHqTld3RM513wa8rA0ig3FZZqxVycKUSlGEON0/HaRuoBxt9rE
	 yfUI4HJctp1E/mkZXZwjSzXg6NnDrWeF4wesqH8jGSJnaPrj2PoJijj26REhnRomVZM6+
	 4GgVDqCE0kjqNa3T/D7I9nirmLoINXXG38AcJSK5qcLz8TogirpyNhIZQJBEpUSUtDJYq
	 Tpr3i54pAnYggzl+oftOYTGUp27SaujzhMOG1Ey26Yl8dlN7RLJ0I4/G+vH7+ZguNrxAe
	 PxbEsxm3LOQWXv0Kv7rSiLucdXpjdqrAIHAEsplM4NRw9Beq5TDAfCDneyGS3fVl1YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJiuMcGz;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91E2606A339;
	Thu,  3 Dec 2026 17:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91E2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJiuMcGz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796320630; x=1827856630;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=FnDUXzWGXaEYqgjSB8YjJVKa9MzhnYRh8vgsnbjwkFg=;
  b=WJiuMcGzWz559VaaRch6Z/sdYxGGi/7EystZbwVMZiqY+Z48mE2TQHAK
   +k2pMtaVN/7SMMXB5E4aGkmyuCxPSwCKvXIArD8u8Av35c0C4AB4wzKkt
   cZxvkcpLqnK/ydDn2wfCassI7cDcwlmt6JPhD0BsBFCs61c5Wwf9Ss0zn
   0BdZAedZ3aiE+eWdUBbt08nbzWUcLLHf2xttyhrl6pHvBl6oyiivBTEay
   DFGLP4vOBg6y3CdQZyYqPq1QkqWNYayMmAWyKym95HSkqAsgnphaDvIOz
   zNjMOaE2o8/JXBTlxT9yqGV9zOqBQOWLzVCt4MbmOZI9/ivhFF8hlojde
   A==;
X-CSE-ConnectionGUID: JF7epikNQ2ig4TltDWa68g==
X-CSE-MsgGUID: MncqoPjhQLG+kS1TITk7Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5302267"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5302267"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:57:10 -0800
X-CSE-ConnectionGUID: w6Hh6ojtSPyivNrPVCBLwQ==
X-CSE-MsgGUID: 59sE93wORu2H3dS+Fd3rag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13790762"
Received: from inaky-mobl1.amr.corp.intel.com (HELO localhost) ([10.245.244.115])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 09:57:07 -0800
Date: Thu, 3 Dec 2026 19:57:04 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Maxime Ripard <mripard@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	u.kleine-koenig@baylibre.com, linux-iio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 4/8] iio: adc: at91_adc: convert to
 device_property_*() APIs
Message-ID: <axGtcNjzqmcnB4Bh@ashevche-desk.local>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
 <20261203-at91-adc-v6-v6-4-bfa754299f54@gmail.com>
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
In-Reply-To: <20261203-at91-adc-v6-v6-4-bfa754299f54@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 03, 2026 at 07:30:08PM +0200, Abdelnasser Hussein wrote:
> Read the atmel,adc-* properties through device_property_*() in
> at91_adc_probe() and at91_adc_probe_ts(), dropping the local
> device_node.
> 
> Use a local struct device pointer and a propname variable, return the
> actual property-read error with the property name in the message, and
> replace the atmel,adc-use-res string comparison with
> device_property_match_string().

> With the of_* helpers gone, drop <linux/of.h> (<linux/platform_device.h>
> already provides struct of_device_id).

Again the commit message lacks of answer to "why?".

...

>  	st->res = st->caps->high_res_bits;
>  	if (st->caps->low_res_bits &&
> -	    !of_property_read_string(node, "atmel,adc-use-res", &s)
> -	    && !strcmp(s, "lowres"))
> +	    device_property_match_string(dev, "atmel,adc-use-res", "lowres") >= 0)
>  		st->res = st->caps->low_res_bits;


As previous patch this change can be split.

-- 
With Best Regards,
Andy Shevchenko


